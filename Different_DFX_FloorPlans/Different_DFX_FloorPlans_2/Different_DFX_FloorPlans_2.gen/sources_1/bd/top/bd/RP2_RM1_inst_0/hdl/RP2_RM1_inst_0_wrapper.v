//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
//Date        : Tue Nov 10 22:16:10 2026
//Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target RP2_RM1_inst_0_wrapper.bd
//Design      : RP2_RM1_inst_0_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module RP2_RM1_inst_0_wrapper
   (M00_INI_internoc,
    aclk0,
    core_ext_start,
    core_ext_stop,
    s_axi_aresetn);
  output [0:0]M00_INI_internoc;
  input aclk0;
  input core_ext_start;
  input core_ext_stop;
  input s_axi_aresetn;

  wire [0:0]M00_INI_internoc;
  wire aclk0;
  wire core_ext_start;
  wire core_ext_stop;
  wire s_axi_aresetn;

  RP2_RM1_inst_0 RP2_RM1_inst_0_i
       (.M00_INI_internoc(M00_INI_internoc),
        .aclk0(aclk0),
        .core_ext_start(core_ext_start),
        .core_ext_stop(core_ext_stop),
        .s_axi_aresetn(s_axi_aresetn));
endmodule
