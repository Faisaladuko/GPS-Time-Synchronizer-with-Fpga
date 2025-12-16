-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
-- Date        : Sat Dec 13 23:54:53 2025
-- Host        : DESKTOP-44QBMCF running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/Faisal/synchron/synchron.gen/sources_1/bd/board/ip/board_ppus_generator_0_0/board_ppus_generator_0_0_sim_netlist.vhdl
-- Design      : board_ppus_generator_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity board_ppus_generator_0_0 is
  port (
    clk_1mhz : in STD_LOGIC;
    reset : in STD_LOGIC;
    ppus_out : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of board_ppus_generator_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of board_ppus_generator_0_0 : entity is "board_ppus_generator_0_0,ppus_generator,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of board_ppus_generator_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of board_ppus_generator_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of board_ppus_generator_0_0 : entity is "ppus_generator,Vivado 2025.1.1";
end board_ppus_generator_0_0;

architecture STRUCTURE of board_ppus_generator_0_0 is
  signal \^clk_1mhz\ : STD_LOGIC;
  attribute x_interface_info : string;
  attribute x_interface_info of reset : signal is "xilinx.com:signal:reset:1.0 reset RST";
  attribute x_interface_mode : string;
  attribute x_interface_mode of reset : signal is "slave reset";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of reset : signal is "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
begin
  \^clk_1mhz\ <= clk_1mhz;
  ppus_out <= \^clk_1mhz\;
end STRUCTURE;
