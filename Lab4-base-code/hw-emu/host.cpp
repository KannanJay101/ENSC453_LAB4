// ============================================================
// host.cpp for KNN Vitis on Alveo
// Packs search space and output distance as 512-bit words (16 floats per word).
// ============================================================

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <random>
#include <string>
#include <vector>

#include "xcl2.hpp"

// Must match kernel defaults or Makefile -D overrides
#ifndef NUM_FEATURE
  #define NUM_FEATURE 64
#endif

#ifndef NUM_PT_IN_SEARCHSPACE
  #define NUM_PT_IN_SEARCHSPACE 16384
#endif

static const int AXI_BITS = 512;
static const int WIDTH_FACTOR = AXI_BITS / 32; // 16 floats per word

static const int SEARCHSPACE_WORDS = (NUM_PT_IN_SEARCHSPACE * NUM_FEATURE) / WIDTH_FACTOR;
static const int DISTANCE_WORDS    = (NUM_PT_IN_SEARCHSPACE) / WIDTH_FACTOR;

// 512-bit word as 16x 32-bit lanes
struct alignas(64) Word512 {
  uint32_t lane[WIDTH_FACTOR];
};

// bit casts
static inline uint32_t f_to_u32(float f) {
  uint32_t u;
  static_assert(sizeof(float) == sizeof(uint32_t), "float must be 32-bit");
  std::memcpy(&u, &f, sizeof(uint32_t));
  return u;
}
static inline float u32_to_f(uint32_t u) {
  float f;
  std::memcpy(&f, &u, sizeof(float));
  return f;
}

static void golden_knn(const std::vector<float> &q,
                       const std::vector<float> &ss,
                       std::vector<float> &out) {
  for (int i = 0; i < NUM_PT_IN_SEARCHSPACE; ++i) {
    float sum = 0.0f;
    const int base = i * NUM_FEATURE;
    for (int j = 0; j < NUM_FEATURE; ++j) {
      float d = ss[base + j] - q[j];
      sum += d * d;
    }
    out[i] = sum;
  }
}

int main(int argc, char **argv) {

  std::cout
  << "HOST: NUM_FEATURE=" << NUM_FEATURE
  << " NUM_PT_IN_SEARCHSPACE=" << NUM_PT_IN_SEARCHSPACE
  << " SEARCHSPACE_WORDS=" << SEARCHSPACE_WORDS
  << " DISTANCE_WORDS=" << DISTANCE_WORDS
  << std::endl;
  

  if (argc != 2) {
    std::cerr << "Usage: " << argv[0] << " <xclbin>\n";
    return 1;
  }
  std::string binaryFile = argv[1];

  // -------------------- Generate inputs --------------------
  std::mt19937 rng(123);
  std::uniform_real_distribution<float> distf(-1.0f, 1.0f);

  std::vector<float> query(NUM_FEATURE);
  std::vector<float> searchSpace(NUM_PT_IN_SEARCHSPACE * NUM_FEATURE);
  std::vector<float> golden(NUM_PT_IN_SEARCHSPACE);

  for (int i = 0; i < NUM_FEATURE; ++i) query[i] = distf(rng);
  for (size_t i = 0; i < searchSpace.size(); ++i) searchSpace[i] = distf(rng);

  golden_knn(query, searchSpace, golden);

  // -------------------- Pack search space into 512-bit words --------------------
  std::vector<Word512, aligned_allocator<Word512>> ss_packed(SEARCHSPACE_WORDS);

  for (int w = 0; w < SEARCHSPACE_WORDS; ++w) {
    Word512 word{};
    for (int lane = 0; lane < WIDTH_FACTOR; ++lane) {
      int idx = w * WIDTH_FACTOR + lane; // index into flattened float array
      word.lane[lane] = f_to_u32(searchSpace[idx]);
    }
    ss_packed[w] = word;
  }

  // Query as plain float array in host memory
  std::vector<float, aligned_allocator<float>> q_aligned(NUM_FEATURE);
  for (int i = 0; i < NUM_FEATURE; ++i) q_aligned[i] = query[i];

  // Output packed
  std::vector<Word512, aligned_allocator<Word512>> dist_packed(DISTANCE_WORDS);

  // -------------------- OpenCL/XRT setup --------------------
  cl_int err = CL_SUCCESS;
  std::vector<cl::Device> devices = xcl::get_xil_devices();
  cl::Device device = devices[0];

  cl::Context context(device, nullptr, nullptr, nullptr, &err);
  if (err != CL_SUCCESS) {
    std::cerr << "Failed to create context, err=" << err << "\n";
    return 1;
  }

  cl::CommandQueue q(context, device, CL_QUEUE_PROFILING_ENABLE, &err);
  if (err != CL_SUCCESS) {
    std::cerr << "Failed to create command queue, err=" << err << "\n";
    return 1;
  }

  auto fileBuf = xcl::read_binary_file(binaryFile);

// Use the iterator constructor to convert the char vector to the required format
  cl::Program::Binaries bins {{ (unsigned char*)fileBuf.data(), (unsigned char*)fileBuf.data() + fileBuf.size() }};
  cl::Program program(context, {device}, bins, nullptr, &err);
  if (err != CL_SUCCESS) {
    std::cerr << "Failed to program device with xclbin, err=" << err << "\n";
    return 1;
  }

  // Kernel name must match v++ -k knn and the function name
  cl::Kernel kernel(program, "knn", &err);
  if (err != CL_SUCCESS) {
    std::cerr << "Failed to create kernel, err=" << err << "\n";
    return 1;
  }

  // -------------------- Create buffers --------------------
  // inputQuery: float[NUM_FEATURE]
  cl::Buffer buffer_q(context,
                      CL_MEM_USE_HOST_PTR | CL_MEM_READ_ONLY,
                      sizeof(float) * NUM_FEATURE,
                      q_aligned.data(),
                      &err);
  if (err != CL_SUCCESS) {
    std::cerr << "Failed to allocate buffer_q, err=" << err << "\n";
    return 1;
  }

  // searchSpace: Word512[SEARCHSPACE_WORDS]
  cl::Buffer buffer_ss(context,
                       CL_MEM_USE_HOST_PTR | CL_MEM_READ_ONLY,
                       sizeof(Word512) * SEARCHSPACE_WORDS,
                       ss_packed.data(),
                       &err);
  if (err != CL_SUCCESS) {
    std::cerr << "Failed to allocate buffer_ss, err=" << err << "\n";
    return 1;
  }

  // distance: Word512[DISTANCE_WORDS]
  cl::Buffer buffer_dist(context,
                         CL_MEM_USE_HOST_PTR | CL_MEM_WRITE_ONLY,
                         sizeof(Word512) * DISTANCE_WORDS,
                         dist_packed.data(),
                         &err);
  if (err != CL_SUCCESS) {
    std::cerr << "Failed to allocate buffer_dist, err=" << err << "\n";
    return 1;
  }

  // -------------------- Set kernel args --------------------
  err = kernel.setArg(0, buffer_q);
  err |= kernel.setArg(1, buffer_ss);
  err |= kernel.setArg(2, buffer_dist);
  if (err != CL_SUCCESS) {
    std::cerr << "Failed to set kernel args, err=" << err << "\n";
    return 1;
  }

  // -------------------- Migrate input to device --------------------
  err = q.enqueueMigrateMemObjects({buffer_q, buffer_ss}, 0);
  if (err != CL_SUCCESS) {
    std::cerr << "Failed to migrate inputs, err=" << err << "\n";
    return 1;
  }
  q.finish();

  // -------------------- Run kernel --------------------
  cl::Event event;
  err = q.enqueueTask(kernel, nullptr, &event);
  if (err != CL_SUCCESS) {
    std::cerr << "Failed to enqueue kernel task, err=" << err << "\n";
    return 1;
  }
  q.finish();

  // -------------------- Migrate output back --------------------
  err = q.enqueueMigrateMemObjects({buffer_dist}, CL_MIGRATE_MEM_OBJECT_HOST);
  if (err != CL_SUCCESS) {
    std::cerr << "Failed to migrate outputs, err=" << err << "\n";
    return 1;
  }
  q.finish();

  // Optional timing (ns)
  uint64_t start_ns = 0, end_ns = 0;
  event.getProfilingInfo(CL_PROFILING_COMMAND_START, &start_ns);
  event.getProfilingInfo(CL_PROFILING_COMMAND_END, &end_ns);
  double kernel_ms = (end_ns - start_ns) / 1e6;
  std::cout << "Kernel time: " << kernel_ms << " ms\n";

  // -------------------- Unpack and compare --------------------
  std::vector<float> got(NUM_PT_IN_SEARCHSPACE);

  for (int w = 0; w < DISTANCE_WORDS; ++w) {
    for (int lane = 0; lane < WIDTH_FACTOR; ++lane) {
      int idx = w * WIDTH_FACTOR + lane;
      got[idx] = u32_to_f(dist_packed[w].lane[lane]);
    }
  }

  int errors = 0;
  const float atol = 1e-3f;
  const float rtol = 1e-3f;

  for (int i = 0; i < NUM_PT_IN_SEARCHSPACE; ++i) {
    float a = golden[i];
    float b = got[i];
    float diff = std::fabs(a - b);
    float tol = atol + rtol * std::fabs(a);
    if (diff > tol) {
      if (errors < 10) {
        std::printf("Mismatch i=%d golden=%f got=%f diff=%f tol=%f\n",
                    i, a, b, diff, tol);
      }
      errors++;
    }
  }

  if (errors == 0) {
    std::cout << "PASS\n";
    return 0;
  } else {
    std::cout << "FAIL: " << errors << " mismatches\n";
    return 1;
  }
}