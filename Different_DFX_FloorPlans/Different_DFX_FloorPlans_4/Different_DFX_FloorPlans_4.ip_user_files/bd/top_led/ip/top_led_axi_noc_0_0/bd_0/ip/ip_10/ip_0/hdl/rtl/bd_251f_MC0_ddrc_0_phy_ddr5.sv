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
//  /   /         Filename           : bd_251f_MC0_ddrc_0_phy_ddr5.sv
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

module bd_251f_MC0_ddrc_0_phy_ddr5 #(
  parameter [0:0] ARBITER_CONFIG = 1'h1,
  parameter [2:0] CAL_CS_CH = 3'h4,
  parameter [0:0] CAL_MODE = 1'h0,
  parameter [16:0] CK_PATTERN = 17'h0AA55,
  parameter [21:0] CLK_GATE = 22'h3FFBFF,
  parameter [4:0] CPLX_BURST_ARRAY0 = 5'h01,
  parameter [4:0] CPLX_BURST_ARRAY1 = 5'h02,
  parameter [4:0] CPLX_BURST_ARRAY10 = 5'h05,
  parameter [4:0] CPLX_BURST_ARRAY11 = 5'h06,
  parameter [4:0] CPLX_BURST_ARRAY12 = 5'h03,
  parameter [4:0] CPLX_BURST_ARRAY13 = 5'h04,
  parameter [4:0] CPLX_BURST_ARRAY14 = 5'h05,
  parameter [4:0] CPLX_BURST_ARRAY15 = 5'h07,
  parameter [4:0] CPLX_BURST_ARRAY16 = 5'h08,
  parameter [4:0] CPLX_BURST_ARRAY17 = 5'h09,
  parameter [4:0] CPLX_BURST_ARRAY18 = 5'h0A,
  parameter [4:0] CPLX_BURST_ARRAY19 = 5'h0C,
  parameter [4:0] CPLX_BURST_ARRAY2 = 5'h03,
  parameter [4:0] CPLX_BURST_ARRAY20 = 5'h0D,
  parameter [4:0] CPLX_BURST_ARRAY21 = 5'h0E,
  parameter [4:0] CPLX_BURST_ARRAY22 = 5'h1E,
  parameter [4:0] CPLX_BURST_ARRAY3 = 5'h04,
  parameter [4:0] CPLX_BURST_ARRAY4 = 5'h05,
  parameter [4:0] CPLX_BURST_ARRAY5 = 5'h06,
  parameter [4:0] CPLX_BURST_ARRAY6 = 5'h01,
  parameter [4:0] CPLX_BURST_ARRAY7 = 5'h02,
  parameter [4:0] CPLX_BURST_ARRAY8 = 5'h03,
  parameter [4:0] CPLX_BURST_ARRAY9 = 5'h04,
  parameter [24:0] CPLX_CONFIG2 = 25'h0508400,
  parameter [15:0] CPLX_PATTERN0 = 16'hAAAA,
  parameter [15:0] CPLX_PATTERN1 = 16'hCCCC,
  parameter [15:0] CPLX_PATTERN10 = 16'hF8F8,
  parameter [15:0] CPLX_PATTERN100 = 16'hAA31,
  parameter [15:0] CPLX_PATTERN101 = 16'hBF47,
  parameter [15:0] CPLX_PATTERN102 = 16'hF525,
  parameter [15:0] CPLX_PATTERN103 = 16'h549A,
  parameter [15:0] CPLX_PATTERN104 = 16'h007A,
  parameter [15:0] CPLX_PATTERN105 = 16'hAA95,
  parameter [15:0] CPLX_PATTERN106 = 16'hBFDB,
  parameter [15:0] CPLX_PATTERN107 = 16'hF5F0,
  parameter [15:0] CPLX_PATTERN108 = 16'h5421,
  parameter [15:0] CPLX_PATTERN109 = 16'h008A,
  parameter [15:0] CPLX_PATTERN11 = 16'h3E3E,
  parameter [15:0] CPLX_PATTERN110 = 16'hAA25,
  parameter [15:0] CPLX_PATTERN111 = 16'hBF9A,
  parameter [15:0] CPLX_PATTERN112 = 16'hF57A,
  parameter [15:0] CPLX_PATTERN113 = 16'hAABF,
  parameter [15:0] CPLX_PATTERN114 = 16'hA057,
  parameter [15:0] CPLX_PATTERN115 = 16'h026F,
  parameter [15:0] CPLX_PATTERN116 = 16'hAAC0,
  parameter [15:0] CPLX_PATTERN117 = 16'h8084,
  parameter [15:0] CPLX_PATTERN118 = 16'h0A31,
  parameter [15:0] CPLX_PATTERN119 = 16'hAA47,
  parameter [15:0] CPLX_PATTERN12 = 16'h0F0F,
  parameter [15:0] CPLX_PATTERN120 = 16'h0025,
  parameter [15:0] CPLX_PATTERN121 = 16'h2A9A,
  parameter [15:0] CPLX_PATTERN122 = 16'hA87A,
  parameter [15:0] CPLX_PATTERN123 = 16'h0095,
  parameter [15:0] CPLX_PATTERN124 = 16'hAADB,
  parameter [15:0] CPLX_PATTERN125 = 16'hA0F0,
  parameter [15:0] CPLX_PATTERN126 = 16'h0221,
  parameter [15:0] CPLX_PATTERN127 = 16'h5757,
  parameter [15:0] CPLX_PATTERN128 = 16'h6F6F,
  parameter [15:0] CPLX_PATTERN129 = 16'hC0C0,
  parameter [15:0] CPLX_PATTERN13 = 16'h8383,
  parameter [15:0] CPLX_PATTERN130 = 16'h8684,
  parameter [15:0] CPLX_PATTERN131 = 16'h2831,
  parameter [15:0] CPLX_PATTERN132 = 16'hE447,
  parameter [15:0] CPLX_PATTERN133 = 16'hB325,
  parameter [15:0] CPLX_PATTERN134 = 16'h4F9B,
  parameter [15:0] CPLX_PATTERN135 = 16'hB555,
  parameter [15:0] CPLX_PATTERN136 = 16'hB555,
  parameter [15:0] CPLX_PATTERN137 = 16'h8798,
  parameter [15:0] CPLX_PATTERN138 = 16'hE31C,
  parameter [15:0] CPLX_PATTERN139 = 16'h0AF5,
  parameter [15:0] CPLX_PATTERN14 = 16'hE0E0,
  parameter [15:0] CPLX_PATTERN140 = 16'hD42B,
  parameter [15:0] CPLX_PATTERN141 = 16'h48B7,
  parameter [15:0] CPLX_PATTERN142 = 16'h1FE0,
  parameter [15:0] CPLX_PATTERN143 = 16'hBC43,
  parameter [15:0] CPLX_PATTERN144 = 16'h8F14,
  parameter [15:0] CPLX_PATTERN145 = 16'hB44B,
  parameter [15:0] CPLX_PATTERN146 = 16'hCB34,
  parameter [15:0] CPLX_PATTERN147 = 16'h0AF5,
  parameter [15:0] CPLX_PATTERN148 = 16'h8000,
  parameter [15:0] CPLX_PATTERN149 = 16'h0000,
  parameter [15:0] CPLX_PATTERN15 = 16'hFCFC,
  parameter [15:0] CPLX_PATTERN150 = 16'h5555,
  parameter [15:0] CPLX_PATTERN151 = 16'h5555,
  parameter [15:0] CPLX_PATTERN152 = 16'h0000,
  parameter [15:0] CPLX_PATTERN153 = 16'h0000,
  parameter [15:0] CPLX_PATTERN154 = 16'h552A,
  parameter [15:0] CPLX_PATTERN155 = 16'h55AA,
  parameter [15:0] CPLX_PATTERN156 = 16'h0080,
  parameter [15:0] CPLX_PATTERN16 = 16'h0F0F,
  parameter [15:0] CPLX_PATTERN17 = 16'hC0C0,
  parameter [15:0] CPLX_PATTERN18 = 16'hFCFC,
  parameter [15:0] CPLX_PATTERN19 = 16'h0F0F,
  parameter [15:0] CPLX_PATTERN2 = 16'hCCCC,
  parameter [15:0] CPLX_PATTERN20 = 16'hC0C0,
  parameter [15:0] CPLX_PATTERN21 = 16'hAA55,
  parameter [15:0] CPLX_PATTERN22 = 16'hCC33,
  parameter [15:0] CPLX_PATTERN23 = 16'hCC33,
  parameter [15:0] CPLX_PATTERN24 = 16'hE31C,
  parameter [15:0] CPLX_PATTERN25 = 16'hFE71,
  parameter [15:0] CPLX_PATTERN26 = 16'h38C7,
  parameter [15:0] CPLX_PATTERN27 = 16'hF00F,
  parameter [15:0] CPLX_PATTERN28 = 16'hF00F,
  parameter [15:0] CPLX_PATTERN29 = 16'hF00F,
  parameter [15:0] CPLX_PATTERN3 = 16'hE3E3,
  parameter [15:0] CPLX_PATTERN30 = 16'hF00F,
  parameter [15:0] CPLX_PATTERN31 = 16'hF807,
  parameter [15:0] CPLX_PATTERN32 = 16'h3EC1,
  parameter [15:0] CPLX_PATTERN33 = 16'h0FF0,
  parameter [15:0] CPLX_PATTERN34 = 16'h837C,
  parameter [15:0] CPLX_PATTERN35 = 16'hE01F,
  parameter [15:0] CPLX_PATTERN36 = 16'hFC03,
  parameter [15:0] CPLX_PATTERN37 = 16'h0FF0,
  parameter [15:0] CPLX_PATTERN38 = 16'hC03F,
  parameter [15:0] CPLX_PATTERN39 = 16'hFC03,
  parameter [15:0] CPLX_PATTERN4 = 16'h8E8E,
  parameter [15:0] CPLX_PATTERN40 = 16'h0FF0,
  parameter [15:0] CPLX_PATTERN41 = 16'hC03F,
  parameter [15:0] CPLX_PATTERN42 = 16'hB457,
  parameter [15:0] CPLX_PATTERN43 = 16'hB46F,
  parameter [15:0] CPLX_PATTERN44 = 16'hB4C0,
  parameter [15:0] CPLX_PATTERN45 = 16'hA284,
  parameter [15:0] CPLX_PATTERN46 = 16'h8A31,
  parameter [15:0] CPLX_PATTERN47 = 16'h2847,
  parameter [15:0] CPLX_PATTERN48 = 16'hA225,
  parameter [15:0] CPLX_PATTERN49 = 16'hAF9A,
  parameter [15:0] CPLX_PATTERN5 = 16'h3838,
  parameter [15:0] CPLX_PATTERN50 = 16'h507A,
  parameter [15:0] CPLX_PATTERN51 = 16'hAF95,
  parameter [15:0] CPLX_PATTERN52 = 16'h50DB,
  parameter [15:0] CPLX_PATTERN53 = 16'hAFF0,
  parameter [15:0] CPLX_PATTERN54 = 16'hA821,
  parameter [15:0] CPLX_PATTERN55 = 16'h2A8A,
  parameter [15:0] CPLX_PATTERN56 = 16'h0A25,
  parameter [15:0] CPLX_PATTERN57 = 16'h829A,
  parameter [15:0] CPLX_PATTERN58 = 16'hA07A,
  parameter [15:0] CPLX_PATTERN59 = 16'hA8BF,
  parameter [15:0] CPLX_PATTERN6 = 16'hF0F0,
  parameter [15:0] CPLX_PATTERN60 = 16'h2A57,
  parameter [15:0] CPLX_PATTERN61 = 16'hAB6F,
  parameter [15:0] CPLX_PATTERN62 = 16'hF5C0,
  parameter [15:0] CPLX_PATTERN63 = 16'h4084,
  parameter [15:0] CPLX_PATTERN64 = 16'hAB31,
  parameter [15:0] CPLX_PATTERN65 = 16'hF547,
  parameter [15:0] CPLX_PATTERN66 = 16'h4025,
  parameter [15:0] CPLX_PATTERN67 = 16'hAB9A,
  parameter [15:0] CPLX_PATTERN68 = 16'hF57A,
  parameter [15:0] CPLX_PATTERN69 = 16'hAA95,
  parameter [15:0] CPLX_PATTERN7 = 16'hF0F0,
  parameter [15:0] CPLX_PATTERN70 = 16'h02DB,
  parameter [15:0] CPLX_PATTERN71 = 16'hA8F0,
  parameter [15:0] CPLX_PATTERN72 = 16'h0A21,
  parameter [15:0] CPLX_PATTERN73 = 16'hA08A,
  parameter [15:0] CPLX_PATTERN74 = 16'h2A25,
  parameter [15:0] CPLX_PATTERN75 = 16'h809A,
  parameter [15:0] CPLX_PATTERN76 = 16'hAA7A,
  parameter [15:0] CPLX_PATTERN77 = 16'h02BF,
  parameter [15:0] CPLX_PATTERN78 = 16'hAA57,
  parameter [15:0] CPLX_PATTERN79 = 16'hFF6F,
  parameter [15:0] CPLX_PATTERN8 = 16'hF0F0,
  parameter [15:0] CPLX_PATTERN80 = 16'h55C0,
  parameter [15:0] CPLX_PATTERN81 = 16'h0084,
  parameter [15:0] CPLX_PATTERN82 = 16'hAA31,
  parameter [15:0] CPLX_PATTERN83 = 16'hFF47,
  parameter [15:0] CPLX_PATTERN84 = 16'h5525,
  parameter [15:0] CPLX_PATTERN85 = 16'h009A,
  parameter [15:0] CPLX_PATTERN86 = 16'hAA7A,
  parameter [15:0] CPLX_PATTERN87 = 16'hFF95,
  parameter [15:0] CPLX_PATTERN88 = 16'hAADB,
  parameter [15:0] CPLX_PATTERN89 = 16'h80F0,
  parameter [15:0] CPLX_PATTERN9 = 16'hF0F0,
  parameter [15:0] CPLX_PATTERN90 = 16'h2A21,
  parameter [15:0] CPLX_PATTERN91 = 16'hA08A,
  parameter [15:0] CPLX_PATTERN92 = 16'h0A25,
  parameter [15:0] CPLX_PATTERN93 = 16'hA89A,
  parameter [15:0] CPLX_PATTERN94 = 16'h027A,
  parameter [15:0] CPLX_PATTERN95 = 16'hAABF,
  parameter [15:0] CPLX_PATTERN96 = 16'h0057,
  parameter [15:0] CPLX_PATTERN97 = 16'hAA6F,
  parameter [15:0] CPLX_PATTERN98 = 16'h80C0,
  parameter [15:0] CPLX_PATTERN99 = 16'h2A84,
  parameter [31:0] CRYPTO_TRSS_CONFIG = 32'h090400C2,
  parameter [31:0] CRYPTO_TRSS_CONFIG2 = 32'h0004DE21,
  parameter [31:0] CRYPTO_TRSS_PSTR0 = 32'h00000000,
  parameter [31:0] CRYPTO_TRSS_PSTR1 = 32'h00000000,
  parameter [31:0] CRYPTO_TRSS_PSTR10 = 32'h00000000,
  parameter [31:0] CRYPTO_TRSS_PSTR11 = 32'h00000000,
  parameter [31:0] CRYPTO_TRSS_PSTR2 = 32'h00000000,
  parameter [31:0] CRYPTO_TRSS_PSTR3 = 32'h00000000,
  parameter [31:0] CRYPTO_TRSS_PSTR4 = 32'h00000000,
  parameter [31:0] CRYPTO_TRSS_PSTR5 = 32'h00000000,
  parameter [31:0] CRYPTO_TRSS_PSTR6 = 32'h00000000,
  parameter [31:0] CRYPTO_TRSS_PSTR7 = 32'h00000000,
  parameter [31:0] CRYPTO_TRSS_PSTR8 = 32'h00000000,
  parameter [31:0] CRYPTO_TRSS_PSTR9 = 32'h00000000,
  parameter [2:0] DBG_TRIGGER = 3'h0,
  parameter [16:0] DDR5_READ_LFSR_CFG = 17'h078B4,
  parameter [31:0] DDR5_READ_LFSR_INVERT_31_0 = 32'h00000000,
  parameter [7:0] DDR5_READ_LFSR_INVERT_39_32 = 8'h00,
  parameter [31:0] DDR5_READ_LFSR_OPT_31_0 = 32'h00000000,
  parameter [7:0] DDR5_READ_LFSR_OPT_39_32 = 8'h00,
  parameter [31:0] DDR5_READ_LFSR_PAT_31_0 = 32'h00000000,
  parameter [7:0] DDR5_READ_LFSR_PAT_39_32 = 8'h00,
  parameter [31:0] DDR5_SPARE_DYN_CFG0 = 32'h00000000,
  parameter [31:0] DDR5_SPARE_STA_CFG0 = 32'h00000000,
  parameter [8:0] EXMON_CLR_EXE = 9'h100,
  parameter [6:0] FIFO_RDEN = 7'h00,
  parameter [23:0] LP5_MRS_BIT_MUX_BYTE0 = 24'hFAC688,
  parameter [23:0] LP5_MRS_BIT_MUX_BYTE1 = 24'hFAC688,
  parameter [23:0] LP5_MRS_BIT_MUX_BYTE2 = 24'hFAC688,
  parameter [23:0] LP5_MRS_BIT_MUX_BYTE3 = 24'hFAC688,
  parameter [17:0] PHY_RANK_READ_OVERRIDE = 18'h39390,
  parameter [17:0] PHY_RANK_WRITE_OVERRIDE = 18'h39390,
  parameter [7:0] PHY_RDEN0 = 8'h05,
  parameter [7:0] PHY_RDEN1 = 8'h05,
  parameter [7:0] PHY_RDEN2 = 8'h05,
  parameter [7:0] PHY_RDEN3 = 8'h05,
  parameter [7:0] PHY_RDEN4 = 8'h05,
  parameter [7:0] PHY_RDEN5 = 8'h05,
  parameter [7:0] PHY_RDEN6 = 8'h05,
  parameter [7:0] PHY_RDEN7 = 8'h05,
  parameter [7:0] PHY_RDEN8 = 8'h05,
  parameter [7:0] PHY_RDEN9 = 8'h05,
  parameter [11:0] PRBS_MAX_LOOPS = 12'h002,
  parameter [24:0] PRBS_MAX_ROW_COL = 25'h0FC0004,
  parameter [22:0] PRBS_SEED0 = 23'h000001,
  parameter [22:0] PRBS_SEED1 = 23'h000002,
  parameter [22:0] PRBS_SEED2 = 23'h000004,
  parameter [22:0] PRBS_SEED3 = 23'h000008,
  parameter [22:0] PRBS_SEED4 = 23'h000010,
  parameter [22:0] PRBS_SEED5 = 23'h000020,
  parameter [22:0] PRBS_SEED6 = 23'h000040,
  parameter [22:0] PRBS_SEED7 = 23'h000080,
  parameter [22:0] PRBS_SEED8 = 23'h000100,
  parameter [23:0] PRBS_TREF = 24'h0B80FF,
  parameter [6:0] RAM_ERR_EN = 7'h7F,
  parameter [7:0] RAM_SETTING_RF2PHS = 8'h12,
  parameter [6:0] RAM_SETTING_RFSPHD = 7'h0A,
  parameter [6:0] RAM_SETTING_SRSPHD = 7'h0A,
  parameter [2:0] READ_DATA_EARLY_ID = 3'h4,
  parameter [19:0] REG_ADEC0 = 20'h00000,
  parameter [19:0] REG_ADEC1 = 20'h00000,
  parameter [28:0] REG_ADEC14 = 29'h00000000,
  parameter [27:0] REG_ADEC15 = 28'h0000000,
  parameter [31:0] REG_ADEC16 = 32'h20000000,
  parameter [20:0] REG_ADEC2 = 21'h100000,
  parameter [19:0] REG_ADEC3 = 20'h00000,
  parameter [15:0] REG_ADEC_CHK0 = 16'h0000,
  parameter [31:0] REG_ADEC_CHK1 = 32'h00000000,
  parameter [15:0] REG_ADEC_CHK2 = 16'h0000,
  parameter [31:0] REG_ADEC_CHK3 = 32'h00000000,
  parameter [17:0] REG_ADEC_ILC = 18'h05103,
  parameter [31:0] REG_ADEC_MEMFILL0_HIGH = 32'h00000000,
  parameter [31:0] REG_ADEC_MEMFILL0_LOW = 32'h00000000,
  parameter [31:0] REG_ADEC_MEMFILL1_HIGH = 32'h00000000,
  parameter [31:0] REG_ADEC_MEMFILL1_LOW = 32'h00000000,
  parameter [15:0] REG_AUTH_FAILURE = 16'h032C,
  parameter [5:0] REG_CLKMON = 6'h1C,
  parameter [21:0] REG_CMDQ_BER_RATE_CTRL = 22'h3FFC0F,
  parameter [21:0] REG_CMDQ_BEW_RATE_CTRL = 22'h3FFC0F,
  parameter [21:0] REG_CMDQ_ISR_RATE_CTRL = 22'h3FFC0F,
  parameter [21:0] REG_CMDQ_ISW_RATE_CTRL = 22'h3FFC0F,
  parameter [21:0] REG_CMDQ_LLR_RATE_CTRL = 22'h3FFC0F,
  parameter [26:0] REG_COM_1 = 27'h0020000,
  parameter [26:0] REG_COM_2 = 27'h0020000,
  parameter [31:0] REG_COM_3 = 32'h1483F290,
  parameter [13:0] REG_COM_6 = 14'h2032,

  parameter [28:0] REG_CONFIG0 = 29'h1D800000,
  parameter [23:0] REG_CONFIG4 = 24'h000005,
  parameter [18:0] REG_PINOUT = 19'h01800,
  parameter [5:0] REG_RD_CONFIG = 6'h10,
  parameter [13:0] TXNQ_ENTRY_COUNT_MODE = 14'h0300,
  parameter [19:0] REG_PT_CONFIG = 20'h00409,
  parameter [0:0] A2A_DUAL_CHAN = 1'h0,
  parameter [27:0] A2A_RD_MAP_DQ_0 = 28'h0608080,
  parameter [27:0] A2A_RD_MAP_DQ_1 = 28'h0E18284,
  parameter [27:0] A2A_RD_MAP_DQ_2 = 28'h1628488,
  parameter [27:0] A2A_RD_MAP_DQ_3 = 28'h1E3868C,
  parameter [27:0] A2A_RD_MAP_DQ_4 = 28'h2648890,
  parameter [27:0] A2A_RD_MAP_DQ_5 = 28'h2E58A94,
  parameter [27:0] A2A_RD_MAP_DQ_6 = 28'h3668C98,
  parameter [27:0] A2A_RD_MAP_DQ_7 = 28'h3E78E9C,
  parameter [27:0] A2A_RD_MAP_DQ_8 = 28'h46890A0,
  parameter [27:0] A2A_RD_MAP_DQ_9 = 28'h4E992A4,
  parameter [13:0] A2A_RD_MAP = 14'h0000,
  parameter [27:0] A2A_RD_MAP_DBI_CH0_0 = 28'h0608080,
  parameter [6:0] A2A_RD_MAP_DBI_CH0_1 = 7'h04,
  parameter [27:0] A2A_RD_MAP_DBI_CH1_0 = 28'h0608080,
  parameter [6:0] A2A_RD_MAP_DBI_CH1_1 = 7'h04,
  parameter [27:0] A2A_PIN_MAP_0 = 28'h0608080,
  parameter [27:0] A2A_PIN_MAP_1 = 28'h0E18284,
  parameter [27:0] A2A_PIN_MAP_2 = 28'h1628488,
  parameter [27:0] A2A_PIN_MAP_3 = 28'h1E3868C,
  parameter [27:0] A2A_PIN_MAP_4 = 28'h2648890,
  parameter [27:0] A2A_PIN_MAP_5 = 28'h2E58A94,
  parameter [27:0] A2A_PIN_MAP_6 = 28'h3668C98,
  parameter [27:0] A2A_PIN_MAP_7 = 28'h3E78E9C,
  parameter [27:0] A2A_PIN_MAP_8 = 28'h46890A0,
  parameter [27:0] A2A_PIN_MAP_9 = 28'h4E992A4,
  parameter [27:0] A2A_PIN_MAP_10 = 28'h56A94A8,
  parameter [27:0] A2A_PIN_MAP_11 = 28'h5EB96AC,
  parameter [27:0] A2A_PIN_MAP_12 = 28'h66C98B0,
  parameter [27:0] A2A_PIN_MAP_13 = 28'h6ED9AB4,
  parameter [27:0] A2A_PIN_MAP_14 = 28'h76E9CB8,
  parameter [27:0] A2A_PIN_MAP_15 = 28'h7EF9EBC,
  parameter [27:0] A2A_PIN_MAP_16 = 28'h870A0C0,
  parameter [27:0] A2A_PIN_MAP_17 = 28'h8F1A2C4,
  parameter [29:0] A2A_CNTRL_MAP_0 = 30'h040C2040,
  parameter [29:0] A2A_CNTRL_MAP_1 = 30'h09207185,
  parameter [11:0] A2A_CNTRL_MAP_2 = 12'h820,
  parameter [29:0] A2A_DIFF_C_PIN_MAP_0 = 30'h040C2040,
  parameter [29:0] A2A_DIFF_C_PIN_MAP_1 = 30'h09207185,
  parameter [11:0] A2A_DIFF_C_PIN_MAP_2 = 12'h2CA,
  parameter [29:0] A2A_DIFF_T_PIN_MAP_0 = 30'h040C2040,
  parameter [29:0] A2A_DIFF_T_PIN_MAP_1 = 30'h09207185,
  parameter [11:0] A2A_DIFF_T_PIN_MAP_2 = 12'h2CA,
  parameter [11:0] REG_ADEC4 = 12'h000,
  parameter [23:0] REG_ADEC5 = 24'h000000,
  parameter [29:0] REG_ADEC6 = 30'h00000000,
  parameter [29:0] REG_ADEC7 = 30'h00000000,
  parameter [29:0] REG_ADEC8 = 30'h00000000,
  parameter [29:0] REG_ADEC9 = 30'h00000000,
  parameter [29:0] REG_ADEC10 = 30'h00000000,
  parameter [29:0] REG_ADEC11 = 30'h00000000,
  parameter [29:0] REG_ADEC12 = 30'h00000000,
  parameter [6:0] REG_ADEC13 = 7'h00,
  parameter [2:0] REG_CONFIG1 = 3'h0,
  parameter [30:0] REG_CONFIG2 = 31'h00000000,
  parameter [31:0] REG_CONFIG3 = 32'h00000000,
  parameter [15:0] REG_CRP_ARB = 16'h0404,
  parameter [31:0] REG_CRYPTO_CTRL = 32'h3A000000,
  parameter [7:0] REG_CRYPTO_GCM_BM = 8'h08,
  parameter [23:0] REG_CRYPTO_KEY_GEN = 24'h000040,
  parameter [31:0] REG_CRYPTO_QOS = 32'h0F00F00F,
  parameter [7:0] REG_CRYPTO_REKEY = 8'hFF,
  parameter [7:0] REG_CRYPTO_XTS_BM = 8'h08,
  parameter [12:0] REG_DRAM_ARB = 13'h0910,
  parameter [25:0] REG_ERR_FATAL_EN = 26'h3FFFFFF,
  parameter [10:0] REG_ERR_NON_FATAL_EN = 11'h7FF,
  parameter [31:0] REG_GCM0 = 32'h00000000,
  parameter [31:0] REG_GCM1 = 32'h00000000,
  parameter [31:0] REG_GCM10 = 32'h00000000,
  parameter [31:0] REG_GCM11 = 32'h00000000,
  parameter [31:0] REG_GCM12 = 32'h00000000,
  parameter [31:0] REG_GCM13 = 32'h00000000,
  parameter [31:0] REG_GCM14 = 32'h00000000,
  parameter [31:0] REG_GCM15 = 32'h00000000,
  parameter [31:0] REG_GCM2 = 32'h00000000,
  parameter [31:0] REG_GCM3 = 32'h00000000,
  parameter [31:0] REG_GCM4 = 32'h00000000,
  parameter [31:0] REG_GCM5 = 32'h00000000,
  parameter [31:0] REG_GCM6 = 32'h00000000,
  parameter [31:0] REG_GCM7 = 32'h00000000,
  parameter [31:0] REG_GCM8 = 32'h00000000,
  parameter [31:0] REG_GCM9 = 32'h00000000,
  parameter [31:0] REG_GCM_ILC = 32'h00000000,
  parameter [5:0] REG_KAT_ZEROIZE = 6'h0B,
  parameter [5:0] REG_KEY_SCRUB = 6'h14,
  parameter [5:0] REG_META_C_SCRUB = 6'h14,
  parameter [27:0] REG_MRS_0 = 28'h0801224,
  parameter [31:0] REG_MRS_1 = 32'h92000000,
  parameter [3:0] REG_MRS_2 = 4'h0,
  parameter [11:0] REG_MRS_7 = 12'h028,
  parameter [11:0] REG_NSU0_PORT = 12'H280,
  parameter [11:0] REG_NSU1_PORT = 12'H000,
  parameter [29:0] REG_NSU_0_EGR = 30'h04643210,
  parameter [22:0] REG_NSU_0_ING = 23'h432101,
  parameter [27:0] REG_NSU_0_R_EGR = 28'h1010100,
  parameter [19:0] REG_NSU_0_W_EGR = 20'h10100,
  parameter [29:0] REG_NSU_1_EGR = 30'h04643210,
  parameter [22:0] REG_NSU_1_ING = 23'h432101,
  parameter [27:0] REG_NSU_1_R_EGR = 28'h1010100,
  parameter [19:0] REG_NSU_1_W_EGR = 20'h10100,
  parameter [21:0] REG_P0_BER_RATE_CTRL = 22'h3FFC0F,
  parameter [21:0] REG_P0_BEW_RATE_CTRL = 22'h3FFC0F,
  parameter [21:0] REG_P0_ISR_RATE_CTRL = 22'h3FFC0F,
  parameter [21:0] REG_P0_ISW_RATE_CTRL = 22'h3FFC0F,
  parameter [21:0] REG_P0_LLR_RATE_CTRL = 22'h3FFC0F,
  parameter [21:0] REG_P1_BER_RATE_CTRL = 22'h3FFC0F,
  parameter [21:0] REG_P1_BEW_RATE_CTRL = 22'h3FFC0F,
  parameter [21:0] REG_P1_ISR_RATE_CTRL = 22'h3FFC0F,
  parameter [21:0] REG_P1_ISW_RATE_CTRL = 22'h3FFC0F,
  parameter [21:0] REG_P1_LLR_RATE_CTRL = 22'h3FFC0F,
  parameter [29:0] REG_PINOUT_ADDR_MUX_0 = 30'h0A418820,
  parameter [29:0] REG_PINOUT_ADDR_MUX_1 = 30'h16A4A0E6,
  parameter [29:0] REG_PINOUT_ADDR_MUX_2 = 30'h2307B9AC,
  parameter [27:0] REG_QOS0 = 28'h00F00F0,
  parameter [29:0] REG_QOS1 = 30'h00200804,
  parameter [19:0] REG_QOS2 = 20'h00802,
  parameter [24:0] REG_QOS_RATE_CTRL_SCALE = 25'h0000000,
  parameter [24:0] REG_QOS_TIMEOUT0 = 25'h1084210,
  parameter [31:0] REG_QOS_TIMEOUT1 = 32'hFFFFFFFF,
  parameter [7:0] REG_QOS_TIMEOUT2 = 8'hFF,
  parameter [24:0] REG_RATE_CTRL_SCALE = 25'h0000000,
  parameter [23:0] REG_RD_DRR_TKN_P0 = 24'h040404,
  parameter [23:0] REG_RD_DRR_TKN_P1 = 24'h040404,
  parameter [2:0] REG_REF_0 = 3'h0,
  parameter [20:0] REG_REF_1 = 21'h100080,
  parameter [2:0] REG_REF_2 = 3'h4,
  parameter [19:0] REG_REF_3 = 20'h64040,
  parameter [1:0] REG_REF_4 = 2'h2,
  parameter [20:0] REG_REF_5 = 21'h000080,
  parameter [0:0] REG_REF_6 = 1'h1,
  parameter [26:0] REG_REKEY_CTRL = 27'h243FC10,
  parameter [28:0] REG_RETRY_0 = 29'h0A2B0000,
  parameter [29:0] REG_RETRY_1 = 30'h14528140,
  parameter [28:0] REG_RETRY_2 = 29'h100FFF04,
  parameter [28:0] REG_RFM = 29'h00400255,
  parameter [10:0] REG_RFM_1 = 11'h040,
  parameter [25:0] REG_SAFE_CONFIG0 = 26'h1081008,
  parameter [31:0] REG_SAFE_CONFIG1 = 32'h08080808,
  parameter [31:0] REG_SAFE_CONFIG10 = 32'h10800000,
  parameter [27:0] REG_SAFE_CONFIG11 = 28'h2004040,
  parameter [23:0] REG_SAFE_CONFIG12 = 24'h040040,
  parameter [23:0] REG_SAFE_CONFIG13 = 24'hFFFFFF,
  parameter [31:0] REG_SAFE_CONFIG14 = 32'h04040040,
  parameter [31:0] REG_SAFE_CONFIG15 = 32'h00000040,
  parameter [29:0] REG_SAFE_CONFIG2 = 30'h101F0F10,
  parameter [31:0] REG_SAFE_CONFIG3 = 32'h10201212,
  parameter [28:0] REG_SAFE_CONFIG4 = 29'h0344040F,
  parameter [31:0] REG_SAFE_CONFIG5 = 32'h00101012,
  parameter [30:0] REG_SAFE_CONFIG6 = 31'h00C80800,
  parameter [31:0] REG_SAFE_CONFIG7 = 32'h00100200,
  parameter [31:0] REG_SAFE_CONFIG8 = 32'h00002000,
  parameter [31:0] REG_SAFE_CONFIG9 = 32'h10202020,
  parameter [1:0] REG_SAFE_MUX = 2'h0,
  parameter [3:0] REG_SCRUB_ADDR_RANGE_HI = 4'h0,
  parameter [31:0] REG_SCRUB_ADDR_RANGE_LO = 32'h00000000,
  parameter [15:0] REG_SCRUB_BASE_ADDR_HI = 16'h0000,
  parameter [31:0] REG_SCRUB_BASE_ADDR_LO = 32'h00000000,
  parameter [4:0] REG_SCRUB_CONFIG = 5'h00,
  parameter [1:0] REG_SCRUB_DEBUG_MODE = 2'h0,
  parameter [23:0] REG_SCRUB_INTVL = 24'h001000,
  parameter [1:0] REG_SCRUB_OTF = 2'h0,
  parameter [31:0] REG_SCRUB_PER_RD = 32'h00001800,
  parameter [23:0] REG_SCRUB_TAP = 24'h00001F,
  parameter [31:0] REG_SCRUB_TO = 32'h00002000,
  parameter [7:0] REG_SCRUB_WAIT = 8'hFF,
  parameter [5:0] REG_SND_AUTH_SCRUB = 6'h14,
  parameter [5:0] REG_TIMER_FIFO = 6'h10,
  parameter [27:0] REG_TXN_CONFIG = 28'h3F60500,
  parameter [31:0] REG_TXN_CONFIG_1 = 32'h08190C87,
  parameter [6:0] REG_TXN_CONFIG_2 = 7'h02,
  parameter [15:0] REG_TXN_CONFIG_3 = 16'h0500,
  parameter [31:0] REG_WR_CONFIG = 32'h05000500,
  parameter [15:0] REG_WR_DRR_TKN_P0 = 16'h0404,
  parameter [15:0] REG_WR_DRR_TKN_P1 = 16'h0404,
  parameter [5:0] TRSS_TIMEOUT = 6'h1C,
  parameter [25:0] TXNQ_RD_PRIORITY = 26'h0101010,
  parameter [24:0] TXNQ_WR_PRIORITY = 25'h0101010,
  parameter [1:0] UB_CLK_MUX = 2'h0,
  parameter [0:0] XMPU_LOCK = 1'h0,
  parameter [0:0] ADEC_LOCK = 1'h0,
  parameter [7:0] X5PHYIO_STARTUP = 8'h1C,
  parameter [4:0] XMPU_CONFIG0 = 5'h08,
  parameter [4:0] XMPU_CONFIG1 = 5'h08,
  parameter [4:0] XMPU_CONFIG10 = 5'h08,
  parameter [4:0] XMPU_CONFIG11 = 5'h08,
  parameter [4:0] XMPU_CONFIG12 = 5'h08,
  parameter [4:0] XMPU_CONFIG13 = 5'h08,
  parameter [4:0] XMPU_CONFIG14 = 5'h08,
  parameter [4:0] XMPU_CONFIG15 = 5'h08,
  parameter [4:0] XMPU_CONFIG2 = 5'h08,
  parameter [4:0] XMPU_CONFIG3 = 5'h08,
  parameter [4:0] XMPU_CONFIG4 = 5'h08,
  parameter [4:0] XMPU_CONFIG5 = 5'h08,
  parameter [4:0] XMPU_CONFIG6 = 5'h08,
  parameter [4:0] XMPU_CONFIG7 = 5'h08,
  parameter [4:0] XMPU_CONFIG8 = 5'h08,
  parameter [4:0] XMPU_CONFIG9 = 5'h08,
  parameter [7:0] XMPU_CRPTO_CFG0_0 = 8'h00,
  parameter [7:0] XMPU_CRPTO_CFG0_1 = 8'h00,
  parameter [7:0] XMPU_CRPTO_CFG0_10 = 8'h00,
  parameter [7:0] XMPU_CRPTO_CFG0_11 = 8'h00,
  parameter [7:0] XMPU_CRPTO_CFG0_12 = 8'h00,
  parameter [7:0] XMPU_CRPTO_CFG0_13 = 8'h00,
  parameter [7:0] XMPU_CRPTO_CFG0_14 = 8'h00,
  parameter [7:0] XMPU_CRPTO_CFG0_15 = 8'h00,
  parameter [7:0] XMPU_CRPTO_CFG0_2 = 8'h00,
  parameter [7:0] XMPU_CRPTO_CFG0_3 = 8'h00,
  parameter [7:0] XMPU_CRPTO_CFG0_4 = 8'h00,
  parameter [7:0] XMPU_CRPTO_CFG0_5 = 8'h00,
  parameter [7:0] XMPU_CRPTO_CFG0_6 = 8'h00,
  parameter [7:0] XMPU_CRPTO_CFG0_7 = 8'h00,
  parameter [7:0] XMPU_CRPTO_CFG0_8 = 8'h00,
  parameter [7:0] XMPU_CRPTO_CFG0_9 = 8'h00,
  parameter [27:0] XMPU_CRPTO_CFG1_0 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG1_1 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG1_10 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG1_11 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG1_12 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG1_13 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG1_14 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG1_15 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG1_2 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG1_3 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG1_4 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG1_5 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG1_6 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG1_7 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG1_8 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG1_9 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_0 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_1 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_10 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_11 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_12 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_13 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_14 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_15 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_2 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_3 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_4 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_5 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_6 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_7 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_8 = 28'h0000000,
  parameter [27:0] XMPU_CRPTO_CFG2_9 = 28'h0000000,
  parameter [6:0] XMPU_CTRL = 7'h0B,
  parameter [15:0] XMPU_END_HI0 = 16'h0000,
  parameter [15:0] XMPU_END_HI1 = 16'h0000,
  parameter [15:0] XMPU_END_HI10 = 16'h0000,
  parameter [15:0] XMPU_END_HI11 = 16'h0000,
  parameter [15:0] XMPU_END_HI12 = 16'h0000,
  parameter [15:0] XMPU_END_HI13 = 16'h0000,
  parameter [15:0] XMPU_END_HI14 = 16'h0000,
  parameter [15:0] XMPU_END_HI15 = 16'h0000,
  parameter [15:0] XMPU_END_HI2 = 16'h0000,
  parameter [15:0] XMPU_END_HI3 = 16'h0000,
  parameter [15:0] XMPU_END_HI4 = 16'h0000,
  parameter [15:0] XMPU_END_HI5 = 16'h0000,
  parameter [15:0] XMPU_END_HI6 = 16'h0000,
  parameter [15:0] XMPU_END_HI7 = 16'h0000,
  parameter [15:0] XMPU_END_HI8 = 16'h0000,
  parameter [15:0] XMPU_END_HI9 = 16'h0000,
  parameter [31:0] XMPU_END_LO0 = 32'h00000000,
  parameter [31:0] XMPU_END_LO1 = 32'h00000000,
  parameter [31:0] XMPU_END_LO10 = 32'h00000000,
  parameter [31:0] XMPU_END_LO11 = 32'h00000000,
  parameter [31:0] XMPU_END_LO12 = 32'h00000000,
  parameter [31:0] XMPU_END_LO13 = 32'h00000000,
  parameter [31:0] XMPU_END_LO14 = 32'h00000000,
  parameter [31:0] XMPU_END_LO15 = 32'h00000000,
  parameter [31:0] XMPU_END_LO2 = 32'h00000000,
  parameter [31:0] XMPU_END_LO3 = 32'h00000000,
  parameter [31:0] XMPU_END_LO4 = 32'h00000000,
  parameter [31:0] XMPU_END_LO5 = 32'h00000000,
  parameter [31:0] XMPU_END_LO6 = 32'h00000000,
  parameter [31:0] XMPU_END_LO7 = 32'h00000000,
  parameter [31:0] XMPU_END_LO8 = 32'h00000000,
  parameter [31:0] XMPU_END_LO9 = 32'h00000000,
  parameter [25:0] XMPU_MASTER0 = 26'h0000000,
  parameter [25:0] XMPU_MASTER1 = 26'h0000000,
  parameter [25:0] XMPU_MASTER10 = 26'h0000000,
  parameter [25:0] XMPU_MASTER11 = 26'h0000000,
  parameter [25:0] XMPU_MASTER12 = 26'h0000000,
  parameter [25:0] XMPU_MASTER13 = 26'h0000000,
  parameter [25:0] XMPU_MASTER14 = 26'h0000000,
  parameter [25:0] XMPU_MASTER15 = 26'h0000000,
  parameter [25:0] XMPU_MASTER2 = 26'h0000000,
  parameter [25:0] XMPU_MASTER3 = 26'h0000000,
  parameter [25:0] XMPU_MASTER4 = 26'h0000000,
  parameter [25:0] XMPU_MASTER5 = 26'h0000000,
  parameter [25:0] XMPU_MASTER6 = 26'h0000000,
  parameter [25:0] XMPU_MASTER7 = 26'h0000000,
  parameter [25:0] XMPU_MASTER8 = 26'h0000000,
  parameter [25:0] XMPU_MASTER9 = 26'h0000000,
  parameter [15:0] XMPU_START_HI0 = 16'h0000,
  parameter [15:0] XMPU_START_HI1 = 16'h0000,
  parameter [15:0] XMPU_START_HI10 = 16'h0000,
  parameter [15:0] XMPU_START_HI11 = 16'h0000,
  parameter [15:0] XMPU_START_HI12 = 16'h0000,
  parameter [15:0] XMPU_START_HI13 = 16'h0000,
  parameter [15:0] XMPU_START_HI14 = 16'h0000,
  parameter [15:0] XMPU_START_HI15 = 16'h0000,
  parameter [15:0] XMPU_START_HI2 = 16'h0000,
  parameter [15:0] XMPU_START_HI3 = 16'h0000,
  parameter [15:0] XMPU_START_HI4 = 16'h0000,
  parameter [15:0] XMPU_START_HI5 = 16'h0000,
  parameter [15:0] XMPU_START_HI6 = 16'h0000,
  parameter [15:0] XMPU_START_HI7 = 16'h0000,
  parameter [15:0] XMPU_START_HI8 = 16'h0000,
  parameter [15:0] XMPU_START_HI9 = 16'h0000,
  parameter [31:0] XMPU_START_LO0 = 32'h00000000,
  parameter [31:0] XMPU_START_LO1 = 32'h00000000,
  parameter [31:0] XMPU_START_LO10 = 32'h00000000,
  parameter [31:0] XMPU_START_LO11 = 32'h00000000,
  parameter [31:0] XMPU_START_LO12 = 32'h00000000,
  parameter [31:0] XMPU_START_LO13 = 32'h00000000,
  parameter [31:0] XMPU_START_LO14 = 32'h00000000,
  parameter [31:0] XMPU_START_LO15 = 32'h00000000,
  parameter [31:0] XMPU_START_LO2 = 32'h00000000,
  parameter [31:0] XMPU_START_LO3 = 32'h00000000,
  parameter [31:0] XMPU_START_LO4 = 32'h00000000,
  parameter [31:0] XMPU_START_LO5 = 32'h00000000,
  parameter [31:0] XMPU_START_LO6 = 32'h00000000,
  parameter [31:0] XMPU_START_LO7 = 32'h00000000,
  parameter [31:0] XMPU_START_LO8 = 32'h00000000,
  parameter [31:0] XMPU_START_LO9 = 32'h00000000,
  parameter [4:0] XPI_ADDR_CFG = 5'h03,
  parameter [23:0] XPI_DQS_T_CNTRL = 24'h005555,
  parameter [31:0] XPI_DQS_T_CNTRL_PREAMBLE0 = 32'h00000010,
  parameter [31:0] XPI_DQS_T_CNTRL_PREAMBLE1 = 32'h00000000,
  parameter [6:0] XPI_IBUF_DIS_OR_HS_RX_DIS = 7'h3E,
  parameter [4:0] XPI_MAP_AC_TIE_OFF = 5'h09,
  parameter [1:0] XPI_MAP_CS_OVERRIDE_CFG = 2'h0,
  parameter [11:0] XPI_MAP_PD_EN = 12'hFFF,
  parameter [15:0] XPI_MRS_CONFIG = 16'hFFD9,
  parameter [0:0] XPI_NON_TARGET_ODT = 1'h0,
  parameter [15:0] XPI_NON_TARGET_ODT_CFG_READ = 16'h0000,
  parameter [15:0] XPI_NON_TARGET_ODT_CFG_WRITE = 16'h0000,
  parameter [10:0] XPI_OE_ALL_NIB = 11'h412,
  parameter [30:0] XPI_OE_CNTRL = 31'h000300FF,
  parameter [3:0] XPI_OE_CNTRL2 = 4'h0,
  parameter [31:0] XPI_OE_CNTRL_PREAMBLE = 32'h00000007,
  parameter [1:0] XPI_PMI_CONFIG = 2'h0,
  parameter [0:0] XPI_READ_DBI = 1'h0,
  parameter [9:0] XPI_READ_NIB_ENABLE = 10'h3FF,
  parameter [14:0] XPI_READ_OFFSET = 15'h0895,
  parameter [14:0] XPI_WRDATA_ALL_NIB = 15'h040C,
  parameter [4:0] XPI_WRITE_DM_DBI = 5'h00,
  parameter [9:0] XPI_WRITE_NIB_ENABLE = 10'h3FF
)(
output                   lpddr5_reset_n
,inout   [31 : 0]                   ch0_lpddr5_dq
,input   [3 : 0]                  ch0_lpddr5_rdqs_t
,input   [3 : 0]                  ch0_lpddr5_rdqs_c
,output  [6 : 0]                   ch0_lpddr5_ca
,output  [1 : 0]                   ch0_lpddr5_cs
,output  [0 : 0]                  ch0_lpddr5_ck_t
,output  [0 : 0]                  ch0_lpddr5_ck_c
,output  [3 : 0]                  ch0_lpddr5_wck_t
,output  [3 : 0]                  ch0_lpddr5_wck_c
,inout   [3 : 0]                  ch0_lpddr5_dmi
,input  [7:0]           noc2dmc_valid_in_0
,input  [181:0]         noc2dmc_data_in_0
,input  [1:0]         noc2dmc_pdest_id_in_0
,input                  noc2dmc_credit_rdy_0
,input [4:0]           dmc2noc_credit_rtn_0
,output [4:0]           dmc2noc_valid_out_0
,output [181:0]         dmc2noc_data_out_0
,output [1:0]           dmc2noc_pdest_id_out_0
,output                 dmc2noc_credit_rdy_0
,output  [4:0]           noc2dmc_credit_rtn_0
,input                  from_noc_0

,input  [7:0]           noc2dmc_valid_in_1
,input  [181:0]         noc2dmc_data_in_1
,input  [1:0]         noc2dmc_pdest_id_in_1
,input                  noc2dmc_credit_rdy_1
,input [4:0]           dmc2noc_credit_rtn_1
,output [4:0]           dmc2noc_valid_out_1
,output [181:0]         dmc2noc_data_out_1
,output [1:0]           dmc2noc_pdest_id_out_1
,output                 dmc2noc_credit_rdy_1
,output  [7:0]           noc2dmc_credit_rtn_1
,input                  from_noc_1
,input                             sys_clk_i
);

localparam NUM_HALFBANKS = 2;
//octad, and xcvr enable parameters
localparam string OCTAD_EN [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};
localparam string STROBE_LOC [NUM_HALFBANKS*4-1:0] = '{"FALSE","TRUE","FALSE","TRUE","TRUE","FALSE","TRUE","FALSE"};
localparam string XCVR_EN [NUM_HALFBANKS*16-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};
localparam [1:0] CLOCK_MODE [NUM_HALFBANKS*4-1:0] = '{2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01};
localparam string IOB_EN [NUM_HALFBANKS*32-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","FALSE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"}; 
localparam string IOB_TYPE [NUM_HALFBANKS*32-1:0] = '{"TX","TX","BIDIR","BIDIR","TX","TX","BIDIR","BIDIR","TX","BIDIR","BIDIR","BIDIR","RX","RX","BIDIR","BIDIR","TX","BIDIR","BIDIR","BIDIR","TX","TX","BIDIR","BIDIR","TX","TX","BIDIR","BIDIR","RX","RX","BIDIR","BIDIR","TX","TX","BIDIR","BIDIR","RX","RX","BIDIR","BIDIR","TX","BIDIR","BIDIR","BIDIR","TX","TX","BIDIR","BIDIR","TX","TX","BIDIR","BIDIR","RX","RX","BIDIR","BIDIR","TX","BIDIR","BIDIR","BIDIR","TX","TX","BIDIR","BIDIR"}; 
//cmphy octad attributes  
localparam string CAL_DQS_SRC [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","INTERNAL","EXTERNAL","INTERNAL","INTERNAL","EXTERNAL","INTERNAL","EXTERNAL"};    
localparam [1:0]  CAL_REFCLK_EN [NUM_HALFBANKS*4-1:0] = '{2'b10,2'b10,2'b10,2'b10,2'b10,2'b10,2'b10,2'b10}; 
localparam [9:0]  CAL_VT_OFST_C [NUM_HALFBANKS*4-1:0] = '{10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000}; 
localparam string CAL_VT_OFST_EN [NUM_HALFBANKS*4-1:0] = '{"DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE"};  
localparam [9:0]  CAL_VT_OFST_M0 [NUM_HALFBANKS*4-1:0] = '{10'b0000000001,10'b0000000001,10'b0000000001,10'b0000000001,10'b0000000001,10'b0000000001,10'b0000000001,10'b0000000001};  
localparam [9:0]  CAL_VT_OFST_M1 [NUM_HALFBANKS*4-1:0] = '{10'b0000000001,10'b0000000001,10'b0000000001,10'b0000000001,10'b0000000001,10'b0000000001,10'b0000000001,10'b0000000001};  
localparam string CAL_VT_SRC [NUM_HALFBANKS*4-1:0] = '{"OCTAD2","OCTAD2","OCTAD0","OCTAD0","OCTAD3","OCTAD3","OCTAD1","OCTAD1"}; 
localparam [15:0] CLOCK_FREQ [NUM_HALFBANKS*4-1:0] = '{200,200,200,200,200,200,200,200}; 
localparam string CONTINUOUS_DQS [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};  
localparam string CPHY_ALP_RX_EN [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};  
localparam string CPHY_RX_EN_0 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string CPHY_RX_EN_1 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string CPHY_TX_EN_0 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string CPHY_TX_EN_1 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string CTLE_OFST_CAL_0 [NUM_HALFBANKS*4-1:0] = '{"CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE"};   
localparam string CTLE_OFST_CAL_1 [NUM_HALFBANKS*4-1:0] = '{"CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE"};   
localparam string CTLE_OFST_CAL_2 [NUM_HALFBANKS*4-1:0] = '{"CTLE_OFST_NONE","CTLE_OFST_AUTO","CTLE_OFST_NONE","CTLE_OFST_AUTO","CTLE_OFST_AUTO","CTLE_OFST_NONE","CTLE_OFST_AUTO","CTLE_OFST_NONE"};   
localparam string CTLE_OFST_CAL_3 [NUM_HALFBANKS*4-1:0] = '{"CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE"};   
localparam string CTLE_OFST_CAL_4 [NUM_HALFBANKS*4-1:0] = '{"CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE"};   
localparam string CTLE_OFST_CAL_5 [NUM_HALFBANKS*4-1:0] = '{"CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE"};   
localparam string CTLE_OFST_CAL_6 [NUM_HALFBANKS*4-1:0] = '{"CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE"};   
localparam string CTLE_OFST_CAL_7 [NUM_HALFBANKS*4-1:0] = '{"CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE"};   
localparam string DIS_IDLY_VT_TRACK [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};  
localparam string DIS_ODLY_VT_TRACK [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};  
localparam string DIS_QDLY_VT_TRACK [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};  
localparam string DMC_APB_SEL [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"}; 
localparam string DMC_BIT_SEL_0 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"}; 
localparam string DMC_BIT_SEL_1 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};
localparam string DMC_BIT_SEL_2 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};
localparam string DMC_BIT_SEL_3 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};
localparam string DMC_BIT_SEL_4 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};
localparam string DMC_BIT_SEL_5 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};
localparam string DMC_BIT_SEL_6 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};
localparam string DMC_BIT_SEL_7 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};
localparam string DMC_CTL_SEL [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"}; 
localparam string DPHY_RX_EN_0 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string DPHY_RX_EN_1 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string DPHY_RX_EN_2 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string DPHY_RX_EN_3 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string DPHY_TX_EN_0 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string DPHY_TX_EN_1 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string DPHY_TX_EN_2 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string DPHY_TX_EN_3 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string EN_CK90_CAL [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};
localparam string EN_DCC_CAL [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string EN_DYN_DLY_MODE [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string EN_FIX_DELAY_CAL [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};  
localparam string EN_PRIMARY_DLL_CAL [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};        
localparam string EN_SEQ_CAL [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string IBUF_DIS_EXT_SRC_0 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};        
localparam string IBUF_DIS_EXT_SRC_1 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};        
localparam string IBUF_DIS_EXT_SRC_2 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};        
localparam string IBUF_DIS_EXT_SRC_3 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};        
localparam string IBUF_DIS_EXT_SRC_4 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};        
localparam string IBUF_DIS_EXT_SRC_5 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};        
localparam string IBUF_DIS_EXT_SRC_6 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};        
localparam string IBUF_DIS_EXT_SRC_7 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};        
localparam string IBUF_DIS_SRC_0 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"};   
localparam string IBUF_DIS_SRC_1 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"};   
localparam string IBUF_DIS_SRC_2 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"};   
localparam string IBUF_DIS_SRC_3 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"};   
localparam string IBUF_DIS_SRC_4 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"};   
localparam string IBUF_DIS_SRC_5 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"};   
localparam string IBUF_DIS_SRC_6 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"};   
localparam string IBUF_DIS_SRC_7 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"};   
localparam string MUX2RDP_CLK_SEL [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};   
localparam string NPI2APB_CLK_SEL [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};   
localparam [0:0] NPI_FD_NORD [NUM_HALFBANKS*4-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}; 
localparam integer NQTR_DELAY_VALUE_0 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam integer NQTR_DELAY_VALUE_1 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam integer NQTR_DELAY_VALUE_2 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam integer NQTR_DELAY_VALUE_3 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam integer NQTR_DELAY_VALUE_4 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam integer NQTR_DELAY_VALUE_5 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam integer NQTR_DELAY_VALUE_6 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam integer NQTR_DELAY_VALUE_7 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam string ODT_SRC_0 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"}; 
localparam string ODT_SRC_1 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"}; 
localparam string ODT_SRC_2 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"}; 
localparam string ODT_SRC_3 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"}; 
localparam string ODT_SRC_4 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"}; 
localparam string ODT_SRC_5 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"}; 
localparam string ODT_SRC_6 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"}; 
localparam string ODT_SRC_7 [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL","EXTERNAL"}; 
localparam integer O_DELAY_VALUE_0 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};    
localparam integer O_DELAY_VALUE_1 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};    
localparam integer O_DELAY_VALUE_2 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};    
localparam integer O_DELAY_VALUE_3 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};    
localparam integer O_DELAY_VALUE_4 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};    
localparam integer O_DELAY_VALUE_5 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};    
localparam integer O_DELAY_VALUE_6 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};    
localparam integer O_DELAY_VALUE_7 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};    
localparam string PDL_CASCADE [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam integer PQTR_DELAY_VALUE_0 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam integer PQTR_DELAY_VALUE_1 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam integer PQTR_DELAY_VALUE_2 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam integer PQTR_DELAY_VALUE_3 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam integer PQTR_DELAY_VALUE_4 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam integer PQTR_DELAY_VALUE_5 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam integer PQTR_DELAY_VALUE_6 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam integer PQTR_DELAY_VALUE_7 [NUM_HALFBANKS*4-1:0] = '{0,0,0,0,0,0,0,0};         
localparam string PRIMARY_DLL_CONFIG [NUM_HALFBANKS*4-1:0] = '{"MODEA","MODEA","MODEA","MODEA","MODEA","MODEA","MODEA","MODEA"};         
localparam [7:0] RD_CTL_MUXSEL [NUM_HALFBANKS*4-1:0] = '{8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000}; 
localparam string RIUCLK_DBLR_BYPASS [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};         
localparam string ROUTETHRU_0 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string ROUTETHRU_1 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string ROUTETHRU_2 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string ROUTETHRU_3 [NUM_HALFBANKS*4-1:0] = '{"FALSE","TRUE","FALSE","TRUE","TRUE","FALSE","TRUE","FALSE"}; 
localparam string ROUTETHRU_4 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string ROUTETHRU_5 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string ROUTETHRU_6 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string ROUTETHRU_7 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","TRUE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string RXDQS_MODE [NUM_HALFBANKS*4-1:0] = '{"CLK_CENTER","CLK_CENTER","CLK_CENTER","CLK_CENTER","CLK_CENTER","CLK_CENTER","CLK_CENTER","CLK_CENTER"};  
localparam string RXFIFO_MODE_0 [NUM_HALFBANKS*4-1:0] = '{"ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC"}; 
localparam string RXFIFO_MODE_1 [NUM_HALFBANKS*4-1:0] = '{"ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC"};
localparam string RXFIFO_MODE_2 [NUM_HALFBANKS*4-1:0] = '{"ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC"};
localparam string RXFIFO_MODE_3 [NUM_HALFBANKS*4-1:0] = '{"ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC"};
localparam string RXFIFO_MODE_4 [NUM_HALFBANKS*4-1:0] = '{"ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC"};
localparam string RXFIFO_MODE_5 [NUM_HALFBANKS*4-1:0] = '{"ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC"};
localparam string RXFIFO_MODE_6 [NUM_HALFBANKS*4-1:0] = '{"ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC"};
localparam string RXFIFO_MODE_7 [NUM_HALFBANKS*4-1:0] = '{"ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC","ASYNC"};
localparam string RXFIFO_WRCLK_SEL [NUM_HALFBANKS*4-1:0] = '{"CLK0","CLK0","CLK0","CLK0","CLK0","CLK0","CLK0","CLK0"};    
localparam string RX_CLK_PHASE_N [NUM_HALFBANKS*4-1:0] = '{"SHIFT_90","SHIFT_90","SHIFT_90","SHIFT_90","SHIFT_90","SHIFT_90","SHIFT_90","SHIFT_90"}; 
localparam string RX_CLK_PHASE_P [NUM_HALFBANKS*4-1:0] = '{"SHIFT_90","SHIFT_90","SHIFT_90","SHIFT_90","SHIFT_90","SHIFT_90","SHIFT_90","SHIFT_90"};
localparam string RX_CLOCK_ALIGN [NUM_HALFBANKS*4-1:0] = '{"CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR"};
localparam [4:0] RX_DATA_WIDTH [NUM_HALFBANKS*4-1:0] = '{8,8,8,8,8,8,8,8};
localparam string RX_GATE [NUM_HALFBANKS*4-1:0] = '{"ENABLE","ENABLE","ENABLE","ENABLE","ENABLE","ENABLE","ENABLE","ENABLE"}; 
localparam string SA_OFST_CAL_0 [NUM_HALFBANKS*4-1:0] = '{"SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO"}; 
localparam string SA_OFST_CAL_1 [NUM_HALFBANKS*4-1:0] = '{"SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO"}; 
localparam string SA_OFST_CAL_2 [NUM_HALFBANKS*4-1:0] = '{"SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE"}; 
localparam string SA_OFST_CAL_3 [NUM_HALFBANKS*4-1:0] = '{"SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE"}; 
localparam string SA_OFST_CAL_4 [NUM_HALFBANKS*4-1:0] = '{"SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO"}; 
localparam string SA_OFST_CAL_5 [NUM_HALFBANKS*4-1:0] = '{"SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO"}; 
localparam string SA_OFST_CAL_6 [NUM_HALFBANKS*4-1:0] = '{"SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO"}; 
localparam string SA_OFST_CAL_7 [NUM_HALFBANKS*4-1:0] = '{"SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE"}; 
localparam string SELF_CALIBRATE [NUM_HALFBANKS*4-1:0] = '{"ENABLE","ENABLE","ENABLE","ENABLE","ENABLE","ENABLE","ENABLE","ENABLE"};
localparam [3:0] SEQ_DONE_MASK [NUM_HALFBANKS*4-1:0] = '{4'b1111,4'b1111,4'b1111,4'b1111,4'b1111,4'b1111,4'b1111,4'b1111};
localparam string SHIFT_DQS_N [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string SHIFT_DQS_P [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string TBYTE_CTL_0 [NUM_HALFBANKS*4-1:0] = '{"PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN"}; 
localparam string TBYTE_CTL_1 [NUM_HALFBANKS*4-1:0] = '{"PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN"}; 
localparam string TBYTE_CTL_2 [NUM_HALFBANKS*4-1:0] = '{"T","PHY_WREN","T","PHY_WREN","PHY_WREN","T","PHY_WREN","T"}; 
localparam string TBYTE_CTL_3 [NUM_HALFBANKS*4-1:0] = '{"T","PHY_WREN","T","PHY_WREN","PHY_WREN","T","PHY_WREN","T"}; 
localparam string TBYTE_CTL_4 [NUM_HALFBANKS*4-1:0] = '{"PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN"}; 
localparam string TBYTE_CTL_5 [NUM_HALFBANKS*4-1:0] = '{"PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN","PHY_WREN"}; 
localparam string TBYTE_CTL_6 [NUM_HALFBANKS*4-1:0] = '{"T","PHY_WREN","PHY_WREN","T","T","PHY_WREN","T","PHY_WREN"}; 
localparam string TBYTE_CTL_7 [NUM_HALFBANKS*4-1:0] = '{"T","T","T","T","T","T","T","T"}; 
localparam [4:0] TX_DATA_WIDTH [NUM_HALFBANKS*4-1:0] = '{8,8,8,8,8,8,8,8};
localparam integer TX_FIFO_PD_OFFSET [NUM_HALFBANKS*4-1:0] = '{4,4,4,4,4,4,4,4};    
localparam string TX_FIFO_SYNC_BYPASS [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};        
localparam string TX_INIT_0 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string TX_INIT_1 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string TX_INIT_2 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string TX_INIT_3 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string TX_INIT_4 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string TX_INIT_5 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string TX_INIT_6 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string TX_INIT_7 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string TX_INIT_T [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};
localparam string WREN_CS_OVERRIDE_0 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};         
localparam string WREN_CS_OVERRIDE_1 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};         
localparam string WREN_CS_OVERRIDE_2 [NUM_HALFBANKS*4-1:0] = '{"FALSE","TRUE","FALSE","TRUE","TRUE","FALSE","TRUE","FALSE"};         
localparam string WREN_CS_OVERRIDE_3 [NUM_HALFBANKS*4-1:0] = '{"FALSE","TRUE","FALSE","TRUE","TRUE","FALSE","TRUE","FALSE"};         
localparam string WREN_CS_OVERRIDE_4 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};         
localparam string WREN_CS_OVERRIDE_5 [NUM_HALFBANKS*4-1:0] = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};         
localparam string WREN_CS_OVERRIDE_6 [NUM_HALFBANKS*4-1:0] = '{"FALSE","TRUE","TRUE","FALSE","FALSE","TRUE","FALSE","TRUE"};         
localparam string WREN_CS_OVERRIDE_7 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};         
localparam [7:0] WR_CTL_MUXSEL [NUM_HALFBANKS*4-1:0] = '{8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000}; 
localparam [7:0] WR_DQ0_MUXSEL [NUM_HALFBANKS*4-1:0] = '{8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000};
localparam [7:0] WR_DQ1_MUXSEL [NUM_HALFBANKS*4-1:0] = '{8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000};
localparam [7:0] WR_EN0_MUXSEL [NUM_HALFBANKS*4-1:0] = '{8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000};
localparam [7:0] WR_EN1_MUXSEL [NUM_HALFBANKS*4-1:0] = '{8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000};

localparam [2:0] CLB_CLK_DBL_DCC  [NUM_HALFBANKS*4-1:0] = '{3'b111,3'b111,3'b111,3'b111,3'b111,3'b111,3'b111,3'b111};
localparam [0:0] FD_NORD [NUM_HALFBANKS*4-1:0] = '{1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1};
localparam string GT_VT_SRC [NUM_HALFBANKS*4-1:0] = '{"EXTERNAL","INTERNAL","EXTERNAL","INTERNAL","INTERNAL","EXTERNAL","INTERNAL","EXTERNAL"};
localparam [2:0] RIU_CLK_DBL_DCC [NUM_HALFBANKS*4-1:0] = '{3'b111,3'b111,3'b111,3'b111,3'b111,3'b111,3'b111,3'b111};
localparam string GT_VT_SRC_OCTAD [NUM_HALFBANKS*4-1:0] = '{"OCTAD2","OCTAD2","OCTAD0","OCTAD0","OCTAD3","OCTAD3","OCTAD1","OCTAD1"};
localparam [3:0] RXOFST_CAL_START [NUM_HALFBANKS*4-1:0]              = '{4'b1111,4'b1111,4'b1111,4'b1111,4'b1111,4'b1111,4'b1111,4'b1111};
localparam [1:0] RXOFST_LIN_SRCH_STEPSIZE [NUM_HALFBANKS*4-1:0]      = '{2'b00,2'b00,2'b00,2'b00,2'b00,2'b00,2'b00,2'b00};
localparam string RXOFST_EXTEND_OFSC_RANGE [NUM_HALFBANKS*4-1:0]     = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam [7:0] RXOFST_THRESHOLD [NUM_HALFBANKS*4-1:0]              = '{8'b00000100,8'b00000100,8'b00000100,8'b00000100,8'b00000100,8'b00000100,8'b00000100,8'b00000100};
localparam [6:0] RXOFST_EXTRANGE_STEPSIZE [NUM_HALFBANKS*4-1:0]      = '{7'b0000100,7'b0000100,7'b0000100,7'b0000100,7'b0000100,7'b0000100,7'b0000100,7'b0000100};
localparam string SEQ_DIS_0 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string SEQ_DIS_1 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string SEQ_DIS_2 [NUM_HALFBANKS*4-1:0] = '{"FALSE","TRUE","FALSE","TRUE","TRUE","FALSE","TRUE","FALSE"};
localparam string SEQ_DIS_3 [NUM_HALFBANKS*4-1:0] = '{"FALSE","TRUE","FALSE","TRUE","TRUE","FALSE","TRUE","FALSE"};
localparam string SEQ_DIS_4 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string SEQ_DIS_5 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string SEQ_DIS_6 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string SEQ_DIS_7 [NUM_HALFBANKS*4-1:0] = '{"FALSE","FALSE","TRUE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string ACC_FAST_LOCK [NUM_HALFBANKS*4-1:0] = '{"DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE"};
localparam string SEQ_HISTROGRAM_MODE [NUM_HALFBANKS*4-1:0]       = '{"DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE"};
localparam string PDL_HISTOGRAM_MODE [NUM_HALFBANKS*4-1:0]        = '{"DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE"};
localparam string LEG_F_HISTO_E [NUM_HALFBANKS*4-1:0]             = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};
localparam string HISTO_NO_RU [NUM_HALFBANKS*4-1:0]               = '{"TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE","TRUE"};
localparam [6:0] HISTO_NPI_NS [NUM_HALFBANKS*4-1:0]               = '{7'h7F,7'h7F,7'h7F,7'h7F,7'h7F,7'h7F,7'h7F,7'h7F};
localparam [12:0] HISTO_DELTA_ADJ [NUM_HALFBANKS*4-1:0]           = '{13'h0,13'h0,13'h0,13'h0,13'h0,13'h0,13'h0,13'h0};
localparam [9:0] HISTO_R0_TH [NUM_HALFBANKS*4-1:0]                = '{10'h200,10'h200,10'h200,10'h200,10'h200,10'h200,10'h200,10'h200};
localparam [9:0] HISTO_R1_TH [NUM_HALFBANKS*4-1:0]                = '{10'h200,10'h200,10'h200,10'h200,10'h200,10'h200,10'h200,10'h200};
localparam [9:0] HISTO_F0_TH [NUM_HALFBANKS*4-1:0]                = '{10'h200,10'h200,10'h200,10'h200,10'h200,10'h200,10'h200,10'h200};
localparam [9:0] HISTO_F1_TH [NUM_HALFBANKS*4-1:0]                = '{10'h200,10'h200,10'h200,10'h200,10'h200,10'h200,10'h200,10'h200};


//cmu attributes
localparam string DMC_APB_SEL_CMU [NUM_HALFBANKS*1-1:0] = '{"TRUE","TRUE"};                      
localparam integer APBCLK_FREQ [NUM_HALFBANKS*1-1:0] = '{300,300};                      
localparam [11:0] ATBMUX_SEL [NUM_HALFBANKS*1-1:0] = '{12'b000000000000,12'b000000000000};                      
localparam string ATB_PATH_SEL [NUM_HALFBANKS*1-1:0] = '{"ATB_PATH_UNUSED","ATB_PATH_UNUSED"};                      
localparam string CALTX_RCAL_EN [NUM_HALFBANKS*1-1:0] = '{"FALSE","FALSE"};                      
localparam [8:0] CALTX_RCAL_VAL [NUM_HALFBANKS*1-1:0] = '{9'h000,9'h000};                      
localparam [2:0] CMU_ADLY_BIAS [NUM_HALFBANKS*1-1:0] = '{3'b000,3'b000};                      
localparam string CMU_APB_CLK_SEL [NUM_HALFBANKS*1-1:0] = '{"APB_DIV_8_CLK","APB_DIV_8_CLK"};                      
localparam [4:0] CMU_CTLE_BIAS [NUM_HALFBANKS*1-1:0] = '{5'b00001,5'b00001};                      
localparam [2:0] CMU_D2C_BIAS [NUM_HALFBANKS*1-1:0] = '{3'b011,3'b011};                      
localparam [10:0] CMU_DFE_BIAS [NUM_HALFBANKS*1-1:0] = '{11'b01010101011,11'b01010101011};                      
localparam [4:0] CMU_LPRXBIAS_SEL [NUM_HALFBANKS*1-1:0] = '{5'b01010,5'b01010};                      
localparam string CMU_NPI_CLK_SEL [NUM_HALFBANKS*1-1:0] = '{"NPI_DIV_4_CLK","NPI_DIV_4_CLK"};                      
localparam [7:0] CMU_RXBIAS_SPARE [NUM_HALFBANKS*1-1:0] = '{8'b00000000,8'b00000000};                      
localparam string CMU_SRCH_ALGORITHM  [NUM_HALFBANKS*1-1:0] = '{"LINEAR","LINEAR"};                      
localparam [4:0] CMU_TXBIAS_SEL [NUM_HALFBANKS*1-1:0] = '{5'b01010,5'b01010};                      
localparam [6:0] CMU_VREF_BIAS [NUM_HALFBANKS*1-1:0] = '{7'b0101101,7'b0101101};                      
localparam [6:0] DCI2LTCH_NCODE [NUM_HALFBANKS*1-1:0] = '{7'b0000000,7'b0000000};                      
localparam [6:0] DCI2LTCH_PCODE [NUM_HALFBANKS*1-1:0] = '{7'b0000000,7'b0000000};                      
localparam string DCIUPDATEMODE [NUM_HALFBANKS*1-1:0] = '{"QUIET","QUIET"};                      
localparam [1:0] DCI_CASCADE_SEL [NUM_HALFBANKS*1-1:0] = '{2'b00,2'b00};                      
localparam string DCI_CONFIG [NUM_HALFBANKS*1-1:0] = '{"FUNCT","FUNCT"};                      
localparam [15:0] DCI_DEBUG_SEL [NUM_HALFBANKS*1-1:0] = '{16'b1000000000000000,16'b1000000000000000};                      
localparam [3:0] DCI_FLTR_CTRL [NUM_HALFBANKS*1-1:0] = '{4'b0000,4'b0000};                      
localparam string DCI_ITER_SEL [NUM_HALFBANKS*1-1:0] = '{"DCI_ITER_8","DCI_ITER_8"};                      
localparam string DCI_LOCK_DIR [NUM_HALFBANKS*1-1:0] = '{"FALSE","FALSE"};                      
localparam [11:0] DCI_SCL_CTRL_N0 [NUM_HALFBANKS*1-1:0] = '{12'b000000000000,12'b000000000000};                      
localparam [11:0] DCI_SCL_CTRL_N1 [NUM_HALFBANKS*1-1:0] = '{12'b000000000000,12'b000000000000};                      
localparam [11:0] DCI_SCL_CTRL_N2 [NUM_HALFBANKS*1-1:0] = '{12'b000000000000,12'b000000000000};                      
localparam [11:0] DCI_SCL_CTRL_N3 [NUM_HALFBANKS*1-1:0] = '{12'b000000000000,12'b000000000000};                      
localparam [11:0] DCI_SCL_CTRL_N4 [NUM_HALFBANKS*1-1:0] = '{12'b000010000000,12'b000010000000};                      
localparam [11:0] DCI_SCL_CTRL_P0 [NUM_HALFBANKS*1-1:0] = '{12'b000000000000,12'b000000000000};                      
localparam [11:0] DCI_SCL_CTRL_P1 [NUM_HALFBANKS*1-1:0] = '{12'b000000000000,12'b000000000000};                      
localparam [11:0] DCI_SCL_CTRL_P2 [NUM_HALFBANKS*1-1:0] = '{12'b000000000000,12'b000000000000};                      
localparam [11:0] DCI_SCL_CTRL_P3 [NUM_HALFBANKS*1-1:0] = '{12'b000000000000,12'b000000000000};                      
localparam [11:0] DCI_SCL_CTRL_P4 [NUM_HALFBANKS*1-1:0] = '{12'b000001110100,12'b000001110100};                      
localparam [5:0] DCI_TYPE [NUM_HALFBANKS*1-1:0] = '{6'b000000,6'b000000};                      
localparam string DEBUG_CALTX_RCAL_EN [NUM_HALFBANKS*1-1:0] = '{"FALSE","FALSE"};                      
localparam [8:0] DEBUG_CALTX_RCAL_VAL [NUM_HALFBANKS*1-1:0] = '{9'h000,9'h000};                      
localparam string DEBUG_DCI_LOCK_DIR [NUM_HALFBANKS*1-1:0] = '{"FALSE","FALSE"};                      
localparam string DEBUG_RCAL_M_OVERRIDE [NUM_HALFBANKS*1-1:0] = '{"FALSE","FALSE"};                      
localparam string DEBUG_VREF_APB_SEL [NUM_HALFBANKS*1-1:0] = '{"FALSE","FALSE"};                      
localparam string DEBUG_VREF_MONITOR [NUM_HALFBANKS*1-1:0] = '{"FALSE","FALSE"};                      
localparam string EN_DCI [NUM_HALFBANKS*1-1:0] = '{"TRUE","TRUE"};                      
localparam string EN_OUT_FLTR [NUM_HALFBANKS*1-1:0] = '{"TRUE","TRUE"};                      
localparam string ISTANDARD [NUM_HALFBANKS*1-1:0] = '{"UNUSED","UNUSED"};                      
localparam string OSTANDARD [NUM_HALFBANKS*1-1:0] = '{"UNUSED","UNUSED"};                      
localparam [8:0] RCAL_BUS [NUM_HALFBANKS*1-1:0] = '{9'h002,9'h002};                      
localparam string RCAL_ITER_SEL [NUM_HALFBANKS*1-1:0] = '{"RCAL_ITER_8","RCAL_ITER_8"};                      
localparam string RCAL_MODE [NUM_HALFBANKS*1-1:0] = '{"RCAL_QUIET","RCAL_QUIET"};                      
localparam string RCAL_M_OVERRIDE [NUM_HALFBANKS*1-1:0] = '{"FALSE","FALSE"};                      
localparam [12:0] RCAL_SCALE [NUM_HALFBANKS*1-1:0] = '{13'h1094,13'h1094};                      
localparam string TST_EN [NUM_HALFBANKS*1-1:0] = '{"FALSE","FALSE"};                      
localparam [9:0] VREF_0P3_CODE [NUM_HALFBANKS*1-1:0] = '{10'b0101010101,10'b0101010101};                      
localparam [9:0] VREF_0P5_CODE [NUM_HALFBANKS*1-1:0] = '{10'b1000000000,10'b1000000000};                      
localparam [9:0] VREF_0P75_CODE [NUM_HALFBANKS*1-1:0] = '{10'b1100000000,10'b1100000000};                      
localparam [9:0] VREF_12P5_CODE [NUM_HALFBANKS*1-1:0] = '{10'b0010000000,10'b0010000000};                      
localparam [9:0] VREF_16P7_CODE [NUM_HALFBANKS*1-1:0] = '{10'b0010101011,10'b0010101011};                      
localparam string VREF_MONITOR [NUM_HALFBANKS*1-1:0] = '{"FALSE","FALSE"};                      
localparam string WAIT_BYPASS [NUM_HALFBANKS*1-1:0] = '{"TRUE","TRUE"};                      
localparam string ANATERM_SEL [NUM_HALFBANKS*1-1:0] = '{"TRUE","TRUE"};                      
localparam [3:0] ANATERM_NVAL [NUM_HALFBANKS*1-1:0] = '{4'b1111,4'b1111};                      
localparam [3:0] ANATERM_PVAL [NUM_HALFBANKS*1-1:0] = '{4'b1111,4'b1111};                      
                                                                                        
//xcvr attributes                                              
localparam string IO_TYPE_M [NUM_HALFBANKS*16-1:0] = '{"OUTPUT","BIDIR","OUTPUT","BIDIR","BIDIR","BIDIR","INPUT","BIDIR","BIDIR","BIDIR","OUTPUT","BIDIR","OUTPUT","BIDIR","INPUT","BIDIR","OUTPUT","BIDIR","INPUT","BIDIR","BIDIR","BIDIR","OUTPUT","BIDIR","OUTPUT","BIDIR","INPUT","BIDIR","BIDIR","BIDIR","OUTPUT","BIDIR"};         
localparam string IO_TYPE_S [NUM_HALFBANKS*16-1:0] = '{"OUTPUT","BIDIR","OUTPUT","BIDIR","OUTPUT","BIDIR","INPUT","BIDIR","OUTPUT","BIDIR","OUTPUT","BIDIR","OUTPUT","BIDIR","INPUT","BIDIR","OUTPUT","BIDIR","INPUT","BIDIR","OUTPUT","BIDIR","OUTPUT","BIDIR","OUTPUT","BIDIR","INPUT","BIDIR","OUTPUT","BIDIR","OUTPUT","BIDIR"};         
localparam string IOB_TYPE_M [NUM_HALFBANKS*16-1:0] = '{"MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER"};         
localparam string IOB_TYPE_S [NUM_HALFBANKS*16-1:0] = '{"MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER","MASTER"};         
localparam string ISTANDARD_M [NUM_HALFBANKS*16-1:0] = '{"UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","LVSTL05_10","LVSTL05_10","DIFF_LVSTL05_10","LVSTL05_10","LVSTL05_10","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","DIFF_LVSTL05_10","LVSTL05_10","UNUSED","LVSTL05_10","DIFF_LVSTL05_10","LVSTL05_10","LVSTL05_10","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","DIFF_LVSTL05_10","LVSTL05_10","LVSTL05_10","LVSTL05_10","UNUSED","LVSTL05_10"};         
localparam string ISTANDARD_S [NUM_HALFBANKS*16-1:0] = '{"UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","UNUSED","LVSTL05_10"};         
localparam string OSTANDARD_M [NUM_HALFBANKS*16-1:0] = '{"DIFF_LVSTL05_10","LVSTL05_10","DIFF_LVSTL05_10","LVSTL05_10","LVSTL05_10","LVSTL05_10","UNUSED","LVSTL05_10","LVSTL05_10","LVSTL05_10","DIFF_LVSTL05_10","LVSTL05_10","LVCMOS10","LVSTL05_10","UNUSED","LVSTL05_10","LVSTL05_10","LVSTL05_10","UNUSED","LVSTL05_10","LVSTL05_10","LVSTL05_10","DIFF_LVSTL05_10","LVSTL05_10","LVSTL05_10","LVSTL05_10","UNUSED","LVSTL05_10","LVSTL05_10","LVSTL05_10","DIFF_LVSTL05_10","LVSTL05_10"};         
localparam string OSTANDARD_S [NUM_HALFBANKS*16-1:0] = '{"UNUSED","LVSTL05_10","UNUSED","LVSTL05_10","LVSTL05_10","LVSTL05_10","UNUSED","LVSTL05_10","LVCMOS10","LVSTL05_10","UNUSED","LVSTL05_10","LVCMOS10","LVSTL05_10","UNUSED","LVSTL05_10","LVSTL05_10","LVSTL05_10","UNUSED","LVSTL05_10","LVSTL05_10","LVSTL05_10","UNUSED","LVSTL05_10","LVSTL05_10","LVSTL05_10","UNUSED","LVSTL05_10","LVSTL05_10","LVSTL05_10","UNUSED","LVSTL05_10"};         
localparam [3:0] DRIVE_M [NUM_HALFBANKS*16-1:0] = '{8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8};     
localparam [3:0] DRIVE_S [NUM_HALFBANKS*16-1:0] = '{8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8};     
localparam string SLEW_M [NUM_HALFBANKS*16-1:0] = '{"FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST"};    
localparam string SLEW_S [NUM_HALFBANKS*16-1:0] = '{"FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST","FAST"};    
localparam string DQS_BIAS_M [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};         
localparam string DQS_BIAS_S [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};         
localparam string DC_BIAS_M [NUM_HALFBANKS*16-1:0] = '{"DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0"};       
localparam string DC_BIAS_S [NUM_HALFBANKS*16-1:0] = '{"DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0","DC_BIAS_0"};       
localparam string OFFSET_CNTRL_M [NUM_HALFBANKS*16-1:0] = '{"CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE"};         
localparam string OFFSET_CNTRL_S [NUM_HALFBANKS*16-1:0] = '{"CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE","CNTRL_NONE"};         
localparam string ODT_M [NUM_HALFBANKS*16-1:0] = '{"RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE"};   
localparam string ODT_S [NUM_HALFBANKS*16-1:0] = '{"RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE","RTT_NONE"};   
localparam string PULLTYPE_M [NUM_HALFBANKS*16-1:0] = '{"PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN"};    
localparam string PULLTYPE_S [NUM_HALFBANKS*16-1:0] = '{"PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN","PULLDOWN"};    
localparam string PRE_EMPHASIS_M [NUM_HALFBANKS*16-1:0] = '{"RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE"};         
localparam string PRE_EMPHASIS_S [NUM_HALFBANKS*16-1:0] = '{"RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE","RDRV_NONE"};         
localparam string OUTPUT_IMPEDANCE_M [NUM_HALFBANKS*16-1:0] = '{"RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE"};          
localparam string OUTPUT_IMPEDANCE_S [NUM_HALFBANKS*16-1:0] = '{"RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE","RDRV_NONE_NONE"};          
localparam string DIFF_TERM [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};   
localparam string DIFF_TERM_ADV [NUM_HALFBANKS*16-1:0] = '{"TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE","TERM_NONE"};    
localparam string LVDS_PRE_EMPHASIS [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};     
localparam string IBUF_DISABLE_0_USED [NUM_HALFBANKS*16-1:0] = '{"T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL"};          
localparam string IBUF_DISABLE_1_USED [NUM_HALFBANKS*16-1:0] = '{"T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL","T_CONTROL"};          
localparam string DYNAMIC_DCI_TS_0 [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};           
localparam string DYNAMIC_DCI_TS_1 [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};          
localparam string PHY2IOB_T_0_USED [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};           
localparam string PHY2IOB_T_1_USED [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};         
localparam [0:0] PR_CONST_DATA_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [0:0] PR_CONST_DATA_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [0:0] PR_CONST_TRI_M [NUM_HALFBANKS*16-1:0] = '{1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1};           
localparam [0:0] PR_CONST_TRI_S [NUM_HALFBANKS*16-1:0] = '{1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1};           
localparam string EN_OMUX [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};      
localparam [0:0] VREF_H1M_PER_OCTAD_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};            
localparam [0:0] VREF_H1M_PER_OCTAD_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [9:0] VREF_H1M_VALUE_M [NUM_HALFBANKS*16-1:0] = '{10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000};            
localparam [9:0] VREF_H1M_VALUE_S [NUM_HALFBANKS*16-1:0] = '{10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000};          
localparam [0:0] VREF_H1P_PER_OCTAD_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};            
localparam [0:0] VREF_H1P_PER_OCTAD_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};         
localparam [9:0] VREF_H1P_VALUE_M [NUM_HALFBANKS*16-1:0] = '{10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000};            
localparam [9:0] VREF_H1P_VALUE_S [NUM_HALFBANKS*16-1:0] = '{10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000,10'b0000000000};            
localparam string DFE_EQ [NUM_HALFBANKS*16-1:0] = '{"DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE"};        
localparam string DFE_INIT [NUM_HALFBANKS*16-1:0] = '{"RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET"};         
localparam string DQS_ANA_DETECTION_M [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};         
localparam string DQS_ANA_DETECTION_S [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};         
localparam string DIFF_IN_PIN_SWAP [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};       
localparam string MIPI_CPHY_PAD [NUM_HALFBANKS*16-1:0] = '{"MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A"};   
localparam string MIPI_ALPRX_EN_M [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};    
localparam string MIPI_ALPRX_EN_S [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};    
localparam [0:0] RX_IGNORE_KEEPER_M [NUM_HALFBANKS*16-1:0] = '{1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1};           
localparam [0:0] RX_IGNORE_KEEPER_S [NUM_HALFBANKS*16-1:0] = '{1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1};           
localparam string CCIO_EN_M [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};    
localparam string CCIO_EN_S [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"}; 
localparam string RX2TX_LOOPBACK_M [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};       
localparam string RX2TX_LOOPBACK_S [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};       
//localparam string RX_CLOCK_ALIGN [NUM_HALFBANKS*16-1:0] = '{"CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR"};      
localparam string CASCADE_IDL [NUM_HALFBANKS*16-1:0] = '{"DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT","DEFAULT"};    
localparam string TX2RX_PREDRV_LOOPBACK_M [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};    
localparam string TX2RX_PREDRV_LOOPBACK_S [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};    
localparam string SA_OFST_CAL [NUM_HALFBANKS*16-1:0] = '{"SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE","SA_OFST_NONE"};   
localparam [5:0] SA_H1ME_OFST_VAL_M [NUM_HALFBANKS*16-1:0] = '{6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000};           
localparam [5:0] SA_H1ME_OFST_VAL_S [NUM_HALFBANKS*16-1:0] = '{6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000};           
localparam [0:0] SA_H1ME_OFST_POL_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [0:0] SA_H1ME_OFST_POL_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [5:0] SA_H1MO_OFST_VAL_M [NUM_HALFBANKS*16-1:0] = '{6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000};           
localparam [5:0] SA_H1MO_OFST_VAL_S [NUM_HALFBANKS*16-1:0] = '{6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000};           
localparam [0:0] SA_H1MO_OFST_POL_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [0:0] SA_H1MO_OFST_POL_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [5:0] SA_H1PE_OFST_VAL_M [NUM_HALFBANKS*16-1:0] = '{6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000};           
localparam [5:0] SA_H1PE_OFST_VAL_S [NUM_HALFBANKS*16-1:0] = '{6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000};           
localparam [0:0] SA_H1PE_OFST_POL_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [0:0] SA_H1PE_OFST_POL_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [5:0] SA_H1PO_OFST_VAL_M [NUM_HALFBANKS*16-1:0] = '{6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000};           
localparam [5:0] SA_H1PO_OFST_VAL_S [NUM_HALFBANKS*16-1:0] = '{6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000};           
localparam [0:0] SA_H1PO_OFST_POL_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [0:0] SA_H1PO_OFST_POL_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam string ADL_EN [NUM_HALFBANKS*16-1:0] = '{"ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE","ADL_NONE"};           
localparam string ADL_OFST_CAL [NUM_HALFBANKS*16-1:0] = '{"ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE","ADL_OFST_NONE"};           
localparam [0:0] ADL_H1ME_OFST_POL_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [0:0] ADL_H1ME_OFST_POL_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [3:0] ADL_H1ME_OFST_VALUE_M [NUM_HALFBANKS*16-1:0] = '{4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000};         
localparam [3:0] ADL_H1ME_OFST_VALUE_S [NUM_HALFBANKS*16-1:0] = '{4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000};         
localparam [0:0] ADL_H1MO_OFST_POL_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};       
localparam [0:0] ADL_H1MO_OFST_POL_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};       
localparam [3:0] ADL_H1MO_OFST_VALUE_M [NUM_HALFBANKS*16-1:0] = '{4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000};         
localparam [3:0] ADL_H1MO_OFST_VALUE_S [NUM_HALFBANKS*16-1:0] = '{4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000};         
localparam [0:0] ADL_H1PE_OFST_POL_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};        
localparam [0:0] ADL_H1PE_OFST_POL_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};        
localparam [3:0] ADL_H1PE_OFST_VALUE_M [NUM_HALFBANKS*16-1:0] = '{4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000};         
localparam [3:0] ADL_H1PE_OFST_VALUE_S [NUM_HALFBANKS*16-1:0] = '{4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000};         
localparam [0:0] ADL_H1PO_OFST_POL_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};        
localparam [0:0] ADL_H1PO_OFST_POL_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};        
localparam [3:0] ADL_H1PO_OFST_VALUE_M [NUM_HALFBANKS*16-1:0] = '{4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000};         
localparam [3:0] ADL_H1PO_OFST_VALUE_S [NUM_HALFBANKS*16-1:0] = '{4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000};         
localparam [5:0] CTLE_H1P_OFST_VAL_M [NUM_HALFBANKS*16-1:0] = '{6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000};  
localparam [5:0] CTLE_H1P_OFST_VAL_S [NUM_HALFBANKS*16-1:0] = '{6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000};  
localparam [0:0] CTLE_H1P_OFST_POL_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [0:0] CTLE_H1P_OFST_POL_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [5:0] CTLE_H1M_OFST_VAL_M [NUM_HALFBANKS*16-1:0] = '{6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000};           
localparam [5:0] CTLE_H1M_OFST_VAL_S [NUM_HALFBANKS*16-1:0] = '{6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000,6'b000000};           
localparam [0:0] CTLE_H1M_OFST_POL_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [0:0] CTLE_H1M_OFST_POL_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};           
localparam [0:0] DFE_H2_NEG_POL_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};       
localparam [0:0] DFE_H2_NEG_POL_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};       
localparam [4:0] DFE_H2_TAP_WEIGHT_M [NUM_HALFBANKS*16-1:0] = '{5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000};           
localparam [4:0] DFE_H2_TAP_WEIGHT_S [NUM_HALFBANKS*16-1:0] = '{5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000};           
localparam [0:0] DFE_H3_NEG_POL_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};       
localparam [0:0] DFE_H3_NEG_POL_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};       
localparam [4:0] DFE_H3_TAP_WEIGHT_M [NUM_HALFBANKS*16-1:0] = '{5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000};           
localparam [4:0] DFE_H3_TAP_WEIGHT_S [NUM_HALFBANKS*16-1:0] = '{5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000,5'b00000};           
localparam [0:0] DFE_H4_NEG_POL_M [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};            
localparam [0:0] DFE_H4_NEG_POL_S [NUM_HALFBANKS*16-1:0] = '{1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0};            
localparam [3:0] DFE_H4_TAP_WEIGHT_M [NUM_HALFBANKS*16-1:0] = '{4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000};           
localparam [3:0] DFE_H4_TAP_WEIGHT_S [NUM_HALFBANKS*16-1:0] = '{4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000,4'b0000};           
localparam string LL_2TO1_MODE_0 [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};        
localparam string LL_2TO1_MODE_1 [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};        
localparam string CTLE_EQ [NUM_HALFBANKS*16-1:0] = '{"CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0","CTLE_EQ_LEVEL0"};    
localparam string CTLE_OFST [NUM_HALFBANKS*16-1:0] = '{"CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE"};     
localparam [31:0] VCCINT_V1 [NUM_HALFBANKS*16-1:0] = '{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0};     
localparam [31:0] VCCINT_V2 [NUM_HALFBANKS*16-1:0] = '{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0};     
localparam [31:0] VCCINT_V3 [NUM_HALFBANKS*16-1:0] = '{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0};     
localparam [31:0] VCCINT_V4 [NUM_HALFBANKS*16-1:0] = '{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0};     
localparam [4:0] PHY2XCV_LATENCY [NUM_HALFBANKS*16-1:0] = '{8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8};            
localparam [1:0] RX_LOAD_DLY [NUM_HALFBANKS*16-1:0] = '{2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01,2'b01};            
localparam string CPHY_TERM_M [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};      
localparam string CPHY_TERM_S [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};      
localparam string CPHY_TERM_ADV [NUM_HALFBANKS*16-1:0] = '{"CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE","CPHY_TERM_NONE"};         
localparam string MIPI_ALPTX_EN_M [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};           
localparam string MIPI_ALPTX_EN_S [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};           
localparam [31:0] VCCAUX_V1P2 [NUM_HALFBANKS*16-1:0] = '{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0};         
localparam [31:0] VCCAUX_V1P35 [NUM_HALFBANKS*16-1:0] = '{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0};         
localparam [31:0] VCCAUX_V1P5 [NUM_HALFBANKS*16-1:0] = '{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0};       
localparam string RIUCLK_DBLR_BYPASS_XCVR [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string TX_INIT_0_XCVR [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};          
localparam string TX_INIT_1_XCVR [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};          
localparam string TX_INIT_T_XCVR [NUM_HALFBANKS*16-1:0] = '{"FALSE","TRUE","FALSE","TRUE","FALSE","TRUE","FALSE","TRUE","FALSE","TRUE","FALSE","TRUE","FALSE","TRUE","FALSE","TRUE","FALSE","TRUE","FALSE","TRUE","FALSE","TRUE","FALSE","TRUE","FALSE","TRUE","FALSE","TRUE","FALSE","TRUE","FALSE","TRUE"};               
localparam string CONTINUOUS_DQS_XCVR [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};          
localparam [7:0] WR_DQ0_MUXSEL_XCVR [NUM_HALFBANKS*16-1:0] = '{8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000};           
localparam [7:0] WR_EN0_MUXSEL_XCVR [NUM_HALFBANKS*16-1:0] = '{8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000};           
localparam [7:0] WR_DQ1_MUXSEL_XCVR [NUM_HALFBANKS*16-1:0] = '{8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000};           
localparam [7:0] WR_EN1_MUXSEL_XCVR [NUM_HALFBANKS*16-1:0] = '{8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000};           
localparam [7:0] WR_CTL_MUXSEL_XCVR [NUM_HALFBANKS*16-1:0] = '{8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000};           
localparam [7:0] RD_CTL_MUXSEL_XCVR [NUM_HALFBANKS*16-1:0] = '{8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000,8'b00000000};           
localparam string ROUTETHRU_0_XCVR [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};          
localparam string ROUTETHRU_1_XCVR [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","TRUE","FALSE","TRUE","FALSE","FALSE","FALSE","FALSE","FALSE","TRUE","FALSE","FALSE","FALSE","TRUE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","TRUE","FALSE","FALSE","FALSE","FALSE","FALSE"};          
localparam [3:0] RX_DATA_WIDTH_XCVR [NUM_HALFBANKS*16-1:0] = '{8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8};           
localparam [3:0] TX_DATA_WIDTH_XCVR [NUM_HALFBANKS*16-1:0] = '{8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8};     
localparam string RX_CLOCK_ALIGN_M [NUM_HALFBANKS*16-1:0] = '{"RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR","DQS_NON_DELAYED","CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","DQS_NON_DELAYED","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","DQS_NON_DELAYED","CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","DQS_NON_DELAYED","CLOCK_CNTR","CLOCK_CNTR","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR"};
localparam string RX_CLOCK_ALIGN_S [NUM_HALFBANKS*16-1:0] = '{"RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR","RX_CLOCK_ALIGN_NONE","CLOCK_CNTR"};
localparam string CTLE_EQ_M [NUM_HALFBANKS*16-1:0] = '{"CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_LEVEL4","CTLE_EQ_LEVEL4","CTLE_EQ_LEVEL5","CTLE_EQ_LEVEL4","CTLE_EQ_LEVEL4","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_LEVEL5","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_LEVEL5","CTLE_EQ_LEVEL4","CTLE_EQ_LEVEL4","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_LEVEL5","CTLE_EQ_LEVEL4","CTLE_EQ_LEVEL4","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4"};
localparam string CTLE_EQ_S [NUM_HALFBANKS*16-1:0] = '{"CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4","CTLE_EQ_NONE","CTLE_EQ_LEVEL4"};
localparam string CTLE_OFST_M [NUM_HALFBANKS*16-1:0] = '{"CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_AUTO","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_AUTO","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_AUTO","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_AUTO","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE"};
localparam string CTLE_OFST_S [NUM_HALFBANKS*16-1:0] = '{"CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE","CTLE_OFST_NONE"};
localparam string SA_OFST_CAL_M [NUM_HALFBANKS*16-1:0] = '{"SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO"};
localparam string SA_OFST_CAL_S [NUM_HALFBANKS*16-1:0] = '{"SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO","SA_OFST_NONE","SA_OFST_AUTO"};
localparam string CASCADE_IDL_M [NUM_HALFBANKS*16-1:0] = '{"UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC"};
localparam string CASCADE_IDL_S [NUM_HALFBANKS*16-1:0] = '{"UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC","UNUSED_CASC"};
localparam string CASCADE_ODL_M [NUM_HALFBANKS*16-1:0] = '{"UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O"};
localparam string CASCADE_ODL_S [NUM_HALFBANKS*16-1:0] = '{"UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O","UNUSED_CASC_O"};
localparam string DFE_EQ_M [NUM_HALFBANKS*16-1:0] = '{"DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE"};
localparam string DFE_EQ_S [NUM_HALFBANKS*16-1:0] = '{"DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE","DFE_NONE"};
localparam string DFE_INIT_M [NUM_HALFBANKS*16-1:0] = '{"RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET"};
localparam string DFE_INIT_S [NUM_HALFBANKS*16-1:0] = '{"RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET","RESET"};
localparam string DIFF_SLAVE_RX_EN [NUM_HALFBANKS*16-1:0] = '{"FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE","FALSE"};
localparam string MIPI_CPHY_PAD_M [NUM_HALFBANKS*16-1:0] = '{"MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A"};
localparam string MIPI_CPHY_PAD_S [NUM_HALFBANKS*16-1:0] = '{"MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A","MIPI_CPHY_PAD_A"};
localparam string RX_GATING [NUM_HALFBANKS*16-1:0] = '{"DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","ENABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","ENABLE","DISABLE","DISABLE","DISABLE","ENABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE","ENABLE","DISABLE","DISABLE","DISABLE","DISABLE","DISABLE"};
localparam string USE_IBUFDISABLE_M [NUM_HALFBANKS*16-1:0] = '{"FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1"};
localparam string USE_IBUFDISABLE_S [NUM_HALFBANKS*16-1:0] = '{"FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1","FALSE_IBUFDIS","TRUE_IBUFDIS_MODE1"};

wire dmc_clk_0;
wire ub_clk_0;
wire dmc_clk_1;
wire ub_clk_1;
wire [5:0] clkoutphy_0;
wire [5:0] clkoutphy_90;
wire crypto_clk_0;
wire crypto_clk_1;

localparam NUM_CTRLR = 1;
wire [NUM_CTRLR*96-1:0] DMC2PHY_WR_DQ0;
wire [NUM_CTRLR*96-1:0] DMC2PHY_WR_DQ1;
wire [NUM_CTRLR*96-1:0] DMC2PHY_WR_DQ2;
wire [NUM_CTRLR*96-1:0] DMC2PHY_WR_DQ3;
wire [NUM_CTRLR*96-1:0] DMC2PHY_WR_DQ4;
wire [NUM_CTRLR*96-1:0] DMC2PHY_WR_DQ5;
wire [NUM_CTRLR*96-1:0] DMC2PHY_WR_DQ6;
wire [NUM_CTRLR*96-1:0] DMC2PHY_WR_DQ7;
wire [NUM_CTRLR*96-1:0] PHY2DMC_RD_DQ0;
wire [NUM_CTRLR*96-1:0] PHY2DMC_RD_DQ1;
wire [NUM_CTRLR*96-1:0] PHY2DMC_RD_DQ2;
wire [NUM_CTRLR*96-1:0] PHY2DMC_RD_DQ3;
wire [NUM_CTRLR*96-1:0] PHY2DMC_RD_DQ4;
wire [NUM_CTRLR*96-1:0] PHY2DMC_RD_DQ5;
wire [NUM_CTRLR*96-1:0] PHY2DMC_RD_DQ6;
wire [NUM_CTRLR*96-1:0] PHY2DMC_RD_DQ7;
wire [NUM_CTRLR*48-1:0] DMC2PHY_RDCS0;
wire [NUM_CTRLR*48-1:0] DMC2PHY_RDCS1;
wire [NUM_CTRLR*48-1:0] DMC2PHY_WRCS0;
wire [NUM_CTRLR*48-1:0] DMC2PHY_WRCS1;
wire [NUM_CTRLR*48-1:0] DMC2PHY_T_B;
wire [NUM_CTRLR*48-1:0] DMC2PHY_RDEN;
wire [NUM_CTRLR*12-1:0] DMC2APB5_RDCLK;
wire [NUM_CTRLR*12-1:0] PHY52DMC_FIFO_EMPTY;
wire [NUM_CTRLR*12-1:0] DMC2PHY5_FIFO_RDEN;

wire [NUM_CTRLR*3*96*8-1:0] nc_dmc_d;
wire [NUM_CTRLR*3*12*8-1:0] nc_dmc2phy_rdcs0;
wire [NUM_CTRLR*3*12*8-1:0] nc_dmc2phy_rdcs1;
wire [NUM_CTRLR*3*12*8-1:0] nc_dmc2phy_rden;
wire [NUM_CTRLR*3*12*8-1:0] nc_dmc2phy_wrcs0;
wire [NUM_CTRLR*3*12*8-1:0] nc_dmc2phy_wrcs1;
wire [NUM_CTRLR*3*12*8-1:0] nc_dmc2phy_wren;
wire [NUM_CTRLR*3*12*2-1:0] nc_dmc2apb5_rdclk;
wire [NUM_CTRLR*3*12*2-1:0] nc_dmc2phy5_fifo_rden;
wire [NUM_CTRLR*3*12*2-1:0] nc_phy52dmc_fifo_empty;

wire [NUM_CTRLR*3*32-1:0] HBW_DMC2PHY_RDCS0;
wire [NUM_CTRLR*3*32-1:0] HBW_DMC2PHY_RDCS1;
wire [NUM_CTRLR*3*32-1:0] HBW_DMC2PHY_WRCS0;
wire [NUM_CTRLR*3*32-1:0] HBW_DMC2PHY_WRCS1;
wire [NUM_CTRLR*3*32-1:0] HBW_DMC2PHY_WREN;
wire [NUM_CTRLR*3*32-1:0] HBW_DMC2PHY_RDEN;
wire [NUM_CTRLR*3*8-1:0] HBW_DMC2APB5_RDCLK;
wire [NUM_CTRLR*3*8-1:0] HBW_DMC2PHY5_FIFO_RDEN;
wire [NUM_CTRLR*3*8-1:0] HBW_PHY52DMC_FIFO_EMPTY;
wire [NUM_CTRLR*3*512-1:0] DMC_D;
wire [NUM_CTRLR*3*512-1:0] DMC_Q;

wire [NUM_CTRLR*3*4-1:0] DMC2PHY5_CLK;
wire [NUM_CTRLR*3*4-1:0] DMC2PHY5_RST;
wire [NUM_CTRLR*3-1:0] PHY52DMC_PD;




OBUF lpddr5_reset_n_obuf (
.O(lpddr5_reset_n),
.I(DMC2PHY_WR_DQ7[40])
);



assign DMC_D[15:0] = {nc_dmc_d[7:0],DMC2PHY_WR_DQ0[7:0]};
assign DMC_D[31:16] = {nc_dmc_d[15:8],DMC2PHY_WR_DQ1[7:0]};
assign DMC_D[47:32] = {nc_dmc_d[23:16],DMC2PHY_WR_DQ2[7:0]};
assign DMC_D[63:48] = {nc_dmc_d[31:24],DMC2PHY_WR_DQ3[7:0]};
assign DMC_D[79:64] = {nc_dmc_d[39:32],DMC2PHY_WR_DQ4[7:0]};
assign DMC_D[95:80] = {nc_dmc_d[47:40],DMC2PHY_WR_DQ5[7:0]};
assign DMC_D[111:96] = {nc_dmc_d[55:48],DMC2PHY_WR_DQ6[7:0]};
assign DMC_D[127:112] = {nc_dmc_d[63:56],DMC2PHY_WR_DQ7[7:0]};
assign DMC_D[143:128] = {nc_dmc_d[71:64],DMC2PHY_WR_DQ0[15:8]};
assign DMC_D[159:144] = {nc_dmc_d[79:72],DMC2PHY_WR_DQ1[15:8]};
assign DMC_D[175:160] = {nc_dmc_d[87:80],DMC2PHY_WR_DQ2[15:8]};
assign DMC_D[191:176] = {nc_dmc_d[95:88],DMC2PHY_WR_DQ3[15:8]};
assign DMC_D[207:192] = {nc_dmc_d[103:96],DMC2PHY_WR_DQ4[15:8]};
assign DMC_D[223:208] = {nc_dmc_d[111:104],DMC2PHY_WR_DQ5[15:8]};
assign DMC_D[239:224] = {nc_dmc_d[119:112],DMC2PHY_WR_DQ6[15:8]};
assign DMC_D[255:240] = {nc_dmc_d[127:120],DMC2PHY_WR_DQ7[15:8]};
assign DMC_D[271:256] = {nc_dmc_d[135:128],DMC2PHY_WR_DQ0[23:16]};
assign DMC_D[287:272] = {nc_dmc_d[143:136],DMC2PHY_WR_DQ1[23:16]};
assign DMC_D[303:288] = {nc_dmc_d[151:144],DMC2PHY_WR_DQ2[23:16]};
assign DMC_D[319:304] = {nc_dmc_d[159:152],DMC2PHY_WR_DQ3[23:16]};
assign DMC_D[335:320] = {nc_dmc_d[167:160],DMC2PHY_WR_DQ4[23:16]};
assign DMC_D[351:336] = {nc_dmc_d[175:168],DMC2PHY_WR_DQ5[23:16]};
assign DMC_D[367:352] = {nc_dmc_d[183:176],DMC2PHY_WR_DQ6[23:16]};
assign DMC_D[383:368] = {nc_dmc_d[191:184],DMC2PHY_WR_DQ7[23:16]};
assign DMC_D[399:384] = {nc_dmc_d[199:192],DMC2PHY_WR_DQ0[31:24]};
assign DMC_D[415:400] = {nc_dmc_d[207:200],DMC2PHY_WR_DQ1[31:24]};
assign DMC_D[431:416] = {nc_dmc_d[215:208],DMC2PHY_WR_DQ2[31:24]};
assign DMC_D[447:432] = {nc_dmc_d[223:216],DMC2PHY_WR_DQ3[31:24]};
assign DMC_D[463:448] = {nc_dmc_d[231:224],DMC2PHY_WR_DQ4[31:24]};
assign DMC_D[479:464] = {nc_dmc_d[239:232],DMC2PHY_WR_DQ5[31:24]};
assign DMC_D[495:480] = {nc_dmc_d[247:240],DMC2PHY_WR_DQ6[31:24]};
assign DMC_D[511:496] = {nc_dmc_d[255:248],DMC2PHY_WR_DQ7[31:24]};
assign DMC_D[527:512] = {nc_dmc_d[263:256],DMC2PHY_WR_DQ0[39:32]};
assign DMC_D[543:528] = {nc_dmc_d[271:264],DMC2PHY_WR_DQ1[39:32]};
assign DMC_D[559:544] = {nc_dmc_d[279:272],DMC2PHY_WR_DQ2[39:32]};
assign DMC_D[575:560] = {nc_dmc_d[287:280],DMC2PHY_WR_DQ3[39:32]};
assign DMC_D[591:576] = {nc_dmc_d[295:288],DMC2PHY_WR_DQ4[39:32]};
assign DMC_D[607:592] = {nc_dmc_d[303:296],DMC2PHY_WR_DQ5[39:32]};
assign DMC_D[623:608] = {nc_dmc_d[311:304],DMC2PHY_WR_DQ6[39:32]};
assign DMC_D[639:624] = {nc_dmc_d[319:312],DMC2PHY_WR_DQ7[39:32]};
assign DMC_D[655:640] = {nc_dmc_d[327:320],DMC2PHY_WR_DQ0[47:40]};
assign DMC_D[671:656] = {nc_dmc_d[335:328],DMC2PHY_WR_DQ1[47:40]};
assign DMC_D[687:672] = {nc_dmc_d[343:336],DMC2PHY_WR_DQ2[47:40]};
assign DMC_D[703:688] = {nc_dmc_d[351:344],DMC2PHY_WR_DQ3[47:40]};
assign DMC_D[719:704] = {nc_dmc_d[359:352],DMC2PHY_WR_DQ4[47:40]};
assign DMC_D[735:720] = {nc_dmc_d[367:360],DMC2PHY_WR_DQ5[47:40]};
assign DMC_D[751:736] = {nc_dmc_d[375:368],DMC2PHY_WR_DQ6[47:40]};
//RESET PORT
assign DMC_D[783:768] = {nc_dmc_d[391:384],DMC2PHY_WR_DQ0[55:48]};
assign DMC_D[799:784] = {nc_dmc_d[399:392],DMC2PHY_WR_DQ1[55:48]};
assign DMC_D[815:800] = {nc_dmc_d[407:400],DMC2PHY_WR_DQ2[55:48]};
assign DMC_D[831:816] = {nc_dmc_d[415:408],DMC2PHY_WR_DQ3[55:48]};
assign DMC_D[847:832] = {nc_dmc_d[423:416],DMC2PHY_WR_DQ4[55:48]};
assign DMC_D[863:848] = {nc_dmc_d[431:424],DMC2PHY_WR_DQ5[55:48]};
assign DMC_D[879:864] = {nc_dmc_d[439:432],DMC2PHY_WR_DQ6[55:48]};
assign DMC_D[895:880] = {nc_dmc_d[447:440],DMC2PHY_WR_DQ7[55:48]};
assign DMC_D[911:896] = {nc_dmc_d[455:448],DMC2PHY_WR_DQ0[63:56]};
assign DMC_D[927:912] = {nc_dmc_d[463:456],DMC2PHY_WR_DQ1[63:56]};
assign DMC_D[943:928] = {nc_dmc_d[471:464],DMC2PHY_WR_DQ2[63:56]};
assign DMC_D[959:944] = {nc_dmc_d[479:472],DMC2PHY_WR_DQ3[63:56]};
assign DMC_D[975:960] = {nc_dmc_d[487:480],DMC2PHY_WR_DQ4[63:56]};
assign DMC_D[991:976] = {nc_dmc_d[495:488],DMC2PHY_WR_DQ5[63:56]};
assign DMC_D[1007:992] = {nc_dmc_d[503:496],DMC2PHY_WR_DQ6[63:56]};
assign DMC_D[1023:1008] = {nc_dmc_d[511:504],DMC2PHY_WR_DQ7[63:56]};

assign PHY2DMC_RD_DQ0[7:0] = DMC_Q[7:0];
assign PHY2DMC_RD_DQ1[7:0] = DMC_Q[23:16];
assign PHY2DMC_RD_DQ2[7:0] = DMC_Q[39:32];
assign PHY2DMC_RD_DQ3[7:0] = DMC_Q[55:48];
assign PHY2DMC_RD_DQ4[7:0] = DMC_Q[71:64];
assign PHY2DMC_RD_DQ5[7:0] = DMC_Q[87:80];
assign PHY2DMC_RD_DQ6[7:0] = DMC_Q[103:96];
assign PHY2DMC_RD_DQ7[7:0] = DMC_Q[119:112];
assign PHY2DMC_RD_DQ0[15:8] = DMC_Q[135:128];
assign PHY2DMC_RD_DQ1[15:8] = DMC_Q[151:144];
assign PHY2DMC_RD_DQ2[15:8] = DMC_Q[167:160];
assign PHY2DMC_RD_DQ3[15:8] = DMC_Q[183:176];
assign PHY2DMC_RD_DQ4[15:8] = DMC_Q[199:192];
assign PHY2DMC_RD_DQ5[15:8] = DMC_Q[215:208];
assign PHY2DMC_RD_DQ6[15:8] = DMC_Q[231:224];
assign PHY2DMC_RD_DQ7[15:8] = DMC_Q[247:240];
assign PHY2DMC_RD_DQ0[23:16] = DMC_Q[263:256];
assign PHY2DMC_RD_DQ1[23:16] = DMC_Q[279:272];
assign PHY2DMC_RD_DQ2[23:16] = DMC_Q[295:288];
assign PHY2DMC_RD_DQ3[23:16] = DMC_Q[311:304];
assign PHY2DMC_RD_DQ4[23:16] = DMC_Q[327:320];
assign PHY2DMC_RD_DQ5[23:16] = DMC_Q[343:336];
assign PHY2DMC_RD_DQ6[23:16] = DMC_Q[359:352];
assign PHY2DMC_RD_DQ7[23:16] = DMC_Q[375:368];
assign PHY2DMC_RD_DQ0[31:24] = DMC_Q[391:384];
assign PHY2DMC_RD_DQ1[31:24] = DMC_Q[407:400];
assign PHY2DMC_RD_DQ2[31:24] = DMC_Q[423:416];
assign PHY2DMC_RD_DQ3[31:24] = DMC_Q[439:432];
assign PHY2DMC_RD_DQ4[31:24] = DMC_Q[455:448];
assign PHY2DMC_RD_DQ5[31:24] = DMC_Q[471:464];
assign PHY2DMC_RD_DQ6[31:24] = DMC_Q[487:480];
assign PHY2DMC_RD_DQ7[31:24] = DMC_Q[503:496];
assign PHY2DMC_RD_DQ0[39:32] = DMC_Q[519:512];
assign PHY2DMC_RD_DQ1[39:32] = DMC_Q[535:528];
assign PHY2DMC_RD_DQ2[39:32] = DMC_Q[551:544];
assign PHY2DMC_RD_DQ3[39:32] = DMC_Q[567:560];
assign PHY2DMC_RD_DQ4[39:32] = DMC_Q[583:576];
assign PHY2DMC_RD_DQ5[39:32] = DMC_Q[599:592];
assign PHY2DMC_RD_DQ6[39:32] = DMC_Q[615:608];
assign PHY2DMC_RD_DQ7[39:32] = DMC_Q[631:624];
assign PHY2DMC_RD_DQ0[47:40] = DMC_Q[647:640];
assign PHY2DMC_RD_DQ1[47:40] = DMC_Q[663:656];
assign PHY2DMC_RD_DQ2[47:40] = DMC_Q[679:672];
assign PHY2DMC_RD_DQ3[47:40] = DMC_Q[695:688];
assign PHY2DMC_RD_DQ4[47:40] = DMC_Q[711:704];
assign PHY2DMC_RD_DQ5[47:40] = DMC_Q[727:720];
assign PHY2DMC_RD_DQ6[47:40] = DMC_Q[743:736];
assign PHY2DMC_RD_DQ7[47:40] = DMC_Q[759:752];
assign PHY2DMC_RD_DQ0[55:48] = DMC_Q[775:768];
assign PHY2DMC_RD_DQ1[55:48] = DMC_Q[791:784];
assign PHY2DMC_RD_DQ2[55:48] = DMC_Q[807:800];
assign PHY2DMC_RD_DQ3[55:48] = DMC_Q[823:816];
assign PHY2DMC_RD_DQ4[55:48] = DMC_Q[839:832];
assign PHY2DMC_RD_DQ5[55:48] = DMC_Q[855:848];
assign PHY2DMC_RD_DQ6[55:48] = DMC_Q[871:864];
assign PHY2DMC_RD_DQ7[55:48] = DMC_Q[887:880];
assign PHY2DMC_RD_DQ0[63:56] = DMC_Q[903:896];
assign PHY2DMC_RD_DQ1[63:56] = DMC_Q[919:912];
assign PHY2DMC_RD_DQ2[63:56] = DMC_Q[935:928];
assign PHY2DMC_RD_DQ3[63:56] = DMC_Q[951:944];
assign PHY2DMC_RD_DQ4[63:56] = DMC_Q[967:960];
assign PHY2DMC_RD_DQ5[63:56] = DMC_Q[983:976];
assign PHY2DMC_RD_DQ6[63:56] = DMC_Q[999:992];
assign PHY2DMC_RD_DQ7[63:56] = DMC_Q[1015:1008];

assign HBW_DMC2PHY_RDCS0[7:0] = {nc_dmc2phy_rdcs0[3:0],DMC2PHY_RDCS0[3:0]};
assign HBW_DMC2PHY_RDCS1[7:0] = {nc_dmc2phy_rdcs1[3:0],DMC2PHY_RDCS1[3:0]};
assign HBW_DMC2PHY_RDEN[7:0] = {nc_dmc2phy_rden[3:0],DMC2PHY_RDEN[3:0]};
assign HBW_DMC2PHY_WRCS0[7:0] = {nc_dmc2phy_wrcs0[3:0],DMC2PHY_WRCS0[3:0]};
assign HBW_DMC2PHY_WRCS1[7:0] = {nc_dmc2phy_wrcs1[3:0],DMC2PHY_WRCS1[3:0]};
assign HBW_DMC2PHY_WREN[7:0] = {nc_dmc2phy_wren[3:0],DMC2PHY_T_B[3:0]};
assign HBW_DMC2APB5_RDCLK[1:0] = {nc_dmc2apb5_rdclk[0],DMC2APB5_RDCLK[0]};
assign HBW_DMC2PHY5_FIFO_RDEN[1:0] = {nc_dmc2phy5_fifo_rden[0],DMC2PHY5_FIFO_RDEN[0]};
assign HBW_PHY52DMC_FIFO_EMPTY[1:0] = {nc_phy52dmc_fifo_empty[0],PHY52DMC_FIFO_EMPTY[0]};

assign HBW_DMC2PHY_RDCS0[15:8] = {nc_dmc2phy_rdcs0[7:4],DMC2PHY_RDCS0[7:4]};
assign HBW_DMC2PHY_RDCS1[15:8] = {nc_dmc2phy_rdcs1[7:4],DMC2PHY_RDCS1[7:4]};
assign HBW_DMC2PHY_RDEN[15:8] = {nc_dmc2phy_rden[7:4],DMC2PHY_RDEN[7:4]};
assign HBW_DMC2PHY_WRCS0[15:8] = {nc_dmc2phy_wrcs0[7:4],DMC2PHY_WRCS0[7:4]};
assign HBW_DMC2PHY_WRCS1[15:8] = {nc_dmc2phy_wrcs1[7:4],DMC2PHY_WRCS1[7:4]};
assign HBW_DMC2PHY_WREN[15:8] = {nc_dmc2phy_wren[7:4],DMC2PHY_T_B[7:4]};
assign HBW_DMC2APB5_RDCLK[3:2] = {nc_dmc2apb5_rdclk[1],DMC2APB5_RDCLK[1]};
assign HBW_DMC2PHY5_FIFO_RDEN[3:2] = {nc_dmc2phy5_fifo_rden[1],DMC2PHY5_FIFO_RDEN[1]};
assign HBW_PHY52DMC_FIFO_EMPTY[3:2] = {nc_phy52dmc_fifo_empty[1],PHY52DMC_FIFO_EMPTY[1]};

assign HBW_DMC2PHY_RDCS0[23:16] = {nc_dmc2phy_rdcs0[11:8],DMC2PHY_RDCS0[11:8]};
assign HBW_DMC2PHY_RDCS1[23:16] = {nc_dmc2phy_rdcs1[11:8],DMC2PHY_RDCS1[11:8]};
assign HBW_DMC2PHY_RDEN[23:16] = {nc_dmc2phy_rden[11:8],DMC2PHY_RDEN[11:8]};
assign HBW_DMC2PHY_WRCS0[23:16] = {nc_dmc2phy_wrcs0[11:8],DMC2PHY_WRCS0[11:8]};
assign HBW_DMC2PHY_WRCS1[23:16] = {nc_dmc2phy_wrcs1[11:8],DMC2PHY_WRCS1[11:8]};
assign HBW_DMC2PHY_WREN[23:16] = {nc_dmc2phy_wren[11:8],DMC2PHY_T_B[11:8]};
assign HBW_DMC2APB5_RDCLK[5:4] = {nc_dmc2apb5_rdclk[2],DMC2APB5_RDCLK[2]};
assign HBW_DMC2PHY5_FIFO_RDEN[5:4] = {nc_dmc2phy5_fifo_rden[2],DMC2PHY5_FIFO_RDEN[2]};
assign HBW_PHY52DMC_FIFO_EMPTY[5:4] = {nc_phy52dmc_fifo_empty[2],PHY52DMC_FIFO_EMPTY[2]};

assign HBW_DMC2PHY_RDCS0[31:24] = {nc_dmc2phy_rdcs0[15:12],DMC2PHY_RDCS0[15:12]};
assign HBW_DMC2PHY_RDCS1[31:24] = {nc_dmc2phy_rdcs1[15:12],DMC2PHY_RDCS1[15:12]};
assign HBW_DMC2PHY_RDEN[31:24] = {nc_dmc2phy_rden[15:12],DMC2PHY_RDEN[15:12]};
assign HBW_DMC2PHY_WRCS0[31:24] = {nc_dmc2phy_wrcs0[15:12],DMC2PHY_WRCS0[15:12]};
assign HBW_DMC2PHY_WRCS1[31:24] = {nc_dmc2phy_wrcs1[15:12],DMC2PHY_WRCS1[15:12]};
assign HBW_DMC2PHY_WREN[31:24] = {nc_dmc2phy_wren[15:12],DMC2PHY_T_B[15:12]};
assign HBW_DMC2APB5_RDCLK[7:6] = {nc_dmc2apb5_rdclk[3],DMC2APB5_RDCLK[3]};
assign HBW_DMC2PHY5_FIFO_RDEN[7:6] = {nc_dmc2phy5_fifo_rden[3],DMC2PHY5_FIFO_RDEN[3]};
assign HBW_PHY52DMC_FIFO_EMPTY[7:6] = {nc_phy52dmc_fifo_empty[3],PHY52DMC_FIFO_EMPTY[3]};

assign HBW_DMC2PHY_RDCS0[39:32] = {nc_dmc2phy_rdcs0[19:16],DMC2PHY_RDCS0[19:16]};
assign HBW_DMC2PHY_RDCS1[39:32] = {nc_dmc2phy_rdcs1[19:16],DMC2PHY_RDCS1[19:16]};
assign HBW_DMC2PHY_RDEN[39:32] = {nc_dmc2phy_rden[19:16],DMC2PHY_RDEN[19:16]};
assign HBW_DMC2PHY_WRCS0[39:32] = {nc_dmc2phy_wrcs0[19:16],DMC2PHY_WRCS0[19:16]};
assign HBW_DMC2PHY_WRCS1[39:32] = {nc_dmc2phy_wrcs1[19:16],DMC2PHY_WRCS1[19:16]};
assign HBW_DMC2PHY_WREN[39:32] = {nc_dmc2phy_wren[19:16],DMC2PHY_T_B[19:16]};
assign HBW_DMC2APB5_RDCLK[9:8] = {nc_dmc2apb5_rdclk[4],DMC2APB5_RDCLK[4]};
assign HBW_DMC2PHY5_FIFO_RDEN[9:8] = {nc_dmc2phy5_fifo_rden[4],DMC2PHY5_FIFO_RDEN[4]};
assign HBW_PHY52DMC_FIFO_EMPTY[9:8] = {nc_phy52dmc_fifo_empty[4],PHY52DMC_FIFO_EMPTY[4]};

assign HBW_DMC2PHY_RDCS0[47:40] = {nc_dmc2phy_rdcs0[23:20],DMC2PHY_RDCS0[23:20]};
assign HBW_DMC2PHY_RDCS1[47:40] = {nc_dmc2phy_rdcs1[23:20],DMC2PHY_RDCS1[23:20]};
assign HBW_DMC2PHY_RDEN[47:40] = {nc_dmc2phy_rden[23:20],DMC2PHY_RDEN[23:20]};
assign HBW_DMC2PHY_WRCS0[47:40] = {nc_dmc2phy_wrcs0[23:20],DMC2PHY_WRCS0[23:20]};
assign HBW_DMC2PHY_WRCS1[47:40] = {nc_dmc2phy_wrcs1[23:20],DMC2PHY_WRCS1[23:20]};
assign HBW_DMC2PHY_WREN[47:40] = {nc_dmc2phy_wren[23:20],DMC2PHY_T_B[23:20]};
assign HBW_DMC2APB5_RDCLK[11:10] = {nc_dmc2apb5_rdclk[5],DMC2APB5_RDCLK[5]};
assign HBW_DMC2PHY5_FIFO_RDEN[11:10] = {nc_dmc2phy5_fifo_rden[5],DMC2PHY5_FIFO_RDEN[5]};
assign HBW_PHY52DMC_FIFO_EMPTY[11:10] = {nc_phy52dmc_fifo_empty[5],PHY52DMC_FIFO_EMPTY[5]};

assign HBW_DMC2PHY_RDCS0[55:48] = {nc_dmc2phy_rdcs0[27:24],DMC2PHY_RDCS0[27:24]};
assign HBW_DMC2PHY_RDCS1[55:48] = {nc_dmc2phy_rdcs1[27:24],DMC2PHY_RDCS1[27:24]};
assign HBW_DMC2PHY_RDEN[55:48] = {nc_dmc2phy_rden[27:24],DMC2PHY_RDEN[27:24]};
assign HBW_DMC2PHY_WRCS0[55:48] = {nc_dmc2phy_wrcs0[27:24],DMC2PHY_WRCS0[27:24]};
assign HBW_DMC2PHY_WRCS1[55:48] = {nc_dmc2phy_wrcs1[27:24],DMC2PHY_WRCS1[27:24]};
assign HBW_DMC2PHY_WREN[55:48] = {nc_dmc2phy_wren[27:24],DMC2PHY_T_B[27:24]};
assign HBW_DMC2APB5_RDCLK[13:12] = {nc_dmc2apb5_rdclk[6],DMC2APB5_RDCLK[6]};
assign HBW_DMC2PHY5_FIFO_RDEN[13:12] = {nc_dmc2phy5_fifo_rden[6],DMC2PHY5_FIFO_RDEN[6]};
assign HBW_PHY52DMC_FIFO_EMPTY[13:12] = {nc_phy52dmc_fifo_empty[6],PHY52DMC_FIFO_EMPTY[6]};

assign HBW_DMC2PHY_RDCS0[63:56] = {nc_dmc2phy_rdcs0[31:28],DMC2PHY_RDCS0[31:28]};
assign HBW_DMC2PHY_RDCS1[63:56] = {nc_dmc2phy_rdcs1[31:28],DMC2PHY_RDCS1[31:28]};
assign HBW_DMC2PHY_RDEN[63:56] = {nc_dmc2phy_rden[31:28],DMC2PHY_RDEN[31:28]};
assign HBW_DMC2PHY_WRCS0[63:56] = {nc_dmc2phy_wrcs0[31:28],DMC2PHY_WRCS0[31:28]};
assign HBW_DMC2PHY_WRCS1[63:56] = {nc_dmc2phy_wrcs1[31:28],DMC2PHY_WRCS1[31:28]};
assign HBW_DMC2PHY_WREN[63:56] = {nc_dmc2phy_wren[31:28],DMC2PHY_T_B[31:28]};
assign HBW_DMC2APB5_RDCLK[15:14] = {nc_dmc2apb5_rdclk[7],DMC2APB5_RDCLK[7]};
assign HBW_DMC2PHY5_FIFO_RDEN[15:14] = {nc_dmc2phy5_fifo_rden[7],DMC2PHY5_FIFO_RDEN[7]};
assign HBW_PHY52DMC_FIFO_EMPTY[15:14] = {nc_phy52dmc_fifo_empty[7],PHY52DMC_FIFO_EMPTY[7]};

assign HBW_DMC2PHY_RDCS0[71:64] = {nc_dmc2phy_rdcs0[35:32],DMC2PHY_RDCS0[35:32]};
assign HBW_DMC2PHY_RDCS1[71:64] = {nc_dmc2phy_rdcs1[35:32],DMC2PHY_RDCS1[35:32]};
assign HBW_DMC2PHY_RDEN[71:64] = {nc_dmc2phy_rden[35:32],DMC2PHY_RDEN[35:32]};
assign HBW_DMC2PHY_WRCS0[71:64] = {nc_dmc2phy_wrcs0[35:32],DMC2PHY_WRCS0[35:32]};
assign HBW_DMC2PHY_WRCS1[71:64] = {nc_dmc2phy_wrcs1[35:32],DMC2PHY_WRCS1[35:32]};
assign HBW_DMC2PHY_WREN[71:64] = {nc_dmc2phy_wren[35:32],DMC2PHY_T_B[35:32]};
assign HBW_DMC2APB5_RDCLK[17:16] = {nc_dmc2apb5_rdclk[8],DMC2APB5_RDCLK[8]};
assign HBW_DMC2PHY5_FIFO_RDEN[17:16] = {nc_dmc2phy5_fifo_rden[8],DMC2PHY5_FIFO_RDEN[8]};
assign HBW_PHY52DMC_FIFO_EMPTY[17:16] = {nc_phy52dmc_fifo_empty[8],PHY52DMC_FIFO_EMPTY[8]};

assign HBW_DMC2PHY_RDCS0[79:72] = {nc_dmc2phy_rdcs0[39:36],DMC2PHY_RDCS0[39:36]};
assign HBW_DMC2PHY_RDCS1[79:72] = {nc_dmc2phy_rdcs1[39:36],DMC2PHY_RDCS1[39:36]};
assign HBW_DMC2PHY_RDEN[79:72] = {nc_dmc2phy_rden[39:36],DMC2PHY_RDEN[39:36]};
assign HBW_DMC2PHY_WRCS0[79:72] = {nc_dmc2phy_wrcs0[39:36],DMC2PHY_WRCS0[39:36]};
assign HBW_DMC2PHY_WRCS1[79:72] = {nc_dmc2phy_wrcs1[39:36],DMC2PHY_WRCS1[39:36]};
assign HBW_DMC2PHY_WREN[79:72] = {nc_dmc2phy_wren[39:36],DMC2PHY_T_B[39:36]};
assign HBW_DMC2APB5_RDCLK[19:18] = {nc_dmc2apb5_rdclk[9],DMC2APB5_RDCLK[9]};
assign HBW_DMC2PHY5_FIFO_RDEN[19:18] = {nc_dmc2phy5_fifo_rden[9],DMC2PHY5_FIFO_RDEN[9]};
assign HBW_PHY52DMC_FIFO_EMPTY[19:18] = {nc_phy52dmc_fifo_empty[9],PHY52DMC_FIFO_EMPTY[9]};

assign HBW_DMC2PHY_RDCS0[87:80] = {nc_dmc2phy_rdcs0[43:40],DMC2PHY_RDCS0[43:40]};
assign HBW_DMC2PHY_RDCS1[87:80] = {nc_dmc2phy_rdcs1[43:40],DMC2PHY_RDCS1[43:40]};
assign HBW_DMC2PHY_RDEN[87:80] = {nc_dmc2phy_rden[43:40],DMC2PHY_RDEN[43:40]};
assign HBW_DMC2PHY_WRCS0[87:80] = {nc_dmc2phy_wrcs0[43:40],DMC2PHY_WRCS0[43:40]};
assign HBW_DMC2PHY_WRCS1[87:80] = {nc_dmc2phy_wrcs1[43:40],DMC2PHY_WRCS1[43:40]};
assign HBW_DMC2PHY_WREN[87:80] = {nc_dmc2phy_wren[43:40],DMC2PHY_T_B[43:40]};
assign HBW_DMC2APB5_RDCLK[21:20] = {nc_dmc2apb5_rdclk[10],DMC2APB5_RDCLK[10]};
assign HBW_DMC2PHY5_FIFO_RDEN[21:20] = {nc_dmc2phy5_fifo_rden[10],DMC2PHY5_FIFO_RDEN[10]};
assign HBW_PHY52DMC_FIFO_EMPTY[21:20] = {nc_phy52dmc_fifo_empty[10],PHY52DMC_FIFO_EMPTY[10]};

assign HBW_DMC2PHY_RDCS0[95:88] = {nc_dmc2phy_rdcs0[47:44],DMC2PHY_RDCS0[47:44]};
assign HBW_DMC2PHY_RDCS1[95:88] = {nc_dmc2phy_rdcs1[47:44],DMC2PHY_RDCS1[47:44]};
assign HBW_DMC2PHY_RDEN[95:88] = {nc_dmc2phy_rden[47:44],DMC2PHY_RDEN[47:44]};
assign HBW_DMC2PHY_WRCS0[95:88] = {nc_dmc2phy_wrcs0[47:44],DMC2PHY_WRCS0[47:44]};
assign HBW_DMC2PHY_WRCS1[95:88] = {nc_dmc2phy_wrcs1[47:44],DMC2PHY_WRCS1[47:44]};
assign HBW_DMC2PHY_WREN[95:88] = {nc_dmc2phy_wren[47:44],DMC2PHY_T_B[47:44]};
assign HBW_DMC2APB5_RDCLK[23:22] = {nc_dmc2apb5_rdclk[11],DMC2APB5_RDCLK[11]};
assign HBW_DMC2PHY5_FIFO_RDEN[23:22] = {nc_dmc2phy5_fifo_rden[11],DMC2PHY5_FIFO_RDEN[11]};
assign HBW_PHY52DMC_FIFO_EMPTY[23:22] = {nc_phy52dmc_fifo_empty[11],PHY52DMC_FIFO_EMPTY[11]};





wire [32*NUM_HALFBANKS-1:0] unused; //IOB Unused
wire [16*NUM_HALFBANKS-1:0] unused_0; //IOB Unused
wire [16*NUM_HALFBANKS-1:0] unused_1; //IOB Unused
wire [4:0]  pclk_bank0;
wire [4:0]  presetn_bank0;
wire [4:0]  psel_bank0;
wire [4:0]  penable_bank0;
wire [4:0]  pready_bank0;
wire [49:0] paddr_bank0;
wire [4:0]  pwrite_bank0;
wire [79:0] pwdata_bank0;
wire [79:0] prdata_bank0;
wire [4:0]  pslverr_bank0;
wire [4:0]  pclk_bank1;
wire [4:0]  presetn_bank1;
wire [4:0]  psel_bank1;
wire [4:0]  penable_bank1;
wire [4:0]  pready_bank1;
wire [49:0] paddr_bank1;
wire [4:0]  pwrite_bank1;
wire [79:0] pwdata_bank1;
wire [79:0] prdata_bank1;
wire [4:0]  pslverr_bank1;
`ifndef SIMULATION_MODE
x5phio_hb_wrapper #(
 .OCTAD_EN (OCTAD_EN[3:0])
,.XCVR_EN (XCVR_EN[15:0])
,.STROBE_LOC (STROBE_LOC[3:0])
,.CLOCK_MODE (CLOCK_MODE[3:0])
,.IOB_EN (IOB_EN[31:0])
,.IOB_TYPE (IOB_TYPE[31:0])
,.APBCLK_FREQ (APBCLK_FREQ[0])
,.CAL_DQS_SRC (CAL_DQS_SRC[3:0])
,.CAL_REFCLK_EN (CAL_REFCLK_EN[3:0])
,.CAL_VT_OFST_C (CAL_VT_OFST_C[3:0])
,.CAL_VT_OFST_EN (CAL_VT_OFST_EN[3:0])
,.CAL_VT_OFST_M0 (CAL_VT_OFST_M0[3:0])
,.CAL_VT_OFST_M1 (CAL_VT_OFST_M1[3:0])
,.CAL_VT_SRC (CAL_VT_SRC[3:0])
,.CLOCK_FREQ (CLOCK_FREQ[3:0])
,.CONTINUOUS_DQS (CONTINUOUS_DQS[3:0])
,.CPHY_ALP_RX_EN (CPHY_ALP_RX_EN[3:0])
,.CPHY_RX_EN_0 (CPHY_RX_EN_0[3:0])
,.CPHY_RX_EN_1 (CPHY_RX_EN_1[3:0])
,.CPHY_TX_EN_0 (CPHY_TX_EN_0[3:0])
,.CPHY_TX_EN_1 (CPHY_TX_EN_1[3:0])
,.CTLE_OFST_CAL_0 (CTLE_OFST_CAL_0[3:0])
,.CTLE_OFST_CAL_1 (CTLE_OFST_CAL_1[3:0])
,.CTLE_OFST_CAL_2 (CTLE_OFST_CAL_2[3:0])
,.CTLE_OFST_CAL_3 (CTLE_OFST_CAL_3[3:0])
,.CTLE_OFST_CAL_4 (CTLE_OFST_CAL_4[3:0])
,.CTLE_OFST_CAL_5 (CTLE_OFST_CAL_5[3:0])
,.CTLE_OFST_CAL_6 (CTLE_OFST_CAL_6[3:0])
,.CTLE_OFST_CAL_7 (CTLE_OFST_CAL_7[3:0])
,.DIS_IDLY_VT_TRACK (DIS_IDLY_VT_TRACK[3:0])
,.DIS_ODLY_VT_TRACK (DIS_ODLY_VT_TRACK[3:0])
,.DIS_QDLY_VT_TRACK (DIS_QDLY_VT_TRACK[3:0])
,.DMC_APB_SEL (DMC_APB_SEL[3:0])
,.DMC_BIT_SEL_0 (DMC_BIT_SEL_0[3:0])
,.DMC_BIT_SEL_1 (DMC_BIT_SEL_1[3:0])
,.DMC_BIT_SEL_2 (DMC_BIT_SEL_2[3:0])
,.DMC_BIT_SEL_3 (DMC_BIT_SEL_3[3:0])
,.DMC_BIT_SEL_4 (DMC_BIT_SEL_4[3:0])
,.DMC_BIT_SEL_5 (DMC_BIT_SEL_5[3:0])
,.DMC_BIT_SEL_6 (DMC_BIT_SEL_6[3:0])
,.DMC_BIT_SEL_7 (DMC_BIT_SEL_7[3:0])
,.DMC_CTL_SEL (DMC_CTL_SEL[3:0])
,.DPHY_TX_EN_0 (DPHY_TX_EN_0[3:0])
,.DPHY_RX_EN_0 (DPHY_RX_EN_0[3:0])
,.DPHY_TX_EN_1 (DPHY_TX_EN_1[3:0])
,.DPHY_RX_EN_1 (DPHY_RX_EN_1[3:0])
,.DPHY_TX_EN_2 (DPHY_TX_EN_2[3:0])
,.DPHY_RX_EN_2 (DPHY_RX_EN_2[3:0])
,.DPHY_TX_EN_3 (DPHY_TX_EN_3[3:0])
,.DPHY_RX_EN_3 (DPHY_RX_EN_3[3:0])
,.EN_CK90_CAL (EN_CK90_CAL[3:0])
,.EN_DCC_CAL (EN_DCC_CAL[3:0])
,.EN_DYN_DLY_MODE (EN_DYN_DLY_MODE[3:0])
,.EN_FIX_DELAY_CAL (EN_FIX_DELAY_CAL[3:0])
,.EN_PRIMARY_DLL_CAL (EN_PRIMARY_DLL_CAL[3:0])
,.EN_SEQ_CAL (EN_SEQ_CAL[3:0])
,.IBUF_DIS_EXT_SRC_0 (IBUF_DIS_EXT_SRC_0[3:0])
,.IBUF_DIS_EXT_SRC_1 (IBUF_DIS_EXT_SRC_1[3:0])
,.IBUF_DIS_EXT_SRC_2 (IBUF_DIS_EXT_SRC_2[3:0])
,.IBUF_DIS_EXT_SRC_3 (IBUF_DIS_EXT_SRC_3[3:0])
,.IBUF_DIS_EXT_SRC_4 (IBUF_DIS_EXT_SRC_4[3:0])
,.IBUF_DIS_EXT_SRC_5 (IBUF_DIS_EXT_SRC_5[3:0])
,.IBUF_DIS_EXT_SRC_6 (IBUF_DIS_EXT_SRC_6[3:0])
,.IBUF_DIS_EXT_SRC_7 (IBUF_DIS_EXT_SRC_7[3:0])
,.IBUF_DIS_SRC_0 (IBUF_DIS_SRC_0[3:0])
,.IBUF_DIS_SRC_1 (IBUF_DIS_SRC_1[3:0])
,.IBUF_DIS_SRC_2 (IBUF_DIS_SRC_2[3:0])
,.IBUF_DIS_SRC_3 (IBUF_DIS_SRC_3[3:0])
,.IBUF_DIS_SRC_4 (IBUF_DIS_SRC_4[3:0])
,.IBUF_DIS_SRC_5 (IBUF_DIS_SRC_5[3:0])
,.IBUF_DIS_SRC_6 (IBUF_DIS_SRC_6[3:0])
,.IBUF_DIS_SRC_7 (IBUF_DIS_SRC_7[3:0])
,.MUX2RDP_CLK_SEL (MUX2RDP_CLK_SEL[3:0])
,.NPI2APB_CLK_SEL (NPI2APB_CLK_SEL[3:0])
,.NPI_FD_NORD (NPI_FD_NORD[3:0])
,.NQTR_DELAY_VALUE_0 (NQTR_DELAY_VALUE_0[3:0])
,.NQTR_DELAY_VALUE_1 (NQTR_DELAY_VALUE_1[3:0])
,.NQTR_DELAY_VALUE_2 (NQTR_DELAY_VALUE_2[3:0])
,.NQTR_DELAY_VALUE_3 (NQTR_DELAY_VALUE_3[3:0])
,.NQTR_DELAY_VALUE_4 (NQTR_DELAY_VALUE_4[3:0])
,.NQTR_DELAY_VALUE_5 (NQTR_DELAY_VALUE_5[3:0])
,.NQTR_DELAY_VALUE_6 (NQTR_DELAY_VALUE_6[3:0])
,.NQTR_DELAY_VALUE_7 (NQTR_DELAY_VALUE_7[3:0])
,.ODT_SRC_0 (ODT_SRC_0[3:0])
,.ODT_SRC_1 (ODT_SRC_1[3:0])
,.ODT_SRC_2 (ODT_SRC_2[3:0])
,.ODT_SRC_3 (ODT_SRC_3[3:0])
,.ODT_SRC_4 (ODT_SRC_4[3:0])
,.ODT_SRC_5 (ODT_SRC_5[3:0])
,.ODT_SRC_6 (ODT_SRC_6[3:0])
,.ODT_SRC_7 (ODT_SRC_7[3:0])
,.O_DELAY_VALUE_0 (O_DELAY_VALUE_0[3:0])
,.O_DELAY_VALUE_1 (O_DELAY_VALUE_1[3:0])
,.O_DELAY_VALUE_2 (O_DELAY_VALUE_2[3:0])
,.O_DELAY_VALUE_3 (O_DELAY_VALUE_3[3:0])
,.O_DELAY_VALUE_4 (O_DELAY_VALUE_4[3:0])
,.O_DELAY_VALUE_5 (O_DELAY_VALUE_5[3:0])
,.O_DELAY_VALUE_6 (O_DELAY_VALUE_6[3:0])
,.O_DELAY_VALUE_7 (O_DELAY_VALUE_7[3:0])
,.PDL_CASCADE (PDL_CASCADE[3:0])
,.PQTR_DELAY_VALUE_0 (PQTR_DELAY_VALUE_0[3:0])
,.PQTR_DELAY_VALUE_1 (PQTR_DELAY_VALUE_1[3:0])
,.PQTR_DELAY_VALUE_2 (PQTR_DELAY_VALUE_2[3:0])
,.PQTR_DELAY_VALUE_3 (PQTR_DELAY_VALUE_3[3:0])
,.PQTR_DELAY_VALUE_4 (PQTR_DELAY_VALUE_4[3:0])
,.PQTR_DELAY_VALUE_5 (PQTR_DELAY_VALUE_5[3:0])
,.PQTR_DELAY_VALUE_6 (PQTR_DELAY_VALUE_6[3:0])
,.PQTR_DELAY_VALUE_7 (PQTR_DELAY_VALUE_7[3:0])
,.PRIMARY_DLL_CONFIG (PRIMARY_DLL_CONFIG[3:0])
,.RIUCLK_DBLR_BYPASS (RIUCLK_DBLR_BYPASS[3:0])
,.RD_CTL_MUXSEL (RD_CTL_MUXSEL[3:0])
,.ROUTETHRU_0 (ROUTETHRU_0[3:0])
,.ROUTETHRU_1 (ROUTETHRU_1[3:0])
,.ROUTETHRU_2 (ROUTETHRU_2[3:0])
,.ROUTETHRU_3 (ROUTETHRU_3[3:0])
,.ROUTETHRU_4 (ROUTETHRU_4[3:0])
,.ROUTETHRU_5 (ROUTETHRU_5[3:0])
,.ROUTETHRU_6 (ROUTETHRU_6[3:0])
,.ROUTETHRU_7 (ROUTETHRU_7[3:0])
,.RXDQS_MODE (RXDQS_MODE[3:0])
,.RXFIFO_MODE_0 (RXFIFO_MODE_0[3:0])
,.RXFIFO_MODE_1 (RXFIFO_MODE_1[3:0])
,.RXFIFO_MODE_2 (RXFIFO_MODE_2[3:0])
,.RXFIFO_MODE_3 (RXFIFO_MODE_3[3:0])
,.RXFIFO_MODE_4 (RXFIFO_MODE_4[3:0])
,.RXFIFO_MODE_5 (RXFIFO_MODE_5[3:0])
,.RXFIFO_MODE_6 (RXFIFO_MODE_6[3:0])
,.RXFIFO_MODE_7 (RXFIFO_MODE_7[3:0])
,.RXFIFO_WRCLK_SEL (RXFIFO_WRCLK_SEL[3:0])
,.RX_CLK_PHASE_N (RX_CLK_PHASE_N[3:0])
,.RX_CLK_PHASE_P (RX_CLK_PHASE_P[3:0])
,.RX_CLOCK_ALIGN (RX_CLOCK_ALIGN[3:0])
,.RX_DATA_WIDTH (RX_DATA_WIDTH[3:0])
,.RX_GATE (RX_GATE[3:0])
,.SA_OFST_CAL_0 (SA_OFST_CAL_0[3:0])
,.SA_OFST_CAL_1 (SA_OFST_CAL_1[3:0])
,.SA_OFST_CAL_2 (SA_OFST_CAL_2[3:0])
,.SA_OFST_CAL_3 (SA_OFST_CAL_3[3:0])
,.SA_OFST_CAL_4 (SA_OFST_CAL_4[3:0])
,.SA_OFST_CAL_5 (SA_OFST_CAL_5[3:0])
,.SA_OFST_CAL_6 (SA_OFST_CAL_6[3:0])
,.SA_OFST_CAL_7 (SA_OFST_CAL_7[3:0])
,.SELF_CALIBRATE (SELF_CALIBRATE[3:0])
,.SEQ_DONE_MASK (SEQ_DONE_MASK[3:0])
,.SHIFT_DQS_N (SHIFT_DQS_N[3:0])
,.SHIFT_DQS_P (SHIFT_DQS_P[3:0])
,.TBYTE_CTL_0 (TBYTE_CTL_0[3:0])
,.TBYTE_CTL_1 (TBYTE_CTL_1[3:0])
,.TBYTE_CTL_2 (TBYTE_CTL_2[3:0])
,.TBYTE_CTL_3 (TBYTE_CTL_3[3:0])
,.TBYTE_CTL_4 (TBYTE_CTL_4[3:0])
,.TBYTE_CTL_5 (TBYTE_CTL_5[3:0])
,.TBYTE_CTL_6 (TBYTE_CTL_6[3:0])
,.TBYTE_CTL_7 (TBYTE_CTL_7[3:0])
,.TX_DATA_WIDTH (TX_DATA_WIDTH[3:0])
,.TX_FIFO_PD_OFFSET (TX_FIFO_PD_OFFSET[3:0])
,.TX_FIFO_SYNC_BYPASS (TX_FIFO_SYNC_BYPASS[3:0])
,.TX_INIT_0 (TX_INIT_0[3:0])
,.TX_INIT_1 (TX_INIT_1[3:0])
,.TX_INIT_2 (TX_INIT_2[3:0])
,.TX_INIT_3 (TX_INIT_3[3:0])
,.TX_INIT_4 (TX_INIT_4[3:0])
,.TX_INIT_5 (TX_INIT_5[3:0])
,.TX_INIT_6 (TX_INIT_6[3:0])
,.TX_INIT_7 (TX_INIT_7[3:0])
,.TX_INIT_T (TX_INIT_T[3:0])
,.WREN_CS_OVERRIDE_0 (WREN_CS_OVERRIDE_0[3:0])
,.WREN_CS_OVERRIDE_1 (WREN_CS_OVERRIDE_1[3:0])
,.WREN_CS_OVERRIDE_2 (WREN_CS_OVERRIDE_2[3:0])
,.WREN_CS_OVERRIDE_3 (WREN_CS_OVERRIDE_3[3:0])
,.WREN_CS_OVERRIDE_4 (WREN_CS_OVERRIDE_4[3:0])
,.WREN_CS_OVERRIDE_5 (WREN_CS_OVERRIDE_5[3:0])
,.WREN_CS_OVERRIDE_6 (WREN_CS_OVERRIDE_6[3:0])
,.WREN_CS_OVERRIDE_7 (WREN_CS_OVERRIDE_7[3:0])
,.WR_CTL_MUXSEL (WR_CTL_MUXSEL[3:0])
,.WR_DQ0_MUXSEL (WR_DQ0_MUXSEL[3:0])
,.WR_DQ1_MUXSEL (WR_DQ1_MUXSEL[3:0])
,.WR_EN0_MUXSEL (WR_EN0_MUXSEL[3:0])
,.WR_EN1_MUXSEL (WR_EN1_MUXSEL[3:0])
,.CLB_CLK_DBL_DCC (CLB_CLK_DBL_DCC[3:0])
,.FD_NORD (FD_NORD[3:0])
,.GT_VT_SRC (GT_VT_SRC[3:0])
,.RIU_CLK_DBL_DCC (RIU_CLK_DBL_DCC[3:0])
,.GT_VT_SRC_OCTAD (GT_VT_SRC_OCTAD[3:0])
,.RXOFST_CAL_START (RXOFST_CAL_START[3:0])
,.RXOFST_LIN_SRCH_STEPSIZE (RXOFST_LIN_SRCH_STEPSIZE[3:0])
,.RXOFST_EXTEND_OFSC_RANGE (RXOFST_EXTEND_OFSC_RANGE[3:0])
,.RXOFST_THRESHOLD (RXOFST_THRESHOLD[3:0])
,.RXOFST_EXTRANGE_STEPSIZE (RXOFST_EXTRANGE_STEPSIZE[3:0])
,.SEQ_DIS_0 (SEQ_DIS_0[3:0])
,.SEQ_DIS_1 (SEQ_DIS_1[3:0])
,.SEQ_DIS_2 (SEQ_DIS_2[3:0])
,.SEQ_DIS_3 (SEQ_DIS_3[3:0])
,.SEQ_DIS_4 (SEQ_DIS_4[3:0])
,.SEQ_DIS_5 (SEQ_DIS_5[3:0])
,.SEQ_DIS_6 (SEQ_DIS_6[3:0])
,.SEQ_DIS_7 (SEQ_DIS_7[3:0])
,.ACC_FAST_LOCK (ACC_FAST_LOCK[3:0])
,.SEQ_HISTROGRAM_MODE (SEQ_HISTROGRAM_MODE[3:0])
,.PDL_HISTOGRAM_MODE (PDL_HISTOGRAM_MODE[3:0])
,.LEG_F_HISTO_E (LEG_F_HISTO_E[3:0])
,.HISTO_NO_RU (HISTO_NO_RU[3:0])
,.HISTO_NPI_NS (HISTO_NPI_NS[3:0])
,.HISTO_DELTA_ADJ (HISTO_DELTA_ADJ[3:0])
,.HISTO_R0_TH (HISTO_R0_TH[3:0])
,.HISTO_R1_TH (HISTO_R1_TH[3:0])
,.HISTO_F0_TH (HISTO_F0_TH[3:0])
,.HISTO_F1_TH (HISTO_F1_TH[3:0])
,.DMC_APB_SEL_CMU (DMC_APB_SEL_CMU[0])
,.ATBMUX_SEL (ATBMUX_SEL[0])
,.ATB_PATH_SEL (ATB_PATH_SEL[0])
,.CALTX_RCAL_EN (CALTX_RCAL_EN[0])
,.CALTX_RCAL_VAL (CALTX_RCAL_VAL[0])
,.CMU_ADLY_BIAS (CMU_ADLY_BIAS[0])
,.CMU_APB_CLK_SEL (CMU_APB_CLK_SEL[0])
,.CMU_CTLE_BIAS (CMU_CTLE_BIAS[0])
,.CMU_D2C_BIAS (CMU_D2C_BIAS[0])
,.CMU_DFE_BIAS (CMU_DFE_BIAS[0])
,.CMU_LPRXBIAS_SEL (CMU_LPRXBIAS_SEL[0])
,.CMU_NPI_CLK_SEL (CMU_NPI_CLK_SEL[0])
,.CMU_RXBIAS_SPARE (CMU_RXBIAS_SPARE[0])
,.CMU_SRCH_ALGORITHM (CMU_SRCH_ALGORITHM[0])
,.CMU_TXBIAS_SEL (CMU_TXBIAS_SEL[0])
,.CMU_VREF_BIAS (CMU_VREF_BIAS[0])
,.DCI2LTCH_NCODE (DCI2LTCH_NCODE[0])
,.DCI2LTCH_PCODE (DCI2LTCH_PCODE[0])
,.DCIUPDATEMODE (DCIUPDATEMODE[0])
,.DCI_CASCADE_SEL (DCI_CASCADE_SEL[0])
,.DCI_CONFIG (DCI_CONFIG[0])
,.DCI_DEBUG_SEL (DCI_DEBUG_SEL[0])
,.DCI_FLTR_CTRL (DCI_FLTR_CTRL[0])
,.DCI_ITER_SEL (DCI_ITER_SEL[0])
,.DCI_LOCK_DIR (DCI_LOCK_DIR[0])
,.DCI_SCL_CTRL_N0 (DCI_SCL_CTRL_N0[0])
,.DCI_SCL_CTRL_N1 (DCI_SCL_CTRL_N1[0])
,.DCI_SCL_CTRL_N2 (DCI_SCL_CTRL_N2[0])
,.DCI_SCL_CTRL_N3 (DCI_SCL_CTRL_N3[0])
,.DCI_SCL_CTRL_N4 (DCI_SCL_CTRL_N4[0])
,.DCI_SCL_CTRL_P0 (DCI_SCL_CTRL_P0[0])
,.DCI_SCL_CTRL_P1 (DCI_SCL_CTRL_P1[0])
,.DCI_SCL_CTRL_P2 (DCI_SCL_CTRL_P2[0])
,.DCI_SCL_CTRL_P3 (DCI_SCL_CTRL_P3[0])
,.DCI_SCL_CTRL_P4 (DCI_SCL_CTRL_P4[0])
,.DCI_TYPE (DCI_TYPE[0])
,.DEBUG_CALTX_RCAL_EN (DEBUG_CALTX_RCAL_EN[0])
,.DEBUG_CALTX_RCAL_VAL (DEBUG_CALTX_RCAL_VAL[0])
,.DEBUG_DCI_LOCK_DIR (DEBUG_DCI_LOCK_DIR[0])
,.DEBUG_RCAL_M_OVERRIDE (DEBUG_RCAL_M_OVERRIDE[0])
,.DEBUG_VREF_APB_SEL (DEBUG_VREF_APB_SEL[0])
,.DEBUG_VREF_MONITOR (DEBUG_VREF_MONITOR[0])
,.EN_DCI (EN_DCI[0])
,.EN_OUT_FLTR (EN_OUT_FLTR[0])
,.ISTANDARD (ISTANDARD[0])
,.OSTANDARD (OSTANDARD[0])
,.RCAL_BUS (RCAL_BUS[0])
,.RCAL_ITER_SEL (RCAL_ITER_SEL[0])
,.RCAL_MODE (RCAL_MODE[0])
,.RCAL_M_OVERRIDE (RCAL_M_OVERRIDE[0])
,.RCAL_SCALE (RCAL_SCALE[0])
,.TST_EN (TST_EN[0])
,.VREF_0P3_CODE (VREF_0P3_CODE[0])
,.VREF_0P5_CODE (VREF_0P5_CODE[0])
,.VREF_0P75_CODE (VREF_0P75_CODE[0])
,.VREF_12P5_CODE (VREF_12P5_CODE[0])
,.VREF_16P7_CODE (VREF_16P7_CODE[0])
,.VREF_MONITOR (VREF_MONITOR[0])
,.WAIT_BYPASS (WAIT_BYPASS[0])
,.ANATERM_SEL (ANATERM_SEL[0])
,.ANATERM_NVAL (ANATERM_NVAL[0])
,.ANATERM_PVAL (ANATERM_PVAL[0])
,.IO_TYPE_M (IO_TYPE_M[15:0])
,.IO_TYPE_S (IO_TYPE_S[15:0])
,.IOB_TYPE_M (IOB_TYPE_M[15:0])
,.IOB_TYPE_S (IOB_TYPE_S[15:0])
,.ISTANDARD_M (ISTANDARD_M[15:0])
,.ISTANDARD_S (ISTANDARD_S[15:0])
,.OSTANDARD_M (OSTANDARD_M[15:0])
,.OSTANDARD_S (OSTANDARD_S[15:0])
,.DRIVE_M (DRIVE_M[15:0])
,.DRIVE_S (DRIVE_S[15:0])
,.SLEW_M (SLEW_M[15:0])
,.SLEW_S (SLEW_S[15:0])
,.DQS_BIAS_M (DQS_BIAS_M[15:0])
,.DQS_BIAS_S (DQS_BIAS_S[15:0])
,.DC_BIAS_M (DC_BIAS_M[15:0])
,.DC_BIAS_S (DC_BIAS_S[15:0])
,.OFFSET_CNTRL_M (OFFSET_CNTRL_M[15:0])
,.OFFSET_CNTRL_S (OFFSET_CNTRL_S[15:0])
,.ODT_M (ODT_M[15:0])
,.ODT_S (ODT_S[15:0])
,.PULLTYPE_M (PULLTYPE_M[15:0])
,.PULLTYPE_S (PULLTYPE_S[15:0])
,.PRE_EMPHASIS_M (PRE_EMPHASIS_M[15:0])
,.PRE_EMPHASIS_S (PRE_EMPHASIS_S[15:0])
,.OUTPUT_IMPEDANCE_M (OUTPUT_IMPEDANCE_M[15:0])
,.OUTPUT_IMPEDANCE_S (OUTPUT_IMPEDANCE_S[15:0])
,.DIFF_TERM (DIFF_TERM[15:0])
,.DIFF_TERM_ADV (DIFF_TERM_ADV[15:0])
,.LVDS_PRE_EMPHASIS (LVDS_PRE_EMPHASIS[15:0])
,.IBUF_DISABLE_0_USED (IBUF_DISABLE_0_USED[15:0])
,.IBUF_DISABLE_1_USED (IBUF_DISABLE_1_USED[15:0])
,.DYNAMIC_DCI_TS_0 (DYNAMIC_DCI_TS_0[15:0])
,.DYNAMIC_DCI_TS_1 (DYNAMIC_DCI_TS_1[15:0])
,.PHY2IOB_T_0_USED (PHY2IOB_T_0_USED[15:0])
,.PHY2IOB_T_1_USED (PHY2IOB_T_1_USED[15:0])
,.PR_CONST_DATA_M (PR_CONST_DATA_M[15:0])
,.PR_CONST_DATA_S (PR_CONST_DATA_S[15:0])
,.PR_CONST_TRI_M (PR_CONST_TRI_M[15:0])
,.PR_CONST_TRI_S (PR_CONST_TRI_S[15:0])
,.EN_OMUX (EN_OMUX[15:0])
,.VREF_H1M_PER_OCTAD_M (VREF_H1M_PER_OCTAD_M[15:0])
,.VREF_H1M_PER_OCTAD_S (VREF_H1M_PER_OCTAD_S[15:0])
,.VREF_H1M_VALUE_M (VREF_H1M_VALUE_M[15:0])
,.VREF_H1M_VALUE_S (VREF_H1M_VALUE_S[15:0])
,.VREF_H1P_PER_OCTAD_M (VREF_H1P_PER_OCTAD_M[15:0])
,.VREF_H1P_PER_OCTAD_S (VREF_H1P_PER_OCTAD_S[15:0])
,.VREF_H1P_VALUE_M (VREF_H1P_VALUE_M[15:0])
,.VREF_H1P_VALUE_S (VREF_H1P_VALUE_S[15:0])
,.DFE_EQ (DFE_EQ[15:0])
,.DFE_INIT (DFE_INIT[15:0])
,.DQS_ANA_DETECTION_M (DQS_ANA_DETECTION_M[15:0])
,.DQS_ANA_DETECTION_S (DQS_ANA_DETECTION_S[15:0])
,.DIFF_IN_PIN_SWAP (DIFF_IN_PIN_SWAP[15:0])
,.MIPI_CPHY_PAD (MIPI_CPHY_PAD[15:0])
,.MIPI_ALPRX_EN_M (MIPI_ALPRX_EN_M[15:0])
,.MIPI_ALPRX_EN_S (MIPI_ALPRX_EN_S[15:0])
,.RX_IGNORE_KEEPER_M (RX_IGNORE_KEEPER_M[15:0])
,.RX_IGNORE_KEEPER_S (RX_IGNORE_KEEPER_S[15:0])
,.CCIO_EN_M (CCIO_EN_M[15:0])
,.CCIO_EN_S (CCIO_EN_S[15:0])
,.RX2TX_LOOPBACK_M (RX2TX_LOOPBACK_M[15:0])
,.RX2TX_LOOPBACK_S (RX2TX_LOOPBACK_S[15:0])
,.RX_CLOCK_ALIGN_M (RX_CLOCK_ALIGN_M[15:0])
,.RX_CLOCK_ALIGN_S (RX_CLOCK_ALIGN_S[15:0])
,.CASCADE_IDL (CASCADE_IDL[15:0])
,.TX2RX_PREDRV_LOOPBACK_M (TX2RX_PREDRV_LOOPBACK_M[15:0])
,.TX2RX_PREDRV_LOOPBACK_S (TX2RX_PREDRV_LOOPBACK_S[15:0])
,.SA_OFST_CAL (SA_OFST_CAL[15:0])
,.SA_H1PE_OFST_VAL_M (SA_H1PE_OFST_VAL_M[15:0])
,.SA_H1PO_OFST_VAL_M (SA_H1PO_OFST_VAL_M[15:0])
,.SA_H1ME_OFST_VAL_M (SA_H1ME_OFST_VAL_M[15:0])
,.SA_H1MO_OFST_VAL_M (SA_H1MO_OFST_VAL_M[15:0])
,.SA_H1PE_OFST_POL_M (SA_H1PE_OFST_POL_M[15:0])
,.SA_H1PO_OFST_POL_M (SA_H1PO_OFST_POL_M[15:0])
,.SA_H1ME_OFST_POL_M (SA_H1ME_OFST_POL_M[15:0])
,.SA_H1MO_OFST_POL_M (SA_H1MO_OFST_POL_M[15:0])
,.SA_H1PE_OFST_VAL_S (SA_H1PE_OFST_VAL_S[15:0])
,.SA_H1PO_OFST_VAL_S (SA_H1PO_OFST_VAL_S[15:0])
,.SA_H1ME_OFST_VAL_S (SA_H1ME_OFST_VAL_S[15:0])
,.SA_H1MO_OFST_VAL_S (SA_H1MO_OFST_VAL_S[15:0])
,.SA_H1PE_OFST_POL_S (SA_H1PE_OFST_POL_S[15:0])
,.SA_H1PO_OFST_POL_S (SA_H1PO_OFST_POL_S[15:0])
,.SA_H1ME_OFST_POL_S (SA_H1ME_OFST_POL_S[15:0])
,.SA_H1MO_OFST_POL_S (SA_H1MO_OFST_POL_S[15:0])
,.ADL_EN (ADL_EN[15:0])
,.ADL_OFST_CAL (ADL_OFST_CAL[15:0])
,.ADL_H1PE_OFST_POL_M (ADL_H1PE_OFST_POL_M[15:0])
,.ADL_H1ME_OFST_POL_M (ADL_H1ME_OFST_POL_M[15:0])
,.ADL_H1PO_OFST_POL_M (ADL_H1PO_OFST_POL_M[15:0])
,.ADL_H1MO_OFST_POL_M (ADL_H1MO_OFST_POL_M[15:0])
,.ADL_H1PE_OFST_VALUE_M (ADL_H1PE_OFST_VALUE_M[15:0])
,.ADL_H1ME_OFST_VALUE_M (ADL_H1ME_OFST_VALUE_M[15:0])
,.ADL_H1PO_OFST_VALUE_M (ADL_H1PO_OFST_VALUE_M[15:0])
,.ADL_H1MO_OFST_VALUE_M (ADL_H1MO_OFST_VALUE_M[15:0])
,.ADL_H1PE_OFST_POL_S (ADL_H1PE_OFST_POL_S[15:0])
,.ADL_H1ME_OFST_POL_S (ADL_H1ME_OFST_POL_S[15:0])
,.ADL_H1PO_OFST_POL_S (ADL_H1PO_OFST_POL_S[15:0])
,.ADL_H1MO_OFST_POL_S (ADL_H1MO_OFST_POL_S[15:0])
,.ADL_H1PE_OFST_VALUE_S (ADL_H1PE_OFST_VALUE_S[15:0])
,.ADL_H1ME_OFST_VALUE_S (ADL_H1ME_OFST_VALUE_S[15:0])
,.ADL_H1PO_OFST_VALUE_S (ADL_H1PO_OFST_VALUE_S[15:0])
,.ADL_H1MO_OFST_VALUE_S (ADL_H1MO_OFST_VALUE_S[15:0])
,.CTLE_H1P_OFST_VAL_M (CTLE_H1P_OFST_VAL_M[15:0])
,.CTLE_H1M_OFST_VAL_M (CTLE_H1M_OFST_VAL_M[15:0])
,.CTLE_H1P_OFST_POL_M (CTLE_H1P_OFST_POL_M[15:0])
,.CTLE_H1M_OFST_POL_M (CTLE_H1M_OFST_POL_M[15:0])
,.CTLE_H1P_OFST_VAL_S (CTLE_H1P_OFST_VAL_S[15:0])
,.CTLE_H1M_OFST_VAL_S (CTLE_H1M_OFST_VAL_S[15:0])
,.CTLE_H1P_OFST_POL_S (CTLE_H1P_OFST_POL_S[15:0])
,.CTLE_H1M_OFST_POL_S (CTLE_H1M_OFST_POL_S[15:0])
,.DFE_H2_TAP_WEIGHT_M (DFE_H2_TAP_WEIGHT_M[15:0])
,.DFE_H3_TAP_WEIGHT_M (DFE_H3_TAP_WEIGHT_M[15:0])
,.DFE_H4_TAP_WEIGHT_M (DFE_H4_TAP_WEIGHT_M[15:0])
,.DFE_H2_NEG_POL_M (DFE_H2_NEG_POL_M[15:0])
,.DFE_H3_NEG_POL_M (DFE_H3_NEG_POL_M[15:0])
,.DFE_H4_NEG_POL_M (DFE_H4_NEG_POL_M[15:0])
,.DFE_H2_TAP_WEIGHT_S (DFE_H2_TAP_WEIGHT_S[15:0])
,.DFE_H3_TAP_WEIGHT_S (DFE_H3_TAP_WEIGHT_S[15:0])
,.DFE_H4_TAP_WEIGHT_S (DFE_H4_TAP_WEIGHT_S[15:0])
,.DFE_H2_NEG_POL_S (DFE_H2_NEG_POL_S[15:0])
,.DFE_H3_NEG_POL_S (DFE_H3_NEG_POL_S[15:0])
,.DFE_H4_NEG_POL_S (DFE_H4_NEG_POL_S[15:0])
,.LL_2TO1_MODE_0 (LL_2TO1_MODE_0[15:0])
,.LL_2TO1_MODE_1 (LL_2TO1_MODE_1[15:0])
,.CTLE_EQ (CTLE_EQ[15:0])
,.CTLE_OFST (CTLE_OFST[15:0])
,.VCCINT_V1 (VCCINT_V1[15:0])
,.VCCINT_V2 (VCCINT_V2[15:0])
,.VCCINT_V3 (VCCINT_V3[15:0])
,.VCCINT_V4 (VCCINT_V4[15:0])
,.PHY2XCV_LATENCY (PHY2XCV_LATENCY[15:0])
,.RX_LOAD_DLY (RX_LOAD_DLY[15:0])
,.CPHY_TERM_M (CPHY_TERM_M[15:0])
,.CPHY_TERM_S (CPHY_TERM_S[15:0])
,.CPHY_TERM_ADV (CPHY_TERM_ADV[15:0])
,.MIPI_ALPTX_EN_M (MIPI_ALPTX_EN_M[15:0])
,.MIPI_ALPTX_EN_S (MIPI_ALPTX_EN_S[15:0])
,.VCCAUX_V1P2 (VCCAUX_V1P2[15:0])
,.VCCAUX_V1P35 (VCCAUX_V1P35[15:0])
,.VCCAUX_V1P5 (VCCAUX_V1P5[15:0])
,.RIUCLK_DBLR_BYPASS_XCVR (RIUCLK_DBLR_BYPASS_XCVR[15:0])
,.TX_INIT_0_XCVR (TX_INIT_0_XCVR[15:0])
,.TX_INIT_1_XCVR (TX_INIT_1_XCVR[15:0])
,.TX_INIT_T_XCVR (TX_INIT_T_XCVR[15:0])
,.CONTINUOUS_DQS_XCVR (CONTINUOUS_DQS_XCVR[15:0])
,.WR_DQ0_MUXSEL_XCVR (WR_DQ0_MUXSEL_XCVR[15:0])
,.WR_EN0_MUXSEL_XCVR (WR_EN0_MUXSEL_XCVR[15:0])
,.WR_DQ1_MUXSEL_XCVR (WR_DQ1_MUXSEL_XCVR[15:0])
,.WR_EN1_MUXSEL_XCVR (WR_EN1_MUXSEL_XCVR[15:0])
,.WR_CTL_MUXSEL_XCVR (WR_CTL_MUXSEL_XCVR[15:0])
,.RD_CTL_MUXSEL_XCVR (RD_CTL_MUXSEL_XCVR[15:0])
,.ROUTETHRU_0_XCVR (ROUTETHRU_0_XCVR[15:0])
,.ROUTETHRU_1_XCVR (ROUTETHRU_1_XCVR[15:0])
,.RX_DATA_WIDTH_XCVR (RX_DATA_WIDTH_XCVR[15:0])
,.TX_DATA_WIDTH_XCVR (TX_DATA_WIDTH_XCVR[15:0])
,.CTLE_EQ_M (CTLE_EQ_M[15:0])
,.CTLE_EQ_S (CTLE_EQ_S[15:0])
,.CTLE_OFST_M (CTLE_OFST_M[15:0])
,.CTLE_OFST_S (CTLE_OFST_S[15:0])
,.SA_OFST_CAL_M (SA_OFST_CAL_M[15:0])
,.SA_OFST_CAL_S (SA_OFST_CAL_S[15:0])
,.CASCADE_IDL_M (CASCADE_IDL_M[15:0])
,.CASCADE_IDL_S (CASCADE_IDL_S[15:0])
,.CASCADE_ODL_M (CASCADE_ODL_M[15:0])
,.CASCADE_ODL_S (CASCADE_ODL_S[15:0])
,.DFE_EQ_M (DFE_EQ_M[15:0])
,.DFE_EQ_S (DFE_EQ_S[15:0])
,.DFE_INIT_M (DFE_INIT_M[15:0])
,.DFE_INIT_S (DFE_INIT_S[15:0])
,.DIFF_SLAVE_RX_EN (DIFF_SLAVE_RX_EN[15:0])
,.MIPI_CPHY_PAD_M (MIPI_CPHY_PAD_M[15:0])
,.MIPI_CPHY_PAD_S (MIPI_CPHY_PAD_S[15:0])
,.RX_GATING (RX_GATING[15:0])
,.USE_IBUFDISABLE_M (USE_IBUFDISABLE_M[15:0])
,.USE_IBUFDISABLE_S (USE_IBUFDISABLE_S[15:0])
,.PHY_REGENERATE ("false")
) x5phio_hb_wrapper_bank0 (
 .PHY_CLK (DMC2PHY5_CLK[3:0])
,.PHY_RST (DMC2PHY5_RST[3:0])
//APB Interface Connections
,.PCLK (pclk_bank0)
,.PRESETN (presetn_bank0)
,.PSEL (psel_bank0)
,.PENABLE (penable_bank0)
,.PREADY (pready_bank0)
,.PADDR (paddr_bank0)
,.PWRITE (pwrite_bank0)
,.PWDATA (pwdata_bank0)
,.PRDATA (prdata_bank0)
,.PSLVERR (pslverr_bank0)
,.PHY_D (DMC_D[511:0])
,.PHY_Q (DMC_Q[511:0])
,.PHY_RDCS0(HBW_DMC2PHY_RDCS0[31:0])                          
,.PHY_RDCS1(HBW_DMC2PHY_RDCS1[31:0])                          
,.PHY_RDEN(HBW_DMC2PHY_RDEN[31:0])                          
,.PHY_WRCS0(HBW_DMC2PHY_WRCS0[31:0])                           
,.PHY_WRCS1(HBW_DMC2PHY_WRCS1[31:0])                         
,.PHY_WREN(HBW_DMC2PHY_WREN[31:0])
,.PHY_FIFO_RDEN (HBW_DMC2PHY5_FIFO_RDEN[7:0])
,.PHY_RXFIFO_RDCLK (HBW_DMC2APB5_RDCLK[7:0])
,.PHY_FIFO_EMPTY (HBW_PHY52DMC_FIFO_EMPTY[7:0])
,.PLL_CLK0(clkoutphy_0[1])
,.PLL_CLK90(clkoutphy_90[1])
//IOB Map
,.IOB ({ch0_lpddr5_ca[1],ch0_lpddr5_ca[2],ch0_lpddr5_dq[15],ch0_lpddr5_dq[14],ch0_lpddr5_rdqs_c[1],ch0_lpddr5_rdqs_t[1],ch0_lpddr5_dq[13],ch0_lpddr5_dq[12],ch0_lpddr5_ca[3],ch0_lpddr5_dmi[1],ch0_lpddr5_dq[11],ch0_lpddr5_dq[10],ch0_lpddr5_wck_c[1],ch0_lpddr5_wck_t[1],ch0_lpddr5_dq[9],ch0_lpddr5_dq[8],ch0_lpddr5_ca[4],ch0_lpddr5_ca[5],ch0_lpddr5_dq[7],ch0_lpddr5_dq[6],ch0_lpddr5_rdqs_c[0],ch0_lpddr5_rdqs_t[0],ch0_lpddr5_dq[5],ch0_lpddr5_dq[4],ch0_lpddr5_ca[6],ch0_lpddr5_dmi[0],ch0_lpddr5_dq[3],ch0_lpddr5_dq[2],ch0_lpddr5_wck_c[0],ch0_lpddr5_wck_t[0],ch0_lpddr5_dq[1],ch0_lpddr5_dq[0]})
,.XCV2PHY_LP_I_0 ({unused_0[15],unused_0[14],unused_0[13],unused_0[12],unused_0[11],unused_0[10],unused_0[9],unused_0[8],unused_0[7],unused_0[6],unused_0[5],unused_0[4],unused_0[3],unused_0[2],unused_0[1],unused_0[0]})
,.XCV2PHY_LP_I_1 ({unused_1[15],unused_1[14],unused_1[13],unused_1[12],unused_1[11],unused_1[10],unused_1[9],unused_1[8],unused_1[7],unused_1[6],unused_1[5],unused_1[4],unused_1[3],unused_1[2],unused_1[1],unused_1[0]})
///
///,.DYN_DCI_IN({32{1'b1}})
///,.IBUFDISABLE({32{1'b1}})
///,.PHY_KEEPER_EN({32{1'b1}})
///,.PHY_LP_RX_DIS_OR_TERM_EN({16{1'b1}})
///,.PHY_LP_TX_O_0({16{1'b1}})
///,.PHY_LP_TX_O_1({16{1'b1}})
///,.PHY_LP_TX_T({16{1'b1}})
///,.T({32{1'b1}})

///
);
x5phio_hb_wrapper #(
 .OCTAD_EN (OCTAD_EN[7:4])
,.XCVR_EN (XCVR_EN[31:16])
,.STROBE_LOC (STROBE_LOC[7:4])
,.CLOCK_MODE (CLOCK_MODE[7:4])
,.IOB_EN (IOB_EN[63:32])
,.IOB_TYPE (IOB_TYPE[63:32])
,.APBCLK_FREQ (APBCLK_FREQ[1])
,.CAL_DQS_SRC (CAL_DQS_SRC[7:4])
,.CAL_REFCLK_EN (CAL_REFCLK_EN[7:4])
,.CAL_VT_OFST_C (CAL_VT_OFST_C[7:4])
,.CAL_VT_OFST_EN (CAL_VT_OFST_EN[7:4])
,.CAL_VT_OFST_M0 (CAL_VT_OFST_M0[7:4])
,.CAL_VT_OFST_M1 (CAL_VT_OFST_M1[7:4])
,.CAL_VT_SRC (CAL_VT_SRC[7:4])
,.CLOCK_FREQ (CLOCK_FREQ[7:4])
,.CONTINUOUS_DQS (CONTINUOUS_DQS[7:4])
,.CPHY_ALP_RX_EN (CPHY_ALP_RX_EN[7:4])
,.CPHY_RX_EN_0 (CPHY_RX_EN_0[7:4])
,.CPHY_RX_EN_1 (CPHY_RX_EN_1[7:4])
,.CPHY_TX_EN_0 (CPHY_TX_EN_0[7:4])
,.CPHY_TX_EN_1 (CPHY_TX_EN_1[7:4])
,.CTLE_OFST_CAL_0 (CTLE_OFST_CAL_0[7:4])
,.CTLE_OFST_CAL_1 (CTLE_OFST_CAL_1[7:4])
,.CTLE_OFST_CAL_2 (CTLE_OFST_CAL_2[7:4])
,.CTLE_OFST_CAL_3 (CTLE_OFST_CAL_3[7:4])
,.CTLE_OFST_CAL_4 (CTLE_OFST_CAL_4[7:4])
,.CTLE_OFST_CAL_5 (CTLE_OFST_CAL_5[7:4])
,.CTLE_OFST_CAL_6 (CTLE_OFST_CAL_6[7:4])
,.CTLE_OFST_CAL_7 (CTLE_OFST_CAL_7[7:4])
,.DIS_IDLY_VT_TRACK (DIS_IDLY_VT_TRACK[7:4])
,.DIS_ODLY_VT_TRACK (DIS_ODLY_VT_TRACK[7:4])
,.DIS_QDLY_VT_TRACK (DIS_QDLY_VT_TRACK[7:4])
,.DMC_APB_SEL (DMC_APB_SEL[7:4])
,.DMC_BIT_SEL_0 (DMC_BIT_SEL_0[7:4])
,.DMC_BIT_SEL_1 (DMC_BIT_SEL_1[7:4])
,.DMC_BIT_SEL_2 (DMC_BIT_SEL_2[7:4])
,.DMC_BIT_SEL_3 (DMC_BIT_SEL_3[7:4])
,.DMC_BIT_SEL_4 (DMC_BIT_SEL_4[7:4])
,.DMC_BIT_SEL_5 (DMC_BIT_SEL_5[7:4])
,.DMC_BIT_SEL_6 (DMC_BIT_SEL_6[7:4])
,.DMC_BIT_SEL_7 (DMC_BIT_SEL_7[7:4])
,.DMC_CTL_SEL (DMC_CTL_SEL[7:4])
,.DPHY_TX_EN_0 (DPHY_TX_EN_0[7:4])
,.DPHY_RX_EN_0 (DPHY_RX_EN_0[7:4])
,.DPHY_TX_EN_1 (DPHY_TX_EN_1[7:4])
,.DPHY_RX_EN_1 (DPHY_RX_EN_1[7:4])
,.DPHY_TX_EN_2 (DPHY_TX_EN_2[7:4])
,.DPHY_RX_EN_2 (DPHY_RX_EN_2[7:4])
,.DPHY_TX_EN_3 (DPHY_TX_EN_3[7:4])
,.DPHY_RX_EN_3 (DPHY_RX_EN_3[7:4])
,.EN_CK90_CAL (EN_CK90_CAL[7:4])
,.EN_DCC_CAL (EN_DCC_CAL[7:4])
,.EN_DYN_DLY_MODE (EN_DYN_DLY_MODE[7:4])
,.EN_FIX_DELAY_CAL (EN_FIX_DELAY_CAL[7:4])
,.EN_PRIMARY_DLL_CAL (EN_PRIMARY_DLL_CAL[7:4])
,.EN_SEQ_CAL (EN_SEQ_CAL[7:4])
,.IBUF_DIS_EXT_SRC_0 (IBUF_DIS_EXT_SRC_0[7:4])
,.IBUF_DIS_EXT_SRC_1 (IBUF_DIS_EXT_SRC_1[7:4])
,.IBUF_DIS_EXT_SRC_2 (IBUF_DIS_EXT_SRC_2[7:4])
,.IBUF_DIS_EXT_SRC_3 (IBUF_DIS_EXT_SRC_3[7:4])
,.IBUF_DIS_EXT_SRC_4 (IBUF_DIS_EXT_SRC_4[7:4])
,.IBUF_DIS_EXT_SRC_5 (IBUF_DIS_EXT_SRC_5[7:4])
,.IBUF_DIS_EXT_SRC_6 (IBUF_DIS_EXT_SRC_6[7:4])
,.IBUF_DIS_EXT_SRC_7 (IBUF_DIS_EXT_SRC_7[7:4])
,.IBUF_DIS_SRC_0 (IBUF_DIS_SRC_0[7:4])
,.IBUF_DIS_SRC_1 (IBUF_DIS_SRC_1[7:4])
,.IBUF_DIS_SRC_2 (IBUF_DIS_SRC_2[7:4])
,.IBUF_DIS_SRC_3 (IBUF_DIS_SRC_3[7:4])
,.IBUF_DIS_SRC_4 (IBUF_DIS_SRC_4[7:4])
,.IBUF_DIS_SRC_5 (IBUF_DIS_SRC_5[7:4])
,.IBUF_DIS_SRC_6 (IBUF_DIS_SRC_6[7:4])
,.IBUF_DIS_SRC_7 (IBUF_DIS_SRC_7[7:4])
,.MUX2RDP_CLK_SEL (MUX2RDP_CLK_SEL[7:4])
,.NPI2APB_CLK_SEL (NPI2APB_CLK_SEL[7:4])
,.NPI_FD_NORD (NPI_FD_NORD[7:4])
,.NQTR_DELAY_VALUE_0 (NQTR_DELAY_VALUE_0[7:4])
,.NQTR_DELAY_VALUE_1 (NQTR_DELAY_VALUE_1[7:4])
,.NQTR_DELAY_VALUE_2 (NQTR_DELAY_VALUE_2[7:4])
,.NQTR_DELAY_VALUE_3 (NQTR_DELAY_VALUE_3[7:4])
,.NQTR_DELAY_VALUE_4 (NQTR_DELAY_VALUE_4[7:4])
,.NQTR_DELAY_VALUE_5 (NQTR_DELAY_VALUE_5[7:4])
,.NQTR_DELAY_VALUE_6 (NQTR_DELAY_VALUE_6[7:4])
,.NQTR_DELAY_VALUE_7 (NQTR_DELAY_VALUE_7[7:4])
,.ODT_SRC_0 (ODT_SRC_0[7:4])
,.ODT_SRC_1 (ODT_SRC_1[7:4])
,.ODT_SRC_2 (ODT_SRC_2[7:4])
,.ODT_SRC_3 (ODT_SRC_3[7:4])
,.ODT_SRC_4 (ODT_SRC_4[7:4])
,.ODT_SRC_5 (ODT_SRC_5[7:4])
,.ODT_SRC_6 (ODT_SRC_6[7:4])
,.ODT_SRC_7 (ODT_SRC_7[7:4])
,.O_DELAY_VALUE_0 (O_DELAY_VALUE_0[7:4])
,.O_DELAY_VALUE_1 (O_DELAY_VALUE_1[7:4])
,.O_DELAY_VALUE_2 (O_DELAY_VALUE_2[7:4])
,.O_DELAY_VALUE_3 (O_DELAY_VALUE_3[7:4])
,.O_DELAY_VALUE_4 (O_DELAY_VALUE_4[7:4])
,.O_DELAY_VALUE_5 (O_DELAY_VALUE_5[7:4])
,.O_DELAY_VALUE_6 (O_DELAY_VALUE_6[7:4])
,.O_DELAY_VALUE_7 (O_DELAY_VALUE_7[7:4])
,.PDL_CASCADE (PDL_CASCADE[7:4])
,.PQTR_DELAY_VALUE_0 (PQTR_DELAY_VALUE_0[7:4])
,.PQTR_DELAY_VALUE_1 (PQTR_DELAY_VALUE_1[7:4])
,.PQTR_DELAY_VALUE_2 (PQTR_DELAY_VALUE_2[7:4])
,.PQTR_DELAY_VALUE_3 (PQTR_DELAY_VALUE_3[7:4])
,.PQTR_DELAY_VALUE_4 (PQTR_DELAY_VALUE_4[7:4])
,.PQTR_DELAY_VALUE_5 (PQTR_DELAY_VALUE_5[7:4])
,.PQTR_DELAY_VALUE_6 (PQTR_DELAY_VALUE_6[7:4])
,.PQTR_DELAY_VALUE_7 (PQTR_DELAY_VALUE_7[7:4])
,.PRIMARY_DLL_CONFIG (PRIMARY_DLL_CONFIG[7:4])
,.RIUCLK_DBLR_BYPASS (RIUCLK_DBLR_BYPASS[7:4])
,.RD_CTL_MUXSEL (RD_CTL_MUXSEL[7:4])
,.ROUTETHRU_0 (ROUTETHRU_0[7:4])
,.ROUTETHRU_1 (ROUTETHRU_1[7:4])
,.ROUTETHRU_2 (ROUTETHRU_2[7:4])
,.ROUTETHRU_3 (ROUTETHRU_3[7:4])
,.ROUTETHRU_4 (ROUTETHRU_4[7:4])
,.ROUTETHRU_5 (ROUTETHRU_5[7:4])
,.ROUTETHRU_6 (ROUTETHRU_6[7:4])
,.ROUTETHRU_7 (ROUTETHRU_7[7:4])
,.RXDQS_MODE (RXDQS_MODE[7:4])
,.RXFIFO_MODE_0 (RXFIFO_MODE_0[7:4])
,.RXFIFO_MODE_1 (RXFIFO_MODE_1[7:4])
,.RXFIFO_MODE_2 (RXFIFO_MODE_2[7:4])
,.RXFIFO_MODE_3 (RXFIFO_MODE_3[7:4])
,.RXFIFO_MODE_4 (RXFIFO_MODE_4[7:4])
,.RXFIFO_MODE_5 (RXFIFO_MODE_5[7:4])
,.RXFIFO_MODE_6 (RXFIFO_MODE_6[7:4])
,.RXFIFO_MODE_7 (RXFIFO_MODE_7[7:4])
,.RXFIFO_WRCLK_SEL (RXFIFO_WRCLK_SEL[7:4])
,.RX_CLK_PHASE_N (RX_CLK_PHASE_N[7:4])
,.RX_CLK_PHASE_P (RX_CLK_PHASE_P[7:4])
,.RX_CLOCK_ALIGN (RX_CLOCK_ALIGN[7:4])
,.RX_DATA_WIDTH (RX_DATA_WIDTH[7:4])
,.RX_GATE (RX_GATE[7:4])
,.SA_OFST_CAL_0 (SA_OFST_CAL_0[7:4])
,.SA_OFST_CAL_1 (SA_OFST_CAL_1[7:4])
,.SA_OFST_CAL_2 (SA_OFST_CAL_2[7:4])
,.SA_OFST_CAL_3 (SA_OFST_CAL_3[7:4])
,.SA_OFST_CAL_4 (SA_OFST_CAL_4[7:4])
,.SA_OFST_CAL_5 (SA_OFST_CAL_5[7:4])
,.SA_OFST_CAL_6 (SA_OFST_CAL_6[7:4])
,.SA_OFST_CAL_7 (SA_OFST_CAL_7[7:4])
,.SELF_CALIBRATE (SELF_CALIBRATE[7:4])
,.SEQ_DONE_MASK (SEQ_DONE_MASK[7:4])
,.SHIFT_DQS_N (SHIFT_DQS_N[7:4])
,.SHIFT_DQS_P (SHIFT_DQS_P[7:4])
,.TBYTE_CTL_0 (TBYTE_CTL_0[7:4])
,.TBYTE_CTL_1 (TBYTE_CTL_1[7:4])
,.TBYTE_CTL_2 (TBYTE_CTL_2[7:4])
,.TBYTE_CTL_3 (TBYTE_CTL_3[7:4])
,.TBYTE_CTL_4 (TBYTE_CTL_4[7:4])
,.TBYTE_CTL_5 (TBYTE_CTL_5[7:4])
,.TBYTE_CTL_6 (TBYTE_CTL_6[7:4])
,.TBYTE_CTL_7 (TBYTE_CTL_7[7:4])
,.TX_DATA_WIDTH (TX_DATA_WIDTH[7:4])
,.TX_FIFO_PD_OFFSET (TX_FIFO_PD_OFFSET[7:4])
,.TX_FIFO_SYNC_BYPASS (TX_FIFO_SYNC_BYPASS[7:4])
,.TX_INIT_0 (TX_INIT_0[7:4])
,.TX_INIT_1 (TX_INIT_1[7:4])
,.TX_INIT_2 (TX_INIT_2[7:4])
,.TX_INIT_3 (TX_INIT_3[7:4])
,.TX_INIT_4 (TX_INIT_4[7:4])
,.TX_INIT_5 (TX_INIT_5[7:4])
,.TX_INIT_6 (TX_INIT_6[7:4])
,.TX_INIT_7 (TX_INIT_7[7:4])
,.TX_INIT_T (TX_INIT_T[7:4])
,.WREN_CS_OVERRIDE_0 (WREN_CS_OVERRIDE_0[7:4])
,.WREN_CS_OVERRIDE_1 (WREN_CS_OVERRIDE_1[7:4])
,.WREN_CS_OVERRIDE_2 (WREN_CS_OVERRIDE_2[7:4])
,.WREN_CS_OVERRIDE_3 (WREN_CS_OVERRIDE_3[7:4])
,.WREN_CS_OVERRIDE_4 (WREN_CS_OVERRIDE_4[7:4])
,.WREN_CS_OVERRIDE_5 (WREN_CS_OVERRIDE_5[7:4])
,.WREN_CS_OVERRIDE_6 (WREN_CS_OVERRIDE_6[7:4])
,.WREN_CS_OVERRIDE_7 (WREN_CS_OVERRIDE_7[7:4])
,.WR_CTL_MUXSEL (WR_CTL_MUXSEL[7:4])
,.WR_DQ0_MUXSEL (WR_DQ0_MUXSEL[7:4])
,.WR_DQ1_MUXSEL (WR_DQ1_MUXSEL[7:4])
,.WR_EN0_MUXSEL (WR_EN0_MUXSEL[7:4])
,.WR_EN1_MUXSEL (WR_EN1_MUXSEL[7:4])
,.CLB_CLK_DBL_DCC (CLB_CLK_DBL_DCC[7:4])
,.FD_NORD (FD_NORD[7:4])
,.GT_VT_SRC (GT_VT_SRC[7:4])
,.RIU_CLK_DBL_DCC (RIU_CLK_DBL_DCC[7:4])
,.GT_VT_SRC_OCTAD (GT_VT_SRC_OCTAD[7:4])
,.RXOFST_CAL_START (RXOFST_CAL_START[7:4])
,.RXOFST_LIN_SRCH_STEPSIZE (RXOFST_LIN_SRCH_STEPSIZE[7:4])
,.RXOFST_EXTEND_OFSC_RANGE (RXOFST_EXTEND_OFSC_RANGE[7:4])
,.RXOFST_THRESHOLD (RXOFST_THRESHOLD[7:4])
,.RXOFST_EXTRANGE_STEPSIZE (RXOFST_EXTRANGE_STEPSIZE[7:4])
,.SEQ_DIS_0 (SEQ_DIS_0[7:4])
,.SEQ_DIS_1 (SEQ_DIS_1[7:4])
,.SEQ_DIS_2 (SEQ_DIS_2[7:4])
,.SEQ_DIS_3 (SEQ_DIS_3[7:4])
,.SEQ_DIS_4 (SEQ_DIS_4[7:4])
,.SEQ_DIS_5 (SEQ_DIS_5[7:4])
,.SEQ_DIS_6 (SEQ_DIS_6[7:4])
,.SEQ_DIS_7 (SEQ_DIS_7[7:4])
,.ACC_FAST_LOCK (ACC_FAST_LOCK[7:4])
,.SEQ_HISTROGRAM_MODE (SEQ_HISTROGRAM_MODE[7:4])
,.PDL_HISTOGRAM_MODE (PDL_HISTOGRAM_MODE[7:4])
,.LEG_F_HISTO_E (LEG_F_HISTO_E[7:4])
,.HISTO_NO_RU (HISTO_NO_RU[7:4])
,.HISTO_NPI_NS (HISTO_NPI_NS[7:4])
,.HISTO_DELTA_ADJ (HISTO_DELTA_ADJ[7:4])
,.HISTO_R0_TH (HISTO_R0_TH[7:4])
,.HISTO_R1_TH (HISTO_R1_TH[7:4])
,.HISTO_F0_TH (HISTO_F0_TH[7:4])
,.HISTO_F1_TH (HISTO_F1_TH[7:4])
,.DMC_APB_SEL_CMU (DMC_APB_SEL_CMU[1])
,.ATBMUX_SEL (ATBMUX_SEL[1])
,.ATB_PATH_SEL (ATB_PATH_SEL[1])
,.CALTX_RCAL_EN (CALTX_RCAL_EN[1])
,.CALTX_RCAL_VAL (CALTX_RCAL_VAL[1])
,.CMU_ADLY_BIAS (CMU_ADLY_BIAS[1])
,.CMU_APB_CLK_SEL (CMU_APB_CLK_SEL[1])
,.CMU_CTLE_BIAS (CMU_CTLE_BIAS[1])
,.CMU_D2C_BIAS (CMU_D2C_BIAS[1])
,.CMU_DFE_BIAS (CMU_DFE_BIAS[1])
,.CMU_LPRXBIAS_SEL (CMU_LPRXBIAS_SEL[1])
,.CMU_NPI_CLK_SEL (CMU_NPI_CLK_SEL[1])
,.CMU_RXBIAS_SPARE (CMU_RXBIAS_SPARE[1])
,.CMU_SRCH_ALGORITHM (CMU_SRCH_ALGORITHM[1])
,.CMU_TXBIAS_SEL (CMU_TXBIAS_SEL[1])
,.CMU_VREF_BIAS (CMU_VREF_BIAS[1])
,.DCI2LTCH_NCODE (DCI2LTCH_NCODE[1])
,.DCI2LTCH_PCODE (DCI2LTCH_PCODE[1])
,.DCIUPDATEMODE (DCIUPDATEMODE[1])
,.DCI_CASCADE_SEL (DCI_CASCADE_SEL[1])
,.DCI_CONFIG (DCI_CONFIG[1])
,.DCI_DEBUG_SEL (DCI_DEBUG_SEL[1])
,.DCI_FLTR_CTRL (DCI_FLTR_CTRL[1])
,.DCI_ITER_SEL (DCI_ITER_SEL[1])
,.DCI_LOCK_DIR (DCI_LOCK_DIR[1])
,.DCI_SCL_CTRL_N0 (DCI_SCL_CTRL_N0[1])
,.DCI_SCL_CTRL_N1 (DCI_SCL_CTRL_N1[1])
,.DCI_SCL_CTRL_N2 (DCI_SCL_CTRL_N2[1])
,.DCI_SCL_CTRL_N3 (DCI_SCL_CTRL_N3[1])
,.DCI_SCL_CTRL_N4 (DCI_SCL_CTRL_N4[1])
,.DCI_SCL_CTRL_P0 (DCI_SCL_CTRL_P0[1])
,.DCI_SCL_CTRL_P1 (DCI_SCL_CTRL_P1[1])
,.DCI_SCL_CTRL_P2 (DCI_SCL_CTRL_P2[1])
,.DCI_SCL_CTRL_P3 (DCI_SCL_CTRL_P3[1])
,.DCI_SCL_CTRL_P4 (DCI_SCL_CTRL_P4[1])
,.DCI_TYPE (DCI_TYPE[1])
,.DEBUG_CALTX_RCAL_EN (DEBUG_CALTX_RCAL_EN[1])
,.DEBUG_CALTX_RCAL_VAL (DEBUG_CALTX_RCAL_VAL[1])
,.DEBUG_DCI_LOCK_DIR (DEBUG_DCI_LOCK_DIR[1])
,.DEBUG_RCAL_M_OVERRIDE (DEBUG_RCAL_M_OVERRIDE[1])
,.DEBUG_VREF_APB_SEL (DEBUG_VREF_APB_SEL[1])
,.DEBUG_VREF_MONITOR (DEBUG_VREF_MONITOR[1])
,.EN_DCI (EN_DCI[1])
,.EN_OUT_FLTR (EN_OUT_FLTR[1])
,.ISTANDARD (ISTANDARD[1])
,.OSTANDARD (OSTANDARD[1])
,.RCAL_BUS (RCAL_BUS[1])
,.RCAL_ITER_SEL (RCAL_ITER_SEL[1])
,.RCAL_MODE (RCAL_MODE[1])
,.RCAL_M_OVERRIDE (RCAL_M_OVERRIDE[1])
,.RCAL_SCALE (RCAL_SCALE[1])
,.TST_EN (TST_EN[1])
,.VREF_0P3_CODE (VREF_0P3_CODE[1])
,.VREF_0P5_CODE (VREF_0P5_CODE[1])
,.VREF_0P75_CODE (VREF_0P75_CODE[1])
,.VREF_12P5_CODE (VREF_12P5_CODE[1])
,.VREF_16P7_CODE (VREF_16P7_CODE[1])
,.VREF_MONITOR (VREF_MONITOR[1])
,.WAIT_BYPASS (WAIT_BYPASS[1])
,.ANATERM_SEL (ANATERM_SEL[1])
,.ANATERM_NVAL (ANATERM_NVAL[1])
,.ANATERM_PVAL (ANATERM_PVAL[1])
,.IO_TYPE_M (IO_TYPE_M[31:16])
,.IO_TYPE_S (IO_TYPE_S[31:16])
,.IOB_TYPE_M (IOB_TYPE_M[31:16])
,.IOB_TYPE_S (IOB_TYPE_S[31:16])
,.ISTANDARD_M (ISTANDARD_M[31:16])
,.ISTANDARD_S (ISTANDARD_S[31:16])
,.OSTANDARD_M (OSTANDARD_M[31:16])
,.OSTANDARD_S (OSTANDARD_S[31:16])
,.DRIVE_M (DRIVE_M[31:16])
,.DRIVE_S (DRIVE_S[31:16])
,.SLEW_M (SLEW_M[31:16])
,.SLEW_S (SLEW_S[31:16])
,.DQS_BIAS_M (DQS_BIAS_M[31:16])
,.DQS_BIAS_S (DQS_BIAS_S[31:16])
,.DC_BIAS_M (DC_BIAS_M[31:16])
,.DC_BIAS_S (DC_BIAS_S[31:16])
,.OFFSET_CNTRL_M (OFFSET_CNTRL_M[31:16])
,.OFFSET_CNTRL_S (OFFSET_CNTRL_S[31:16])
,.ODT_M (ODT_M[31:16])
,.ODT_S (ODT_S[31:16])
,.PULLTYPE_M (PULLTYPE_M[31:16])
,.PULLTYPE_S (PULLTYPE_S[31:16])
,.PRE_EMPHASIS_M (PRE_EMPHASIS_M[31:16])
,.PRE_EMPHASIS_S (PRE_EMPHASIS_S[31:16])
,.OUTPUT_IMPEDANCE_M (OUTPUT_IMPEDANCE_M[31:16])
,.OUTPUT_IMPEDANCE_S (OUTPUT_IMPEDANCE_S[31:16])
,.DIFF_TERM (DIFF_TERM[31:16])
,.DIFF_TERM_ADV (DIFF_TERM_ADV[31:16])
,.LVDS_PRE_EMPHASIS (LVDS_PRE_EMPHASIS[31:16])
,.IBUF_DISABLE_0_USED (IBUF_DISABLE_0_USED[31:16])
,.IBUF_DISABLE_1_USED (IBUF_DISABLE_1_USED[31:16])
,.DYNAMIC_DCI_TS_0 (DYNAMIC_DCI_TS_0[31:16])
,.DYNAMIC_DCI_TS_1 (DYNAMIC_DCI_TS_1[31:16])
,.PHY2IOB_T_0_USED (PHY2IOB_T_0_USED[31:16])
,.PHY2IOB_T_1_USED (PHY2IOB_T_1_USED[31:16])
,.PR_CONST_DATA_M (PR_CONST_DATA_M[31:16])
,.PR_CONST_DATA_S (PR_CONST_DATA_S[31:16])
,.PR_CONST_TRI_M (PR_CONST_TRI_M[31:16])
,.PR_CONST_TRI_S (PR_CONST_TRI_S[31:16])
,.EN_OMUX (EN_OMUX[31:16])
,.VREF_H1M_PER_OCTAD_M (VREF_H1M_PER_OCTAD_M[31:16])
,.VREF_H1M_PER_OCTAD_S (VREF_H1M_PER_OCTAD_S[31:16])
,.VREF_H1M_VALUE_M (VREF_H1M_VALUE_M[31:16])
,.VREF_H1M_VALUE_S (VREF_H1M_VALUE_S[31:16])
,.VREF_H1P_PER_OCTAD_M (VREF_H1P_PER_OCTAD_M[31:16])
,.VREF_H1P_PER_OCTAD_S (VREF_H1P_PER_OCTAD_S[31:16])
,.VREF_H1P_VALUE_M (VREF_H1P_VALUE_M[31:16])
,.VREF_H1P_VALUE_S (VREF_H1P_VALUE_S[31:16])
,.DFE_EQ (DFE_EQ[31:16])
,.DFE_INIT (DFE_INIT[31:16])
,.DQS_ANA_DETECTION_M (DQS_ANA_DETECTION_M[31:16])
,.DQS_ANA_DETECTION_S (DQS_ANA_DETECTION_S[31:16])
,.DIFF_IN_PIN_SWAP (DIFF_IN_PIN_SWAP[31:16])
,.MIPI_CPHY_PAD (MIPI_CPHY_PAD[31:16])
,.MIPI_ALPRX_EN_M (MIPI_ALPRX_EN_M[31:16])
,.MIPI_ALPRX_EN_S (MIPI_ALPRX_EN_S[31:16])
,.RX_IGNORE_KEEPER_M (RX_IGNORE_KEEPER_M[31:16])
,.RX_IGNORE_KEEPER_S (RX_IGNORE_KEEPER_S[31:16])
,.CCIO_EN_M (CCIO_EN_M[31:16])
,.CCIO_EN_S (CCIO_EN_S[31:16])
,.RX2TX_LOOPBACK_M (RX2TX_LOOPBACK_M[31:16])
,.RX2TX_LOOPBACK_S (RX2TX_LOOPBACK_S[31:16])
,.RX_CLOCK_ALIGN_M (RX_CLOCK_ALIGN_M[31:16])
,.RX_CLOCK_ALIGN_S (RX_CLOCK_ALIGN_S[31:16])
,.CASCADE_IDL (CASCADE_IDL[31:16])
,.TX2RX_PREDRV_LOOPBACK_M (TX2RX_PREDRV_LOOPBACK_M[31:16])
,.TX2RX_PREDRV_LOOPBACK_S (TX2RX_PREDRV_LOOPBACK_S[31:16])
,.SA_OFST_CAL (SA_OFST_CAL[31:16])
,.SA_H1PE_OFST_VAL_M (SA_H1PE_OFST_VAL_M[31:16])
,.SA_H1PO_OFST_VAL_M (SA_H1PO_OFST_VAL_M[31:16])
,.SA_H1ME_OFST_VAL_M (SA_H1ME_OFST_VAL_M[31:16])
,.SA_H1MO_OFST_VAL_M (SA_H1MO_OFST_VAL_M[31:16])
,.SA_H1PE_OFST_POL_M (SA_H1PE_OFST_POL_M[31:16])
,.SA_H1PO_OFST_POL_M (SA_H1PO_OFST_POL_M[31:16])
,.SA_H1ME_OFST_POL_M (SA_H1ME_OFST_POL_M[31:16])
,.SA_H1MO_OFST_POL_M (SA_H1MO_OFST_POL_M[31:16])
,.SA_H1PE_OFST_VAL_S (SA_H1PE_OFST_VAL_S[31:16])
,.SA_H1PO_OFST_VAL_S (SA_H1PO_OFST_VAL_S[31:16])
,.SA_H1ME_OFST_VAL_S (SA_H1ME_OFST_VAL_S[31:16])
,.SA_H1MO_OFST_VAL_S (SA_H1MO_OFST_VAL_S[31:16])
,.SA_H1PE_OFST_POL_S (SA_H1PE_OFST_POL_S[31:16])
,.SA_H1PO_OFST_POL_S (SA_H1PO_OFST_POL_S[31:16])
,.SA_H1ME_OFST_POL_S (SA_H1ME_OFST_POL_S[31:16])
,.SA_H1MO_OFST_POL_S (SA_H1MO_OFST_POL_S[31:16])
,.ADL_EN (ADL_EN[31:16])
,.ADL_OFST_CAL (ADL_OFST_CAL[31:16])
,.ADL_H1PE_OFST_POL_M (ADL_H1PE_OFST_POL_M[31:16])
,.ADL_H1ME_OFST_POL_M (ADL_H1ME_OFST_POL_M[31:16])
,.ADL_H1PO_OFST_POL_M (ADL_H1PO_OFST_POL_M[31:16])
,.ADL_H1MO_OFST_POL_M (ADL_H1MO_OFST_POL_M[31:16])
,.ADL_H1PE_OFST_VALUE_M (ADL_H1PE_OFST_VALUE_M[31:16])
,.ADL_H1ME_OFST_VALUE_M (ADL_H1ME_OFST_VALUE_M[31:16])
,.ADL_H1PO_OFST_VALUE_M (ADL_H1PO_OFST_VALUE_M[31:16])
,.ADL_H1MO_OFST_VALUE_M (ADL_H1MO_OFST_VALUE_M[31:16])
,.ADL_H1PE_OFST_POL_S (ADL_H1PE_OFST_POL_S[31:16])
,.ADL_H1ME_OFST_POL_S (ADL_H1ME_OFST_POL_S[31:16])
,.ADL_H1PO_OFST_POL_S (ADL_H1PO_OFST_POL_S[31:16])
,.ADL_H1MO_OFST_POL_S (ADL_H1MO_OFST_POL_S[31:16])
,.ADL_H1PE_OFST_VALUE_S (ADL_H1PE_OFST_VALUE_S[31:16])
,.ADL_H1ME_OFST_VALUE_S (ADL_H1ME_OFST_VALUE_S[31:16])
,.ADL_H1PO_OFST_VALUE_S (ADL_H1PO_OFST_VALUE_S[31:16])
,.ADL_H1MO_OFST_VALUE_S (ADL_H1MO_OFST_VALUE_S[31:16])
,.CTLE_H1P_OFST_VAL_M (CTLE_H1P_OFST_VAL_M[31:16])
,.CTLE_H1M_OFST_VAL_M (CTLE_H1M_OFST_VAL_M[31:16])
,.CTLE_H1P_OFST_POL_M (CTLE_H1P_OFST_POL_M[31:16])
,.CTLE_H1M_OFST_POL_M (CTLE_H1M_OFST_POL_M[31:16])
,.CTLE_H1P_OFST_VAL_S (CTLE_H1P_OFST_VAL_S[31:16])
,.CTLE_H1M_OFST_VAL_S (CTLE_H1M_OFST_VAL_S[31:16])
,.CTLE_H1P_OFST_POL_S (CTLE_H1P_OFST_POL_S[31:16])
,.CTLE_H1M_OFST_POL_S (CTLE_H1M_OFST_POL_S[31:16])
,.DFE_H2_TAP_WEIGHT_M (DFE_H2_TAP_WEIGHT_M[31:16])
,.DFE_H3_TAP_WEIGHT_M (DFE_H3_TAP_WEIGHT_M[31:16])
,.DFE_H4_TAP_WEIGHT_M (DFE_H4_TAP_WEIGHT_M[31:16])
,.DFE_H2_NEG_POL_M (DFE_H2_NEG_POL_M[31:16])
,.DFE_H3_NEG_POL_M (DFE_H3_NEG_POL_M[31:16])
,.DFE_H4_NEG_POL_M (DFE_H4_NEG_POL_M[31:16])
,.DFE_H2_TAP_WEIGHT_S (DFE_H2_TAP_WEIGHT_S[31:16])
,.DFE_H3_TAP_WEIGHT_S (DFE_H3_TAP_WEIGHT_S[31:16])
,.DFE_H4_TAP_WEIGHT_S (DFE_H4_TAP_WEIGHT_S[31:16])
,.DFE_H2_NEG_POL_S (DFE_H2_NEG_POL_S[31:16])
,.DFE_H3_NEG_POL_S (DFE_H3_NEG_POL_S[31:16])
,.DFE_H4_NEG_POL_S (DFE_H4_NEG_POL_S[31:16])
,.LL_2TO1_MODE_0 (LL_2TO1_MODE_0[31:16])
,.LL_2TO1_MODE_1 (LL_2TO1_MODE_1[31:16])
,.CTLE_EQ (CTLE_EQ[31:16])
,.CTLE_OFST (CTLE_OFST[31:16])
,.VCCINT_V1 (VCCINT_V1[31:16])
,.VCCINT_V2 (VCCINT_V2[31:16])
,.VCCINT_V3 (VCCINT_V3[31:16])
,.VCCINT_V4 (VCCINT_V4[31:16])
,.PHY2XCV_LATENCY (PHY2XCV_LATENCY[31:16])
,.RX_LOAD_DLY (RX_LOAD_DLY[31:16])
,.CPHY_TERM_M (CPHY_TERM_M[31:16])
,.CPHY_TERM_S (CPHY_TERM_S[31:16])
,.CPHY_TERM_ADV (CPHY_TERM_ADV[31:16])
,.MIPI_ALPTX_EN_M (MIPI_ALPTX_EN_M[31:16])
,.MIPI_ALPTX_EN_S (MIPI_ALPTX_EN_S[31:16])
,.VCCAUX_V1P2 (VCCAUX_V1P2[31:16])
,.VCCAUX_V1P35 (VCCAUX_V1P35[31:16])
,.VCCAUX_V1P5 (VCCAUX_V1P5[31:16])
,.RIUCLK_DBLR_BYPASS_XCVR (RIUCLK_DBLR_BYPASS_XCVR[31:16])
,.TX_INIT_0_XCVR (TX_INIT_0_XCVR[31:16])
,.TX_INIT_1_XCVR (TX_INIT_1_XCVR[31:16])
,.TX_INIT_T_XCVR (TX_INIT_T_XCVR[31:16])
,.CONTINUOUS_DQS_XCVR (CONTINUOUS_DQS_XCVR[31:16])
,.WR_DQ0_MUXSEL_XCVR (WR_DQ0_MUXSEL_XCVR[31:16])
,.WR_EN0_MUXSEL_XCVR (WR_EN0_MUXSEL_XCVR[31:16])
,.WR_DQ1_MUXSEL_XCVR (WR_DQ1_MUXSEL_XCVR[31:16])
,.WR_EN1_MUXSEL_XCVR (WR_EN1_MUXSEL_XCVR[31:16])
,.WR_CTL_MUXSEL_XCVR (WR_CTL_MUXSEL_XCVR[31:16])
,.RD_CTL_MUXSEL_XCVR (RD_CTL_MUXSEL_XCVR[31:16])
,.ROUTETHRU_0_XCVR (ROUTETHRU_0_XCVR[31:16])
,.ROUTETHRU_1_XCVR (ROUTETHRU_1_XCVR[31:16])
,.RX_DATA_WIDTH_XCVR (RX_DATA_WIDTH_XCVR[31:16])
,.TX_DATA_WIDTH_XCVR (TX_DATA_WIDTH_XCVR[31:16])
,.CTLE_EQ_M (CTLE_EQ_M[31:16])
,.CTLE_EQ_S (CTLE_EQ_S[31:16])
,.CTLE_OFST_M (CTLE_OFST_M[31:16])
,.CTLE_OFST_S (CTLE_OFST_S[31:16])
,.SA_OFST_CAL_M (SA_OFST_CAL_M[31:16])
,.SA_OFST_CAL_S (SA_OFST_CAL_S[31:16])
,.CASCADE_IDL_M (CASCADE_IDL_M[31:16])
,.CASCADE_IDL_S (CASCADE_IDL_S[31:16])
,.CASCADE_ODL_M (CASCADE_ODL_M[31:16])
,.CASCADE_ODL_S (CASCADE_ODL_S[31:16])
,.DFE_EQ_M (DFE_EQ_M[31:16])
,.DFE_EQ_S (DFE_EQ_S[31:16])
,.DFE_INIT_M (DFE_INIT_M[31:16])
,.DFE_INIT_S (DFE_INIT_S[31:16])
,.DIFF_SLAVE_RX_EN (DIFF_SLAVE_RX_EN[31:16])
,.MIPI_CPHY_PAD_M (MIPI_CPHY_PAD_M[31:16])
,.MIPI_CPHY_PAD_S (MIPI_CPHY_PAD_S[31:16])
,.RX_GATING (RX_GATING[31:16])
,.USE_IBUFDISABLE_M (USE_IBUFDISABLE_M[31:16])
,.USE_IBUFDISABLE_S (USE_IBUFDISABLE_S[31:16])
,.PHY_REGENERATE ("false")
) x5phio_hb_wrapper_bank1 (
 .PHY_CLK (DMC2PHY5_CLK[7:4])
,.PHY_RST (DMC2PHY5_RST[7:4])
//APB Interface Connections
,.PCLK (pclk_bank1)
,.PRESETN (presetn_bank1)
,.PSEL (psel_bank1)
,.PENABLE (penable_bank1)
,.PREADY (pready_bank1)
,.PADDR (paddr_bank1)
,.PWRITE (pwrite_bank1)
,.PWDATA (pwdata_bank1)
,.PRDATA (prdata_bank1)
,.PSLVERR (pslverr_bank1)
,.PHY_D (DMC_D[1023:512])
,.PHY_Q (DMC_Q[1023:512])
,.PHY_RDCS0(HBW_DMC2PHY_RDCS0[63:32])                          
,.PHY_RDCS1(HBW_DMC2PHY_RDCS1[63:32])                          
,.PHY_RDEN(HBW_DMC2PHY_RDEN[63:32])                          
,.PHY_WRCS0(HBW_DMC2PHY_WRCS0[63:32])                           
,.PHY_WRCS1(HBW_DMC2PHY_WRCS1[63:32])                         
,.PHY_WREN(HBW_DMC2PHY_WREN[63:32])
,.PHY_FIFO_RDEN (HBW_DMC2PHY5_FIFO_RDEN[15:8])
,.PHY_RXFIFO_RDCLK (HBW_DMC2APB5_RDCLK[15:8])
,.PHY_FIFO_EMPTY (HBW_PHY52DMC_FIFO_EMPTY[15:8])
,.PLL_CLK0(clkoutphy_0[1])
,.PLL_CLK90(clkoutphy_90[1])
//IOB Map
,.IOB ({ch0_lpddr5_ck_c[0],ch0_lpddr5_ck_t[0],ch0_lpddr5_dq[19],ch0_lpddr5_dq[18],ch0_lpddr5_wck_c[2],ch0_lpddr5_wck_t[2],ch0_lpddr5_dq[17],ch0_lpddr5_dq[16],ch0_lpddr5_ca[0],ch0_lpddr5_dmi[2],ch0_lpddr5_dq[23],ch0_lpddr5_dq[22],ch0_lpddr5_rdqs_c[2],ch0_lpddr5_rdqs_t[2],ch0_lpddr5_dq[21],ch0_lpddr5_dq[20],unused[15],ch0_lpddr5_dmi[3],ch0_lpddr5_dq[27],ch0_lpddr5_dq[26],ch0_lpddr5_wck_c[3],ch0_lpddr5_wck_t[3],ch0_lpddr5_dq[25],ch0_lpddr5_dq[24],ch0_lpddr5_cs[1],ch0_lpddr5_cs[0],ch0_lpddr5_dq[31],ch0_lpddr5_dq[30],ch0_lpddr5_rdqs_c[3],ch0_lpddr5_rdqs_t[3],ch0_lpddr5_dq[29],ch0_lpddr5_dq[28]})
,.XCV2PHY_LP_I_0 ({unused_0[15],unused_0[14],unused_0[13],unused_0[12],unused_0[11],unused_0[10],unused_0[9],unused_0[8],unused_0[7],unused_0[6],unused_0[5],unused_0[4],unused_0[3],unused_0[2],unused_0[1],unused_0[0]})
,.XCV2PHY_LP_I_1 ({unused_1[15],unused_1[14],unused_1[13],unused_1[12],unused_1[11],unused_1[10],unused_1[9],unused_1[8],unused_1[7],unused_1[6],unused_1[5],unused_1[4],unused_1[3],unused_1[2],unused_1[1],unused_1[0]})
///
///,.DYN_DCI_IN({32{1'b1}})
///,.IBUFDISABLE({32{1'b1}})
///,.PHY_KEEPER_EN({32{1'b1}})
///,.PHY_LP_RX_DIS_OR_TERM_EN({16{1'b1}})
///,.PHY_LP_TX_O_0({16{1'b1}})
///,.PHY_LP_TX_O_1({16{1'b1}})
///,.PHY_LP_TX_T({16{1'b1}})
///,.T({32{1'b1}})

///
);
`else
initial begin
  fork : NOC_VALID_check
    begin
      wait(|noc2dmc_valid_in_0);
      disable NOC_VALID_check;
    end
    begin
      wait(|noc2dmc_valid_in_1);
      disable NOC_VALID_check;
    end
  join_any
  if ($isunknown(sys_clk_i)) begin
    $display("%m :: %0t :: sys_clk_i is un-connected",$realtime);
    $fatal(1,"");
  end
end

// TO DO - 
//      Pass the Half Bank number as parameter
//      Connect MC_CLK, PLL_CLK, MC_RST and PLL_RST with corresponding signals

// Instantiate PHY half bank Wrapper
  ddr5mc_bfm_x5phy_bfm_hb_wrapper  #(
    .HB_NO (0),  // Pass the Half Bank Numbers 
    .DRAM_TYPE (REG_CONFIG0[0]),
    .RDIMM_SDR_MODE(REG_CONFIG0[1]),
    .RD_DBI_EN (XPI_READ_DBI[0]),
    .PO_SELECT  (13)
  )
   u_hb_wrapper0
  (
    .MC_CLK             (dmc_clk_0)
   ,.PLL_CLK            (clkoutphy_0[0])
   ,.MC_RST             (DMC2PHY5_RST[0])
   ,.PLL_RST            (DMC2PHY5_RST[1])
   ,.PHY_WREN           (HBW_DMC2PHY_WREN[31:0])
   ,.PHY_D              (DMC_D[511:0])  // data,addr,dqs,dm,ck_t,ck_c,rst,cs
   ,.IOB                ({ch0_lpddr5_ca[1],ch0_lpddr5_ca[2],ch0_lpddr5_dq[15],ch0_lpddr5_dq[14],ch0_lpddr5_rdqs_c[1],ch0_lpddr5_rdqs_t[1],ch0_lpddr5_dq[13],ch0_lpddr5_dq[12],ch0_lpddr5_ca[3],ch0_lpddr5_dmi[1],ch0_lpddr5_dq[11],ch0_lpddr5_dq[10],ch0_lpddr5_wck_c[1],ch0_lpddr5_wck_t[1],ch0_lpddr5_dq[9],ch0_lpddr5_dq[8],ch0_lpddr5_ca[4],ch0_lpddr5_ca[5],ch0_lpddr5_dq[7],ch0_lpddr5_dq[6],ch0_lpddr5_rdqs_c[0],ch0_lpddr5_rdqs_t[0],ch0_lpddr5_dq[5],ch0_lpddr5_dq[4],ch0_lpddr5_ca[6],ch0_lpddr5_dmi[0],ch0_lpddr5_dq[3],ch0_lpddr5_dq[2],ch0_lpddr5_wck_c[0],ch0_lpddr5_wck_t[0],ch0_lpddr5_dq[1],ch0_lpddr5_dq[0]})   
   ,.PHY_FIFO_RDEN      (HBW_DMC2PHY5_FIFO_RDEN[7:0])
   ,.PHY_RDEN           (HBW_DMC2PHY_RDEN[31:0])                          
   ,.PHY_Q              (DMC_Q[511:0])
  );
// TO DO - 
//      Pass the Half Bank number as parameter
//      Connect MC_CLK, PLL_CLK, MC_RST and PLL_RST with corresponding signals

// Instantiate PHY half bank Wrapper
  ddr5mc_bfm_x5phy_bfm_hb_wrapper  #(
    .HB_NO (1),  // Pass the Half Bank Numbers 
    .DRAM_TYPE (REG_CONFIG0[0]),
    .RDIMM_SDR_MODE(REG_CONFIG0[1]),
    .RD_DBI_EN (XPI_READ_DBI[0]),
    .PO_SELECT  (13)
  )
   u_hb_wrapper1
  (
    .MC_CLK             (dmc_clk_0)
   ,.PLL_CLK            (clkoutphy_0[0])
   ,.MC_RST             (DMC2PHY5_RST[0])
   ,.PLL_RST            (DMC2PHY5_RST[1])
   ,.PHY_WREN           (HBW_DMC2PHY_WREN[63:32])
   ,.PHY_D              (DMC_D[1023:512])  // data,addr,dqs,dm,ck_t,ck_c,rst,cs
   ,.IOB                ({ch0_lpddr5_ck_c[0],ch0_lpddr5_ck_t[0],ch0_lpddr5_dq[19],ch0_lpddr5_dq[18],ch0_lpddr5_wck_c[2],ch0_lpddr5_wck_t[2],ch0_lpddr5_dq[17],ch0_lpddr5_dq[16],ch0_lpddr5_ca[0],ch0_lpddr5_dmi[2],ch0_lpddr5_dq[23],ch0_lpddr5_dq[22],ch0_lpddr5_rdqs_c[2],ch0_lpddr5_rdqs_t[2],ch0_lpddr5_dq[21],ch0_lpddr5_dq[20],unused[15],ch0_lpddr5_dmi[3],ch0_lpddr5_dq[27],ch0_lpddr5_dq[26],ch0_lpddr5_wck_c[3],ch0_lpddr5_wck_t[3],ch0_lpddr5_dq[25],ch0_lpddr5_dq[24],ch0_lpddr5_cs[1],ch0_lpddr5_cs[0],ch0_lpddr5_dq[31],ch0_lpddr5_dq[30],ch0_lpddr5_rdqs_c[3],ch0_lpddr5_rdqs_t[3],ch0_lpddr5_dq[29],ch0_lpddr5_dq[28]})   
   ,.PHY_FIFO_RDEN      (HBW_DMC2PHY5_FIFO_RDEN[15:8])
   ,.PHY_RDEN           (HBW_DMC2PHY_RDEN[63:32])                          
   ,.PHY_Q              (DMC_Q[1023:512])
  );
//synthesis translate_off
defparam DDRMC5_COMP.BM_DDRMC5E_INST.NOC_CLK_FREQ = 1000;
defparam DDRMC5_COMP.BM_DDRMC5E_INST.MODULAR_NOC_FLOW = 1;
defparam DDRMC5_COMP.BM_DDRMC5E_INST.IP_NAME = "bd_251f_MC0_ddrc_0";
defparam DDRMC5_COMP.BM_DDRMC5E_INST.REG_FILE = "nocattrs.dat";
defparam DDRMC5_COMP.BM_DDRMC5E_INST.u_ddr5mc_bfm_top_core_0.REG_PINOUT = 5'H0D;
//synthesis translate_on


`endif


wire [6*16-1:0] prdata_xpll;
wire [6*1 -1:0] pready_xpll;
wire [6*1 -1:0] pslverr_xpll;
wire [6*1 -1:0] pclk_xpll;
wire [6*1 -1:0] presetn_xpll;
wire [6*10-1:0] paddr_xpll;
wire [6*16-1:0] pwdata_xpll;
wire [6*1 -1:0] pwrite_xpll;
wire [6*1 -1:0] psel_xpll;
wire [6*1 -1:0] penable_xpll;

wire [6*1 -1:0] dmc_penable;
wire [6*1 -1:0] dmc_pd;

(* DONT_TOUCH = "TRUE", DDRMC_INIT_TIMEOUT = "0X00645703" *) DDRMC5E #(
      .A2A_CNTRL_MAP_0      (A2A_CNTRL_MAP_0), 
      .A2A_CNTRL_MAP_1      (A2A_CNTRL_MAP_1), 
      .A2A_CNTRL_MAP_2      (A2A_CNTRL_MAP_2), 
      .A2A_DIFF_C_PIN_MAP_0 (A2A_DIFF_C_PIN_MAP_0),  
      .A2A_DIFF_C_PIN_MAP_1 (A2A_DIFF_C_PIN_MAP_1),
      .A2A_DIFF_C_PIN_MAP_2 (A2A_DIFF_C_PIN_MAP_2),
      .A2A_DIFF_T_PIN_MAP_0 (A2A_DIFF_T_PIN_MAP_0),
      .A2A_DIFF_T_PIN_MAP_1 (A2A_DIFF_T_PIN_MAP_1),
      .A2A_DIFF_T_PIN_MAP_2 (A2A_DIFF_T_PIN_MAP_2),
      .A2A_DUAL_CHAN (A2A_DUAL_CHAN),
      .A2A_PIN_MAP_0 (A2A_PIN_MAP_0),
      .A2A_PIN_MAP_1 (A2A_PIN_MAP_1),
      .A2A_PIN_MAP_2 (A2A_PIN_MAP_2),
      .A2A_PIN_MAP_3 (A2A_PIN_MAP_3),
      .A2A_PIN_MAP_4 (A2A_PIN_MAP_4),
      .A2A_PIN_MAP_5 (A2A_PIN_MAP_5),
      .A2A_PIN_MAP_6 (A2A_PIN_MAP_6),
      .A2A_PIN_MAP_7 (A2A_PIN_MAP_7),
      .A2A_PIN_MAP_8 (A2A_PIN_MAP_8),
      .A2A_PIN_MAP_9 (A2A_PIN_MAP_9),
      .A2A_PIN_MAP_10 (A2A_PIN_MAP_10),
      .A2A_PIN_MAP_11 (A2A_PIN_MAP_11),
      .A2A_PIN_MAP_12 (A2A_PIN_MAP_12),
      .A2A_PIN_MAP_13 (A2A_PIN_MAP_13),
      .A2A_PIN_MAP_14 (A2A_PIN_MAP_14),
      .A2A_PIN_MAP_15 (A2A_PIN_MAP_15),
      .A2A_PIN_MAP_16 (A2A_PIN_MAP_16),
      .A2A_PIN_MAP_17 (A2A_PIN_MAP_17),
      .A2A_RD_MAP (A2A_RD_MAP),
      .A2A_RD_MAP_DBI_CH0_0 (A2A_RD_MAP_DBI_CH0_0),
      .A2A_RD_MAP_DBI_CH0_1 (A2A_RD_MAP_DBI_CH0_1),
      .A2A_RD_MAP_DBI_CH1_0 (A2A_RD_MAP_DBI_CH1_0),
      .A2A_RD_MAP_DBI_CH1_1 (A2A_RD_MAP_DBI_CH1_1),
      .A2A_RD_MAP_DQ_0 (A2A_RD_MAP_DQ_0),
      .A2A_RD_MAP_DQ_1 (A2A_RD_MAP_DQ_1),
      .A2A_RD_MAP_DQ_2 (A2A_RD_MAP_DQ_2),
      .A2A_RD_MAP_DQ_3 (A2A_RD_MAP_DQ_3),
      .A2A_RD_MAP_DQ_4 (A2A_RD_MAP_DQ_4),
      .A2A_RD_MAP_DQ_5 (A2A_RD_MAP_DQ_5),
      .A2A_RD_MAP_DQ_6 (A2A_RD_MAP_DQ_6),
      .A2A_RD_MAP_DQ_7 (A2A_RD_MAP_DQ_7),
      .A2A_RD_MAP_DQ_8 (A2A_RD_MAP_DQ_8),
      .A2A_RD_MAP_DQ_9 (A2A_RD_MAP_DQ_9),
      .ARBITER_CONFIG (ARBITER_CONFIG),
      .CAL_CS_CH (CAL_CS_CH),
      .CAL_MODE (CAL_MODE),
      .CK_PATTERN (CK_PATTERN),
      .CLK_GATE (CLK_GATE),
      .CPLX_BURST_ARRAY0 (CPLX_BURST_ARRAY0),
      .CPLX_BURST_ARRAY1 (CPLX_BURST_ARRAY1),
      .CPLX_BURST_ARRAY10 (CPLX_BURST_ARRAY10),
      .CPLX_BURST_ARRAY11 (CPLX_BURST_ARRAY11),
      .CPLX_BURST_ARRAY12 (CPLX_BURST_ARRAY12),
      .CPLX_BURST_ARRAY13 (CPLX_BURST_ARRAY13),
      .CPLX_BURST_ARRAY14 (CPLX_BURST_ARRAY14),
      .CPLX_BURST_ARRAY15 (CPLX_BURST_ARRAY15),
      .CPLX_BURST_ARRAY16 (CPLX_BURST_ARRAY16),
      .CPLX_BURST_ARRAY17 (CPLX_BURST_ARRAY17),
      .CPLX_BURST_ARRAY18 (CPLX_BURST_ARRAY18),
      .CPLX_BURST_ARRAY19 (CPLX_BURST_ARRAY19),
      .CPLX_BURST_ARRAY2 (CPLX_BURST_ARRAY2),
      .CPLX_BURST_ARRAY20 (CPLX_BURST_ARRAY20),
      .CPLX_BURST_ARRAY21 (CPLX_BURST_ARRAY21),
      .CPLX_BURST_ARRAY22 (CPLX_BURST_ARRAY22),
      .CPLX_BURST_ARRAY3 (CPLX_BURST_ARRAY3),
      .CPLX_BURST_ARRAY4 (CPLX_BURST_ARRAY4),
      .CPLX_BURST_ARRAY5 (CPLX_BURST_ARRAY5),
      .CPLX_BURST_ARRAY6 (CPLX_BURST_ARRAY6),
      .CPLX_BURST_ARRAY7 (CPLX_BURST_ARRAY7),
      .CPLX_BURST_ARRAY8 (CPLX_BURST_ARRAY8),
      .CPLX_BURST_ARRAY9 (CPLX_BURST_ARRAY9),
      .CPLX_CONFIG2 (CPLX_CONFIG2),
      .CPLX_PATTERN0 (CPLX_PATTERN0),
      .CPLX_PATTERN1 (CPLX_PATTERN1),
      .CPLX_PATTERN10 (CPLX_PATTERN10),
      .CPLX_PATTERN100 (CPLX_PATTERN100),
      .CPLX_PATTERN101 (CPLX_PATTERN101),
      .CPLX_PATTERN102 (CPLX_PATTERN102),
      .CPLX_PATTERN103 (CPLX_PATTERN103),
      .CPLX_PATTERN104 (CPLX_PATTERN104),
      .CPLX_PATTERN105 (CPLX_PATTERN105),
      .CPLX_PATTERN106 (CPLX_PATTERN106),
      .CPLX_PATTERN107 (CPLX_PATTERN107),
      .CPLX_PATTERN108 (CPLX_PATTERN108),
      .CPLX_PATTERN109 (CPLX_PATTERN109),
      .CPLX_PATTERN11 (CPLX_PATTERN11),
      .CPLX_PATTERN110 (CPLX_PATTERN110),
      .CPLX_PATTERN111 (CPLX_PATTERN111),
      .CPLX_PATTERN112 (CPLX_PATTERN112),
      .CPLX_PATTERN113 (CPLX_PATTERN113),
      .CPLX_PATTERN114 (CPLX_PATTERN114),
      .CPLX_PATTERN115 (CPLX_PATTERN115),
      .CPLX_PATTERN116 (CPLX_PATTERN116),
      .CPLX_PATTERN117 (CPLX_PATTERN117),
      .CPLX_PATTERN118 (CPLX_PATTERN118),
      .CPLX_PATTERN119 (CPLX_PATTERN119),
      .CPLX_PATTERN12 (CPLX_PATTERN12),
      .CPLX_PATTERN120 (CPLX_PATTERN120),
      .CPLX_PATTERN121 (CPLX_PATTERN121),
      .CPLX_PATTERN122 (CPLX_PATTERN122),
      .CPLX_PATTERN123 (CPLX_PATTERN123),
      .CPLX_PATTERN124 (CPLX_PATTERN124),
      .CPLX_PATTERN125 (CPLX_PATTERN125),
      .CPLX_PATTERN126 (CPLX_PATTERN126),
      .CPLX_PATTERN127 (CPLX_PATTERN127),
      .CPLX_PATTERN128 (CPLX_PATTERN128),
      .CPLX_PATTERN129 (CPLX_PATTERN129),
      .CPLX_PATTERN13 (CPLX_PATTERN13),
      .CPLX_PATTERN130 (CPLX_PATTERN130),
      .CPLX_PATTERN131 (CPLX_PATTERN131),
      .CPLX_PATTERN132 (CPLX_PATTERN132),
      .CPLX_PATTERN133 (CPLX_PATTERN133),
      .CPLX_PATTERN134 (CPLX_PATTERN134),
      .CPLX_PATTERN135 (CPLX_PATTERN135),
      .CPLX_PATTERN136 (CPLX_PATTERN136),
      .CPLX_PATTERN137 (CPLX_PATTERN137),
      .CPLX_PATTERN138 (CPLX_PATTERN138),
      .CPLX_PATTERN139 (CPLX_PATTERN139),
      .CPLX_PATTERN14 (CPLX_PATTERN14),
      .CPLX_PATTERN140 (CPLX_PATTERN140),
      .CPLX_PATTERN141 (CPLX_PATTERN141),
      .CPLX_PATTERN142 (CPLX_PATTERN142),
      .CPLX_PATTERN143 (CPLX_PATTERN143),
      .CPLX_PATTERN144 (CPLX_PATTERN144),
      .CPLX_PATTERN145 (CPLX_PATTERN145),
      .CPLX_PATTERN146 (CPLX_PATTERN146),
      .CPLX_PATTERN147 (CPLX_PATTERN147),
      .CPLX_PATTERN148 (CPLX_PATTERN148),
      .CPLX_PATTERN149 (CPLX_PATTERN149),
      .CPLX_PATTERN15 (CPLX_PATTERN15),
      .CPLX_PATTERN150 (CPLX_PATTERN150),
      .CPLX_PATTERN151 (CPLX_PATTERN151),
      .CPLX_PATTERN152 (CPLX_PATTERN152),
      .CPLX_PATTERN153 (CPLX_PATTERN153),
      .CPLX_PATTERN154 (CPLX_PATTERN154),
      .CPLX_PATTERN155 (CPLX_PATTERN155),
      .CPLX_PATTERN156 (CPLX_PATTERN156),
      .CPLX_PATTERN16 (CPLX_PATTERN16),
      .CPLX_PATTERN17 (CPLX_PATTERN17),
      .CPLX_PATTERN18 (CPLX_PATTERN18),
      .CPLX_PATTERN19 (CPLX_PATTERN19),
      .CPLX_PATTERN2 (CPLX_PATTERN2),
      .CPLX_PATTERN20 (CPLX_PATTERN20),
      .CPLX_PATTERN21 (CPLX_PATTERN21),
      .CPLX_PATTERN22 (CPLX_PATTERN22),
      .CPLX_PATTERN23 (CPLX_PATTERN23),
      .CPLX_PATTERN24 (CPLX_PATTERN24),
      .CPLX_PATTERN25 (CPLX_PATTERN25),
      .CPLX_PATTERN26 (CPLX_PATTERN26),
      .CPLX_PATTERN27 (CPLX_PATTERN27),
      .CPLX_PATTERN28 (CPLX_PATTERN28),
      .CPLX_PATTERN29 (CPLX_PATTERN29),
      .CPLX_PATTERN3 (CPLX_PATTERN3),
      .CPLX_PATTERN30 (CPLX_PATTERN30),
      .CPLX_PATTERN31 (CPLX_PATTERN31),
      .CPLX_PATTERN32 (CPLX_PATTERN32),
      .CPLX_PATTERN33 (CPLX_PATTERN33),
      .CPLX_PATTERN34 (CPLX_PATTERN34),
      .CPLX_PATTERN35 (CPLX_PATTERN35),
      .CPLX_PATTERN36 (CPLX_PATTERN36),
      .CPLX_PATTERN37 (CPLX_PATTERN37),
      .CPLX_PATTERN38 (CPLX_PATTERN38),
      .CPLX_PATTERN39 (CPLX_PATTERN39),
      .CPLX_PATTERN4 (CPLX_PATTERN4),
      .CPLX_PATTERN40 (CPLX_PATTERN40),
      .CPLX_PATTERN41 (CPLX_PATTERN41),
      .CPLX_PATTERN42 (CPLX_PATTERN42),
      .CPLX_PATTERN43 (CPLX_PATTERN43),
      .CPLX_PATTERN44 (CPLX_PATTERN44),
      .CPLX_PATTERN45 (CPLX_PATTERN45),
      .CPLX_PATTERN46 (CPLX_PATTERN46),
      .CPLX_PATTERN47 (CPLX_PATTERN47),
      .CPLX_PATTERN48 (CPLX_PATTERN48),
      .CPLX_PATTERN49 (CPLX_PATTERN49),
      .CPLX_PATTERN5 (CPLX_PATTERN5),
      .CPLX_PATTERN50 (CPLX_PATTERN50),
      .CPLX_PATTERN51 (CPLX_PATTERN51),
      .CPLX_PATTERN52 (CPLX_PATTERN52),
      .CPLX_PATTERN53 (CPLX_PATTERN53),
      .CPLX_PATTERN54 (CPLX_PATTERN54),
      .CPLX_PATTERN55 (CPLX_PATTERN55),
      .CPLX_PATTERN56 (CPLX_PATTERN56),
      .CPLX_PATTERN57 (CPLX_PATTERN57),
      .CPLX_PATTERN58 (CPLX_PATTERN58),
      .CPLX_PATTERN59 (CPLX_PATTERN59),
      .CPLX_PATTERN6 (CPLX_PATTERN6),
      .CPLX_PATTERN60 (CPLX_PATTERN60),
      .CPLX_PATTERN61 (CPLX_PATTERN61),
      .CPLX_PATTERN62 (CPLX_PATTERN62),
      .CPLX_PATTERN63 (CPLX_PATTERN63),
      .CPLX_PATTERN64 (CPLX_PATTERN64),
      .CPLX_PATTERN65 (CPLX_PATTERN65),
      .CPLX_PATTERN66 (CPLX_PATTERN66),
      .CPLX_PATTERN67 (CPLX_PATTERN67),
      .CPLX_PATTERN68 (CPLX_PATTERN68),
      .CPLX_PATTERN69 (CPLX_PATTERN69),
      .CPLX_PATTERN7 (CPLX_PATTERN7),
      .CPLX_PATTERN70 (CPLX_PATTERN70),
      .CPLX_PATTERN71 (CPLX_PATTERN71),
      .CPLX_PATTERN72 (CPLX_PATTERN72),
      .CPLX_PATTERN73 (CPLX_PATTERN73),
      .CPLX_PATTERN74 (CPLX_PATTERN74),
      .CPLX_PATTERN75 (CPLX_PATTERN75),
      .CPLX_PATTERN76 (CPLX_PATTERN76),
      .CPLX_PATTERN77 (CPLX_PATTERN77),
      .CPLX_PATTERN78 (CPLX_PATTERN78),
      .CPLX_PATTERN79 (CPLX_PATTERN79),
      .CPLX_PATTERN8 (CPLX_PATTERN8),
      .CPLX_PATTERN80 (CPLX_PATTERN80),
      .CPLX_PATTERN81 (CPLX_PATTERN81),
      .CPLX_PATTERN82 (CPLX_PATTERN82),
      .CPLX_PATTERN83 (CPLX_PATTERN83),
      .CPLX_PATTERN84 (CPLX_PATTERN84),
      .CPLX_PATTERN85 (CPLX_PATTERN85),
      .CPLX_PATTERN86 (CPLX_PATTERN86),
      .CPLX_PATTERN87 (CPLX_PATTERN87),
      .CPLX_PATTERN88 (CPLX_PATTERN88),
      .CPLX_PATTERN89 (CPLX_PATTERN89),
      .CPLX_PATTERN9 (CPLX_PATTERN9),
      .CPLX_PATTERN90 (CPLX_PATTERN90),
      .CPLX_PATTERN91 (CPLX_PATTERN91),
      .CPLX_PATTERN92 (CPLX_PATTERN92),
      .CPLX_PATTERN93 (CPLX_PATTERN93),
      .CPLX_PATTERN94 (CPLX_PATTERN94),
      .CPLX_PATTERN95 (CPLX_PATTERN95),
      .CPLX_PATTERN96 (CPLX_PATTERN96),
      .CPLX_PATTERN97 (CPLX_PATTERN97),
      .CPLX_PATTERN98 (CPLX_PATTERN98),
      .CPLX_PATTERN99 (CPLX_PATTERN99),
    //  .CRYPTO_CLKMON (CRYPTO_CLKMON),
    //  .CRYPTO_TEMP_CFG_DYN (CRYPTO_TEMP_CFG_DYN),
      .CRYPTO_TRSS_CONFIG (CRYPTO_TRSS_CONFIG),
      .CRYPTO_TRSS_CONFIG2 (CRYPTO_TRSS_CONFIG2),
      .CRYPTO_TRSS_PSTR0 (CRYPTO_TRSS_PSTR0),
      .CRYPTO_TRSS_PSTR1 (CRYPTO_TRSS_PSTR1),
      .CRYPTO_TRSS_PSTR10 (CRYPTO_TRSS_PSTR10),
      .CRYPTO_TRSS_PSTR11 (CRYPTO_TRSS_PSTR11),
      .CRYPTO_TRSS_PSTR2 (CRYPTO_TRSS_PSTR2),
      .CRYPTO_TRSS_PSTR3 (CRYPTO_TRSS_PSTR3),
      .CRYPTO_TRSS_PSTR4 (CRYPTO_TRSS_PSTR4),
      .CRYPTO_TRSS_PSTR5 (CRYPTO_TRSS_PSTR5),
      .CRYPTO_TRSS_PSTR6 (CRYPTO_TRSS_PSTR6),
      .CRYPTO_TRSS_PSTR7 (CRYPTO_TRSS_PSTR7),
      .CRYPTO_TRSS_PSTR8 (CRYPTO_TRSS_PSTR8),
      .CRYPTO_TRSS_PSTR9 (CRYPTO_TRSS_PSTR9),
      .DBG_TRIGGER (DBG_TRIGGER),
      .DDR5_READ_LFSR_CFG (DDR5_READ_LFSR_CFG),
      .DDR5_READ_LFSR_INVERT_31_0 (DDR5_READ_LFSR_INVERT_31_0),
      .DDR5_READ_LFSR_INVERT_39_32 (DDR5_READ_LFSR_INVERT_39_32),
      .DDR5_READ_LFSR_OPT_31_0 (DDR5_READ_LFSR_OPT_31_0),
      .DDR5_READ_LFSR_OPT_39_32 (DDR5_READ_LFSR_OPT_39_32),
      .DDR5_READ_LFSR_PAT_31_0 (DDR5_READ_LFSR_PAT_31_0),
      .DDR5_READ_LFSR_PAT_39_32 (DDR5_READ_LFSR_PAT_39_32),
      .DDR5_SPARE_DYN_CFG0 (DDR5_SPARE_DYN_CFG0),
      .DDR5_SPARE_STA_CFG0 (DDR5_SPARE_STA_CFG0),
      .EXMON_CLR_EXE (EXMON_CLR_EXE),
      .FIFO_RDEN (FIFO_RDEN),
      .LP5_MRS_BIT_MUX_BYTE0 (LP5_MRS_BIT_MUX_BYTE0),
      .LP5_MRS_BIT_MUX_BYTE1 (LP5_MRS_BIT_MUX_BYTE1),
      .LP5_MRS_BIT_MUX_BYTE2 (LP5_MRS_BIT_MUX_BYTE2),
      .LP5_MRS_BIT_MUX_BYTE3 (LP5_MRS_BIT_MUX_BYTE3),
      .PHY_RANK_READ_OVERRIDE (PHY_RANK_READ_OVERRIDE),
      .PHY_RANK_WRITE_OVERRIDE (PHY_RANK_WRITE_OVERRIDE),
      .PHY_RDEN0 (PHY_RDEN0),
      .PHY_RDEN1 (PHY_RDEN1),
      .PHY_RDEN2 (PHY_RDEN2),
      .PHY_RDEN3 (PHY_RDEN3),
      .PHY_RDEN4 (PHY_RDEN4),
      .PHY_RDEN5 (PHY_RDEN5),
      .PHY_RDEN6 (PHY_RDEN6),
      .PHY_RDEN7 (PHY_RDEN7),
      .PHY_RDEN8 (PHY_RDEN8),
      .PHY_RDEN9 (PHY_RDEN9),
      .PRBS_MAX_LOOPS (PRBS_MAX_LOOPS),
      .PRBS_MAX_ROW_COL (PRBS_MAX_ROW_COL),
      .PRBS_SEED0 (PRBS_SEED0),
      .PRBS_SEED1 (PRBS_SEED1),
      .PRBS_SEED2 (PRBS_SEED2),
      .PRBS_SEED3 (PRBS_SEED3),
      .PRBS_SEED4 (PRBS_SEED4),
      .PRBS_SEED5 (PRBS_SEED5),
      .PRBS_SEED6 (PRBS_SEED6),
      .PRBS_SEED7 (PRBS_SEED7),
      .PRBS_SEED8 (PRBS_SEED8),
      .PRBS_TREF (PRBS_TREF),
      .RAM_ERR_EN (RAM_ERR_EN),
      .RAM_SETTING_RF2PHS (RAM_SETTING_RF2PHS),
      .RAM_SETTING_RFSPHD (RAM_SETTING_RFSPHD),
      .RAM_SETTING_SRSPHD (RAM_SETTING_SRSPHD),
      .READ_DATA_EARLY_ID (READ_DATA_EARLY_ID),
      .REG_ADEC0 (REG_ADEC0),
      .REG_ADEC1 (REG_ADEC1),
      .REG_ADEC10 (REG_ADEC10),
      .REG_ADEC11 (REG_ADEC11),
      .REG_ADEC12 (REG_ADEC12),
      .REG_ADEC13 (REG_ADEC13),
      .REG_ADEC14 (REG_ADEC14),
      .REG_ADEC15 (REG_ADEC15),
      .REG_ADEC16 (REG_ADEC16),
      .REG_ADEC2 (REG_ADEC2),
      .REG_ADEC3 (REG_ADEC3),
      .REG_ADEC4 (REG_ADEC4),
      .REG_ADEC5 (REG_ADEC5),
      .REG_ADEC6 (REG_ADEC6),
      .REG_ADEC7 (REG_ADEC7),
      .REG_ADEC8 (REG_ADEC8),
      .REG_ADEC9 (REG_ADEC9),
      .REG_ADEC_CHK0 (REG_ADEC_CHK0),
      .REG_ADEC_CHK1 (REG_ADEC_CHK1),
      .REG_ADEC_CHK2 (REG_ADEC_CHK2),
      .REG_ADEC_CHK3 (REG_ADEC_CHK3),
      .REG_ADEC_ILC (REG_ADEC_ILC),
      .REG_ADEC_MEMFILL0_HIGH (REG_ADEC_MEMFILL0_HIGH),
      .REG_ADEC_MEMFILL0_LOW (REG_ADEC_MEMFILL0_LOW),
      .REG_ADEC_MEMFILL1_HIGH (REG_ADEC_MEMFILL1_HIGH),
      .REG_ADEC_MEMFILL1_LOW (REG_ADEC_MEMFILL1_LOW),
      .REG_AUTH_FAILURE (REG_AUTH_FAILURE),
      .REG_CLKMON (REG_CLKMON),
      .REG_CMDQ_BER_RATE_CTRL (REG_CMDQ_BER_RATE_CTRL),
      .REG_CMDQ_BEW_RATE_CTRL (REG_CMDQ_BEW_RATE_CTRL),
      .REG_CMDQ_ISR_RATE_CTRL (REG_CMDQ_ISR_RATE_CTRL),
      .REG_CMDQ_ISW_RATE_CTRL (REG_CMDQ_ISW_RATE_CTRL),
      .REG_CMDQ_LLR_RATE_CTRL (REG_CMDQ_LLR_RATE_CTRL),
      .REG_COM_1 (REG_COM_1),
      .REG_COM_2 (REG_COM_2),
      .REG_COM_3 (REG_COM_3),
      .REG_COM_6 (REG_COM_6),
      .REG_CONFIG0 (REG_CONFIG0),
      .REG_CONFIG1 (REG_CONFIG1),
      .REG_CONFIG2 (REG_CONFIG2),
      .REG_CONFIG3 (REG_CONFIG3),
      .REG_CONFIG4 (REG_CONFIG4),
      .REG_CRP_ARB (REG_CRP_ARB),
      .REG_CRYPTO_CTRL (REG_CRYPTO_CTRL),
      .REG_CRYPTO_GCM_BM (REG_CRYPTO_GCM_BM),
      .REG_CRYPTO_KEY_GEN (REG_CRYPTO_KEY_GEN),
      .REG_CRYPTO_QOS (REG_CRYPTO_QOS),
      .REG_CRYPTO_REKEY (REG_CRYPTO_REKEY),
      .REG_CRYPTO_XTS_BM (REG_CRYPTO_XTS_BM),
      .REG_ERR_FATAL_EN (REG_ERR_FATAL_EN),
      .REG_ERR_NON_FATAL_EN (REG_ERR_NON_FATAL_EN),
      .REG_GCM0 (REG_GCM0),
      .REG_GCM1 (REG_GCM1),
      .REG_GCM10 (REG_GCM10),
      .REG_GCM11 (REG_GCM11),
      .REG_GCM12 (REG_GCM12),
      .REG_GCM13 (REG_GCM13),
      .REG_GCM14 (REG_GCM14),
      .REG_GCM15 (REG_GCM15),
      .REG_GCM2 (REG_GCM2),
      .REG_GCM3 (REG_GCM3),
      .REG_GCM4 (REG_GCM4),
      .REG_GCM5 (REG_GCM5),
      .REG_GCM6 (REG_GCM6),
      .REG_GCM7 (REG_GCM7),
      .REG_GCM8 (REG_GCM8),
      .REG_GCM9 (REG_GCM9),
      .REG_GCM_ILC (REG_GCM_ILC),
      .REG_KAT_ZEROIZE (REG_KAT_ZEROIZE),
      .REG_KEY_SCRUB (REG_KEY_SCRUB),
      .REG_META_C_SCRUB (REG_META_C_SCRUB),
      .REG_DRAM_ARB (REG_DRAM_ARB),
      .REG_MRS_0 (REG_MRS_0),
      .REG_MRS_1 (REG_MRS_1),
      .REG_MRS_2 (REG_MRS_2),
      .REG_MRS_7 (REG_MRS_7),
      .REG_NSU0_PORT (REG_NSU0_PORT),
      .REG_NSU1_PORT (REG_NSU1_PORT),
      .REG_NSU_0_EGR (REG_NSU_0_EGR),
      .REG_NSU_0_ING (REG_NSU_0_ING),
      .REG_NSU_0_R_EGR (REG_NSU_0_R_EGR),
      .REG_NSU_0_W_EGR (REG_NSU_0_W_EGR),
      .REG_NSU_1_EGR (REG_NSU_1_EGR),
      .REG_NSU_1_ING (REG_NSU_1_ING),
      .REG_NSU_1_R_EGR (REG_NSU_1_R_EGR),
      .REG_NSU_1_W_EGR (REG_NSU_1_W_EGR),
      .REG_P0_BER_RATE_CTRL (REG_P0_BER_RATE_CTRL),
      .REG_P0_BEW_RATE_CTRL (REG_P0_BEW_RATE_CTRL),
      .REG_P0_ISR_RATE_CTRL (REG_P0_ISR_RATE_CTRL),
      .REG_P0_ISW_RATE_CTRL (REG_P0_ISW_RATE_CTRL),
      .REG_P0_LLR_RATE_CTRL (REG_P0_LLR_RATE_CTRL),
      .REG_P1_BER_RATE_CTRL (REG_P1_BER_RATE_CTRL),
      .REG_P1_BEW_RATE_CTRL (REG_P1_BEW_RATE_CTRL),
      .REG_P1_ISR_RATE_CTRL (REG_P1_ISR_RATE_CTRL),
      .REG_P1_ISW_RATE_CTRL (REG_P1_ISW_RATE_CTRL),
      .REG_P1_LLR_RATE_CTRL (REG_P1_LLR_RATE_CTRL),
      .REG_PINOUT (REG_PINOUT),
      .REG_PINOUT_ADDR_MUX_0 (REG_PINOUT_ADDR_MUX_0),
      .REG_PINOUT_ADDR_MUX_1 (REG_PINOUT_ADDR_MUX_1),
      .REG_PINOUT_ADDR_MUX_2 (REG_PINOUT_ADDR_MUX_2),
      .REG_PT_CONFIG (REG_PT_CONFIG),
      .REG_QOS0 (REG_QOS0),
      .REG_QOS1 (REG_QOS1),
      .REG_QOS2 (REG_QOS2),
      .REG_QOS_RATE_CTRL_SCALE (REG_QOS_RATE_CTRL_SCALE),
      .REG_QOS_TIMEOUT0 (REG_QOS_TIMEOUT0),
      .REG_QOS_TIMEOUT1 (REG_QOS_TIMEOUT1),
      .REG_QOS_TIMEOUT2 (REG_QOS_TIMEOUT2),
      .REG_RATE_CTRL_SCALE (REG_RATE_CTRL_SCALE),
      .REG_RD_CONFIG (REG_RD_CONFIG),
      .REG_RD_DRR_TKN_P0 (REG_RD_DRR_TKN_P0),
      .REG_RD_DRR_TKN_P1 (REG_RD_DRR_TKN_P1),
      .REG_REF_0 (REG_REF_0),
      .REG_REF_1 (REG_REF_1),
      .REG_REF_2 (REG_REF_2),
      .REG_REF_3 (REG_REF_3),
      .REG_REF_4 (REG_REF_4),
      .REG_REF_5 (REG_REF_5),
      .REG_REKEY_CTRL (REG_REKEY_CTRL),
      .REG_RETRY_0 (REG_RETRY_0),
      .REG_RETRY_1 (REG_RETRY_1),
      .REG_RETRY_2 (REG_RETRY_2),
      .REG_RFM (REG_RFM),
      .REG_RFM_1 (REG_RFM_1),
      .REG_SAFE_CONFIG0 (REG_SAFE_CONFIG0),
      .REG_SAFE_CONFIG1 (REG_SAFE_CONFIG1),
      .REG_SAFE_CONFIG10 (REG_SAFE_CONFIG10),
      .REG_SAFE_CONFIG11 (REG_SAFE_CONFIG11),
      .REG_SAFE_CONFIG12 (REG_SAFE_CONFIG12),
      .REG_SAFE_CONFIG13 (REG_SAFE_CONFIG13),
      .REG_SAFE_CONFIG14 (REG_SAFE_CONFIG14),
      .REG_SAFE_CONFIG15 (REG_SAFE_CONFIG15),
      .REG_SAFE_CONFIG2 (REG_SAFE_CONFIG2),
      .REG_SAFE_CONFIG3 (REG_SAFE_CONFIG3),
      .REG_SAFE_CONFIG4 (REG_SAFE_CONFIG4),
      .REG_SAFE_CONFIG5 (REG_SAFE_CONFIG5),
      .REG_SAFE_CONFIG6 (REG_SAFE_CONFIG6),
      .REG_SAFE_CONFIG7 (REG_SAFE_CONFIG7),
      .REG_SAFE_CONFIG8 (REG_SAFE_CONFIG8),
      .REG_SAFE_CONFIG9 (REG_SAFE_CONFIG9),
      .REG_SAFE_MUX (REG_SAFE_MUX),
      .REG_SCRUB_ADDR_RANGE_HI (REG_SCRUB_ADDR_RANGE_HI),
      .REG_SCRUB_ADDR_RANGE_LO (REG_SCRUB_ADDR_RANGE_LO),
      .REG_SCRUB_BASE_ADDR_HI (REG_SCRUB_BASE_ADDR_HI),
      .REG_SCRUB_BASE_ADDR_LO (REG_SCRUB_BASE_ADDR_LO),
      .REG_SCRUB_CONFIG (REG_SCRUB_CONFIG),
      .REG_SCRUB_DEBUG_MODE (REG_SCRUB_DEBUG_MODE),
      .REG_SCRUB_INTVL (REG_SCRUB_INTVL),
      .REG_SCRUB_OTF (REG_SCRUB_OTF),
      .REG_SCRUB_PER_RD (REG_SCRUB_PER_RD),
      .REG_SCRUB_TAP (REG_SCRUB_TAP),
      .REG_SCRUB_TO (REG_SCRUB_TO),
      .REG_SCRUB_WAIT (REG_SCRUB_WAIT),
      .REG_SND_AUTH_SCRUB (REG_SND_AUTH_SCRUB),
      .REG_TIMER_FIFO (REG_TIMER_FIFO),
      .REG_TXN_CONFIG (REG_TXN_CONFIG),
      .REG_TXN_CONFIG_1 (REG_TXN_CONFIG_1),
      .REG_TXN_CONFIG_2 (REG_TXN_CONFIG_2),
      .REG_TXN_CONFIG_3 (REG_TXN_CONFIG_3),
      .REG_WR_CONFIG (REG_WR_CONFIG),
      .REG_WR_DRR_TKN_P0 (REG_WR_DRR_TKN_P0),
      .REG_WR_DRR_TKN_P1 (REG_WR_DRR_TKN_P1),
      .TRSS_TIMEOUT (TRSS_TIMEOUT),
      .TXNQ_ENTRY_COUNT_MODE (TXNQ_ENTRY_COUNT_MODE),
      .TXNQ_RD_PRIORITY (TXNQ_RD_PRIORITY),
      .TXNQ_WR_PRIORITY (TXNQ_WR_PRIORITY),
 //     .XMPU_LOCK (XMPU_LOCK),
 //     .ADEC_LOCK (ADEC_LOCK),
      .X5PHYIO_STARTUP (X5PHYIO_STARTUP),
      .XMPU_CONFIG0 (XMPU_CONFIG0),
      .XMPU_CONFIG1 (XMPU_CONFIG1),
      .XMPU_CONFIG10 (XMPU_CONFIG10),
      .XMPU_CONFIG11 (XMPU_CONFIG11),
      .XMPU_CONFIG12 (XMPU_CONFIG12),
      .XMPU_CONFIG13 (XMPU_CONFIG13),
      .XMPU_CONFIG14 (XMPU_CONFIG14),
      .XMPU_CONFIG15 (XMPU_CONFIG15),
      .XMPU_CONFIG2 (XMPU_CONFIG2),
      .XMPU_CONFIG3 (XMPU_CONFIG3),
      .XMPU_CONFIG4 (XMPU_CONFIG4),
      .XMPU_CONFIG5 (XMPU_CONFIG5),
      .XMPU_CONFIG6 (XMPU_CONFIG6),
      .XMPU_CONFIG7 (XMPU_CONFIG7),
      .XMPU_CONFIG8 (XMPU_CONFIG8),
      .XMPU_CONFIG9 (XMPU_CONFIG9),
      .XMPU_CRPTO_CFG0_0 (XMPU_CRPTO_CFG0_0),
      .XMPU_CRPTO_CFG0_1 (XMPU_CRPTO_CFG0_1),
      .XMPU_CRPTO_CFG0_10 (XMPU_CRPTO_CFG0_10),
      .XMPU_CRPTO_CFG0_11 (XMPU_CRPTO_CFG0_11),
      .XMPU_CRPTO_CFG0_12 (XMPU_CRPTO_CFG0_12),
      .XMPU_CRPTO_CFG0_13 (XMPU_CRPTO_CFG0_13),
      .XMPU_CRPTO_CFG0_14 (XMPU_CRPTO_CFG0_14),
      .XMPU_CRPTO_CFG0_15 (XMPU_CRPTO_CFG0_15),
      .XMPU_CRPTO_CFG0_2 (XMPU_CRPTO_CFG0_2),
      .XMPU_CRPTO_CFG0_3 (XMPU_CRPTO_CFG0_3),
      .XMPU_CRPTO_CFG0_4 (XMPU_CRPTO_CFG0_4),
      .XMPU_CRPTO_CFG0_5 (XMPU_CRPTO_CFG0_5),
      .XMPU_CRPTO_CFG0_6 (XMPU_CRPTO_CFG0_6),
      .XMPU_CRPTO_CFG0_7 (XMPU_CRPTO_CFG0_7),
      .XMPU_CRPTO_CFG0_8 (XMPU_CRPTO_CFG0_8),
      .XMPU_CRPTO_CFG0_9 (XMPU_CRPTO_CFG0_9),
      .XMPU_CTRL (XMPU_CTRL),
      .XMPU_END_HI0 (XMPU_END_HI0),
      .XMPU_END_HI1 (XMPU_END_HI1),
      .XMPU_END_HI10 (XMPU_END_HI10),
      .XMPU_END_HI11 (XMPU_END_HI11),
      .XMPU_END_HI12 (XMPU_END_HI12),
      .XMPU_END_HI13 (XMPU_END_HI13),
      .XMPU_END_HI14 (XMPU_END_HI14),
      .XMPU_END_HI15 (XMPU_END_HI15),
      .XMPU_END_HI2 (XMPU_END_HI2),
      .XMPU_END_HI3 (XMPU_END_HI3),
      .XMPU_END_HI4 (XMPU_END_HI4),
      .XMPU_END_HI5 (XMPU_END_HI5),
      .XMPU_END_HI6 (XMPU_END_HI6),
      .XMPU_END_HI7 (XMPU_END_HI7),
      .XMPU_END_HI8 (XMPU_END_HI8),
      .XMPU_END_HI9 (XMPU_END_HI9),
      .XMPU_END_LO0 (XMPU_END_LO0),
      .XMPU_END_LO1 (XMPU_END_LO1),
      .XMPU_END_LO10 (XMPU_END_LO10),
      .XMPU_END_LO11 (XMPU_END_LO11),
      .XMPU_END_LO12 (XMPU_END_LO12),
      .XMPU_END_LO13 (XMPU_END_LO13),
      .XMPU_END_LO14 (XMPU_END_LO14),
      .XMPU_END_LO15 (XMPU_END_LO15),
      .XMPU_END_LO2 (XMPU_END_LO2),
      .XMPU_END_LO3 (XMPU_END_LO3),
      .XMPU_END_LO4 (XMPU_END_LO4),
      .XMPU_END_LO5 (XMPU_END_LO5),
      .XMPU_END_LO6 (XMPU_END_LO6),
      .XMPU_END_LO7 (XMPU_END_LO7),
      .XMPU_END_LO8 (XMPU_END_LO8),
      .XMPU_END_LO9 (XMPU_END_LO9),
      .XMPU_MASTER0 (XMPU_MASTER0),
      .XMPU_MASTER1 (XMPU_MASTER1),
      .XMPU_MASTER10 (XMPU_MASTER10),
      .XMPU_MASTER11 (XMPU_MASTER11),
      .XMPU_MASTER12 (XMPU_MASTER12),
      .XMPU_MASTER13 (XMPU_MASTER13),
      .XMPU_MASTER14 (XMPU_MASTER14),
      .XMPU_MASTER15 (XMPU_MASTER15),
      .XMPU_MASTER2 (XMPU_MASTER2),
      .XMPU_MASTER3 (XMPU_MASTER3),
      .XMPU_MASTER4 (XMPU_MASTER4),
      .XMPU_MASTER5 (XMPU_MASTER5),
      .XMPU_MASTER6 (XMPU_MASTER6),
      .XMPU_MASTER7 (XMPU_MASTER7),
      .XMPU_MASTER8 (XMPU_MASTER8),
      .XMPU_MASTER9 (XMPU_MASTER9),
      .XMPU_START_HI0 (XMPU_START_HI0),
      .XMPU_START_HI1 (XMPU_START_HI1),
      .XMPU_START_HI10 (XMPU_START_HI10),
      .XMPU_START_HI11 (XMPU_START_HI11),
      .XMPU_START_HI12 (XMPU_START_HI12),
      .XMPU_START_HI13 (XMPU_START_HI13),
      .XMPU_START_HI14 (XMPU_START_HI14),
      .XMPU_START_HI15 (XMPU_START_HI15),
      .XMPU_START_HI2 (XMPU_START_HI2),
      .XMPU_START_HI3 (XMPU_START_HI3),
      .XMPU_START_HI4 (XMPU_START_HI4),
      .XMPU_START_HI5 (XMPU_START_HI5),
      .XMPU_START_HI6 (XMPU_START_HI6),
      .XMPU_START_HI7 (XMPU_START_HI7),
      .XMPU_START_HI8 (XMPU_START_HI8),
      .XMPU_START_HI9 (XMPU_START_HI9),
      .XMPU_START_LO0 (XMPU_START_LO0),
      .XMPU_START_LO1 (XMPU_START_LO1),
      .XMPU_START_LO10 (XMPU_START_LO10),
      .XMPU_START_LO11 (XMPU_START_LO11),
      .XMPU_START_LO12 (XMPU_START_LO12),
      .XMPU_START_LO13 (XMPU_START_LO13),
      .XMPU_START_LO14 (XMPU_START_LO14),
      .XMPU_START_LO15 (XMPU_START_LO15),
      .XMPU_START_LO2 (XMPU_START_LO2),
      .XMPU_START_LO3 (XMPU_START_LO3),
      .XMPU_START_LO4 (XMPU_START_LO4),
      .XMPU_START_LO5 (XMPU_START_LO5),
      .XMPU_START_LO6 (XMPU_START_LO6),
      .XMPU_START_LO7 (XMPU_START_LO7),
      .XMPU_START_LO8 (XMPU_START_LO8),
      .XMPU_START_LO9 (XMPU_START_LO9),
      .XPI_ADDR_CFG (XPI_ADDR_CFG),
      .XPI_DQS_T_CNTRL (XPI_DQS_T_CNTRL),
      .XPI_DQS_T_CNTRL_PREAMBLE0 (XPI_DQS_T_CNTRL_PREAMBLE0),
      .XPI_DQS_T_CNTRL_PREAMBLE1 (XPI_DQS_T_CNTRL_PREAMBLE1),
      .XPI_IBUF_DIS_OR_HS_RX_DIS (XPI_IBUF_DIS_OR_HS_RX_DIS),
      .XPI_MAP_AC_TIE_OFF (XPI_MAP_AC_TIE_OFF),
      .XPI_MAP_CS_OVERRIDE_CFG (XPI_MAP_CS_OVERRIDE_CFG),
      .XPI_MAP_PD_EN (XPI_MAP_PD_EN),
      .XPI_MRS_CONFIG (XPI_MRS_CONFIG),
      .XPI_NON_TARGET_ODT (XPI_NON_TARGET_ODT),
      .XPI_NON_TARGET_ODT_CFG_READ (XPI_NON_TARGET_ODT_CFG_READ),
      .XPI_NON_TARGET_ODT_CFG_WRITE (XPI_NON_TARGET_ODT_CFG_WRITE),
      .XPI_OE_ALL_NIB (XPI_OE_ALL_NIB),
      .XPI_OE_CNTRL (XPI_OE_CNTRL),
      .XPI_OE_CNTRL2 (XPI_OE_CNTRL2),
      .XPI_OE_CNTRL_PREAMBLE (XPI_OE_CNTRL_PREAMBLE),
      .XPI_PMI_CONFIG (XPI_PMI_CONFIG),
      .XPI_READ_DBI (XPI_READ_DBI),
      .XPI_READ_NIB_ENABLE (XPI_READ_NIB_ENABLE),
      .XPI_READ_OFFSET (XPI_READ_OFFSET),
      .XPI_WRDATA_ALL_NIB (XPI_WRDATA_ALL_NIB),
      .XPI_WRITE_DM_DBI (XPI_WRITE_DM_DBI),
      .XPI_WRITE_NIB_ENABLE (XPI_WRITE_NIB_ENABLE)
) DDRMC5_COMP (
      .DMC2APB5_RDCLK (DMC2APB5_RDCLK),
      .DMC2PHY5_CLK (DMC2PHY5_CLK),
      .DBG_PLL1_CLK (ub_clk_0),
      .DMC_CLK (dmc_clk_0),
      .NOC_CLK (),
      .DMC_CLK_DESKEW (),

      .DMC2PHY5_FIFO_RDEN (DMC2PHY5_FIFO_RDEN),
      .DMC2PHY5_IBUF_DIS_OR_HS_RX_DIS (),
      .DMC2PHY5_PD (dmc_pd[2:0]),//Check with Vishnu on correspodnig port in HB Wrapper. From Waves it seems like it goes to CMU, but CMU does not have any such inputs.
      .DMC2PHY5_RDCS0 (DMC2PHY_RDCS0),
      .DMC2PHY5_RDCS1 (DMC2PHY_RDCS1),
      .DMC2PHY5_RDEN (DMC2PHY_RDEN),
      .DMC2PHY5_RST (DMC2PHY5_RST),
      .DMC2PHY5_T_B (DMC2PHY_T_B),//Check with Vishnu on correspodnig port in HB Wrapper. Not able to figure out the correspoing ing port in CMPHY
     // .DMC2PHY5_T_B (),//Check with Vishnu on correspodnig port in HB Wrapper. Not able to figure out the correspoing ing port in CMPHY
      .DMC2PHY5_WRCS0 (DMC2PHY_WRCS0),
      .DMC2PHY5_WRCS1 (DMC2PHY_WRCS1),
      .DMC2PHY5_WR_DQ0 (DMC2PHY_WR_DQ0),
      .DMC2PHY5_WR_DQ1 (DMC2PHY_WR_DQ1),
      .DMC2PHY5_WR_DQ2 (DMC2PHY_WR_DQ2),
      .DMC2PHY5_WR_DQ3 (DMC2PHY_WR_DQ3),
      .DMC2PHY5_WR_DQ4 (DMC2PHY_WR_DQ4),
      .DMC2PHY5_WR_DQ5 (DMC2PHY_WR_DQ5),
      .DMC2PHY5_WR_DQ6 (DMC2PHY_WR_DQ6),
      .DMC2PHY5_WR_DQ7 (DMC2PHY_WR_DQ7),
      .DMC2PHY_CSSD_TRIG (),
      .PHY52DMC_RD_DQ0 (PHY2DMC_RD_DQ0),//Map Automation is required
      .PHY52DMC_RD_DQ1 (PHY2DMC_RD_DQ1),//Map Automation is required
      .PHY52DMC_RD_DQ2 (PHY2DMC_RD_DQ2),//Map Automation is required
      .PHY52DMC_RD_DQ3 (PHY2DMC_RD_DQ3),//Map Automation is required
      .PHY52DMC_RD_DQ4 (PHY2DMC_RD_DQ4),//Map Automation is required
      .PHY52DMC_RD_DQ5 (PHY2DMC_RD_DQ5),//Map Automation is required
      .PHY52DMC_RD_DQ6 (PHY2DMC_RD_DQ6),//Map Automation is required
      .PHY52DMC_RD_DQ7 (PHY2DMC_RD_DQ7),//Map Automation is required
      .PHY52DMC_FIFO_EMPTY (PHY52DMC_FIFO_EMPTY),
      .PHY52DMC_PD (PHY52DMC_PD),
//Below following signals are all APB interface signals conencting to APB inetrface of CMU, CMPHY and XPLL_INTF - Talk to Vishnu 
      .IF_DMC2X5PHYIO_HB0_CMU_DMC2APB_PADDR (paddr_bank0[49:40]),
      .IF_DMC2X5PHYIO_HB0_CMU_DMC2APB_PCLK (pclk_bank0[4]),
      .IF_DMC2X5PHYIO_HB0_CMU_DMC2APB_PENABLE (penable_bank0[4]),
      .IF_DMC2X5PHYIO_HB0_CMU_DMC2APB_PRESETN (presetn_bank0[4]),
      .IF_DMC2X5PHYIO_HB0_CMU_DMC2APB_PSEL (psel_bank0[4]),
      .IF_DMC2X5PHYIO_HB0_CMU_DMC2APB_PWDATA(pwdata_bank0[79:64]),
      .IF_DMC2X5PHYIO_HB0_CMU_DMC2APB_PWRITE (pwrite_bank0[4]),
      .IF_DMC2X5PHYIO_HB0_CMU_APB2DMC_PRDATA(prdata_bank0[79:64]),
      .IF_DMC2X5PHYIO_HB0_CMU_APB2DMC_PREADY (pready_bank0[4]),
      .IF_DMC2X5PHYIO_HB0_CMU_APB2DMC_PSLVERR (pslverr_bank0[4]),
      .IF_DMC2X5PHYIO_HB0_OCT0_RIU_DMC2APB_PADDR (paddr_bank0[9:0]),
      .IF_DMC2X5PHYIO_HB0_OCT0_RIU_DMC2APB_PCLK (pclk_bank0[0]),
      .IF_DMC2X5PHYIO_HB0_OCT0_RIU_DMC2APB_PENABLE (penable_bank0[0]),
      .IF_DMC2X5PHYIO_HB0_OCT0_RIU_DMC2APB_PRESETN (presetn_bank0[0]),
      .IF_DMC2X5PHYIO_HB0_OCT0_RIU_DMC2APB_PSEL (psel_bank0[0]),
      .IF_DMC2X5PHYIO_HB0_OCT0_RIU_DMC2APB_PWDATA(pwdata_bank0[15:0]),
      .IF_DMC2X5PHYIO_HB0_OCT0_RIU_DMC2APB_PWRITE (pwrite_bank0[0]),
      .IF_DMC2X5PHYIO_HB0_OCT0_RIU_APB2DMC_PRDATA(prdata_bank0[15:0]),
      .IF_DMC2X5PHYIO_HB0_OCT0_RIU_APB2DMC_PREADY (pready_bank0[0]),
      .IF_DMC2X5PHYIO_HB0_OCT0_RIU_APB2DMC_PSLVERR (pslverr_bank0[0]),
      .IF_DMC2X5PHYIO_HB0_OCT1_RIU_DMC2APB_PADDR (paddr_bank0[19:10]),
      .IF_DMC2X5PHYIO_HB0_OCT1_RIU_DMC2APB_PCLK (pclk_bank0[1]),
      .IF_DMC2X5PHYIO_HB0_OCT1_RIU_DMC2APB_PENABLE (penable_bank0[1]),
      .IF_DMC2X5PHYIO_HB0_OCT1_RIU_DMC2APB_PRESETN (presetn_bank0[1]),
      .IF_DMC2X5PHYIO_HB0_OCT1_RIU_DMC2APB_PSEL (psel_bank0[1]),
      .IF_DMC2X5PHYIO_HB0_OCT1_RIU_DMC2APB_PWDATA(pwdata_bank0[31:16]),
      .IF_DMC2X5PHYIO_HB0_OCT1_RIU_DMC2APB_PWRITE (pwrite_bank0[1]),
      .IF_DMC2X5PHYIO_HB0_OCT1_RIU_APB2DMC_PRDATA(prdata_bank0[31:16]),
      .IF_DMC2X5PHYIO_HB0_OCT1_RIU_APB2DMC_PREADY (pready_bank0[1]),
      .IF_DMC2X5PHYIO_HB0_OCT1_RIU_APB2DMC_PSLVERR (pslverr_bank0[1]),
      .IF_DMC2X5PHYIO_HB0_OCT2_RIU_DMC2APB_PADDR (paddr_bank0[29:20]),
      .IF_DMC2X5PHYIO_HB0_OCT2_RIU_DMC2APB_PCLK (pclk_bank0[2]),
      .IF_DMC2X5PHYIO_HB0_OCT2_RIU_DMC2APB_PENABLE (penable_bank0[2]),
      .IF_DMC2X5PHYIO_HB0_OCT2_RIU_DMC2APB_PRESETN (presetn_bank0[2]),
      .IF_DMC2X5PHYIO_HB0_OCT2_RIU_DMC2APB_PSEL (psel_bank0[2]),
      .IF_DMC2X5PHYIO_HB0_OCT2_RIU_DMC2APB_PWDATA(pwdata_bank0[47:32]),
      .IF_DMC2X5PHYIO_HB0_OCT2_RIU_DMC2APB_PWRITE (pwrite_bank0[2]),
      .IF_DMC2X5PHYIO_HB0_OCT2_RIU_APB2DMC_PRDATA(prdata_bank0[47:32]),
      .IF_DMC2X5PHYIO_HB0_OCT2_RIU_APB2DMC_PREADY (pready_bank0[2]),
      .IF_DMC2X5PHYIO_HB0_OCT2_RIU_APB2DMC_PSLVERR (pslverr_bank0[2]),
      .IF_DMC2X5PHYIO_HB0_OCT3_RIU_DMC2APB_PADDR (paddr_bank0[39:30]),
      .IF_DMC2X5PHYIO_HB0_OCT3_RIU_DMC2APB_PCLK (pclk_bank0[3]),
      .IF_DMC2X5PHYIO_HB0_OCT3_RIU_DMC2APB_PENABLE (penable_bank0[3]),
      .IF_DMC2X5PHYIO_HB0_OCT3_RIU_DMC2APB_PRESETN (presetn_bank0[3]),
      .IF_DMC2X5PHYIO_HB0_OCT3_RIU_DMC2APB_PSEL (psel_bank0[3]),
      .IF_DMC2X5PHYIO_HB0_OCT3_RIU_DMC2APB_PWDATA(pwdata_bank0[63:48]),
      .IF_DMC2X5PHYIO_HB0_OCT3_RIU_DMC2APB_PWRITE (pwrite_bank0[3]),
      .IF_DMC2X5PHYIO_HB0_OCT3_RIU_APB2DMC_PRDATA(prdata_bank0[63:48]),
      .IF_DMC2X5PHYIO_HB0_OCT3_RIU_APB2DMC_PREADY (pready_bank0[3]),
      .IF_DMC2X5PHYIO_HB0_OCT3_RIU_APB2DMC_PSLVERR (pslverr_bank0[3]),
      .IF_DMC2X5PHYIO_HB0_XPLL_DMC2APB_PADDR (paddr_xpll[9:0]),
      .IF_DMC2X5PHYIO_HB0_XPLL_DMC2APB_PCLK (pclk_xpll[0]),
      .IF_DMC2X5PHYIO_HB0_XPLL_DMC2APB_PENABLE (penable_xpll[0]),
      .IF_DMC2X5PHYIO_HB0_XPLL_DMC2APB_PRESETN (presetn_xpll[0]),
      .IF_DMC2X5PHYIO_HB0_XPLL_DMC2APB_PSEL (psel_xpll[0]),
      .IF_DMC2X5PHYIO_HB0_XPLL_DMC2APB_PWDATA (pwdata_xpll[15:0]),
      .IF_DMC2X5PHYIO_HB0_XPLL_DMC2APB_PWRITE (pwrite_xpll[0]),
      .IF_DMC2X5PHYIO_HB0_XPLL_APB2DMC_PRDATA (prdata_xpll[15:0]),
      .IF_DMC2X5PHYIO_HB0_XPLL_APB2DMC_PREADY (pready_xpll[0]),
      .IF_DMC2X5PHYIO_HB0_XPLL_APB2DMC_PSLVERR (pslverr_xpll[0]),
      .IF_DMC2X5PHYIO_HB1_CMU_DMC2APB_PADDR (paddr_bank1[49:40]),
      .IF_DMC2X5PHYIO_HB1_CMU_DMC2APB_PCLK (pclk_bank1[4]),
      .IF_DMC2X5PHYIO_HB1_CMU_DMC2APB_PENABLE (penable_bank1[4]),
      .IF_DMC2X5PHYIO_HB1_CMU_DMC2APB_PRESETN (presetn_bank1[4]),
      .IF_DMC2X5PHYIO_HB1_CMU_DMC2APB_PSEL (psel_bank1[4]),
      .IF_DMC2X5PHYIO_HB1_CMU_DMC2APB_PWDATA(pwdata_bank1[79:64]),
      .IF_DMC2X5PHYIO_HB1_CMU_DMC2APB_PWRITE (pwrite_bank1[4]),
      .IF_DMC2X5PHYIO_HB1_CMU_APB2DMC_PRDATA(prdata_bank1[79:64]),
      .IF_DMC2X5PHYIO_HB1_CMU_APB2DMC_PREADY (pready_bank1[4]),
      .IF_DMC2X5PHYIO_HB1_CMU_APB2DMC_PSLVERR (pslverr_bank1[4]),
      .IF_DMC2X5PHYIO_HB1_OCT0_RIU_DMC2APB_PADDR (paddr_bank1[9:0]),
      .IF_DMC2X5PHYIO_HB1_OCT0_RIU_DMC2APB_PCLK (pclk_bank1[0]),
      .IF_DMC2X5PHYIO_HB1_OCT0_RIU_DMC2APB_PENABLE (penable_bank1[0]),
      .IF_DMC2X5PHYIO_HB1_OCT0_RIU_DMC2APB_PRESETN (presetn_bank1[0]),
      .IF_DMC2X5PHYIO_HB1_OCT0_RIU_DMC2APB_PSEL (psel_bank1[0]),
      .IF_DMC2X5PHYIO_HB1_OCT0_RIU_DMC2APB_PWDATA(pwdata_bank1[15:0]),
      .IF_DMC2X5PHYIO_HB1_OCT0_RIU_DMC2APB_PWRITE (pwrite_bank1[0]),
      .IF_DMC2X5PHYIO_HB1_OCT0_RIU_APB2DMC_PRDATA(prdata_bank1[15:0]),
      .IF_DMC2X5PHYIO_HB1_OCT0_RIU_APB2DMC_PREADY (pready_bank1[0]),
      .IF_DMC2X5PHYIO_HB1_OCT0_RIU_APB2DMC_PSLVERR (pslverr_bank1[0]),
      .IF_DMC2X5PHYIO_HB1_OCT1_RIU_DMC2APB_PADDR (paddr_bank1[19:10]),
      .IF_DMC2X5PHYIO_HB1_OCT1_RIU_DMC2APB_PCLK (pclk_bank1[1]),
      .IF_DMC2X5PHYIO_HB1_OCT1_RIU_DMC2APB_PENABLE (penable_bank1[1]),
      .IF_DMC2X5PHYIO_HB1_OCT1_RIU_DMC2APB_PRESETN (presetn_bank1[1]),
      .IF_DMC2X5PHYIO_HB1_OCT1_RIU_DMC2APB_PSEL (psel_bank1[1]),
      .IF_DMC2X5PHYIO_HB1_OCT1_RIU_DMC2APB_PWDATA(pwdata_bank1[31:16]),
      .IF_DMC2X5PHYIO_HB1_OCT1_RIU_DMC2APB_PWRITE (pwrite_bank1[1]),
      .IF_DMC2X5PHYIO_HB1_OCT1_RIU_APB2DMC_PRDATA(prdata_bank1[31:16]),
      .IF_DMC2X5PHYIO_HB1_OCT1_RIU_APB2DMC_PREADY (pready_bank1[1]),
      .IF_DMC2X5PHYIO_HB1_OCT1_RIU_APB2DMC_PSLVERR (pslverr_bank1[1]),
      .IF_DMC2X5PHYIO_HB1_OCT2_RIU_DMC2APB_PADDR (paddr_bank1[29:20]),
      .IF_DMC2X5PHYIO_HB1_OCT2_RIU_DMC2APB_PCLK (pclk_bank1[2]),
      .IF_DMC2X5PHYIO_HB1_OCT2_RIU_DMC2APB_PENABLE (penable_bank1[2]),
      .IF_DMC2X5PHYIO_HB1_OCT2_RIU_DMC2APB_PRESETN (presetn_bank1[2]),
      .IF_DMC2X5PHYIO_HB1_OCT2_RIU_DMC2APB_PSEL (psel_bank1[2]),
      .IF_DMC2X5PHYIO_HB1_OCT2_RIU_DMC2APB_PWDATA(pwdata_bank1[47:32]),
      .IF_DMC2X5PHYIO_HB1_OCT2_RIU_DMC2APB_PWRITE (pwrite_bank1[2]),
      .IF_DMC2X5PHYIO_HB1_OCT2_RIU_APB2DMC_PRDATA(prdata_bank1[47:32]),
      .IF_DMC2X5PHYIO_HB1_OCT2_RIU_APB2DMC_PREADY (pready_bank1[2]),
      .IF_DMC2X5PHYIO_HB1_OCT2_RIU_APB2DMC_PSLVERR (pslverr_bank1[2]),
      .IF_DMC2X5PHYIO_HB1_OCT3_RIU_DMC2APB_PADDR (paddr_bank1[39:30]),
      .IF_DMC2X5PHYIO_HB1_OCT3_RIU_DMC2APB_PCLK (pclk_bank1[3]),
      .IF_DMC2X5PHYIO_HB1_OCT3_RIU_DMC2APB_PENABLE (penable_bank1[3]),
      .IF_DMC2X5PHYIO_HB1_OCT3_RIU_DMC2APB_PRESETN (presetn_bank1[3]),
      .IF_DMC2X5PHYIO_HB1_OCT3_RIU_DMC2APB_PSEL (psel_bank1[3]),
      .IF_DMC2X5PHYIO_HB1_OCT3_RIU_DMC2APB_PWDATA(pwdata_bank1[63:48]),
      .IF_DMC2X5PHYIO_HB1_OCT3_RIU_DMC2APB_PWRITE (pwrite_bank1[3]),
      .IF_DMC2X5PHYIO_HB1_OCT3_RIU_APB2DMC_PRDATA(prdata_bank1[63:48]),
      .IF_DMC2X5PHYIO_HB1_OCT3_RIU_APB2DMC_PREADY (pready_bank1[3]),
      .IF_DMC2X5PHYIO_HB1_OCT3_RIU_APB2DMC_PSLVERR (pslverr_bank1[3]),
      .IF_DMC2X5PHYIO_HB1_XPLL_DMC2APB_PADDR (paddr_xpll[19:10]),
      .IF_DMC2X5PHYIO_HB1_XPLL_DMC2APB_PCLK (pclk_xpll[1]),
      .IF_DMC2X5PHYIO_HB1_XPLL_DMC2APB_PENABLE (penable_xpll[1]),
      .IF_DMC2X5PHYIO_HB1_XPLL_DMC2APB_PRESETN (presetn_xpll[1]),
      .IF_DMC2X5PHYIO_HB1_XPLL_DMC2APB_PSEL (psel_xpll[1]),
      .IF_DMC2X5PHYIO_HB1_XPLL_DMC2APB_PWDATA (pwdata_xpll[31:16]),
      .IF_DMC2X5PHYIO_HB1_XPLL_DMC2APB_PWRITE (pwrite_xpll[1]),
      .IF_DMC2X5PHYIO_HB1_XPLL_APB2DMC_PRDATA (prdata_xpll[31:16]),
      .IF_DMC2X5PHYIO_HB1_XPLL_APB2DMC_PREADY (pready_xpll[1]),
      .IF_DMC2X5PHYIO_HB1_XPLL_APB2DMC_PSLVERR (pslverr_xpll[1]),
//Below are all NPP ports - connections are already in place
      .FROM_NOC_0 (from_noc_0),
      .FROM_NOC_1 (from_noc_1),
      .IF_DMC2NOC_OUT_0_NOC_CREDIT_RDY (dmc2noc_credit_rdy_0),
      .IF_DMC2NOC_OUT_0_NOC_FLIT (dmc2noc_data_out_0),
      .IF_DMC2NOC_OUT_0_NOC_FLIT_EN (),
      .IF_DMC2NOC_OUT_0_NOC_PDEST_ID (dmc2noc_pdest_id_out_0),
      .IF_DMC2NOC_OUT_0_NOC_VALID (dmc2noc_valid_out_0),
      .IF_DMC2NOC_OUT_0_NOC_VALID_EN (),
      .IF_DMC2NOC_OUT_1_NOC_CREDIT_RDY (dmc2noc_credit_rdy_1),
      .IF_DMC2NOC_OUT_1_NOC_FLIT (dmc2noc_data_out_1),
      .IF_DMC2NOC_OUT_1_NOC_FLIT_EN (),
      .IF_DMC2NOC_OUT_1_NOC_PDEST_ID (dmc2noc_pdest_id_out_1),
      .IF_DMC2NOC_OUT_1_NOC_VALID (dmc2noc_valid_out_1),
      .IF_DMC2NOC_OUT_1_NOC_VALID_EN (),
      .IF_DMC2NOC_OUT_0_NOC_CREDIT_RETURN (dmc2noc_credit_rtn_0),
      .IF_DMC2NOC_OUT_0_NOC_CREDIT_RETURN_EN (),
      .IF_DMC2NOC_OUT_1_NOC_CREDIT_RETURN (dmc2noc_credit_rtn_1),
      .IF_DMC2NOC_OUT_1_NOC_CREDIT_RETURN_EN (),
      .IF_NOC2DMC_IN_0_NOC_CREDIT_RDY (noc2dmc_credit_rdy_0),
      .IF_NOC2DMC_IN_0_NOC_FLIT (noc2dmc_data_in_0),
      .IF_NOC2DMC_IN_0_NOC_FLIT_EN (1'b1),
      .IF_NOC2DMC_IN_0_NOC_PDEST_ID (noc2dmc_pdest_id_in_0),
      .IF_NOC2DMC_IN_0_NOC_VALID (noc2dmc_valid_in_0),
      .IF_NOC2DMC_IN_0_NOC_VALID_EN (1'b1),
      .IF_NOC2DMC_IN_1_NOC_CREDIT_RDY (noc2dmc_credit_rdy_1),
      .IF_NOC2DMC_IN_1_NOC_FLIT (noc2dmc_data_in_1),
      .IF_NOC2DMC_IN_1_NOC_FLIT_EN (1'b1),
      .IF_NOC2DMC_IN_1_NOC_PDEST_ID (noc2dmc_pdest_id_in_1),
      .IF_NOC2DMC_IN_1_NOC_VALID (noc2dmc_valid_in_1),
      .IF_NOC2DMC_IN_1_NOC_VALID_EN (1'b1),
      .IF_NOC2DMC_IN_0_NOC_CREDIT_RETURN (noc2dmc_credit_rtn_0),
      .IF_NOC2DMC_IN_0_NOC_CREDIT_RETURN_EN ( ),
      .IF_NOC2DMC_IN_1_NOC_CREDIT_RETURN (noc2dmc_credit_rtn_1),
      .IF_NOC2DMC_IN_1_NOC_CREDIT_RETURN_EN ( ),
      .IF_CAL_CAL_DONE (),
      .IF_DMC_FABRIC_REF_USR_PORT_AVAILABLE (),
      .IF_DMC_FABRIC_REF_RANK_EN_0 (),
      .IF_DMC_FABRIC_REF_RANK_EN_1 (),
      .IF_DMC_FABRIC_REF_ACK_0 (),
      .IF_DMC_FABRIC_REF_ACK_1 (),
      .IF_UBLAZE_FABRIC_BLI2UB_CLK (),
      .IF_UBLAZE_FABRIC_BLI2UB_READY (),
      .IF_UBLAZE_FABRIC_BLI2UB_READ_DATA (),
      .IF_UBLAZE_FABRIC_BLI2UB_RST (),
      .IF_UBLAZE_FABRIC_UB_MISC_IN (),
      .IF_UBLAZE_FABRIC_UB2BLI_ADDRESS (),
      .IF_UBLAZE_FABRIC_UB2BLI_ADDR_STROBE (),
      .IF_UBLAZE_FABRIC_UB2BLI_READ_STROBE (),
      .IF_UBLAZE_FABRIC_UB2BLI_WRITE_DATA (),
      .IF_UBLAZE_FABRIC_UB_MISC_OUT (),
      .IF_DMC_FABRIC_EXMON_CLEAR_IN (),
      .IF_DMC_FABRIC_EXMON_CLEAR_OUT (),

      .IF_DMC_FABRIC_BLI2UB_ACK (),
      .IF_DMC_FABRIC_BLI2UB_TRACE_CLK (),
      .IF_DMC_FABRIC_BLI2UB_TRACE_TREADY (),
      .IF_DMC_FABRIC_BLI2UB_TRIG (),
      .IF_DMC_FABRIC_BLI2UB_UART_RX (),
      .IF_DMC_FABRIC_UB2BLI_ACK (),
      .IF_DMC_FABRIC_UB2BLI_TRACE_TDATA (),
      .IF_DMC_FABRIC_UB2BLI_TRACE_TVALID (),
      .IF_DMC_FABRIC_UB2BLI_TRIG (),
      .IF_DMC_FABRIC_UB2BLI_UART_TX (),
      .IF_DMC_FABRIC_BLI2ILA_ACK (),
      .IF_DMC_FABRIC_BLI2ILA_TRIG (),
      .IF_DMC_FABRIC_ILA2BLI_ACK (),
      .IF_DMC_FABRIC_ILA2BLI_TRIG (),
      .IF_DMC_FABRIC_CSSD_TRIG_IN_N_EXT (),
      .IF_DMC_FABRIC_CSSD_CLKSTP_BCAST (),
      .IF_DMC_FABRIC_SCAN_CHNL_IN_EXT (),
      .IF_DMC_FABRIC_SCAN_CHNL_MASK_IN_EXT (),
      .IF_DMC_FABRIC_SCAN_CLK_N_EXT (),
      .IF_DMC_FABRIC_SCAN_CNTRL_CHNL_IN_EXT_CRYPTO (),
      .IF_DMC_FABRIC_SCAN_CNTRL_CHNL_IN_EXT_DDRMC (),
      .IF_DMC_FABRIC_SCAN_EDT_UPDT_N_EXT (),
      .IF_DMC_FABRIC_SCAN_EN_N_EXT (),
      .IF_DMC_FABRIC_SCAN_MODE_RST_N_EXT (),
      .IF_DMC_FABRIC_SCAN_CHNL_OUT_EXT_CRYPTO (),
      .IF_DMC_FABRIC_SCAN_CHNL_OUT_EXT_DDRMC (),
      .IF_DMC_FABRIC_SCAN_CNTRL_CHNL_OUT_EXT_CRYPTO (),
      .IF_DMC_FABRIC_SCAN_CNTRL_CHNL_OUT_EXT_DDRMC (),
      .PLL2_CLK(crypto_clk_0),
      .SYS_RST_NOC_N (),
      .SYS_RST_PL_N (),
      .SYS_RST_PS_N ()
);

localparam [5:0]PLL_EN                  = 6'b000011;
localparam [3:0]CONFIG_NUM              = "config13";
localparam real CLKIN_PERIOD            = 3127;    
localparam CHA_EN                       = "TRUE";
localparam CHB_EN                       = "FALSE";
localparam CH_FLIPINTF                  = "FALSE";
   
   
   
   
   
localparam [5:0]CLKFBOUT_MULT[5:0]      = '{40, 40, 40, 40, 40, 40};
localparam [7:0]CLKOUT0_DIVIDE[5:0]     = '{4, 4, 4, 4, 4, 4};
localparam [7:0]CLKOUT1_DIVIDE[5:0]     = '{4, 4, 4, 4, 4, 4};
localparam [7:0]CLKOUT2_DIVIDE[5:0]     = '{5,5, 5, 5,5, 5};
localparam [7:0]CLKOUT3_DIVIDE[5:0]     = '{4, 4, 4, 4, 4, 4};
localparam string CLKOUTPHY_DIVIDE[5:0] = '{"DIV1", "DIV1", "DIV1", "DIV1", "DIV1", "DIV1"};                
localparam [3:0]DIVCLK_DIVIDE[5:0]      = '{3, 3, 3, 3, 3, 3};
localparam [15:0]APBCLK_FREQ_XPLL[5:0]  = '{default:300};

bd_251f_MC0_ddrc_0_phy_pll_wrapper #(
 .CONFIG_NUM (13)
,.PLL_EN              (PLL_EN)
,.CLKIN_PERIOD        (CLKIN_PERIOD)
,.CHA_EN              (CHA_EN)     
,.CHB_EN              (CHB_EN)     
,.CH_FLIPINTF         (CH_FLIPINTF)
,.CLKFBOUT_MULT       (CLKFBOUT_MULT)
,.CLKOUT0_DIVIDE      (CLKOUT0_DIVIDE)
,.CLKOUT1_DIVIDE      (CLKOUT1_DIVIDE)
,.CLKOUT2_DIVIDE      (CLKOUT2_DIVIDE)
,.CLKOUT3_DIVIDE      (CLKOUT3_DIVIDE)
,.CLKOUTPHY_DIVIDE    (CLKOUTPHY_DIVIDE)
,.DIVCLK_DIVIDE       (DIVCLK_DIVIDE)
,.APBCLK_FREQ         (APBCLK_FREQ_XPLL)   
) pll_wrapper_inst (
//APB Interface Connections
 .pclk (pclk_xpll)
,.presetn (presetn_xpll)
,.psel (psel_xpll)
,.penable (penable_xpll)
,.pready (pready_xpll)
,.paddr (paddr_xpll)
,.pwrite (pwrite_xpll)
,.pwdata (pwdata_xpll)
,.prdata (prdata_xpll)
,.pslverr (pslverr_xpll)
,.pll_clkin(sys_clk_i)
,.dmc_clk_0(dmc_clk_0)
,.dmc_clk_1(dmc_clk_1)
,.ub_clk_0(ub_clk_0)
,.ub_clk_1(ub_clk_1)
,.clkoutphy_0(clkoutphy_0)
,.clkoutphy_90(clkoutphy_90)
,.crypto_clk_0(crypto_clk_0)
,.crypto_clk_1(crypto_clk_1)
,.psincdec({dmc_pd[3],dmc_pd[4],dmc_pd[5],dmc_pd[2:0]})
);


endmodule

