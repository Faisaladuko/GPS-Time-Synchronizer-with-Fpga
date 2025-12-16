-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
-- Date        : Sat Dec 13 23:54:53 2025
-- Host        : DESKTOP-44QBMCF running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/Faisal/synchron/synchron.gen/sources_1/bd/board/ip/board_ppus_generator_0_0/board_ppus_generator_0_0_stub.vhdl
-- Design      : board_ppus_generator_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity board_ppus_generator_0_0 is
  Port ( 
    clk_1mhz : in STD_LOGIC;
    reset : in STD_LOGIC;
    ppus_out : out STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of board_ppus_generator_0_0 : entity is "board_ppus_generator_0_0,ppus_generator,{}";
  attribute core_generation_info : string;
  attribute core_generation_info of board_ppus_generator_0_0 : entity is "board_ppus_generator_0_0,ppus_generator,{x_ipProduct=Vivado 2025.1.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=ppus_generator,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of board_ppus_generator_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of board_ppus_generator_0_0 : entity is "module_ref";
end board_ppus_generator_0_0;

architecture stub of board_ppus_generator_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "clk_1mhz,reset,ppus_out";
  attribute x_interface_info : string;
  attribute x_interface_info of reset : signal is "xilinx.com:signal:reset:1.0 reset RST";
  attribute x_interface_mode : string;
  attribute x_interface_mode of reset : signal is "slave reset";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of reset : signal is "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
  attribute x_core_info : string;
  attribute x_core_info of stub : architecture is "ppus_generator,Vivado 2025.1.1";
begin
end;
