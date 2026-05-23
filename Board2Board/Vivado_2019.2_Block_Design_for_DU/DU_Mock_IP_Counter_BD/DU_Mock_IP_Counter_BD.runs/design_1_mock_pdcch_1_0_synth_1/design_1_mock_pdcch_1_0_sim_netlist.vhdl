-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Thu Apr 23 16:29:27 2026
-- Host        : DESKTOP-GBAQVTL running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_mock_pdcch_1_0_sim_netlist.vhdl
-- Design      : design_1_mock_pdcch_1_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xczu21dr-ffvd1156-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_mock_pdcch is
  port (
    tvalid : out STD_LOGIC;
    tdata : out STD_LOGIC_VECTOR ( 6 downto 0 );
    tlast : out STD_LOGIC;
    resetn : in STD_LOGIC;
    clk : in STD_LOGIC;
    tready : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_mock_pdcch;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_mock_pdcch is
  signal count : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal \count[6]_i_1_n_0\ : STD_LOGIC;
  signal \count[6]_i_3_n_0\ : STD_LOGIC;
  signal count_0 : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal p_1_in : STD_LOGIC;
  signal \tdata[254]_i_1_n_0\ : STD_LOGIC;
  signal tlast_i_2_n_0 : STD_LOGIC;
  signal \^tvalid\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \count[0]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \count[1]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \count[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \count[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \count[4]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \count[6]_i_3\ : label is "soft_lutpair0";
begin
  tvalid <= \^tvalid\;
\count[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count(0),
      O => count_0(0)
    );
\count[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => count(0),
      I1 => count(1),
      O => count_0(1)
    );
\count[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => count(1),
      I1 => count(0),
      I2 => count(2),
      O => count_0(2)
    );
\count[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => count(2),
      I1 => count(0),
      I2 => count(1),
      I3 => count(3),
      O => count_0(3)
    );
\count[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => count(3),
      I1 => count(1),
      I2 => count(0),
      I3 => count(2),
      I4 => count(4),
      O => count_0(4)
    );
\count[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => count(4),
      I1 => count(2),
      I2 => count(0),
      I3 => count(1),
      I4 => count(3),
      I5 => count(5),
      O => count_0(5)
    );
\count[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^tvalid\,
      I1 => tready,
      O => \count[6]_i_1_n_0\
    );
\count[6]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D2"
    )
        port map (
      I0 => count(5),
      I1 => \count[6]_i_3_n_0\,
      I2 => count(6),
      O => count_0(6)
    );
\count[6]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => count(3),
      I1 => count(1),
      I2 => count(0),
      I3 => count(2),
      I4 => count(4),
      O => \count[6]_i_3_n_0\
    );
\count_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \count[6]_i_1_n_0\,
      D => count_0(0),
      Q => count(0),
      R => \tdata[254]_i_1_n_0\
    );
\count_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \count[6]_i_1_n_0\,
      D => count_0(1),
      Q => count(1),
      R => \tdata[254]_i_1_n_0\
    );
\count_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \count[6]_i_1_n_0\,
      D => count_0(2),
      Q => count(2),
      R => \tdata[254]_i_1_n_0\
    );
\count_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \count[6]_i_1_n_0\,
      D => count_0(3),
      Q => count(3),
      R => \tdata[254]_i_1_n_0\
    );
\count_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \count[6]_i_1_n_0\,
      D => count_0(4),
      Q => count(4),
      R => \tdata[254]_i_1_n_0\
    );
\count_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \count[6]_i_1_n_0\,
      D => count_0(5),
      Q => count(5),
      R => \tdata[254]_i_1_n_0\
    );
\count_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => \count[6]_i_1_n_0\,
      D => count_0(6),
      Q => count(6),
      R => \tdata[254]_i_1_n_0\
    );
\tdata[254]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => resetn,
      O => \tdata[254]_i_1_n_0\
    );
\tdata_reg[248]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => count(0),
      Q => tdata(0),
      R => \tdata[254]_i_1_n_0\
    );
\tdata_reg[249]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => count(1),
      Q => tdata(1),
      R => \tdata[254]_i_1_n_0\
    );
\tdata_reg[250]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => count(2),
      Q => tdata(2),
      R => \tdata[254]_i_1_n_0\
    );
\tdata_reg[251]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => count(3),
      Q => tdata(3),
      R => \tdata[254]_i_1_n_0\
    );
\tdata_reg[252]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => count(4),
      Q => tdata(4),
      R => \tdata[254]_i_1_n_0\
    );
\tdata_reg[253]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => count(5),
      Q => tdata(5),
      R => \tdata[254]_i_1_n_0\
    );
\tdata_reg[254]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => count(6),
      Q => tdata(6),
      R => \tdata[254]_i_1_n_0\
    );
tlast_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => tlast_i_2_n_0,
      I1 => count(0),
      O => p_1_in
    );
tlast_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => count(3),
      I1 => count(4),
      I2 => count(1),
      I3 => count(2),
      I4 => count(6),
      I5 => count(5),
      O => tlast_i_2_n_0
    );
tlast_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in,
      Q => tlast,
      R => \tdata[254]_i_1_n_0\
    );
tvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => resetn,
      Q => \^tvalid\,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    clk : in STD_LOGIC;
    resetn : in STD_LOGIC;
    tdata : out STD_LOGIC_VECTOR ( 255 downto 0 );
    tvalid : out STD_LOGIC;
    tready : in STD_LOGIC;
    tlast : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_mock_pdcch_1_0,mock_pdcch,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "mock_pdcch,Vivado 2019.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \<const0>\ : STD_LOGIC;
  signal \^tdata\ : STD_LOGIC_VECTOR ( 246 downto 240 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF interface_axis, ASSOCIATED_RESET resetn, FREQ_HZ 99999001, PHASE 0.000, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of resetn : signal is "xilinx.com:signal:reset:1.0 resetn RST";
  attribute X_INTERFACE_PARAMETER of resetn : signal is "XIL_INTERFACENAME resetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of tlast : signal is "xilinx.com:interface:axis:1.0 interface_axis TLAST";
  attribute X_INTERFACE_PARAMETER of tlast : signal is "XIL_INTERFACENAME interface_axis, TDATA_NUM_BYTES 32, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.000, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of tready : signal is "xilinx.com:interface:axis:1.0 interface_axis TREADY";
  attribute X_INTERFACE_INFO of tvalid : signal is "xilinx.com:interface:axis:1.0 interface_axis TVALID";
  attribute X_INTERFACE_INFO of tdata : signal is "xilinx.com:interface:axis:1.0 interface_axis TDATA";
begin
  tdata(255) <= \<const0>\;
  tdata(254 downto 248) <= \^tdata\(246 downto 240);
  tdata(247) <= \<const0>\;
  tdata(246 downto 240) <= \^tdata\(246 downto 240);
  tdata(239) <= \<const0>\;
  tdata(238 downto 232) <= \^tdata\(246 downto 240);
  tdata(231) <= \<const0>\;
  tdata(230 downto 224) <= \^tdata\(246 downto 240);
  tdata(223) <= \<const0>\;
  tdata(222 downto 216) <= \^tdata\(246 downto 240);
  tdata(215) <= \<const0>\;
  tdata(214 downto 208) <= \^tdata\(246 downto 240);
  tdata(207) <= \<const0>\;
  tdata(206 downto 200) <= \^tdata\(246 downto 240);
  tdata(199) <= \<const0>\;
  tdata(198 downto 192) <= \^tdata\(246 downto 240);
  tdata(191) <= \<const0>\;
  tdata(190 downto 184) <= \^tdata\(246 downto 240);
  tdata(183) <= \<const0>\;
  tdata(182 downto 176) <= \^tdata\(246 downto 240);
  tdata(175) <= \<const0>\;
  tdata(174 downto 168) <= \^tdata\(246 downto 240);
  tdata(167) <= \<const0>\;
  tdata(166 downto 160) <= \^tdata\(246 downto 240);
  tdata(159) <= \<const0>\;
  tdata(158 downto 152) <= \^tdata\(246 downto 240);
  tdata(151) <= \<const0>\;
  tdata(150 downto 144) <= \^tdata\(246 downto 240);
  tdata(143) <= \<const0>\;
  tdata(142 downto 136) <= \^tdata\(246 downto 240);
  tdata(135) <= \<const0>\;
  tdata(134 downto 128) <= \^tdata\(246 downto 240);
  tdata(127) <= \<const0>\;
  tdata(126 downto 120) <= \^tdata\(246 downto 240);
  tdata(119) <= \<const0>\;
  tdata(118 downto 112) <= \^tdata\(246 downto 240);
  tdata(111) <= \<const0>\;
  tdata(110 downto 104) <= \^tdata\(246 downto 240);
  tdata(103) <= \<const0>\;
  tdata(102 downto 96) <= \^tdata\(246 downto 240);
  tdata(95) <= \<const0>\;
  tdata(94 downto 88) <= \^tdata\(246 downto 240);
  tdata(87) <= \<const0>\;
  tdata(86 downto 80) <= \^tdata\(246 downto 240);
  tdata(79) <= \<const0>\;
  tdata(78 downto 72) <= \^tdata\(246 downto 240);
  tdata(71) <= \<const0>\;
  tdata(70 downto 64) <= \^tdata\(246 downto 240);
  tdata(63) <= \<const0>\;
  tdata(62 downto 56) <= \^tdata\(246 downto 240);
  tdata(55) <= \<const0>\;
  tdata(54 downto 48) <= \^tdata\(246 downto 240);
  tdata(47) <= \<const0>\;
  tdata(46 downto 40) <= \^tdata\(246 downto 240);
  tdata(39) <= \<const0>\;
  tdata(38 downto 32) <= \^tdata\(246 downto 240);
  tdata(31) <= \<const0>\;
  tdata(30 downto 24) <= \^tdata\(246 downto 240);
  tdata(23) <= \<const0>\;
  tdata(22 downto 16) <= \^tdata\(246 downto 240);
  tdata(15) <= \<const0>\;
  tdata(14 downto 8) <= \^tdata\(246 downto 240);
  tdata(7) <= \<const0>\;
  tdata(6 downto 0) <= \^tdata\(246 downto 240);
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_mock_pdcch
     port map (
      clk => clk,
      resetn => resetn,
      tdata(6 downto 0) => \^tdata\(246 downto 240),
      tlast => tlast,
      tready => tready,
      tvalid => tvalid
    );
end STRUCTURE;
