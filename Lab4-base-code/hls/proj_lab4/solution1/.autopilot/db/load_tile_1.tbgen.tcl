set moduleName load_tile_1
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set C_modelName {load_tile.1}
set C_modelType { void 0 }
set C_modelArgList {
	{ gmem0 int 32 regular {axi_master 0}  }
	{ src int 64 regular  }
	{ dst float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ dst1 float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ dst2 float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ dst3 float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ dst4 float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ dst5 float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ dst6 float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ dst7 float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ dst8 float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ dst9 float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ dst10 float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ dst11 float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ dst12 float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ dst13 float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ dst14 float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ dst15 float 32 regular {array 16 { 0 3 } 0 1 }  }
	{ row_off int 32 regular  }
	{ col_off int 32 regular  }
	{ nrows int 32 regular  }
	{ ncols int 32 regular  }
}
set C_modelArgMapList {[ 
	{ "Name" : "gmem0", "interface" : "axi_master", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "src", "interface" : "wire", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "dst", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dst1", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dst2", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dst3", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dst4", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dst5", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dst6", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dst7", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dst8", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dst9", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dst10", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dst11", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dst12", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dst13", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dst14", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dst15", "interface" : "memory", "bitwidth" : 32, "direction" : "WRITEONLY"} , 
 	{ "Name" : "row_off", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "col_off", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "nrows", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} , 
 	{ "Name" : "ncols", "interface" : "wire", "bitwidth" : 32, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 120
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ m_axi_gmem0_AWVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_AWREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_AWADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem0_AWID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_AWLEN sc_out sc_lv 32 signal 0 } 
	{ m_axi_gmem0_AWSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_AWBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_AWLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_AWCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_AWPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_AWQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_AWREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_AWUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_WVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_WREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_WDATA sc_out sc_lv 32 signal 0 } 
	{ m_axi_gmem0_WSTRB sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_WLAST sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_WID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_WUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_ARVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_ARREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_ARADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem0_ARID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_ARLEN sc_out sc_lv 32 signal 0 } 
	{ m_axi_gmem0_ARSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_ARBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_ARLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_ARCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_ARPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_ARQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_ARREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_ARUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_RVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_RREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_RDATA sc_in sc_lv 32 signal 0 } 
	{ m_axi_gmem0_RLAST sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_RID sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem0_RUSER sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem0_RRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_gmem0_BVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_BREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_BRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_gmem0_BID sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem0_BUSER sc_in sc_lv 1 signal 0 } 
	{ src sc_in sc_lv 64 signal 1 } 
	{ dst_address0 sc_out sc_lv 4 signal 2 } 
	{ dst_ce0 sc_out sc_logic 1 signal 2 } 
	{ dst_we0 sc_out sc_logic 1 signal 2 } 
	{ dst_d0 sc_out sc_lv 32 signal 2 } 
	{ dst1_address0 sc_out sc_lv 4 signal 3 } 
	{ dst1_ce0 sc_out sc_logic 1 signal 3 } 
	{ dst1_we0 sc_out sc_logic 1 signal 3 } 
	{ dst1_d0 sc_out sc_lv 32 signal 3 } 
	{ dst2_address0 sc_out sc_lv 4 signal 4 } 
	{ dst2_ce0 sc_out sc_logic 1 signal 4 } 
	{ dst2_we0 sc_out sc_logic 1 signal 4 } 
	{ dst2_d0 sc_out sc_lv 32 signal 4 } 
	{ dst3_address0 sc_out sc_lv 4 signal 5 } 
	{ dst3_ce0 sc_out sc_logic 1 signal 5 } 
	{ dst3_we0 sc_out sc_logic 1 signal 5 } 
	{ dst3_d0 sc_out sc_lv 32 signal 5 } 
	{ dst4_address0 sc_out sc_lv 4 signal 6 } 
	{ dst4_ce0 sc_out sc_logic 1 signal 6 } 
	{ dst4_we0 sc_out sc_logic 1 signal 6 } 
	{ dst4_d0 sc_out sc_lv 32 signal 6 } 
	{ dst5_address0 sc_out sc_lv 4 signal 7 } 
	{ dst5_ce0 sc_out sc_logic 1 signal 7 } 
	{ dst5_we0 sc_out sc_logic 1 signal 7 } 
	{ dst5_d0 sc_out sc_lv 32 signal 7 } 
	{ dst6_address0 sc_out sc_lv 4 signal 8 } 
	{ dst6_ce0 sc_out sc_logic 1 signal 8 } 
	{ dst6_we0 sc_out sc_logic 1 signal 8 } 
	{ dst6_d0 sc_out sc_lv 32 signal 8 } 
	{ dst7_address0 sc_out sc_lv 4 signal 9 } 
	{ dst7_ce0 sc_out sc_logic 1 signal 9 } 
	{ dst7_we0 sc_out sc_logic 1 signal 9 } 
	{ dst7_d0 sc_out sc_lv 32 signal 9 } 
	{ dst8_address0 sc_out sc_lv 4 signal 10 } 
	{ dst8_ce0 sc_out sc_logic 1 signal 10 } 
	{ dst8_we0 sc_out sc_logic 1 signal 10 } 
	{ dst8_d0 sc_out sc_lv 32 signal 10 } 
	{ dst9_address0 sc_out sc_lv 4 signal 11 } 
	{ dst9_ce0 sc_out sc_logic 1 signal 11 } 
	{ dst9_we0 sc_out sc_logic 1 signal 11 } 
	{ dst9_d0 sc_out sc_lv 32 signal 11 } 
	{ dst10_address0 sc_out sc_lv 4 signal 12 } 
	{ dst10_ce0 sc_out sc_logic 1 signal 12 } 
	{ dst10_we0 sc_out sc_logic 1 signal 12 } 
	{ dst10_d0 sc_out sc_lv 32 signal 12 } 
	{ dst11_address0 sc_out sc_lv 4 signal 13 } 
	{ dst11_ce0 sc_out sc_logic 1 signal 13 } 
	{ dst11_we0 sc_out sc_logic 1 signal 13 } 
	{ dst11_d0 sc_out sc_lv 32 signal 13 } 
	{ dst12_address0 sc_out sc_lv 4 signal 14 } 
	{ dst12_ce0 sc_out sc_logic 1 signal 14 } 
	{ dst12_we0 sc_out sc_logic 1 signal 14 } 
	{ dst12_d0 sc_out sc_lv 32 signal 14 } 
	{ dst13_address0 sc_out sc_lv 4 signal 15 } 
	{ dst13_ce0 sc_out sc_logic 1 signal 15 } 
	{ dst13_we0 sc_out sc_logic 1 signal 15 } 
	{ dst13_d0 sc_out sc_lv 32 signal 15 } 
	{ dst14_address0 sc_out sc_lv 4 signal 16 } 
	{ dst14_ce0 sc_out sc_logic 1 signal 16 } 
	{ dst14_we0 sc_out sc_logic 1 signal 16 } 
	{ dst14_d0 sc_out sc_lv 32 signal 16 } 
	{ dst15_address0 sc_out sc_lv 4 signal 17 } 
	{ dst15_ce0 sc_out sc_logic 1 signal 17 } 
	{ dst15_we0 sc_out sc_logic 1 signal 17 } 
	{ dst15_d0 sc_out sc_lv 32 signal 17 } 
	{ row_off sc_in sc_lv 32 signal 18 } 
	{ col_off sc_in sc_lv 32 signal 19 } 
	{ nrows sc_in sc_lv 32 signal 20 } 
	{ ncols sc_in sc_lv 32 signal 21 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "m_axi_gmem0_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "AWVALID" }} , 
 	{ "name": "m_axi_gmem0_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "AWREADY" }} , 
 	{ "name": "m_axi_gmem0_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem0", "role": "AWADDR" }} , 
 	{ "name": "m_axi_gmem0_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "AWID" }} , 
 	{ "name": "m_axi_gmem0_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem0", "role": "AWLEN" }} , 
 	{ "name": "m_axi_gmem0_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "AWSIZE" }} , 
 	{ "name": "m_axi_gmem0_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "AWBURST" }} , 
 	{ "name": "m_axi_gmem0_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "AWLOCK" }} , 
 	{ "name": "m_axi_gmem0_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "AWCACHE" }} , 
 	{ "name": "m_axi_gmem0_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "AWPROT" }} , 
 	{ "name": "m_axi_gmem0_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "AWQOS" }} , 
 	{ "name": "m_axi_gmem0_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "AWREGION" }} , 
 	{ "name": "m_axi_gmem0_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "AWUSER" }} , 
 	{ "name": "m_axi_gmem0_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "WVALID" }} , 
 	{ "name": "m_axi_gmem0_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "WREADY" }} , 
 	{ "name": "m_axi_gmem0_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem0", "role": "WDATA" }} , 
 	{ "name": "m_axi_gmem0_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "WSTRB" }} , 
 	{ "name": "m_axi_gmem0_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "WLAST" }} , 
 	{ "name": "m_axi_gmem0_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "WID" }} , 
 	{ "name": "m_axi_gmem0_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "WUSER" }} , 
 	{ "name": "m_axi_gmem0_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "ARVALID" }} , 
 	{ "name": "m_axi_gmem0_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "ARREADY" }} , 
 	{ "name": "m_axi_gmem0_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem0", "role": "ARADDR" }} , 
 	{ "name": "m_axi_gmem0_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "ARID" }} , 
 	{ "name": "m_axi_gmem0_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem0", "role": "ARLEN" }} , 
 	{ "name": "m_axi_gmem0_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "ARSIZE" }} , 
 	{ "name": "m_axi_gmem0_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "ARBURST" }} , 
 	{ "name": "m_axi_gmem0_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "ARLOCK" }} , 
 	{ "name": "m_axi_gmem0_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "ARCACHE" }} , 
 	{ "name": "m_axi_gmem0_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "ARPROT" }} , 
 	{ "name": "m_axi_gmem0_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "ARQOS" }} , 
 	{ "name": "m_axi_gmem0_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "ARREGION" }} , 
 	{ "name": "m_axi_gmem0_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "ARUSER" }} , 
 	{ "name": "m_axi_gmem0_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "RVALID" }} , 
 	{ "name": "m_axi_gmem0_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "RREADY" }} , 
 	{ "name": "m_axi_gmem0_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem0", "role": "RDATA" }} , 
 	{ "name": "m_axi_gmem0_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "RLAST" }} , 
 	{ "name": "m_axi_gmem0_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "RID" }} , 
 	{ "name": "m_axi_gmem0_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "RUSER" }} , 
 	{ "name": "m_axi_gmem0_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "RRESP" }} , 
 	{ "name": "m_axi_gmem0_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "BVALID" }} , 
 	{ "name": "m_axi_gmem0_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "BREADY" }} , 
 	{ "name": "m_axi_gmem0_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "BRESP" }} , 
 	{ "name": "m_axi_gmem0_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "BID" }} , 
 	{ "name": "m_axi_gmem0_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "BUSER" }} , 
 	{ "name": "src", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "src", "role": "default" }} , 
 	{ "name": "dst_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst", "role": "address0" }} , 
 	{ "name": "dst_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst", "role": "ce0" }} , 
 	{ "name": "dst_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst", "role": "we0" }} , 
 	{ "name": "dst_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst", "role": "d0" }} , 
 	{ "name": "dst1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst1", "role": "address0" }} , 
 	{ "name": "dst1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst1", "role": "ce0" }} , 
 	{ "name": "dst1_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst1", "role": "we0" }} , 
 	{ "name": "dst1_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst1", "role": "d0" }} , 
 	{ "name": "dst2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst2", "role": "address0" }} , 
 	{ "name": "dst2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst2", "role": "ce0" }} , 
 	{ "name": "dst2_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst2", "role": "we0" }} , 
 	{ "name": "dst2_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst2", "role": "d0" }} , 
 	{ "name": "dst3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst3", "role": "address0" }} , 
 	{ "name": "dst3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst3", "role": "ce0" }} , 
 	{ "name": "dst3_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst3", "role": "we0" }} , 
 	{ "name": "dst3_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst3", "role": "d0" }} , 
 	{ "name": "dst4_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst4", "role": "address0" }} , 
 	{ "name": "dst4_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst4", "role": "ce0" }} , 
 	{ "name": "dst4_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst4", "role": "we0" }} , 
 	{ "name": "dst4_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst4", "role": "d0" }} , 
 	{ "name": "dst5_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst5", "role": "address0" }} , 
 	{ "name": "dst5_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst5", "role": "ce0" }} , 
 	{ "name": "dst5_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst5", "role": "we0" }} , 
 	{ "name": "dst5_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst5", "role": "d0" }} , 
 	{ "name": "dst6_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst6", "role": "address0" }} , 
 	{ "name": "dst6_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst6", "role": "ce0" }} , 
 	{ "name": "dst6_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst6", "role": "we0" }} , 
 	{ "name": "dst6_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst6", "role": "d0" }} , 
 	{ "name": "dst7_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst7", "role": "address0" }} , 
 	{ "name": "dst7_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst7", "role": "ce0" }} , 
 	{ "name": "dst7_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst7", "role": "we0" }} , 
 	{ "name": "dst7_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst7", "role": "d0" }} , 
 	{ "name": "dst8_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst8", "role": "address0" }} , 
 	{ "name": "dst8_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst8", "role": "ce0" }} , 
 	{ "name": "dst8_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst8", "role": "we0" }} , 
 	{ "name": "dst8_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst8", "role": "d0" }} , 
 	{ "name": "dst9_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst9", "role": "address0" }} , 
 	{ "name": "dst9_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst9", "role": "ce0" }} , 
 	{ "name": "dst9_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst9", "role": "we0" }} , 
 	{ "name": "dst9_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst9", "role": "d0" }} , 
 	{ "name": "dst10_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst10", "role": "address0" }} , 
 	{ "name": "dst10_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst10", "role": "ce0" }} , 
 	{ "name": "dst10_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst10", "role": "we0" }} , 
 	{ "name": "dst10_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst10", "role": "d0" }} , 
 	{ "name": "dst11_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst11", "role": "address0" }} , 
 	{ "name": "dst11_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst11", "role": "ce0" }} , 
 	{ "name": "dst11_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst11", "role": "we0" }} , 
 	{ "name": "dst11_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst11", "role": "d0" }} , 
 	{ "name": "dst12_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst12", "role": "address0" }} , 
 	{ "name": "dst12_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst12", "role": "ce0" }} , 
 	{ "name": "dst12_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst12", "role": "we0" }} , 
 	{ "name": "dst12_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst12", "role": "d0" }} , 
 	{ "name": "dst13_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst13", "role": "address0" }} , 
 	{ "name": "dst13_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst13", "role": "ce0" }} , 
 	{ "name": "dst13_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst13", "role": "we0" }} , 
 	{ "name": "dst13_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst13", "role": "d0" }} , 
 	{ "name": "dst14_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst14", "role": "address0" }} , 
 	{ "name": "dst14_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst14", "role": "ce0" }} , 
 	{ "name": "dst14_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst14", "role": "we0" }} , 
 	{ "name": "dst14_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst14", "role": "d0" }} , 
 	{ "name": "dst15_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "dst15", "role": "address0" }} , 
 	{ "name": "dst15_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst15", "role": "ce0" }} , 
 	{ "name": "dst15_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "dst15", "role": "we0" }} , 
 	{ "name": "dst15_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "dst15", "role": "d0" }} , 
 	{ "name": "row_off", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "row_off", "role": "default" }} , 
 	{ "name": "col_off", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "col_off", "role": "default" }} , 
 	{ "name": "nrows", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "nrows", "role": "default" }} , 
 	{ "name": "ncols", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ncols", "role": "default" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
		"CDFG" : "load_tile_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "269", "EstimateLatencyMax" : "269",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"Port" : [
			{"Name" : "gmem0", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "gmem0_blk_n_AR", "Type" : "RtlSignal"},
					{"Name" : "gmem0_blk_n_R", "Type" : "RtlSignal"}]},
			{"Name" : "src", "Type" : "None", "Direction" : "I"},
			{"Name" : "dst", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "dst1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "dst2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "dst3", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "dst4", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "dst5", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "dst6", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "dst7", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "dst8", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "dst9", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "dst10", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "dst11", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "dst12", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "dst13", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "dst14", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "dst15", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "row_off", "Type" : "None", "Direction" : "I"},
			{"Name" : "col_off", "Type" : "None", "Direction" : "I"},
			{"Name" : "nrows", "Type" : "None", "Direction" : "I"},
			{"Name" : "ncols", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_33s_32s_62_2_1_U25", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	load_tile_1 {
		gmem0 {Type I LastRead 12 FirstWrite -1}
		src {Type I LastRead 0 FirstWrite -1}
		dst {Type O LastRead -1 FirstWrite 13}
		dst1 {Type O LastRead -1 FirstWrite 13}
		dst2 {Type O LastRead -1 FirstWrite 13}
		dst3 {Type O LastRead -1 FirstWrite 13}
		dst4 {Type O LastRead -1 FirstWrite 13}
		dst5 {Type O LastRead -1 FirstWrite 13}
		dst6 {Type O LastRead -1 FirstWrite 13}
		dst7 {Type O LastRead -1 FirstWrite 13}
		dst8 {Type O LastRead -1 FirstWrite 13}
		dst9 {Type O LastRead -1 FirstWrite 13}
		dst10 {Type O LastRead -1 FirstWrite 13}
		dst11 {Type O LastRead -1 FirstWrite 13}
		dst12 {Type O LastRead -1 FirstWrite 13}
		dst13 {Type O LastRead -1 FirstWrite 13}
		dst14 {Type O LastRead -1 FirstWrite 13}
		dst15 {Type O LastRead -1 FirstWrite 13}
		row_off {Type I LastRead 0 FirstWrite -1}
		col_off {Type I LastRead 0 FirstWrite -1}
		nrows {Type I LastRead 0 FirstWrite -1}
		ncols {Type I LastRead 0 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "269", "Max" : "269"}
	, {"Name" : "Interval", "Min" : "269", "Max" : "269"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	gmem0 { m_axi {  { m_axi_gmem0_AWVALID VALID 1 1 }  { m_axi_gmem0_AWREADY READY 0 1 }  { m_axi_gmem0_AWADDR ADDR 1 64 }  { m_axi_gmem0_AWID ID 1 1 }  { m_axi_gmem0_AWLEN LEN 1 32 }  { m_axi_gmem0_AWSIZE SIZE 1 3 }  { m_axi_gmem0_AWBURST BURST 1 2 }  { m_axi_gmem0_AWLOCK LOCK 1 2 }  { m_axi_gmem0_AWCACHE CACHE 1 4 }  { m_axi_gmem0_AWPROT PROT 1 3 }  { m_axi_gmem0_AWQOS QOS 1 4 }  { m_axi_gmem0_AWREGION REGION 1 4 }  { m_axi_gmem0_AWUSER USER 1 1 }  { m_axi_gmem0_WVALID VALID 1 1 }  { m_axi_gmem0_WREADY READY 0 1 }  { m_axi_gmem0_WDATA DATA 1 32 }  { m_axi_gmem0_WSTRB STRB 1 4 }  { m_axi_gmem0_WLAST LAST 1 1 }  { m_axi_gmem0_WID ID 1 1 }  { m_axi_gmem0_WUSER USER 1 1 }  { m_axi_gmem0_ARVALID VALID 1 1 }  { m_axi_gmem0_ARREADY READY 0 1 }  { m_axi_gmem0_ARADDR ADDR 1 64 }  { m_axi_gmem0_ARID ID 1 1 }  { m_axi_gmem0_ARLEN LEN 1 32 }  { m_axi_gmem0_ARSIZE SIZE 1 3 }  { m_axi_gmem0_ARBURST BURST 1 2 }  { m_axi_gmem0_ARLOCK LOCK 1 2 }  { m_axi_gmem0_ARCACHE CACHE 1 4 }  { m_axi_gmem0_ARPROT PROT 1 3 }  { m_axi_gmem0_ARQOS QOS 1 4 }  { m_axi_gmem0_ARREGION REGION 1 4 }  { m_axi_gmem0_ARUSER USER 1 1 }  { m_axi_gmem0_RVALID VALID 0 1 }  { m_axi_gmem0_RREADY READY 1 1 }  { m_axi_gmem0_RDATA DATA 0 32 }  { m_axi_gmem0_RLAST LAST 0 1 }  { m_axi_gmem0_RID ID 0 1 }  { m_axi_gmem0_RUSER USER 0 1 }  { m_axi_gmem0_RRESP RESP 0 2 }  { m_axi_gmem0_BVALID VALID 0 1 }  { m_axi_gmem0_BREADY READY 1 1 }  { m_axi_gmem0_BRESP RESP 0 2 }  { m_axi_gmem0_BID ID 0 1 }  { m_axi_gmem0_BUSER USER 0 1 } } }
	src { ap_none {  { src in_data 0 64 } } }
	dst { ap_memory {  { dst_address0 mem_address 1 4 }  { dst_ce0 mem_ce 1 1 }  { dst_we0 mem_we 1 1 }  { dst_d0 mem_din 1 32 } } }
	dst1 { ap_memory {  { dst1_address0 mem_address 1 4 }  { dst1_ce0 mem_ce 1 1 }  { dst1_we0 mem_we 1 1 }  { dst1_d0 mem_din 1 32 } } }
	dst2 { ap_memory {  { dst2_address0 mem_address 1 4 }  { dst2_ce0 mem_ce 1 1 }  { dst2_we0 mem_we 1 1 }  { dst2_d0 mem_din 1 32 } } }
	dst3 { ap_memory {  { dst3_address0 mem_address 1 4 }  { dst3_ce0 mem_ce 1 1 }  { dst3_we0 mem_we 1 1 }  { dst3_d0 mem_din 1 32 } } }
	dst4 { ap_memory {  { dst4_address0 mem_address 1 4 }  { dst4_ce0 mem_ce 1 1 }  { dst4_we0 mem_we 1 1 }  { dst4_d0 mem_din 1 32 } } }
	dst5 { ap_memory {  { dst5_address0 mem_address 1 4 }  { dst5_ce0 mem_ce 1 1 }  { dst5_we0 mem_we 1 1 }  { dst5_d0 mem_din 1 32 } } }
	dst6 { ap_memory {  { dst6_address0 mem_address 1 4 }  { dst6_ce0 mem_ce 1 1 }  { dst6_we0 mem_we 1 1 }  { dst6_d0 mem_din 1 32 } } }
	dst7 { ap_memory {  { dst7_address0 mem_address 1 4 }  { dst7_ce0 mem_ce 1 1 }  { dst7_we0 mem_we 1 1 }  { dst7_d0 mem_din 1 32 } } }
	dst8 { ap_memory {  { dst8_address0 mem_address 1 4 }  { dst8_ce0 mem_ce 1 1 }  { dst8_we0 mem_we 1 1 }  { dst8_d0 mem_din 1 32 } } }
	dst9 { ap_memory {  { dst9_address0 mem_address 1 4 }  { dst9_ce0 mem_ce 1 1 }  { dst9_we0 mem_we 1 1 }  { dst9_d0 mem_din 1 32 } } }
	dst10 { ap_memory {  { dst10_address0 mem_address 1 4 }  { dst10_ce0 mem_ce 1 1 }  { dst10_we0 mem_we 1 1 }  { dst10_d0 mem_din 1 32 } } }
	dst11 { ap_memory {  { dst11_address0 mem_address 1 4 }  { dst11_ce0 mem_ce 1 1 }  { dst11_we0 mem_we 1 1 }  { dst11_d0 mem_din 1 32 } } }
	dst12 { ap_memory {  { dst12_address0 mem_address 1 4 }  { dst12_ce0 mem_ce 1 1 }  { dst12_we0 mem_we 1 1 }  { dst12_d0 mem_din 1 32 } } }
	dst13 { ap_memory {  { dst13_address0 mem_address 1 4 }  { dst13_ce0 mem_ce 1 1 }  { dst13_we0 mem_we 1 1 }  { dst13_d0 mem_din 1 32 } } }
	dst14 { ap_memory {  { dst14_address0 mem_address 1 4 }  { dst14_ce0 mem_ce 1 1 }  { dst14_we0 mem_we 1 1 }  { dst14_d0 mem_din 1 32 } } }
	dst15 { ap_memory {  { dst15_address0 mem_address 1 4 }  { dst15_ce0 mem_ce 1 1 }  { dst15_we0 mem_we 1 1 }  { dst15_d0 mem_din 1 32 } } }
	row_off { ap_none {  { row_off in_data 0 32 } } }
	col_off { ap_none {  { col_off in_data 0 32 } } }
	nrows { ap_none {  { nrows in_data 0 32 } } }
	ncols { ap_none {  { ncols in_data 0 32 } } }
}
