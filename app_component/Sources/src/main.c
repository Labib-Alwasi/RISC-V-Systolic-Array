#include "xparameters.h"
#include "xaxidma.h"
#include "xaxis_switch.h"
#include "xil_cache.h"
#include "xil_printf.h"
#include "xil_types.h"

#define N 4
#define DATA_WIDTH_BYTES 1 //8-bit weight/activation matrices
#define ACCUM_WIDTH_BYTES 4 //24 + 8 accumulator + guard bits

static u8 weight_buf[N * N * DATA_WIDTH_BYTES];
static u8 act_buf[N * N * DATA_WIDTH_BYTES];
static u32 result_buf[N * (128/32)];

#define WEIGHT_BUF_ADDR   ((UINTPTR)weight_buf)
#define ACT_BUF_ADDR      ((UINTPTR)act_buf)
#define RESULT_BUF_ADDR   ((UINTPTR)result_buf)

#define WEIGHT_BYTES sizeof(weight_buf)
#define ACT_BYTES    sizeof(act_buf)
#define RESULT_BYTES sizeof(result_buf)

/* Switch routing: SI0 is our only input, MI0 -> weights, MI1 -> activations */
#define SWITCH_MI_WEIGHT 0
#define SWITCH_MI_ACT    1
#define SWITCH_SI_INPUT  0

//from xaxidma.h
/**
 * The XAxiDma driver instance data. An instance must be allocated for each DMA
 * engine in use.
 */
// typedef struct XAxiDma {
// 	UINTPTR RegBase;		/* Virtual base address of DMA engine */

// 	int HasMm2S;		/* Has transmit channel */
// 	int HasS2Mm;		/* Has receive channel */
// 	int Initialized;	/* Driver has been initialized */
// 	int HasSg;

// 	XAxiDma_BdRing TxBdRing;     /* BD container management for TX channel */
// 	XAxiDma_BdRing RxBdRing[16]; /* BD container management for RX channel */
// 	int TxNumChannels;
// 	int RxNumChannels;
// 	int MicroDmaMode;
// 	int AddrWidth;		  /**< Address Width */
// } XAxiDma;

XAxiDma DmaWeightAct; //dma_1 
XAxiDma DmaResult;  //dma_3
XAxis_Switch AxisSwitch; //axis_switch_0

/* ---- Wait for a DMA direction to finish (Simple mode polling) ---- */
static void wait_dma_done(XAxiDma *InstancePtr, int Direction) {
    while (XAxiDma_Busy(InstancePtr, Direction)) {
        /* spin */
    }
}

int main() {
    int status;
    //==================
    xil_printf("Systolic Array Control Firmware\r\n");

    /* ---- Initialize axi_dma_1 (weight/activation, MM2S) ---- */
    XAxiDma_Config *dma_input_matrices_cfg = XAxiDma_LookupConfig(XPAR_AXI_DMA_1_BASEADDR);
    if (dma_input_matrices_cfg == NULL) {
        xil_printf("ERROR: No config found for axi_dma_1\r\n");
        return XST_FAILURE;
    }
    status = XAxiDma_CfgInitialize(&DmaWeightAct, dma_input_matrices_cfg);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: DmaWeightAct init failed: %d\r\n", status);
        return XST_FAILURE;
    }
    xil_printf("axi_dma_1 (weight/act) initialized OK\r\n");

    /* ---- Initialize axi_dma_3 (results, S2MM) ---- */
    XAxiDma_Config *dma_output_matrices_cfg = XAxiDma_LookupConfig(XPAR_AXI_DMA_3_BASEADDR);
    if (dma_output_matrices_cfg == NULL) {
        xil_printf("ERROR: No config found for axi_dma_3\r\n");
        return XST_FAILURE;
    }
    status = XAxiDma_CfgInitialize(&DmaResult, dma_output_matrices_cfg);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: DmaResult init failed: %d\r\n", status);
        return XST_FAILURE;
    }
    xil_printf("axi_dma_3 (result) initialized OK\r\n");
    
    /* ---- Initialize axis_switch_0 ---- */
    XAxis_Switch_Config *axis_switch_cfg = XAxisScr_LookupConfig(XPAR_AXIS_SWITCH_0_BASEADDR);
    if (axis_switch_cfg == NULL) {
        xil_printf("ERROR: No config found for axis_switch_0\r\n");
        return XST_FAILURE;
    }
    status = XAxisScr_CfgInitialize(&AxisSwitch, axis_switch_cfg, axis_switch_cfg->BaseAddress);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: AxisSwitch init failed: %d\r\n", status);
        return XST_FAILURE;
    }
    xil_printf("axis_switch_0 initialized OK\r\n");

    xil_printf("All peripherals initialized. Ready for transfers.\r\n");

    //=========================
    

    /* ==== Populate test data ==== */
    for (int i = 0; i < N * N; i++) {
        weight_buf[i] = (u8)(i + 1);   // dummy pattern, replace with real data
        act_buf[i]    = (u8)(i + 1);
    }

    /* ==== Phase 1: route switch to weights, transfer weight_buf ==== */
    XAxisScr_MiPortDisable(&AxisSwitch, SWITCH_MI_ACT);
    XAxisScr_MiPortEnable(&AxisSwitch, SWITCH_MI_WEIGHT, SWITCH_SI_INPUT);

    status = XAxiDma_SimpleTransfer(&DmaWeightAct, WEIGHT_BUF_ADDR, WEIGHT_BYTES, XAXIDMA_DMA_TO_DEVICE);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: Weight transfer start failed: %d\r\n", status);
        return XST_FAILURE;
    }
    wait_dma_done(&DmaWeightAct, XAXIDMA_DMA_TO_DEVICE);
    xil_printf("Weight transfer complete\r\n");

    /* ==== Phase 2: route switch to activations, transfer act_buf ==== */
    XAxisScr_MiPortDisable(&AxisSwitch, SWITCH_MI_WEIGHT);
    XAxisScr_MiPortEnable(&AxisSwitch, SWITCH_MI_ACT, SWITCH_SI_INPUT);

    status = XAxiDma_SimpleTransfer(&DmaWeightAct, ACT_BUF_ADDR, ACT_BYTES, XAXIDMA_DMA_TO_DEVICE);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: Activation transfer start failed: %d\r\n", status);
        return XST_FAILURE;
    }
    wait_dma_done(&DmaWeightAct, XAXIDMA_DMA_TO_DEVICE);
    xil_printf("Activation transfer complete\r\n");

    /* ==== Phase 3: capture results ==== */
    status = XAxiDma_SimpleTransfer(&DmaResult, RESULT_BUF_ADDR, RESULT_BYTES, XAXIDMA_DEVICE_TO_DMA);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: Result transfer start failed: %d\r\n", status);
        return XST_FAILURE;
    }
    wait_dma_done(&DmaResult, XAXIDMA_DEVICE_TO_DMA);
    xil_printf("Result transfer complete\r\n");

    /* ==== Print results ==== */
    for (int i = 0; i < N * (128/32); i++) {
        xil_printf("result_buf[%d] = 0x%08x\r\n", i, result_buf[i]);
    }

    xil_printf("=== Done ===\r\n");
    return XST_SUCCESS;
}
