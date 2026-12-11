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
//  /   /         Filename           : bd_251f_MC0_ddrc_0.sv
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
module bd_251f_MC0_ddrc_0 (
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
input  [1:0]           noc2dmc_pdest_id_in_1;
input                  noc2dmc_credit_rdy_1;
input [7:0]            dmc2noc_credit_rtn_1;
output [7:0]           dmc2noc_valid_out_1;
output [181:0]         dmc2noc_data_out_1;
output [1:0]           dmc2noc_pdest_id_out_1;
output                 dmc2noc_credit_rdy_1;
output  [7:0]          noc2dmc_credit_rtn_1;
input                  from_noc_1;

bd_251f_MC0_ddrc_0_ddr5 #(
.ARBITER_CONFIG ('H1),
.CAL_CS_CH ('H4),
.CAL_MODE ('H0),
.CK_PATTERN ('H0AA55),
.CLK_GATE ('H7FFFF),
.CPLX_BURST_ARRAY0 ('H01),
.CPLX_BURST_ARRAY1 ('H02),
.CPLX_BURST_ARRAY10 ('H05),
.CPLX_BURST_ARRAY11 ('H06),
.CPLX_BURST_ARRAY12 ('H03),
.CPLX_BURST_ARRAY13 ('H04),
.CPLX_BURST_ARRAY14 ('H05),
.CPLX_BURST_ARRAY15 ('H07),
.CPLX_BURST_ARRAY16 ('H08),
.CPLX_BURST_ARRAY17 ('H09),
.CPLX_BURST_ARRAY18 ('H0A),
.CPLX_BURST_ARRAY19 ('H0C),
.CPLX_BURST_ARRAY2 ('H03),
.CPLX_BURST_ARRAY20 ('H0D),
.CPLX_BURST_ARRAY21 ('H0E),
.CPLX_BURST_ARRAY22 ('H1E),
.CPLX_BURST_ARRAY3 ('H04),
.CPLX_BURST_ARRAY4 ('H05),
.CPLX_BURST_ARRAY5 ('H06),
.CPLX_BURST_ARRAY6 ('H01),
.CPLX_BURST_ARRAY7 ('H02),
.CPLX_BURST_ARRAY8 ('H03),
.CPLX_BURST_ARRAY9 ('H04),
.CPLX_CONFIG2 ('H0508400),
.CPLX_PATTERN0 ('HAAAA),
.CPLX_PATTERN1 ('HCCCC),
.CPLX_PATTERN10 ('HF8F8),
.CPLX_PATTERN100 ('HAA31),
.CPLX_PATTERN101 ('HBF47),
.CPLX_PATTERN102 ('HF525),
.CPLX_PATTERN103 ('H549A),
.CPLX_PATTERN104 ('H007A),
.CPLX_PATTERN105 ('HAA95),
.CPLX_PATTERN106 ('HBFDB),
.CPLX_PATTERN107 ('HF5F0),
.CPLX_PATTERN108 ('H5421),
.CPLX_PATTERN109 ('H008A),
.CPLX_PATTERN11 ('H3E3E),
.CPLX_PATTERN110 ('HAA25),
.CPLX_PATTERN111 ('HBF9A),
.CPLX_PATTERN112 ('HF57A),
.CPLX_PATTERN113 ('HAABF),
.CPLX_PATTERN114 ('HA057),
.CPLX_PATTERN115 ('H026F),
.CPLX_PATTERN116 ('HAAC0),
.CPLX_PATTERN117 ('H8084),
.CPLX_PATTERN118 ('H0A31),
.CPLX_PATTERN119 ('HAA47),
.CPLX_PATTERN12 ('H0F0F),
.CPLX_PATTERN120 ('H0025),
.CPLX_PATTERN121 ('H2A9A),
.CPLX_PATTERN122 ('HA87A),
.CPLX_PATTERN123 ('H0095),
.CPLX_PATTERN124 ('HAADB),
.CPLX_PATTERN125 ('HA0F0),
.CPLX_PATTERN126 ('H0221),
.CPLX_PATTERN127 ('H5757),
.CPLX_PATTERN128 ('H6F6F),
.CPLX_PATTERN129 ('HC0C0),
.CPLX_PATTERN13 ('H8383),
.CPLX_PATTERN130 ('H8684),
.CPLX_PATTERN131 ('H2831),
.CPLX_PATTERN132 ('HE447),
.CPLX_PATTERN133 ('HB325),
.CPLX_PATTERN134 ('H4F9B),
.CPLX_PATTERN135 ('HB555),
.CPLX_PATTERN136 ('HB555),
.CPLX_PATTERN137 ('H8798),
.CPLX_PATTERN138 ('HE31C),
.CPLX_PATTERN139 ('H0AF5),
.CPLX_PATTERN14 ('HE0E0),
.CPLX_PATTERN140 ('HD42B),
.CPLX_PATTERN141 ('H48B7),
.CPLX_PATTERN142 ('H1FE0),
.CPLX_PATTERN143 ('HBC43),
.CPLX_PATTERN144 ('H8F14),
.CPLX_PATTERN145 ('HB44B),
.CPLX_PATTERN146 ('HCB34),
.CPLX_PATTERN147 ('H0AF5),
.CPLX_PATTERN148 ('H8000),
.CPLX_PATTERN149 ('H0000),
.CPLX_PATTERN15 ('HFCFC),
.CPLX_PATTERN150 ('H5555),
.CPLX_PATTERN151 ('H5555),
.CPLX_PATTERN152 ('H0000),
.CPLX_PATTERN153 ('H0000),
.CPLX_PATTERN154 ('H552A),
.CPLX_PATTERN155 ('H55AA),
.CPLX_PATTERN156 ('H0080),
.CPLX_PATTERN16 ('H0F0F),
.CPLX_PATTERN17 ('HC0C0),
.CPLX_PATTERN18 ('HFCFC),
.CPLX_PATTERN19 ('H0F0F),
.CPLX_PATTERN2 ('HCCCC),
.CPLX_PATTERN20 ('HC0C0),
.CPLX_PATTERN21 ('HAA55),
.CPLX_PATTERN22 ('HCC33),
.CPLX_PATTERN23 ('HCC33),
.CPLX_PATTERN24 ('HE31C),
.CPLX_PATTERN25 ('HFE71),
.CPLX_PATTERN26 ('H38C7),
.CPLX_PATTERN27 ('HF00F),
.CPLX_PATTERN28 ('HF00F),
.CPLX_PATTERN29 ('HF00F),
.CPLX_PATTERN3 ('HE3E3),
.CPLX_PATTERN30 ('HF00F),
.CPLX_PATTERN31 ('HF807),
.CPLX_PATTERN32 ('H3EC1),
.CPLX_PATTERN33 ('H0FF0),
.CPLX_PATTERN34 ('H837C),
.CPLX_PATTERN35 ('HE01F),
.CPLX_PATTERN36 ('HFC03),
.CPLX_PATTERN37 ('H0FF0),
.CPLX_PATTERN38 ('HC03F),
.CPLX_PATTERN39 ('HFC03),
.CPLX_PATTERN4 ('H8E8E),
.CPLX_PATTERN40 ('H0FF0),
.CPLX_PATTERN41 ('HC03F),
.CPLX_PATTERN42 ('HB457),
.CPLX_PATTERN43 ('HB46F),
.CPLX_PATTERN44 ('HB4C0),
.CPLX_PATTERN45 ('HA284),
.CPLX_PATTERN46 ('H8A31),
.CPLX_PATTERN47 ('H2847),
.CPLX_PATTERN48 ('HA225),
.CPLX_PATTERN49 ('HAF9A),
.CPLX_PATTERN5 ('H3838),
.CPLX_PATTERN50 ('H507A),
.CPLX_PATTERN51 ('HAF95),
.CPLX_PATTERN52 ('H50DB),
.CPLX_PATTERN53 ('HAFF0),
.CPLX_PATTERN54 ('HA821),
.CPLX_PATTERN55 ('H2A8A),
.CPLX_PATTERN56 ('H0A25),
.CPLX_PATTERN57 ('H829A),
.CPLX_PATTERN58 ('HA07A),
.CPLX_PATTERN59 ('HA8BF),
.CPLX_PATTERN6 ('HF0F0),
.CPLX_PATTERN60 ('H2A57),
.CPLX_PATTERN61 ('HAB6F),
.CPLX_PATTERN62 ('HF5C0),
.CPLX_PATTERN63 ('H4084),
.CPLX_PATTERN64 ('HAB31),
.CPLX_PATTERN65 ('HF547),
.CPLX_PATTERN66 ('H4025),
.CPLX_PATTERN67 ('HAB9A),
.CPLX_PATTERN68 ('HF57A),
.CPLX_PATTERN69 ('HAA95),
.CPLX_PATTERN7 ('HF0F0),
.CPLX_PATTERN70 ('H02DB),
.CPLX_PATTERN71 ('HA8F0),
.CPLX_PATTERN72 ('H0A21),
.CPLX_PATTERN73 ('HA08A),
.CPLX_PATTERN74 ('H2A25),
.CPLX_PATTERN75 ('H809A),
.CPLX_PATTERN76 ('HAA7A),
.CPLX_PATTERN77 ('H02BF),
.CPLX_PATTERN78 ('HAA57),
.CPLX_PATTERN79 ('HFF6F),
.CPLX_PATTERN8 ('HF0F0),
.CPLX_PATTERN80 ('H55C0),
.CPLX_PATTERN81 ('H0084),
.CPLX_PATTERN82 ('HAA31),
.CPLX_PATTERN83 ('HFF47),
.CPLX_PATTERN84 ('H5525),
.CPLX_PATTERN85 ('H009A),
.CPLX_PATTERN86 ('HAA7A),
.CPLX_PATTERN87 ('HFF95),
.CPLX_PATTERN88 ('HAADB),
.CPLX_PATTERN89 ('H80F0),
.CPLX_PATTERN9 ('HF0F0),
.CPLX_PATTERN90 ('H2A21),
.CPLX_PATTERN91 ('HA08A),
.CPLX_PATTERN92 ('H0A25),
.CPLX_PATTERN93 ('HA89A),
.CPLX_PATTERN94 ('H027A),
.CPLX_PATTERN95 ('HAABF),
.CPLX_PATTERN96 ('H0057),
.CPLX_PATTERN97 ('HAA6F),
.CPLX_PATTERN98 ('H80C0),
.CPLX_PATTERN99 ('H2A84),
.CRYPTO_CLKMON ('H28000400),
.CRYPTO_TEMP_CFG_DYN ('H0),
.CRYPTO_TRSS_CONFIG ('H0400007),
.CRYPTO_TRSS_PSTR0 ('H00000000),
.CRYPTO_TRSS_PSTR1 ('H00000000),
.CRYPTO_TRSS_PSTR10 ('H00000000),
.CRYPTO_TRSS_PSTR11 ('H00000000),
.CRYPTO_TRSS_PSTR2 ('H00000000),
.CRYPTO_TRSS_PSTR3 ('H00000000),
.CRYPTO_TRSS_PSTR4 ('H00000000),
.CRYPTO_TRSS_PSTR5 ('H00000000),
.CRYPTO_TRSS_PSTR6 ('H00000000),
.CRYPTO_TRSS_PSTR7 ('H00000000),
.CRYPTO_TRSS_PSTR8 ('H00000000),
.CRYPTO_TRSS_PSTR9 ('H00000000),
.DBG_TRIGGER ('H0),
.DC_CMD_CREDITS ('H2A8),
.EXMON_CLR_EXE ('H100),
.FIFO_RDEN ('H00),
.LP5_MRS_BIT_MUX_BYTE0 ('HFAC688),
.LP5_MRS_BIT_MUX_BYTE1 ('HFAC688),
.LP5_MRS_BIT_MUX_BYTE2 ('HFAC688),
.LP5_MRS_BIT_MUX_BYTE3 ('HFAC688),
.PHY_RANK_READ_OVERRIDE ('H39390),
.PHY_RANK_WRITE_OVERRIDE ('H39390),
.PHY_RDEN0 ('H05),
.PHY_RDEN1 ('H05),
.PHY_RDEN2 ('H05),
.PHY_RDEN3 ('H05),
.PHY_RDEN4 ('H05),
.PHY_RDEN5 ('H05),
.PHY_RDEN6 ('H05),
.PHY_RDEN7 ('H05),
.PHY_RDEN8 ('H05),
.PHY_RDEN9 ('H05),
.PRBS_MAX_LOOPS ('H002),
.PRBS_MAX_ROW_COL ('H0FC0004),
.PRBS_SEED0 ('H000001),
.PRBS_SEED1 ('H000002),
.PRBS_SEED2 ('H000004),
.PRBS_SEED3 ('H000008),
.PRBS_SEED4 ('H000010),
.PRBS_SEED5 ('H000020),
.PRBS_SEED6 ('H000040),
.PRBS_SEED7 ('H000080),
.PRBS_SEED8 ('H000100),
.PRBS_TREF ('H0B80FF),
.RAM_SETTING_RF2PHS ('H1B),
.RAM_SETTING_RFSPHD ('H0B),
.RAM_SETTING_SRSPHD ('H0B),
.READ_DATA_EARLY_ID ('H4),
.REG_ADEC0 ('H00000),
.REG_ADEC1 ('H00000),
.REG_ADEC10 ('H00000000),
.REG_ADEC11 ('H00000000),
.REG_ADEC12 ('H00000000),
.REG_ADEC13 ('H00),
.REG_ADEC14 ('H00000000),
.REG_ADEC15 ('H0000000),
.REG_ADEC16 ('H20000000),
.REG_ADEC2 ('H100080),
.REG_ADEC3 ('H00078),
.REG_ADEC4 ('H000),
.REG_ADEC5 ('H000000),
.REG_ADEC6 ('H00000000),
.REG_ADEC7 ('H00000000),
.REG_ADEC8 ('H00000000),
.REG_ADEC9 ('H00000000),
.REG_ADEC_CHK0 ('H0000),
.REG_ADEC_CHK1 ('H00000000),
.REG_ADEC_CHK2 ('H0000),
.REG_ADEC_CHK3 ('H00000000),
.REG_ADEC_ILC ('H05103),
.REG_CMDQ_BER_RATE_CTRL ('H3FFC0F),
.REG_CMDQ_BEW_RATE_CTRL ('H3FFC0F),
.REG_CMDQ_ISR_RATE_CTRL ('H3FFC0F),
.REG_CMDQ_ISW_RATE_CTRL ('H3FFC0F),
.REG_CMDQ_LLR_RATE_CTRL ('H3FFC0F),
.REG_COM_1 ('H0020000),
.REG_COM_2 ('H0020000),
.REG_COM_3 ('H1453F410),
.REG_CONFIG0 ('H5800000),
.REG_CONFIG1 ('H0),
.REG_CONFIG2 ('H00000000),
.REG_CONFIG3 ('H00000000),
.REG_CONFIG4 ('H100005),
.REG_CRYPTO_CTRL ('H3A00FF00),
.REG_CRYPTO_KEY_GEN ('H000040),
.REG_DRAM_ARB ('H0910),
.REG_GCM0 ('H00000000),
.REG_GCM1 ('H00000000),
.REG_GCM10 ('H00000000),
.REG_GCM11 ('H00000000),
.REG_GCM12 ('H00000000),
.REG_GCM13 ('H00000000),
.REG_GCM14 ('H00000000),
.REG_GCM15 ('H00000000),
.REG_GCM2 ('H00000000),
.REG_GCM3 ('H00000000),
.REG_GCM4 ('H00000000),
.REG_GCM5 ('H00000000),
.REG_GCM6 ('H00000000),
.REG_GCM7 ('H00000000),
.REG_GCM8 ('H00000000),
.REG_GCM9 ('H00000000),
.REG_GCM_ILC ('H00000000),
.REG_MRS_0 ('H0200924),
.REG_MRS_1 ('H92000000),
.REG_MRS_2 ('H0),
.REG_MRS_7 ('H028),
.REG_NSU0_PORT ('H280),
.REG_NSU1_PORT ('H000),
.REG_NSU_0_EGR ('H04943210),
.REG_NSU_0_ING ('H432101),
.REG_NSU_0_R_EGR ('H1010100),
.REG_NSU_0_W_EGR ('H10100),
.REG_NSU_1_EGR ('H04943210),
.REG_NSU_1_ING ('H432101),
.REG_NSU_1_R_EGR ('H1010100),
.REG_NSU_1_W_EGR ('H10100),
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
.REG_PINOUT ('H01800),
.REG_PINOUT_ADDR_MUX_0 ('H0A418820),
.REG_PINOUT_ADDR_MUX_1 ('H16A4A0E6),
.REG_PINOUT_ADDR_MUX_2 ('H2307B9AC),
.REG_PT_CONFIG ('H00409),
.REG_QOS0 ('H0010010),
.REG_QOS1 ('H00200804),
.REG_QOS2 ('H00802),
.REG_QOS_RATE_CTRL_SCALE ('H0000000),
.REG_QOS_TIMEOUT0 ('H05294A5),
.REG_QOS_TIMEOUT1 ('Hbbbbbbbb),
.REG_QOS_TIMEOUT2 ('HBB),
.REG_RATE_CTRL_SCALE ('H0000000),
.REG_RD_CONFIG ('H10010010),
.REG_RD_DRR_TKN_P0 ('H040404),
.REG_RD_DRR_TKN_P1 ('H040404),
.REG_REF_0 ('H0),
.REG_REF_1 ('H05100080),
.REG_REF_2 ('H0),
.REG_REF_3 ('H04010),
.REG_REF_4 ('H1),
.REG_REKEY_CTRL ('H243FC10),
.REG_RETRY_0 ('H0A2B0000),
.REG_RETRY_1 ('H14528140),
.REG_RETRY_2 ('H100FFF04),
.REG_RFM ('H641255),
.REG_SAFE_CONFIG0 ('H1081008),
.REG_SAFE_CONFIG1 ('H08080808),
.REG_SAFE_CONFIG10 ('H10800000),
.REG_SAFE_CONFIG11 ('H4040),
.REG_SAFE_CONFIG12 ('H040040),
.REG_SAFE_CONFIG13 ('HFFFFFFFF),
.REG_SAFE_CONFIG14 ('H040040),
.REG_SAFE_CONFIG2 ('H101F0F10),
.REG_SAFE_CONFIG3 ('H10201212),
.REG_SAFE_CONFIG4 ('H0344040F),
.REG_SAFE_CONFIG5 ('H00101012),
.REG_SAFE_CONFIG6 ('H40C80800),
.REG_SAFE_CONFIG7 ('H00100200),
.REG_SAFE_CONFIG8 ('H00002000),
.REG_SAFE_CONFIG9 ('H10202020),
.REG_SAFE_MUX ('H0),
.REG_SCRUB_CONFIG ('H0),
.REG_SCRUB_DEBUG_MODE ('H0),
.REG_SCRUB_INTVL ('H015180),
.REG_SCRUB_OTF ('H0),
.REG_SCRUB_PER_RD ('H00001800),
.REG_SCRUB_TAP ('H00001F),
.REG_SCRUB_TO ('H00002000),
.REG_SCRUB_WAIT ('HFF),
.REG_TXN_CONFIG ('H10500),
.REG_TXN_CONFIG_1 ('H08190C87),
.REG_TXN_CONFIG_2 ('H02),
.REG_TXN_CONFIG_3 ('H0500),
.REG_WR_CONFIG ('H05000500),
.REG_WR_DRR_TKN_P0 ('H0404),
.REG_WR_DRR_TKN_P1 ('H0404),
.TXNQ_ENTRY_COUNT_MODE ('H0300),
.TXNQ_RD_PRIORITY ('H0101010),
.TXNQ_WR_PRIORITY ('H0101010),
.UB_CLK_MUX ('H0),
.X5PHYIO_STARTUP ('H1C),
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
.XMPU_CTRL ('H0B),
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
.XPI_ADDR_CFG ('H3),
.XPI_DQS_T_CNTRL ('H005555),
.XPI_DQS_T_CNTRL_PREAMBLE0 ('H00000010),
.XPI_DQS_T_CNTRL_PREAMBLE1 ('H00000000),
.XPI_MAP_PD_EN ('HFFF),
.XPI_MRS_CONFIG ('HFFD9),
.XPI_NIB_CHAN ('H0000000),
.XPI_OE_ALL_NIB ('H408),
.XPI_OE_CNTRL ('H000300FF),
.XPI_OE_CNTRL2 ('H4),
.XPI_OE_CNTRL_PREAMBLE ('H00000007),
.XPI_PMI_CONFIG ('H0),
.XPI_READ_DBI ('H0),
.XPI_READ_NIB_ENABLE ('H3FF),
.XPI_READ_OFFSET ('H0895),
.XPI_WRDATA_ALL_NIB ('H0408),
.XPI_WRITE_DM_DBI ('H00),
.XPI_WRITE_NIB_ENABLE ('H3FF)
) inst (
 .ch0_lpddr5_reset_n (ch0_lpddr5_reset_n)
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
