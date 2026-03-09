#!/bin/sh

# 
# v++(TM)
# runme.sh: a v++-generated Runs Script for UNIX
# Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
# 

if [ -z "$PATH" ]; then
  PATH=/mnt/share/tools/Xilinx/Vitis_HLS/2020.2/bin:/mnt/share/tools/Xilinx/Vitis/2020.2/bin:/mnt/share/tools/Xilinx/Vitis/2020.2/bin
else
  PATH=/mnt/share/tools/Xilinx/Vitis_HLS/2020.2/bin:/mnt/share/tools/Xilinx/Vitis/2020.2/bin:/mnt/share/tools/Xilinx/Vitis/2020.2/bin:$PATH
fi
export PATH

if [ -z "$LD_LIBRARY_PATH" ]; then
  LD_LIBRARY_PATH=
else
  LD_LIBRARY_PATH=:$LD_LIBRARY_PATH
fi
export LD_LIBRARY_PATH

HD_PWD='/local-scratch/localhome/kja56/Documents/Lab4-base-code/sw-emu/_x.sw_emu/kernel_gemm/kernel_gemm'
cd "$HD_PWD"

HD_LOG=runme.log
/bin/touch $HD_LOG

ISEStep="./ISEWrap.sh"
EAStep()
{
     $ISEStep $HD_LOG "$@" >> $HD_LOG 2>&1
     if [ $? -ne 0 ]
     then
         exit
     fi
}

EAStep vitis_hls -f kernel_gemm.tcl -messageDb vitis_hls.pb
