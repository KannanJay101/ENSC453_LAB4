# ENSC 453 Lab 4 - Hardware Run (hw)
# Matrix: 4096x4096, Tile: 64x64
#
# Usage:
#   make all        – build kernel xclbin + host
#   make host       – build host executable only
#   make kernel     – build kernel xclbin only
#   make cpu_test   – build & run CPU-only test (no FPGA / OpenCL)
#   make run        – run on actual FPGA hardware
#   make clean      – remove build artifacts

PLATFORM ?= xilinx_u50_gen3x16_xdma_201920_3
TARGET   := hw

# Tool paths
VPP := v++
CXX := g++

# Source files
KERNEL_SRC := mm.cpp
KERNEL_HDR := mm.h
HOST_SRC   := host.cpp xcl2.hpp

# Build directories
TEMP_DIR  := _x.$(TARGET)
BUILD_DIR := build_dir.$(TARGET)

# Kernel settings
KERNEL_NAME := kernel_gemm
XO          := $(TEMP_DIR)/$(KERNEL_NAME).xo
XCLBIN      := $(BUILD_DIR)/$(KERNEL_NAME).xclbin

# v++ flags
VPP_FLAGS := -t $(TARGET) --platform $(PLATFORM) --save-temps
ifneq ($(TARGET), hw)
VPP_FLAGS += -g
endif

# Host compile / link flags
CXXFLAGS := -I$(XILINX_XRT)/include -I$(XILINX_VIVADO)/include \
            -Wall -O2 -std=c++17 -fmessage-length=0
LDFLAGS  := -L$(XILINX_XRT)/lib -lOpenCL -lpthread -lrt -lstdc++

HOST_EXE := mm

# ======================== Targets ========================
.PHONY: all host kernel run cpu_test clean cleanall

all: $(HOST_EXE) $(XCLBIN)

host: $(HOST_EXE)

kernel: $(XCLBIN)

# ---- kernel compilation ----
$(XO): $(KERNEL_SRC) $(KERNEL_HDR)
	mkdir -p $(TEMP_DIR)
	$(VPP) $(VPP_FLAGS) -c -k $(KERNEL_NAME) --temp_dir $(TEMP_DIR) -o $@ $<

$(XCLBIN): $(XO)
	mkdir -p $(BUILD_DIR)
	$(VPP) $(VPP_FLAGS) -l --temp_dir $(TEMP_DIR) -o $@ $<

# ---- host compilation ----
$(HOST_EXE): $(HOST_SRC) $(KERNEL_HDR)
	$(CXX) -o $@ $(HOST_SRC) $(CXXFLAGS) -I. $(LDFLAGS)

# ---- run on FPGA ----
run: all
	./$(HOST_EXE) $(XCLBIN)

# ---- standalone CPU test (no FPGA) ----
cpu_test: mm_test.cpp $(KERNEL_SRC) $(KERNEL_HDR)
	$(CXX) -o $@ mm_test.cpp $(KERNEL_SRC) -Wall -O2 -std=c++17
	./$@

# ---- cleanup ----
clean:
	rm -rf $(HOST_EXE) cpu_test _x.* build_dir.*
	rm -rf *.log *.csv *.jou *.str .Xil profile_* TempConfig
	rm -rf system_estimate.xtxt *.rpt *.xclbin *.xclbin.* *.xo

cleanall: clean
	rm -rf package.* _x* *xclbin.run_summary
