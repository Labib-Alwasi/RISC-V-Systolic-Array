#include "xparameters.h" //auto generated peripherals base addresses from vivado
#include "xaxidma.h" //DMA API
#include "xaxis_switch.h" //Stream Switch
#include "xil_cache.h" //Data cache flush
#include "xil_printf.h"
#include "xil_types.h" //fixed width types
#include "xil_io.h" //low level MMIO register access

#define N 4 //matrix dimension
#define DATA_WIDTH_BYTES 1 //each weight/activation element is 1 byte (u8) (DATA_WIDTH = 8)
#define ACCUM_WIDTH_BYTES 4 //each accumulator element is 4-byte (ACCUM_WIDTH=24)
#define NUM_RUNS 100

//addresses taken from xparam files
#define WEIGHT_BUF_ADDR ((UINTPTR)0xC0006000)
#define ACT_BUF_ADDR    ((UINTPTR)0xC0007000)
#define RESULT_BUF_ADDR ((UINTPTR)0xC0008000)
//buffer sizes derived from constants above
#define WEIGHT_BYTES (N * N * DATA_WIDTH_BYTES)
#define ACT_BYTES    (N * N * DATA_WIDTH_BYTES)
#define RESULT_BYTES (N * (128 / 32) * sizeof(u32)) //packed to unpacked bits (96 bit wide -> 4 24-bit wide values)
//fixed address pointers to buffers
static u8 * const weight_buf = (u8*)WEIGHT_BUF_ADDR;
static u8 * const act_buf    = (u8*)ACT_BUF_ADDR;
static u32 * const result_buf = (u32*)RESULT_BUF_ADDR;
//AXI-4 Stream switch ports
#define SWITCH_MI_WEIGHT 0 //weight matrix
#define SWITCH_MI_ACT    1 //activation matrix
#define SWITCH_SI_INPUT  0 //slave interface shared by both
//Direct Memory Acess(DMA) ports from xparam
#define DMASR_MM2S_OFFSET 0x04
#define DMASR_S2MM_OFFSET 0x34
#define DMASR_IDLE_MASK   0x00000002
#define DMASR_IOC_MASK    0x00001000
//DMA driver instances
XAxiDma DmaWeightAct;
XAxiDma DmaResult;
XAxis_Switch AxisSwitch;

/* ---- mcycle CSR read (RISC-V MicroBlaze V) ----
 * Same mechanism used in the pure software baseline, for a directly
 * comparable cycle-count figure between the two implementations. */
static inline u32 read_cycles(void)
{
    u32 c;
    asm volatile ("csrr %0, mcycle" : "=r"(c));
    return c;
}
//poll a DMA channle until transfer has fully completed
static void wait_dma_done_confirmed(XAxiDma *InstancePtr, int Direction, UINTPTR BaseAddr)
{
    //wait while busy, such that all the data has transferred
    while (XAxiDma_Busy(InstancePtr, Direction)) { /* spin */ }
    //manually read the registers and check id IDLE state is set and Interrupt on Complete bit is set
    u32 offset = (Direction == XAXIDMA_DEVICE_TO_DMA) ? DMASR_S2MM_OFFSET : DMASR_MM2S_OFFSET;
    u32 status;
    do {
        status = Xil_In32(BaseAddr + offset);
    } while (!(status & DMASR_IDLE_MASK));
    //check matrix multiplication output
    if (!(status & DMASR_IOC_MASK)) {
        xil_printf("WARNING: transfer completed without IOC set (status=0x%08x)\r\n",
                    (unsigned int)status);
    }
}
//print matrix , needed for debug console
static void print_matrix_u8(const char *label, u8 *buf)
{
    xil_printf("\r\n--- %s ---\r\n", label);
    for (int row = 0; row < N; row++) {
        xil_printf("%4d %4d %4d %4d\r\n",
                    buf[row * N + 0], buf[row * N + 1],
                    buf[row * N + 2], buf[row * N + 3]);
    }
}
//debug console, directly dump the raw result buffer as hexadecimal ouptuts 
static void print_result_raw_bytes(u32 *buf, int word_count)
{
    u8 *bytes = (u8 *)buf;
    int byte_count = word_count * 4;

    xil_printf("\r\n--- Result (raw bytes, %d total) ---\r\n", byte_count);
    for (int i = 0; i < byte_count; i += 8) {
        xil_printf("[%2d] %02x %02x %02x %02x %02x %02x %02x %02x\r\n",
                    i,
                    bytes[i],     bytes[i + 1], bytes[i + 2], bytes[i + 3],
                    bytes[i + 4], bytes[i + 5], bytes[i + 6], bytes[i + 7]);
    }
}

/* One full hardware-accelerated multiplication pass 
 * This is what the RISC-V MicroBlaze mcycle counter actually counts:
 * arming the result-capture DMA,
 * routing the switch,
 * transferring weight matrix,
 * routing the switch,
 * transferring activation matrix,
 * confirming the result,
 * transfer's completion. 
 * This is the hardware-side equivalent of the
 * software baseline's single gemm() call. */
static void run_hw_multiply(void)
{
    int status;
    //clear cache before starting
    Xil_DCacheInvalidateRange((UINTPTR)result_buf, RESULT_BYTES);
    status = XAxiDma_SimpleTransfer(&DmaResult, RESULT_BUF_ADDR, RESULT_BYTES, XAXIDMA_DEVICE_TO_DMA);
    if (status != XST_SUCCESS) { xil_printf("ERROR: Result transfer start failed: %d\r\n", status); return; }
    //explicitly switch to weight matrix port and hit send
    XAxisScr_MiPortDisable(&AxisSwitch, SWITCH_MI_ACT);
    XAxisScr_MiPortEnable(&AxisSwitch, SWITCH_MI_WEIGHT, SWITCH_SI_INPUT);
    XAxisScr_RegUpdateEnable(&AxisSwitch); //commit routing 
    //poll until all data has finished 
    while (!XAxisScr_IsMiPortEnabled(&AxisSwitch, SWITCH_MI_WEIGHT, SWITCH_SI_INPUT)) { /* spin */ }
    //check if successful
    status = XAxiDma_SimpleTransfer(&DmaWeightAct, WEIGHT_BUF_ADDR, WEIGHT_BYTES, XAXIDMA_DMA_TO_DEVICE);
    if (status != XST_SUCCESS) { xil_printf("ERROR: Weight transfer start failed: %d\r\n", status); return; }
    //wait till dma signals it has completeed its job
    wait_dma_done_confirmed(&DmaWeightAct, XAXIDMA_DMA_TO_DEVICE, XPAR_AXI_DMA_1_BASEADDR);
    //switch to activation matrix
    XAxisScr_MiPortDisable(&AxisSwitch, SWITCH_MI_WEIGHT);
    XAxisScr_MiPortEnable(&AxisSwitch, SWITCH_MI_ACT, SWITCH_SI_INPUT);
    XAxisScr_RegUpdateEnable(&AxisSwitch);
    //poll until all data has finished
    while (!XAxisScr_IsMiPortEnabled(&AxisSwitch, SWITCH_MI_ACT, SWITCH_SI_INPUT)) { /* spin */ }
    //check if successful 
    status = XAxiDma_SimpleTransfer(&DmaWeightAct, ACT_BUF_ADDR, ACT_BYTES, XAXIDMA_DMA_TO_DEVICE);
    if (status != XST_SUCCESS) { xil_printf("ERROR: Activation transfer start failed: %d\r\n", status); return; }
    //wait until dma is done
    wait_dma_done_confirmed(&DmaWeightAct, XAXIDMA_DMA_TO_DEVICE, XPAR_AXI_DMA_1_BASEADDR);
    //now wait until the output DMA has the resultant matrix
    wait_dma_done_confirmed(&DmaResult, XAXIDMA_DEVICE_TO_DMA, XPAR_AXI_DMA_3_BASEADDR);
    //invalidate instruction cache so mircoblaze can start new m,atrix input
    Xil_DCacheInvalidateRange((UINTPTR)result_buf, RESULT_BYTES);
}

int main()
{
    int status;
    static u32 cycles[NUM_RUNS];

    xil_printf("\r\n=== Systolic Array Matrix Multiplication Demo ===\r\n");
    
    /* ---- Initialize axi_dma_1 (weight/activation, MM2S) ---- */
    XAxiDma_Config *dma_input_matrices_cfg = XAxiDma_LookupConfig(XPAR_AXI_DMA_1_BASEADDR);
    if (dma_input_matrices_cfg == NULL) { xil_printf("ERROR: No config for axi_dma_1\r\n"); return XST_FAILURE; }
    status = XAxiDma_CfgInitialize(&DmaWeightAct, dma_input_matrices_cfg);
    if (status != XST_SUCCESS) { xil_printf("ERROR: DmaWeightAct init failed: %d\r\n", status); return XST_FAILURE; }

    XAxiDma_Reset(&DmaWeightAct);
    while (!XAxiDma_ResetIsDone(&DmaWeightAct)) { /* spin */ }
    status = XAxiDma_CfgInitialize(&DmaWeightAct, dma_input_matrices_cfg);
    if (status != XST_SUCCESS) { xil_printf("ERROR: DmaWeightAct re-init failed: %d\r\n", status); return XST_FAILURE; }

    /* ---- Initialize axi_dma_3 (results, S2MM) ---- */
    XAxiDma_Config *dma_output_matrices_cfg = XAxiDma_LookupConfig(XPAR_AXI_DMA_3_BASEADDR);
    if (dma_output_matrices_cfg == NULL) { xil_printf("ERROR: No config for axi_dma_3\r\n"); return XST_FAILURE; }
    status = XAxiDma_CfgInitialize(&DmaResult, dma_output_matrices_cfg);
    if (status != XST_SUCCESS) { xil_printf("ERROR: DmaResult init failed: %d\r\n", status); return XST_FAILURE; }

    XAxiDma_Reset(&DmaResult);
    while (!XAxiDma_ResetIsDone(&DmaResult)) { /* spin */ }
    status = XAxiDma_CfgInitialize(&DmaResult, dma_output_matrices_cfg);
    if (status != XST_SUCCESS) { xil_printf("ERROR: DmaResult re-init failed: %d\r\n", status); return XST_FAILURE; }

    /* ---- Initialize axis_switch_0 ---- */
    XAxis_Switch_Config *axis_switch_cfg = XAxisScr_LookupConfig(XPAR_AXIS_SWITCH_0_BASEADDR);
    if (axis_switch_cfg == NULL) { xil_printf("ERROR: No config for axis_switch_0\r\n"); return XST_FAILURE; }
    status = XAxisScr_CfgInitialize(&AxisSwitch, axis_switch_cfg, axis_switch_cfg->BaseAddress);
    if (status != XST_SUCCESS) { xil_printf("ERROR: AxisSwitch init failed: %d\r\n", status); return XST_FAILURE; }

    xil_printf("All peripherals initialized OK. Ready for transfers.\r\n");

    /* ==== Populate test matrices directly in software (once) ==== */
    for (int i = 0; i < N * N; i++) {
        weight_buf[i] = (u8)(i + 1);
        act_buf[i]    = (u8)(i + 1);
    }
    while (weight_buf[0] != 1 || act_buf[0] != 1) { /* spin until writes are visible */ }

    print_matrix_u8("Weight Matrix (W)", weight_buf);
    print_matrix_u8("Activation Matrix (A)", act_buf);
    //flush the processor's cached copies out
    Xil_DCacheFlushRange((UINTPTR)weight_buf, WEIGHT_BYTES);
    Xil_DCacheFlushRange((UINTPTR)act_buf, ACT_BYTES);

    /* From testing, the FPGA requires a period of time for the matrix multiplication to settle, otherwise, the only way an output is detected is by stepping 
     line by line throuhg debugging consolee */
    run_hw_multiply();

    xil_printf("\r\n--- Timing %d hardware-accelerated runs (mcycle) ---\r\n", NUM_RUNS);
    for (int run = 0; run < NUM_RUNS; run++) {
        u32 start = read_cycles();
        run_hw_multiply();
        u32 end = read_cycles();
        cycles[run] = end - start;
    }

    print_result_raw_bytes(result_buf, N * (128 / 32));

    /* Min / median / mean, identical methodology to the software
     * baseline, for a directly comparable set of figures. */
    static u32 sorted[NUM_RUNS];
    for (int i = 0; i < NUM_RUNS; i++) sorted[i] = cycles[i];
    for (int i = 1; i < NUM_RUNS; i++) {
        u32 key = sorted[i];
        int j = i - 1;
        while (j >= 0 && sorted[j] > key) { sorted[j + 1] = sorted[j]; j--; }
        sorted[j + 1] = key;
    }

    u32 min_cycles = sorted[0];
    u32 median_cycles = sorted[NUM_RUNS / 2];

    u64 sum = 0;
    for (int i = 0; i < NUM_RUNS; i++) sum += cycles[i];
    u32 mean_cycles = (u32)(sum / NUM_RUNS);

    xil_printf("min    : %u cycles\r\n", (unsigned int)min_cycles);
    xil_printf("median : %u cycles\r\n", (unsigned int)median_cycles);
    xil_printf("mean   : %u cycles\r\n", (unsigned int)mean_cycles);

    xil_printf("\r\n=== Done ===\r\n");
    //end of program, this isn just here to force the program to keep running in order to force out the output through debug console
    while (1) {
        for (volatile int i = 0; i < 200; i++) { /* pace repeats */ }
        
    }

    return XST_SUCCESS;
}