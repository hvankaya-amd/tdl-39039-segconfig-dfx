/******************************************************************************
// (c) Copyright 2017 - 2018 Xilinx, Inc. All rights reserved.
//
// This file contains confidential and proprietary information
// of Xilinx, Inc. and is protected under U.S. and
// international copyright and other intellectual property
// laws.
//
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// Xilinx, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) Xilinx shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or Xilinx had been advised of the
// possibility of the same.
//
// CRITICAL APPLICATIONS
// Xilinx products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of Xilinx products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
//
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
/******************************************************************************/
//   ____  ____
//  /   /\/   /
// /___/  \  /    Vendor             : Xilinx
// \   \   \/     Version            : 1.0
//  \   \         Application        : DDR5, LPDDR5
//  /   /         Filename           : bd_d0e7_MC0_ddrc_0_phy.sv
// /___/   /\     Date Last Modified : $Date: 2021/07/07 $
// \   \  /  \    Date Created       : July 7 2021
//  \___\/\___\
//
// Device           : Versal
// Design Name      : MC (Memory Controller)
// Purpose          : Top 
// 
// Reference        :
// Revision History :
//*****************************************************************************
`ifdef MODEL_TECH
  `define SIMULATION_MODE
`elsif INCA
  `define SIMULATION_MODE
`elsif VCS
  `define SIMULATION_MODE
`elsif XILINX_SIMULATOR
  `define SIMULATION_MODE
`elsif _VCP
  `define SIMULATION_MODE
`endif
(* DowngradeIPIdentifiedWarnings = "yes" *)

`timescale 1ps/1ps

module bd_d0e7_MC0_ddrc_0_phy (
    ch0_lpddr5_reset_n
    ,ch0_lpddr5_dq
    ,ch0_lpddr5_rdqs_t
    ,ch0_lpddr5_rdqs_c
    ,ch0_lpddr5_ca
    ,ch0_lpddr5_cs
    ,ch0_lpddr5_ck_t
    ,ch0_lpddr5_ck_c
    ,ch0_lpddr5_wck_t
    ,ch0_lpddr5_wck_c
    ,ch0_lpddr5_dmi
    ,from_noc_0
    ,noc2dmc_valid_in_0
    ,noc2dmc_data_in_0
    ,noc2dmc_pdest_id_in_0
    ,noc2dmc_credit_rdy_0
    ,dmc2noc_credit_rtn_0
    ,dmc2noc_valid_out_0
    ,dmc2noc_data_out_0
    ,dmc2noc_pdest_id_out_0
    ,dmc2noc_credit_rdy_0
    ,noc2dmc_credit_rtn_0

    ,from_noc_1
    ,noc2dmc_valid_in_1
    ,noc2dmc_data_in_1
    ,noc2dmc_pdest_id_in_1
    ,noc2dmc_credit_rdy_1
    ,dmc2noc_credit_rtn_1
    ,dmc2noc_valid_out_1
    ,dmc2noc_data_out_1
    ,dmc2noc_pdest_id_out_1
    ,dmc2noc_credit_rdy_1
    ,noc2dmc_credit_rtn_1
//sys_clk
    ,sys_clk_i
);

input                             sys_clk_i;
inout   [31 : 0]                   ch0_lpddr5_dq;
input   [3 : 0]                  ch0_lpddr5_rdqs_t;
input   [3 : 0]                  ch0_lpddr5_rdqs_c;
output  [6 : 0]                   ch0_lpddr5_ca;
output  [1 : 0]                   ch0_lpddr5_cs;
output  [0 : 0]                  ch0_lpddr5_ck_t;
output  [0 : 0]                  ch0_lpddr5_ck_c;
output  [3 : 0]                  ch0_lpddr5_wck_t;
output  [3 : 0]                  ch0_lpddr5_wck_c;
inout   [3 : 0]                  ch0_lpddr5_dmi;
output                   ch0_lpddr5_reset_n;
input  [7:0]           noc2dmc_valid_in_0;
input  [181:0]         noc2dmc_data_in_0;
input  [1:0]         noc2dmc_pdest_id_in_0;
input                  noc2dmc_credit_rdy_0;
input [7:0]           dmc2noc_credit_rtn_0;
output [7:0]           dmc2noc_valid_out_0;
output [181:0]         dmc2noc_data_out_0;
output [1:0]           dmc2noc_pdest_id_out_0;
output                 dmc2noc_credit_rdy_0;
output  [7:0]           noc2dmc_credit_rtn_0;
input                  from_noc_0;

input  [7:0]           noc2dmc_valid_in_1;
input  [181:0]         noc2dmc_data_in_1;
input  [1:0]         noc2dmc_pdest_id_in_1;
input                  noc2dmc_credit_rdy_1;
input [7:0]           dmc2noc_credit_rtn_1;
output [7:0]           dmc2noc_valid_out_1;
output [181:0]         dmc2noc_data_out_1;
output [1:0]           dmc2noc_pdest_id_out_1;
output                 dmc2noc_credit_rdy_1;
output  [7:0]           noc2dmc_credit_rtn_1;
input                  from_noc_1;

bd_d0e7_MC0_ddrc_0_phy_ddr5 #(
//`include "bd_d0e7_MC0_ddrc_0_phy_vh.vh"
`include "bd_d0e7_MC0_ddrc_0_phy_static_reg.vh"
`include "bd_d0e7_MC0_ddrc_0_phy_dynamic_reg.vh"
.REG_NSU_0_EGR ('H04943210),
.REG_NSU_0_ING ('H342101),
.REG_NSU_0_R_EGR ('H1010100),
.REG_NSU_0_W_EGR ('H10100),
.REG_NSU_1_EGR ('H04943210),
.REG_NSU_1_ING ('H432101),
.REG_NSU_1_R_EGR ('H1010100),
.REG_NSU_1_W_EGR ('H10100),
////.REG_PINOUT ('H01800),
.REG_PINOUT_ADDR_MUX_0 ('H0A418820),
.REG_PINOUT_ADDR_MUX_1 ('H16A4A0E6),
.REG_PINOUT_ADDR_MUX_2 ('H2307B9AC),
////.REG_PT_CONFIG ('H00409),
////.REG_RD_CONFIG ('H10010010),
.REG_RD_DRR_TKN_P0 ('H040404),
.REG_RD_DRR_TKN_P1 ('H040404),
.REG_WR_DRR_TKN_P0 ('H0404),
.REG_WR_DRR_TKN_P1 ('H0404),
.REG_QOS0 ('H0010010),
.REG_QOS1 ('H00200804),
.REG_QOS2 ('H00802),
.REG_QOS_TIMEOUT0 ('H05294A5),
.REG_QOS_TIMEOUT1 ('Hbbbbbbbb),
.REG_QOS_TIMEOUT2 ('HBB),
.REG_RATE_CTRL_SCALE ('H0000000),
.REG_P0_BER_RATE_CTRL ('H3FFC0F),
.REG_P0_BEW_RATE_CTRL ('H3FFC0F),
.REG_P0_ISR_RATE_CTRL ('H3FFC0F),
.REG_P0_ISW_RATE_CTRL ('H3FFC0F),
.REG_P0_LLR_RATE_CTRL ('H3FFC0F),
.REG_P1_BER_RATE_CTRL ('H3FFC0F),
.REG_P1_BEW_RATE_CTRL ('H3FFC0F),
.REG_P1_ISR_RATE_CTRL ('H3FFC0F),
.REG_P1_ISW_RATE_CTRL ('H3FFC0F),
.REG_P1_LLR_RATE_CTRL ('H3FFC0F),
.REG_SCRUB_WAIT ('HFF),
.REG_CMDQ_BER_RATE_CTRL ('H3FFC0F),
.REG_CMDQ_BEW_RATE_CTRL ('H3FFC0F),
.REG_CMDQ_ISR_RATE_CTRL ('H3FFC0F),
.REG_CMDQ_ISW_RATE_CTRL ('H3FFC0F),
.REG_CMDQ_LLR_RATE_CTRL ('H3FFC0F),
.REG_QOS_RATE_CTRL_SCALE ('H0000000),
.EXMON_CLR_EXE ('H100),
.XMPU_CTRL ('H0B),
.XMPU_START_LO0 ('H00000000),
.XMPU_START_LO1 ('H00000000),
.XMPU_START_LO10 ('H00000000),
.XMPU_START_LO11 ('H00000000),
.XMPU_START_LO12 ('H00000000),
.XMPU_START_LO13 ('H00000000),
.XMPU_START_LO14 ('H00000000),
.XMPU_START_LO15 ('H00000000),
.XMPU_START_LO2 ('H00000000),
.XMPU_START_LO3 ('H00000000),
.XMPU_START_LO4 ('H00000000),
.XMPU_START_LO5 ('H00000000),
.XMPU_START_LO6 ('H00000000),
.XMPU_START_LO7 ('H00000000),
.XMPU_START_LO8 ('H00000000),
.XMPU_START_LO9 ('H00000000),
.XMPU_START_HI0 ('H0000),
.XMPU_START_HI1 ('H0000),
.XMPU_START_HI10 ('H0000),
.XMPU_START_HI11 ('H0000),
.XMPU_START_HI12 ('H0000),
.XMPU_START_HI13 ('H0000),
.XMPU_START_HI14 ('H0000),
.XMPU_START_HI15 ('H0000),
.XMPU_START_HI2 ('H0000),
.XMPU_START_HI3 ('H0000),
.XMPU_START_HI4 ('H0000),
.XMPU_START_HI5 ('H0000),
.XMPU_START_HI6 ('H0000),
.XMPU_START_HI7 ('H0000),
.XMPU_START_HI8 ('H0000),
.XMPU_START_HI9 ('H0000),
.XMPU_END_LO0 ('H00000000),
.XMPU_END_LO1 ('H00000000),
.XMPU_END_LO10 ('H00000000),
.XMPU_END_LO11 ('H00000000),
.XMPU_END_LO12 ('H00000000),
.XMPU_END_LO13 ('H00000000),
.XMPU_END_LO14 ('H00000000),
.XMPU_END_LO15 ('H00000000),
.XMPU_END_LO2 ('H00000000),
.XMPU_END_LO3 ('H00000000),
.XMPU_END_LO4 ('H00000000),
.XMPU_END_LO5 ('H00000000),
.XMPU_END_LO6 ('H00000000),
.XMPU_END_LO7 ('H00000000),
.XMPU_END_LO8 ('H00000000),
.XMPU_END_LO9 ('H00000000),
.XMPU_END_HI0 ('H0000),
.XMPU_END_HI1 ('H0000),
.XMPU_END_HI10 ('H0000),
.XMPU_END_HI11 ('H0000),
.XMPU_END_HI12 ('H0000),
.XMPU_END_HI13 ('H0000),
.XMPU_END_HI14 ('H0000),
.XMPU_END_HI15 ('H0000),
.XMPU_END_HI2 ('H0000),
.XMPU_END_HI3 ('H0000),
.XMPU_END_HI4 ('H0000),
.XMPU_END_HI5 ('H0000),
.XMPU_END_HI6 ('H0000),
.XMPU_END_HI7 ('H0000),
.XMPU_END_HI8 ('H0000),
.XMPU_END_HI9 ('H0000),
.XMPU_MASTER0 ('H0000000),
.XMPU_MASTER1 ('H0000000),
.XMPU_MASTER10 ('H0000000),
.XMPU_MASTER11 ('H0000000),
.XMPU_MASTER12 ('H0000000),
.XMPU_MASTER13 ('H0000000),
.XMPU_MASTER14 ('H0000000),
.XMPU_MASTER15 ('H0000000),
.XMPU_MASTER2 ('H0000000),
.XMPU_MASTER3 ('H0000000),
.XMPU_MASTER4 ('H0000000),
.XMPU_MASTER5 ('H0000000),
.XMPU_MASTER6 ('H0000000),
.XMPU_MASTER7 ('H0000000),
.XMPU_MASTER8 ('H0000000),
.XMPU_MASTER9 ('H0000000),
.XMPU_CONFIG0 ('H08),
.XMPU_CONFIG1 ('H08),
.XMPU_CONFIG10 ('H08),
.XMPU_CONFIG11 ('H08),
.XMPU_CONFIG12 ('H08),
.XMPU_CONFIG13 ('H08),
.XMPU_CONFIG14 ('H08),
.XMPU_CONFIG15 ('H08),
.XMPU_CONFIG2 ('H08),
.XMPU_CONFIG3 ('H08),
.XMPU_CONFIG4 ('H08),
.XMPU_CONFIG5 ('H08),
.XMPU_CONFIG6 ('H08),
.XMPU_CONFIG7 ('H08),
.XMPU_CONFIG8 ('H08),
.XMPU_CONFIG9 ('H08),
.XMPU_CRPTO_CFG0_0 ('H00),
.XMPU_CRPTO_CFG0_1 ('H00),
.XMPU_CRPTO_CFG0_10 ('H00),
.XMPU_CRPTO_CFG0_11 ('H00),
.XMPU_CRPTO_CFG0_12 ('H00),
.XMPU_CRPTO_CFG0_13 ('H00),
.XMPU_CRPTO_CFG0_14 ('H00),
.XMPU_CRPTO_CFG0_15 ('H00),
.XMPU_CRPTO_CFG0_2 ('H00),
.XMPU_CRPTO_CFG0_3 ('H00),
.XMPU_CRPTO_CFG0_4 ('H00),
.XMPU_CRPTO_CFG0_5 ('H00),
.XMPU_CRPTO_CFG0_6 ('H00),
.XMPU_CRPTO_CFG0_7 ('H00),
.XMPU_CRPTO_CFG0_8 ('H00),
.XMPU_CRPTO_CFG0_9 ('H00),
.XMPU_CRPTO_CFG1_0 ('H0000000),
.XMPU_CRPTO_CFG1_1 ('H0000000),
.XMPU_CRPTO_CFG1_10 ('H0000000),
.XMPU_CRPTO_CFG1_11 ('H0000000),
.XMPU_CRPTO_CFG1_12 ('H0000000),
.XMPU_CRPTO_CFG1_13 ('H0000000),
.XMPU_CRPTO_CFG1_14 ('H0000000),
.XMPU_CRPTO_CFG1_15 ('H0000000),
.XMPU_CRPTO_CFG1_2 ('H0000000),
.XMPU_CRPTO_CFG1_3 ('H0000000),
.XMPU_CRPTO_CFG1_4 ('H0000000),
.XMPU_CRPTO_CFG1_5 ('H0000000),
.XMPU_CRPTO_CFG1_6 ('H0000000),
.XMPU_CRPTO_CFG1_7 ('H0000000),
.XMPU_CRPTO_CFG1_8 ('H0000000),
.XMPU_CRPTO_CFG1_9 ('H0000000),
.XMPU_CRPTO_CFG2_0 ('H0000000),
.XMPU_CRPTO_CFG2_1 ('H0000000),
.XMPU_CRPTO_CFG2_10 ('H0000000),
.XMPU_CRPTO_CFG2_11 ('H0000000),
.XMPU_CRPTO_CFG2_12 ('H0000000),
.XMPU_CRPTO_CFG2_13 ('H0000000),
.XMPU_CRPTO_CFG2_14 ('H0000000),
.XMPU_CRPTO_CFG2_15 ('H0000000),
.XMPU_CRPTO_CFG2_2 ('H0000000),
.XMPU_CRPTO_CFG2_3 ('H0000000),
.XMPU_CRPTO_CFG2_4 ('H0000000),
.XMPU_CRPTO_CFG2_5 ('H0000000),
.XMPU_CRPTO_CFG2_6 ('H0000000),
.XMPU_CRPTO_CFG2_7 ('H0000000),
.XMPU_CRPTO_CFG2_8 ('H0000000),
.XMPU_CRPTO_CFG2_9 ('H0000000),
.REG_ADEC0 ('H00000),
.REG_ADEC1 ('H00000),
.REG_ADEC2 ('H100080),
.REG_ADEC3 ('H00078),
.REG_ADEC16 ('H20000000),
.REG_ADEC_ILC ('H05103),
.REG_ADEC_CHK0 ('H0000),
.REG_ADEC_CHK1 ('H00000000),
.REG_ADEC_CHK2 ('H0000),
.REG_ADEC_CHK3 ('H00000000),
.REG_NSU0_PORT ('H300),
.REG_NSU1_PORT ('H000),
.UB_CLK_MUX ('H0),
.XMPU_LOCK('H0),
.ADEC_LOCK('H0),
.REG_ADEC_MEMFILL0_HIGH('H00000000),
.REG_ADEC_MEMFILL1_HIGH('H00000000),
.REG_ADEC_MEMFILL0_LOW('H00000000),
.REG_ADEC_MEMFILL1_LOW('H00000000)
) inst (
.lpddr5_reset_n (ch0_lpddr5_reset_n)
,.ch0_lpddr5_dq (ch0_lpddr5_dq)
,.ch0_lpddr5_rdqs_t (ch0_lpddr5_rdqs_t)
,.ch0_lpddr5_rdqs_c (ch0_lpddr5_rdqs_c)
,.ch0_lpddr5_ca (ch0_lpddr5_ca)
,.ch0_lpddr5_cs (ch0_lpddr5_cs)
,.ch0_lpddr5_ck_t (ch0_lpddr5_ck_t)
,.ch0_lpddr5_ck_c (ch0_lpddr5_ck_c)
,.ch0_lpddr5_wck_t (ch0_lpddr5_wck_t)
,.ch0_lpddr5_wck_c (ch0_lpddr5_wck_c)
,.ch0_lpddr5_dmi (ch0_lpddr5_dmi)
,.from_noc_0 (from_noc_0)
,.from_noc_1 (from_noc_1)
,.noc2dmc_valid_in_0 (noc2dmc_valid_in_0)
,.noc2dmc_data_in_0 (noc2dmc_data_in_0)
,.noc2dmc_pdest_id_in_0 (noc2dmc_pdest_id_in_0)
,.noc2dmc_credit_rdy_0 (noc2dmc_credit_rdy_0)
,.dmc2noc_credit_rtn_0 (dmc2noc_credit_rtn_0)
,.dmc2noc_valid_out_0 (dmc2noc_valid_out_0)
,.dmc2noc_data_out_0 (dmc2noc_data_out_0)
,.dmc2noc_pdest_id_out_0 (dmc2noc_pdest_id_out_0)
,.dmc2noc_credit_rdy_0 (dmc2noc_credit_rdy_0)
,.noc2dmc_credit_rtn_0 (noc2dmc_credit_rtn_0)
,.noc2dmc_valid_in_1 (noc2dmc_valid_in_1)
,.noc2dmc_data_in_1 (noc2dmc_data_in_1)
,.noc2dmc_pdest_id_in_1 (noc2dmc_pdest_id_in_1)
,.noc2dmc_credit_rdy_1 (noc2dmc_credit_rdy_1)
,.dmc2noc_credit_rtn_1 (dmc2noc_credit_rtn_1)
,.dmc2noc_valid_out_1 (dmc2noc_valid_out_1)
,.dmc2noc_data_out_1 (dmc2noc_data_out_1)
,.dmc2noc_pdest_id_out_1 (dmc2noc_pdest_id_out_1)
,.dmc2noc_credit_rdy_1 (dmc2noc_credit_rdy_1)
,.noc2dmc_credit_rtn_1 (noc2dmc_credit_rtn_1)
,.sys_clk_i (sys_clk_i)
);

endmodule
