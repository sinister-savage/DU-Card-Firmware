// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Thu Apr 23 16:29:27 2026
// Host        : DESKTOP-GBAQVTL running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               D:/Prajwal_Vinay/DU_toRFSOC_over_ethernet/DU_vivado_side/du_mock_pdcch_to_ddr/du_mock_pdcch_to_ddr.srcs/sources_1/bd/design_1/ip/design_1_mock_pdcch_1_0/design_1_mock_pdcch_1_0_stub.v
// Design      : design_1_mock_pdcch_1_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu21dr-ffvd1156-2-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "mock_pdcch,Vivado 2019.2" *)
module design_1_mock_pdcch_1_0(clk, resetn, tdata, tvalid, tready, tlast)
/* synthesis syn_black_box black_box_pad_pin="clk,resetn,tdata[255:0],tvalid,tready,tlast" */;
  input clk;
  input resetn;
  output [255:0]tdata;
  output tvalid;
  input tready;
  output tlast;
endmodule
