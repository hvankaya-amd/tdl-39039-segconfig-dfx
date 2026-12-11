//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
//Date        : Mon Nov 30 05:34:17 2026
//Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target RP1_RM1_inst_0_wrapper.bd
//Design      : RP1_RM1_inst_0_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module RP1_RM1_inst_0_wrapper
   (S00_INI_internoc,
    aclk0,
    s_axi_aresetn);
  input [0:0]S00_INI_internoc;
  input aclk0;
  input s_axi_aresetn;

  wire [0:0]S00_INI_internoc;
  wire aclk0;
  wire s_axi_aresetn;

  RP1_RM1_inst_0 RP1_RM1_inst_0_i
       (.S00_INI_internoc(S00_INI_internoc),
        .aclk0(aclk0),
        .s_axi_aresetn(s_axi_aresetn));
endmodule
