/*
 * CPU-only testbench for the GEMM kernel.
 * Compiles and runs without OpenCL / FPGA — useful for quick validation.
 *
 * Build:  g++ -o cpu_test mm_test.cpp mm.cpp -O2 -std=c++17
 */

#include <cstdio>
#include <cstdlib>
#include <chrono>
#include "mm.h"

static void init_array(float *C, float *A, float *B)
{
    for (int i = 0; i < NI; i++)
        for (int j = 0; j < NJ; j++)
            C[i * NJ + j] = (float)((i * j + 1) % NI) / NI;
    for (int i = 0; i < NI; i++)
        for (int j = 0; j < NK; j++)
            A[i * NK + j] = (float)(i * (j + 1) % NK) / NK;
    for (int i = 0; i < NK; i++)
        for (int j = 0; j < NJ; j++)
            B[i * NJ + j] = (float)(i * (j + 2) % NJ) / NJ;
}

int main()
{
    float *A = (float *)malloc((size_t)NI * NK * sizeof(float));
    float *B = (float *)malloc((size_t)NK * NJ * sizeof(float));
    float *C = (float *)malloc((size_t)NI * NJ * sizeof(float));

    if (!A || !B || !C) {
        fprintf(stderr, "malloc failed\n");
        return 1;
    }

    init_array(C, A, B);

    auto t0 = std::chrono::high_resolution_clock::now();
    kernel_gemm(C, A, B, 1.5f, 2.5f, NI, NJ, NK);
    auto t1 = std::chrono::high_resolution_clock::now();

    double elapsed = std::chrono::duration<double>(t1 - t0).count();
    printf("Kernel execution time: %.6f s\n", elapsed);

    float sum = 0.0f;
    for (int i = 0; i < NI * NJ; i++)
        sum += C[i];
    printf("Sum of C: %f\n", sum);
    printf("Tile size (BS): %d\n", BS);

    free(A);
    free(B);
    free(C);

    return 0;
}
