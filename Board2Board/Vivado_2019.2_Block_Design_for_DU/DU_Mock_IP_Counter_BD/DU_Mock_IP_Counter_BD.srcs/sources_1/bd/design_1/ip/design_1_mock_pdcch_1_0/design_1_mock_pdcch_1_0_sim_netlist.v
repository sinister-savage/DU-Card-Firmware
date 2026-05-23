// Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
// Date        : Thu Apr 23 16:29:27 2026
// Host        : DESKTOP-GBAQVTL running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               D:/Prajwal_Vinay/DU_toRFSOC_over_ethernet/DU_vivado_side/du_mock_pdcch_to_ddr/du_mock_pdcch_to_ddr.srcs/sources_1/bd/design_1/ip/design_1_mock_pdcch_1_0/design_1_mock_pdcch_1_0_sim_netlist.v
// Design      : design_1_mock_pdcch_1_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xczu21dr-ffvd1156-2-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_mock_pdcch_1_0,mock_pdcch,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "mock_pdcch,Vivado 2019.2" *) 
(* NotValidForBitStream *)
module design_1_mock_pdcch_1_0
   (clk,
    resetn,
    tdata,
    tvalid,
    tready,
    tlast);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF interface_axis, ASSOCIATED_RESET resetn, FREQ_HZ 99999001, PHASE 0.000, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 resetn RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input resetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 interface_axis TDATA" *) output [255:0]tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 interface_axis TVALID" *) output tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 interface_axis TREADY" *) input tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 interface_axis TLAST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME interface_axis, TDATA_NUM_BYTES 32, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.000, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0" *) output tlast;

  wire \<const0> ;
  wire clk;
  wire resetn;
  wire [246:240]\^tdata ;
  wire tlast;
  wire tready;
  wire tvalid;

  assign tdata[255] = \<const0> ;
  assign tdata[254:248] = \^tdata [246:240];
  assign tdata[247] = \<const0> ;
  assign tdata[246:240] = \^tdata [246:240];
  assign tdata[239] = \<const0> ;
  assign tdata[238:232] = \^tdata [246:240];
  assign tdata[231] = \<const0> ;
  assign tdata[230:224] = \^tdata [246:240];
  assign tdata[223] = \<const0> ;
  assign tdata[222:216] = \^tdata [246:240];
  assign tdata[215] = \<const0> ;
  assign tdata[214:208] = \^tdata [246:240];
  assign tdata[207] = \<const0> ;
  assign tdata[206:200] = \^tdata [246:240];
  assign tdata[199] = \<const0> ;
  assign tdata[198:192] = \^tdata [246:240];
  assign tdata[191] = \<const0> ;
  assign tdata[190:184] = \^tdata [246:240];
  assign tdata[183] = \<const0> ;
  assign tdata[182:176] = \^tdata [246:240];
  assign tdata[175] = \<const0> ;
  assign tdata[174:168] = \^tdata [246:240];
  assign tdata[167] = \<const0> ;
  assign tdata[166:160] = \^tdata [246:240];
  assign tdata[159] = \<const0> ;
  assign tdata[158:152] = \^tdata [246:240];
  assign tdata[151] = \<const0> ;
  assign tdata[150:144] = \^tdata [246:240];
  assign tdata[143] = \<const0> ;
  assign tdata[142:136] = \^tdata [246:240];
  assign tdata[135] = \<const0> ;
  assign tdata[134:128] = \^tdata [246:240];
  assign tdata[127] = \<const0> ;
  assign tdata[126:120] = \^tdata [246:240];
  assign tdata[119] = \<const0> ;
  assign tdata[118:112] = \^tdata [246:240];
  assign tdata[111] = \<const0> ;
  assign tdata[110:104] = \^tdata [246:240];
  assign tdata[103] = \<const0> ;
  assign tdata[102:96] = \^tdata [246:240];
  assign tdata[95] = \<const0> ;
  assign tdata[94:88] = \^tdata [246:240];
  assign tdata[87] = \<const0> ;
  assign tdata[86:80] = \^tdata [246:240];
  assign tdata[79] = \<const0> ;
  assign tdata[78:72] = \^tdata [246:240];
  assign tdata[71] = \<const0> ;
  assign tdata[70:64] = \^tdata [246:240];
  assign tdata[63] = \<const0> ;
  assign tdata[62:56] = \^tdata [246:240];
  assign tdata[55] = \<const0> ;
  assign tdata[54:48] = \^tdata [246:240];
  assign tdata[47] = \<const0> ;
  assign tdata[46:40] = \^tdata [246:240];
  assign tdata[39] = \<const0> ;
  assign tdata[38:32] = \^tdata [246:240];
  assign tdata[31] = \<const0> ;
  assign tdata[30:24] = \^tdata [246:240];
  assign tdata[23] = \<const0> ;
  assign tdata[22:16] = \^tdata [246:240];
  assign tdata[15] = \<const0> ;
  assign tdata[14:8] = \^tdata [246:240];
  assign tdata[7] = \<const0> ;
  assign tdata[6:0] = \^tdata [246:240];
  GND GND
       (.G(\<const0> ));
  design_1_mock_pdcch_1_0_mock_pdcch inst
       (.clk(clk),
        .resetn(resetn),
        .tdata(\^tdata ),
        .tlast(tlast),
        .tready(tready),
        .tvalid(tvalid));
endmodule

(* ORIG_REF_NAME = "mock_pdcch" *) 
module design_1_mock_pdcch_1_0_mock_pdcch
   (tvalid,
    tdata,
    tlast,
    resetn,
    clk,
    tready);
  output tvalid;
  output [6:0]tdata;
  output tlast;
  input resetn;
  input clk;
  input tready;

  wire clk;
  wire [6:0]count;
  wire \count[6]_i_1_n_0 ;
  wire \count[6]_i_3_n_0 ;
  wire [6:0]count_0;
  wire p_1_in;
  wire resetn;
  wire [6:0]tdata;
  wire \tdata[254]_i_1_n_0 ;
  wire tlast;
  wire tlast_i_2_n_0;
  wire tready;
  wire tvalid;

  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \count[0]_i_1 
       (.I0(count[0]),
        .O(count_0[0]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \count[1]_i_1 
       (.I0(count[0]),
        .I1(count[1]),
        .O(count_0[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \count[2]_i_1 
       (.I0(count[1]),
        .I1(count[0]),
        .I2(count[2]),
        .O(count_0[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \count[3]_i_1 
       (.I0(count[2]),
        .I1(count[0]),
        .I2(count[1]),
        .I3(count[3]),
        .O(count_0[3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \count[4]_i_1 
       (.I0(count[3]),
        .I1(count[1]),
        .I2(count[0]),
        .I3(count[2]),
        .I4(count[4]),
        .O(count_0[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \count[5]_i_1 
       (.I0(count[4]),
        .I1(count[2]),
        .I2(count[0]),
        .I3(count[1]),
        .I4(count[3]),
        .I5(count[5]),
        .O(count_0[5]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[6]_i_1 
       (.I0(tvalid),
        .I1(tready),
        .O(\count[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hD2)) 
    \count[6]_i_2 
       (.I0(count[5]),
        .I1(\count[6]_i_3_n_0 ),
        .I2(count[6]),
        .O(count_0[6]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \count[6]_i_3 
       (.I0(count[3]),
        .I1(count[1]),
        .I2(count[0]),
        .I3(count[2]),
        .I4(count[4]),
        .O(\count[6]_i_3_n_0 ));
  FDRE \count_reg[0] 
       (.C(clk),
        .CE(\count[6]_i_1_n_0 ),
        .D(count_0[0]),
        .Q(count[0]),
        .R(\tdata[254]_i_1_n_0 ));
  FDRE \count_reg[1] 
       (.C(clk),
        .CE(\count[6]_i_1_n_0 ),
        .D(count_0[1]),
        .Q(count[1]),
        .R(\tdata[254]_i_1_n_0 ));
  FDRE \count_reg[2] 
       (.C(clk),
        .CE(\count[6]_i_1_n_0 ),
        .D(count_0[2]),
        .Q(count[2]),
        .R(\tdata[254]_i_1_n_0 ));
  FDRE \count_reg[3] 
       (.C(clk),
        .CE(\count[6]_i_1_n_0 ),
        .D(count_0[3]),
        .Q(count[3]),
        .R(\tdata[254]_i_1_n_0 ));
  FDRE \count_reg[4] 
       (.C(clk),
        .CE(\count[6]_i_1_n_0 ),
        .D(count_0[4]),
        .Q(count[4]),
        .R(\tdata[254]_i_1_n_0 ));
  FDRE \count_reg[5] 
       (.C(clk),
        .CE(\count[6]_i_1_n_0 ),
        .D(count_0[5]),
        .Q(count[5]),
        .R(\tdata[254]_i_1_n_0 ));
  FDRE \count_reg[6] 
       (.C(clk),
        .CE(\count[6]_i_1_n_0 ),
        .D(count_0[6]),
        .Q(count[6]),
        .R(\tdata[254]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \tdata[254]_i_1 
       (.I0(resetn),
        .O(\tdata[254]_i_1_n_0 ));
  FDRE \tdata_reg[248] 
       (.C(clk),
        .CE(1'b1),
        .D(count[0]),
        .Q(tdata[0]),
        .R(\tdata[254]_i_1_n_0 ));
  FDRE \tdata_reg[249] 
       (.C(clk),
        .CE(1'b1),
        .D(count[1]),
        .Q(tdata[1]),
        .R(\tdata[254]_i_1_n_0 ));
  FDRE \tdata_reg[250] 
       (.C(clk),
        .CE(1'b1),
        .D(count[2]),
        .Q(tdata[2]),
        .R(\tdata[254]_i_1_n_0 ));
  FDRE \tdata_reg[251] 
       (.C(clk),
        .CE(1'b1),
        .D(count[3]),
        .Q(tdata[3]),
        .R(\tdata[254]_i_1_n_0 ));
  FDRE \tdata_reg[252] 
       (.C(clk),
        .CE(1'b1),
        .D(count[4]),
        .Q(tdata[4]),
        .R(\tdata[254]_i_1_n_0 ));
  FDRE \tdata_reg[253] 
       (.C(clk),
        .CE(1'b1),
        .D(count[5]),
        .Q(tdata[5]),
        .R(\tdata[254]_i_1_n_0 ));
  FDRE \tdata_reg[254] 
       (.C(clk),
        .CE(1'b1),
        .D(count[6]),
        .Q(tdata[6]),
        .R(\tdata[254]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    tlast_i_1
       (.I0(tlast_i_2_n_0),
        .I1(count[0]),
        .O(p_1_in));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    tlast_i_2
       (.I0(count[3]),
        .I1(count[4]),
        .I2(count[1]),
        .I3(count[2]),
        .I4(count[6]),
        .I5(count[5]),
        .O(tlast_i_2_n_0));
  FDRE tlast_reg
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in),
        .Q(tlast),
        .R(\tdata[254]_i_1_n_0 ));
  FDRE tvalid_reg
       (.C(clk),
        .CE(1'b1),
        .D(resetn),
        .Q(tvalid),
        .R(1'b0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

endmodule
`endif
