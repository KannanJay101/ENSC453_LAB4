#ifndef MM_H
#define MM_H

#define NI   32
#define NJ   32
#define NK   32
#define BS   16
#define MAX_N 32

#define DEPTH_SIZE     1024
#define PP_TRIP_COUNT  6
#define K_TRIP_COUNT   2

#ifdef __cplusplus
extern "C" {
#endif

void kernel_gemm(float *C, float *A, float *B, float alpha, float beta,
                 int ni, int nj, int nk);

#ifdef __cplusplus
}
#endif

#endif
