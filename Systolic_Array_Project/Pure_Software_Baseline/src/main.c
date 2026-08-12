#include "xparameters.h"
#include "xil_printf.h"
#include "xil_types.h"
#include <stdint.h>

#define N 4
#define NUM_RUNS 100

/* ---- mcycle CSR read (RISC-V MicroBlaze V) ----
 * Standard RISC-V cycle counter, no extra IP needed. If your BSP
 * exposes mcycleh (upper 32 bits), widen this to 64-bit; for a single
 * 4x4 GEMM the run length is nowhere near a 32-bit wrap at typical
 * clock rates, so 32-bit is fine here. */
static inline uint32_t read_cycles(void)
{
    uint32_t c;
    asm volatile ("csrr %0, mcycle" : "=r"(c));
    return c;
}

/* Same test pattern as the hardware firmware: both matrices = 1..16,
 * row-major, so the comparison uses identical input data. */
static int8_t  A[N][N];
static int8_t  B[N][N];
static volatile int32_t C[N][N]; /* volatile: stop -O2 dead-stripping the result */

static void init_matrices(void)
{
    for (int i = 0; i < N; i++)
        for (int j = 0; j < N; j++) {
            A[i][j] = (int8_t)(i * N + j + 1);
            B[i][j] = (int8_t)(i * N + j + 1);
        }
}

static void print_matrix_i8(const char *label, int8_t m[N][N])
{
    xil_printf("\r\n--- %s ---\r\n", label);
    for (int i = 0; i < N; i++)
        xil_printf("%4d %4d %4d %4d\r\n",
                    (int)m[i][0], (int)m[i][1], (int)m[i][2], (int)m[i][3]);
}

static void print_matrix_i32(const char *label, volatile int32_t m[N][N])
{
    xil_printf("\r\n--- %s ---\r\n", label);
    for (int i = 0; i < N; i++)
        xil_printf("%4d %4d %4d %4d\r\n",
                    (int)m[i][0], (int)m[i][1], (int)m[i][2], (int)m[i][3]);
}

/* Naive triple-loop GEMM, matches the systolic array's N=4,
 * int8 x int8 -> int32 accumulate shape (DATA_WIDTH=8, ACCUM_WIDTH=24
 * on the hardware side; int32 accumulate here is the natural C type
 * and doesn't overflow for these operand ranges). */
static void gemm(const int8_t a[N][N], const int8_t b[N][N], volatile int32_t c[N][N])
{
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            int32_t acc = 0;
            for (int k = 0; k < N; k++)
                acc += (int32_t)a[i][k] * (int32_t)b[k][j];
            c[i][j] = acc;
        }
    }
}

int main()
{
    uint32_t cycles[NUM_RUNS];

    xil_printf("\r\n=== Software GEMM Baseline (MicroBlaze V) ===\r\n");

    init_matrices();

    print_matrix_i8("Matrix A", A);
    print_matrix_i8("Matrix B", B);

    /* Warm-up: first call may see cold i-cache/pipeline effects.
     * Not timed, not counted. */
    gemm(A, B, C);

    for (int run = 0; run < NUM_RUNS; run++) {
        uint32_t start = read_cycles();
        gemm(A, B, C);
        uint32_t end = read_cycles();
        cycles[run] = end - start;
    }

    print_matrix_i32("Result (A x B)", C);

    /* Min and simple median (array is small, NUM_RUNS fixed, so an
     * insertion sort here is fine -- this isn't the code being timed). */
    uint32_t sorted[NUM_RUNS];
    for (int i = 0; i < NUM_RUNS; i++) sorted[i] = cycles[i];
    for (int i = 1; i < NUM_RUNS; i++) {
        uint32_t key = sorted[i];
        int j = i - 1;
        while (j >= 0 && sorted[j] > key) { sorted[j + 1] = sorted[j]; j--; }
        sorted[j + 1] = key;
    }

    uint32_t min_cycles = sorted[0];
    uint32_t median_cycles = sorted[NUM_RUNS / 2];

    uint64_t sum = 0;
    for (int i = 0; i < NUM_RUNS; i++) sum += cycles[i];
    uint32_t mean_cycles = (uint32_t)(sum / NUM_RUNS);

    xil_printf("\r\n--- Timing over %d runs (mcycle) ---\r\n", NUM_RUNS);
    xil_printf("min    : %u cycles\r\n", (unsigned)min_cycles);
    xil_printf("median : %u cycles\r\n", (unsigned)median_cycles);
    xil_printf("mean   : %u cycles\r\n", (unsigned)mean_cycles);

    xil_printf("\r\n=== Done ===\r\n");

    while (1) { /* halt */ }

    return 0;
}