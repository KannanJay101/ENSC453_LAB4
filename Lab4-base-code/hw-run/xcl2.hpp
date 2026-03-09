#pragma once

// Bump target to 200 (OpenCL 2.0) to satisfy modern headers, 
// but keep minimum at 120 for compatibility.
#define CL_HPP_TARGET_OPENCL_VERSION 200
#define CL_HPP_MIN_TARGET_OPENCL_VERSION 120
#define CL_HPP_ENABLE_EXCEPTIONS

#include <CL/cl2.hpp>
#include <iostream>
#include <fstream>
#include <vector>

namespace xcl {
    std::vector<cl::Device> get_xil_devices();
    std::vector<char> read_binary_file(const std::string &file_name);
}

// Aligned allocator for Xilinx DMA (4K alignment)
template <typename T>
struct aligned_allocator {
  using value_type = T;
  aligned_allocator() {}
  template <typename U> aligned_allocator(const aligned_allocator<U>&) {}
  T* allocate(std::size_t n) {
    void* ptr = nullptr;
    if (posix_memalign(&ptr, 4096, n * sizeof(T))) throw std::bad_alloc();
    return reinterpret_cast<T*>(ptr);
  }
  void deallocate(T* p, std::size_t) { free(p); }
};