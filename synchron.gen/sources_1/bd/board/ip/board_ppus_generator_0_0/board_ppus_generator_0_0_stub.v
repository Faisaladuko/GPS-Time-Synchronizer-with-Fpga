// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
// Date        : Sat Dec 13 23:54:53 2025
// Host        : DESKTOP-44QBMCF running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/Faisal/synchron/synchron.gen/sources_1/bd/board/ip/board_ppus_generator_0_0/board_ppus_generator_0_0_stub.v
// Design      : board_ppus_generator_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "board_ppus_generator_0_0,ppus_generator,{}" *) (* core_generation_info = "board_ppus_generator_0_0,ppus_generator,{x_ipProduct=Vivado 2025.1.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=ppus_generator,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "module_ref" *) (* x_core_info = "ppus_generator,Vivado 2025.1.1" *) 
module board_ppus_generator_0_0(clk_1mhz, reset, ppus_out)
/* synthesis syn_black_box black_box_pad_pin="clk_1mhz,reset,ppus_out" */;
  input clk_1mhz;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 reset RST" *) (* x_interface_mode = "slave reset" *) (* x_interface_parameter = "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input reset;
  output ppus_out;
endmodule
