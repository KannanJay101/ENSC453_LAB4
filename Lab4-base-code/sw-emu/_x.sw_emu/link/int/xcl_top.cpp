#include "libspir_types.h"
#include "hls_stream.h"
#include "xcl_top_defines.h"
#include "ap_axi_sdata.h"
#define EXPORT_PIPE_SYMBOLS 1
#include "cpu_pipes.h"
#undef EXPORT_PIPE_SYMBOLS
#include "xcl_half.h"
#include <cstddef>
#include <vector>
#include <complex>
#include <pthread.h>
using namespace std;

extern "C" {

void kernel_gemm(size_t C, size_t A, size_t B, float alpha, float beta, unsigned int ni, unsigned int nj, unsigned int nk);

static pthread_mutex_t __xlnx_cl_kernel_gemm_mutex = PTHREAD_MUTEX_INITIALIZER;
void __stub____xlnx_cl_kernel_gemm(char **argv) {
  void **args = (void **)argv;
  size_t C = *((size_t*)args[0+1]);
  size_t A = *((size_t*)args[1+1]);
  size_t B = *((size_t*)args[2+1]);
  float alpha = *((float*)args[3+1]);
  float beta = *((float*)args[4+1]);
  unsigned int ni = *((unsigned int*)args[5+1]);
  unsigned int nj = *((unsigned int*)args[6+1]);
  unsigned int nk = *((unsigned int*)args[7+1]);
 pthread_mutex_lock(&__xlnx_cl_kernel_gemm_mutex);
  kernel_gemm(C, A, B, alpha, beta, ni, nj, nk);
  pthread_mutex_unlock(&__xlnx_cl_kernel_gemm_mutex);
}
}
