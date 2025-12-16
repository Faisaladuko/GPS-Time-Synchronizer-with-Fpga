-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
-- Date        : Sat Dec 13 23:54:58 2025
-- Host        : DESKTOP-44QBMCF running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/Faisal/synchron/synchron.gen/sources_1/bd/board/ip/board_hardware_pll_0_2/board_hardware_pll_0_2_stub.vhdl
-- Design      : board_hardware_pll_0_2
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity board_hardware_pll_0_2 is
  Port ( 
    sys_clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    pps_valid : in STD_LOGIC;
    current_time : out STD_LOGIC_VECTOR ( 63 downto 0 );
    internal_pps : out STD_LOGIC;
    nco_msb : out STD_LOGIC;
    phase_error : out STD_LOGIC_VECTOR ( 31 downto 0 );
    nco_frequency : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of board_hardware_pll_0_2 : entity is "board_hardware_pll_0_2,hardware_pll,{}";
  attribute core_generation_info : string;
  attribute core_generation_info of board_hardware_pll_0_2 : entity is "board_hardware_pll_0_2,hardware_pll,{x_ipProduct=Vivado 2025.1.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=hardware_pll,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of board_hardware_pll_0_2 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of board_hardware_pll_0_2 : entity is "module_ref";
end board_hardware_pll_0_2;

architecture stub of board_hardware_pll_0_2 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "sys_clk,reset,pps_valid,current_time[63:0],internal_pps,nco_msb,phase_error[31:0],nco_frequency[31:0]";
  attribute x_interface_info : string;
  attribute x_interface_info of sys_clk : signal is "xilinx.com:signal:clock:1.0 sys_clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of sys_clk : signal is "slave sys_clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of sys_clk : signal is "XIL_INTERFACENAME sys_clk, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute x_interface_info of reset : signal is "xilinx.com:signal:reset:1.0 reset RST";
  attribute x_interface_mode of reset : signal is "slave reset";
  attribute x_interface_parameter of reset : signal is "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
  attribute x_core_info : string;
  attribute x_core_info of stub : architecture is "hardware_pll,Vivado 2025.1.1";
begin
end;
