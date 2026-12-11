// (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:ip:axi_noc2:1.1
// IP Revision: 2

(* X_CORE_INFO = "bd_b809,Vivado 2026.1" *)
(* CHECK_LICENSE_TYPE = "RP1_RM2_inst_1_axi_noc2_0_0,bd_b809,{}" *)
(* CORE_GENERATION_INFO = "RP1_RM2_inst_1_axi_noc2_0_0,bd_b809,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=ip,x_ipName=axi_noc2,x_ipVersion=1.1,x_ipCoreRevision=2,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,Component_Name=RP1_RM2_inst_1_axi_noc2_0_0,NUM_SI=0,NUM_MI=1,NUM_NSI=1,NUM_NMI=0,NUM_CLKS=1,SI_DESTID_PINS= ,SI_DEST_PORTS= ,SI_SIDEBAND_PINS= ,MI_SIDEBAND_PINS= ,SI_USR_INTR_PINS= ,MI_USR_INTR_PINS= ,MI_INFO_PINS= ,SI_NAMES= ,MI_NAMES= ,NSI_NAMES= ,NMI_NAMES= ,CLK_NAMES= ,NOC_RD_RATE= ,NOC_WR_RATE= ,NU\
M_MC=0,NUM_MCP=0,MC_GUI=0,MC_BOARD_INTRF_EN=false,MC_NAME=MC,LOGO_FILE=data/noc.png,DDR5_DEVICE_TYPE=None,DDRMC5_NUM_CH=0,DDRMC5_INTERLEAVE_SIZE=0,DDRMC5_CONFIG=DDRMC5_CONTROLLERTYPE NA,DDRMC5_CONFIG_INTERNAL=DDRMC5_ADDRESS_MAP NA_NA_NA_NA_NA_NA_NA_NA_RA15_RA14_RA13_RA12_RA11_RA10_RA9_RA8_RA7_RA6_RA5_RA4_RA3_RA2_RA1_RA0_BA1_BA0_BG1_BG0_CA5_CA4_CA3_CA2_CA1_CA0_NC_NC_NC_NC_NA_NA DDRMC5_AUTO_PRECHARGE true DDRMC5_BACKGROUND_SCRUB false DDRMC5_BA_ADDR_WIDTH 2 DDRMC5_BG_WIDTH 2 DDRMC5_BOARD_INTRF_EN \
false DDRMC5_BURST_ADDR_WIDTH 4 DDRMC5_CAL_MASK_POLL ENABLE DDRMC5_CLAMSHELL false DDRMC5_CLOCK_STOPPED_SR false DDRMC5_COL_ADDR_WIDTH 6 DDRMC5_CONFIG12_SWAP false DDRMC5_CONFIG13_OPT false DDRMC5_CONTROLLERTYPE NA DDRMC5_CRYPTO false DDRMC5_DATA_WIDTH 32 DDRMC5_DDR5_2T DISABLE DDRMC5_DDR5_PAR_RCD_EN false DDRMC5_DDR5_RDIMM_ADDR_MODE DDR DDRMC5_DDR5_TFAW_DLR 0 DDRMC5_DDR5_TREFSBRD 0 DDRMC5_DDR5_TREFSBRD_DLR 0 DDRMC5_DDR5_TREFSBRD_SLR 0 DDRMC5_DDR5_TRFC1 0 DDRMC5_DDR5_TRFC1_DLR 0 DDRMC5_DDR5_TRFC\
1_DPR 0 DDRMC5_DDR5_TRFC2 0 DDRMC5_DDR5_TRFC2_DLR 0 DDRMC5_DDR5_TRFC2_DPR 0 DDRMC5_DDR5_TRFCSB 0 DDRMC5_DDR5_TRFCSB_DLR 0 DDRMC5_DEVICE_TYPE Components DDRMC5_DIMM0_SLOT0_HID 000 DDRMC5_DIMM0_SLOT1_HID 010 DDRMC5_DIMM1_SLOT0_HID 001 DDRMC5_DIMM1_SLOT1_HID 011 DDRMC5_DM_EN true DDRMC5_DQS_OSCI_EN DISABLE DDRMC5_DRAM_SIZE 16Gb DDRMC5_DRAM_WIDTH x16 DDRMC5_EXTENDED_DDRMC5E false DDRMC5_F0_CL 64 DDRMC5_F0_CWL 0 DDRMC5_F0_DDR5_TCCD_L_WR 0 DDRMC5_F0_DDR5_TCCD_L_WR2 0 DDRMC5_F0_DDR5_TCCD_L_WR2_RU 16 DD\
RMC5_F0_DDR5_TCCD_L_WR_RU 32 DDRMC5_F0_DDR5_TPD 0 DDRMC5_F0_DDR5_TRP 18000 DDRMC5_F0_DDR5_TRRD_L 0 DDRMC5_F0_LP5_BANK_ARCH BG DDRMC5_F0_LP5_TCSPD 10938 DDRMC5_F0_LP5_TRPAB 21000 DDRMC5_F0_LP5_TRPPB 18000 DDRMC5_F0_LP5_TRRD 3750 DDRMC5_F0_RL 23 DDRMC5_F0_TCCD_L 4 DDRMC5_F0_TCK 938 DDRMC5_F0_TFAW 15000 DDRMC5_F0_TRAS 42000 DDRMC5_F0_TRCD 18000 DDRMC5_F0_TRTP 7500 DDRMC5_F0_TRTP_RU 24 DDRMC5_F0_TXP 7000 DDRMC5_F0_TZQLAT 30000 DDRMC5_F0_WL 12 DDRMC5_F1_CL 64 DDRMC5_F1_CWL 0 DDRMC5_F1_DDR5_TCCD_L_WR \
0 DDRMC5_F1_DDR5_TCCD_L_WR2 0 DDRMC5_F1_DDR5_TCCD_L_WR2_RU 16 DDRMC5_F1_DDR5_TCCD_L_WR_RU 32 DDRMC5_F1_DDR5_TPD 0 DDRMC5_F1_DDR5_TRP 18000 DDRMC5_F1_DDR5_TRRD_L 0 DDRMC5_F1_LP5_BANK_ARCH BG DDRMC5_F1_LP5_TCSPD 10938 DDRMC5_F1_LP5_TRPAB 21000 DDRMC5_F1_LP5_TRPPB 18000 DDRMC5_F1_LP5_TRRD 3750 DDRMC5_F1_RL 23 DDRMC5_F1_TCCD_L 4 DDRMC5_F1_TCK 938 DDRMC5_F1_TFAW 15000 DDRMC5_F1_TRAS 42000 DDRMC5_F1_TRCD 18000 DDRMC5_F1_TRTP 7500 DDRMC5_F1_TRTP_RU 24 DDRMC5_F1_TXP 7000 DDRMC5_F1_TZQLAT 30000 DDRMC5_F1\
_WL 12 DDRMC5_FPGA_DEVICE_TYPE NON_KSB DDRMC5_FREQ_SWITCHING false DDRMC5_INIT_TIMEOUT 0x002DC6C0 DDRMC5_INLINE_ECC false DDRMC5_INPUTCLK0_PERIOD 9849 DDRMC5_INTERLEAVE_SIZE 0 DDRMC5_LATENCY_MODE x16 DDRMC5_LBDQ_SWAP false DDRMC5_LOW_TRFC_DPR false DDRMC5_LP5_TPBR2ACT 7500 DDRMC5_LP5_TPBR2PBR 90000 DDRMC5_LP5_TRFCAB 280000 DDRMC5_LP5_TRFCPB 140000 DDRMC5_LP5_TRFMAB 280000 DDRMC5_LP5_TRFMPB 190000 DDRMC5_LP5_X64_EN false DDRMC5_MAIN_DEVICE_TYPE Components DDRMC5_MC0_CONFIG_SEL config12 DDRMC5_MC1\
_CONFIG_SEL config12 DDRMC5_MC2_CONFIG_SEL config12 DDRMC5_MC3_CONFIG_SEL config12 DDRMC5_MC4_CONFIG_SEL config12 DDRMC5_MC5_CONFIG_SEL config12 DDRMC5_MC6_CONFIG_SEL config12 DDRMC5_MC7_CONFIG_SEL config12 DDRMC5_MEMORY_DENSITY 4GB DDRMC5_MEM_FILL false DDRMC5_NUM_CH 1 DDRMC5_NUM_CK 1 DDRMC5_NUM_MC 1 DDRMC5_NUM_MCP 1 DDRMC5_NUM_RANKS 1 DDRMC5_NUM_SLOTS 1 DDRMC5_ON_DIE_ECC false DDRMC5_OP_TEMPERATURE LOW DDRMC5_OTF_SCRUB false DDRMC5_PERIODIC_READ DISABLE DDRMC5_PRE_DEF_ADDR_MAP_SEL ROW_BANK_COL\
UMN DDRMC5_RDIMM_DUAL_SLOT false DDRMC5_RD_DBI false DDRMC5_REFRESH_MODE NORMAL DDRMC5_REFRESH_TYPE ALL_BANK DDRMC5_REF_AND_PER_CAL_INTF false DDRMC5_REG_SCRUB_INTVL 0x015180 DDRMC5_ROW_ADDR_WIDTH 16 DDRMC5_SCRUB_SIZE 1 DDRMC5_SELF_REFRESH DISABLE DDRMC5_SIDE_BAND_ECC false DDRMC5_SILICON_REVISION NA DDRMC5_SPEED_GRADE LPDDR5X-8533 DDRMC5_STACK_HEIGHT 1 DDRMC5_SYSTEM_CLOCK Differential DDRMC5_TREFI 3906000 DDRMC5_UBLAZE_BLI_INTF false DDRMC5_USER_DEFINED_ADDRESS_MAP None DDRMC5_USER_REFRESH fals\
e DDRMC5_WL_SET A DDRMC5_WR_DBI false,MC_CHAN_REGION0=DDR_CH0_LEGACY,MC_CHAN_REGION1=NONE,DDRMC5_SKIPCAL=false,DDRMC5_INLINE_ECC=0,DDRMC5_OFST_CANCEL_EN=false,DDRMC5_EXMON_CLR_PORTS_EN=false,DDRMC5_OUTPUT_IMPEDANCE_48_60=false,DDRMC5_OUTPUT_IMPEDANCE_60_60=false,DDRMC5_OUTPUT_IMPEDANCE_40_60=false,DDRMC5_CRYPTO=None,DDRMC5_RX_DFE_DIS=false,DDRMC5_TEMP_DIR_DELETE=true,DDRMC5_XCVRS_FOR_USED_IOS=false,MC_SHARED_SEGMENTS=1,C0_DDR5_BOARD_INTERFACE=Custom,C1_DDR5_BOARD_INTERFACE=Custom,C2_DDR5_BOARD_I\
NTERFACE=Custom,C3_DDR5_BOARD_INTERFACE=Custom,C4_DDR5_BOARD_INTERFACE=Custom,C5_DDR5_BOARD_INTERFACE=Custom,C6_DDR5_BOARD_INTERFACE=Custom,C7_DDR5_BOARD_INTERFACE=Custom,C0_CH0_LPDDR5_BOARD_INTERFACE=Custom,C0_CH1_LPDDR5_BOARD_INTERFACE=Custom,C1_CH0_LPDDR5_BOARD_INTERFACE=Custom,C1_CH1_LPDDR5_BOARD_INTERFACE=Custom,C2_CH0_LPDDR5_BOARD_INTERFACE=Custom,C2_CH1_LPDDR5_BOARD_INTERFACE=Custom,C3_CH0_LPDDR5_BOARD_INTERFACE=Custom,C3_CH1_LPDDR5_BOARD_INTERFACE=Custom,C4_CH0_LPDDR5_BOARD_INTERFACE=Cus\
tom,C5_CH0_LPDDR5_BOARD_INTERFACE=Custom,C6_CH0_LPDDR5_BOARD_INTERFACE=Custom,C7_CH0_LPDDR5_BOARD_INTERFACE=Custom,sys_clk0_BOARD_INTERFACE=Custom,sys_clk1_BOARD_INTERFACE=Custom,sys_clk2_BOARD_INTERFACE=Custom,sys_clk3_BOARD_INTERFACE=Custom,sys_clk4_BOARD_INTERFACE=Custom,sys_clk5_BOARD_INTERFACE=Custom,sys_clk6_BOARD_INTERFACE=Custom,sys_clk7_BOARD_INTERFACE=Custom,DDRMC5_REG_SIDEFILE_LOAD=1,DDRMC5_C13_SHARED_CS=false,SI_FIREWALL_EN= ,MI_FIREWALL_EN= ,IS_DANGLING_NSU=0,DDRMC5_DDR5_PAR_RCD_EN=\
false,DDRMC5_EXTENDED_DDRMC5E=false,DDRMC5_LP5_X64_EN=false,DDRMC5_X64_SUPPORT=false,DDRMC5_RESP_CONN=false,INLINE_HDL=true,DDRMC5_I2C_MASTER=PMC,DDRMC5_DEBUG_ELF=false}" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module RP1_RM2_inst_1_axi_noc2_0_0 (
  S00_INI_internoc,
  M00_AXI_awaddr,
  M00_AXI_awlen,
  M00_AXI_awsize,
  M00_AXI_awburst,
  M00_AXI_awlock,
  M00_AXI_awcache,
  M00_AXI_awprot,
  M00_AXI_awregion,
  M00_AXI_awqos,
  M00_AXI_awvalid,
  M00_AXI_awready,
  M00_AXI_wdata,
  M00_AXI_wstrb,
  M00_AXI_wlast,
  M00_AXI_wvalid,
  M00_AXI_wready,
  M00_AXI_bresp,
  M00_AXI_bvalid,
  M00_AXI_bready,
  M00_AXI_araddr,
  M00_AXI_arlen,
  M00_AXI_arsize,
  M00_AXI_arburst,
  M00_AXI_arlock,
  M00_AXI_arcache,
  M00_AXI_arprot,
  M00_AXI_arregion,
  M00_AXI_arqos,
  M00_AXI_arvalid,
  M00_AXI_arready,
  M00_AXI_rdata,
  M00_AXI_rresp,
  M00_AXI_rlast,
  M00_AXI_rvalid,
  M00_AXI_rready,
  aclk0,
  M00_AXI_arid,
  M00_AXI_aruser,
  M00_AXI_awid,
  M00_AXI_awuser,
  M00_AXI_bid,
  M00_AXI_rid
);

(* X_INTERFACE_INFO = "xilinx.com:interface:inimm:1.0 S00_INI INTERNOC" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_INI, ADDR_WIDTH 64, INI_STRATEGY load, COMPUTED_STRATEGY load, R_TRAFFIC_CLASS BEST_EFFORT, W_TRAFFIC_CLASS BEST_EFFORT, R_LATENCY 300, R_RATE_LIMITER 10, W_RATE_LIMITER 10, R_MAX_BURST_LENGTH 256, W_MAX_BURST_LENGTH 256, CONNECTIONS M00_AXI {read_bw {500} write_bw {500} read_avg_burst {4} write_avg_burst {4} }, WRITE_BUFFER_SIZE 80, MY_CATEGORY pl" *)
input wire [0 : 0] S00_INI_internoc;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWADDR" *)
(* X_INTERFACE_MODE = "master" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M00_AXI, DATA_WIDTH 32, PROTOCOL AXI4, FREQ_HZ 333329987, ID_WIDTH 2, ADDR_WIDTH 64, AWUSER_WIDTH 18, ARUSER_WIDTH 18, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 1, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 32, NUM_WRITE_OUTSTANDING 32, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, NUM_READ_THREADS 4, NUM_WR\
ITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, WRITE_BUFFER_SIZE 80, NOC_ID -1, APERTURES {0x800_0000_0000 64K}, MY_CATEGORY noc, CATEGORY pl" *)
output wire [63 : 0] M00_AXI_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWLEN" *)
output wire [7 : 0] M00_AXI_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWSIZE" *)
output wire [2 : 0] M00_AXI_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWBURST" *)
output wire [1 : 0] M00_AXI_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWLOCK" *)
output wire [0 : 0] M00_AXI_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWCACHE" *)
output wire [3 : 0] M00_AXI_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWPROT" *)
output wire [2 : 0] M00_AXI_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWREGION" *)
output wire [3 : 0] M00_AXI_awregion;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWQOS" *)
output wire [3 : 0] M00_AXI_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWVALID" *)
output wire [0 : 0] M00_AXI_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWREADY" *)
input wire [0 : 0] M00_AXI_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI WDATA" *)
output wire [31 : 0] M00_AXI_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI WSTRB" *)
output wire [3 : 0] M00_AXI_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI WLAST" *)
output wire [0 : 0] M00_AXI_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI WVALID" *)
output wire [0 : 0] M00_AXI_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI WREADY" *)
input wire [0 : 0] M00_AXI_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI BRESP" *)
input wire [1 : 0] M00_AXI_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI BVALID" *)
input wire [0 : 0] M00_AXI_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI BREADY" *)
output wire [0 : 0] M00_AXI_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARADDR" *)
output wire [63 : 0] M00_AXI_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARLEN" *)
output wire [7 : 0] M00_AXI_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARSIZE" *)
output wire [2 : 0] M00_AXI_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARBURST" *)
output wire [1 : 0] M00_AXI_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARLOCK" *)
output wire [0 : 0] M00_AXI_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARCACHE" *)
output wire [3 : 0] M00_AXI_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARPROT" *)
output wire [2 : 0] M00_AXI_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARREGION" *)
output wire [3 : 0] M00_AXI_arregion;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARQOS" *)
output wire [3 : 0] M00_AXI_arqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARVALID" *)
output wire [0 : 0] M00_AXI_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARREADY" *)
input wire [0 : 0] M00_AXI_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI RDATA" *)
input wire [31 : 0] M00_AXI_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI RRESP" *)
input wire [1 : 0] M00_AXI_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI RLAST" *)
input wire [0 : 0] M00_AXI_rlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI RVALID" *)
input wire [0 : 0] M00_AXI_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI RREADY" *)
output wire [0 : 0] M00_AXI_rready;
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.aclk0 CLK" *)
(* X_INTERFACE_MODE = "slave" *)
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.aclk0, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, ASSOCIATED_BUSIF M00_AXI, INSERT_VIP 0" *)
input wire aclk0;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARID" *)
output wire [1 : 0] M00_AXI_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI ARUSER" *)
output wire [17 : 0] M00_AXI_aruser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWID" *)
output wire [1 : 0] M00_AXI_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI AWUSER" *)
output wire [17 : 0] M00_AXI_awuser;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI BID" *)
input wire [1 : 0] M00_AXI_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI RID" *)
input wire [1 : 0] M00_AXI_rid;

  bd_b809 inst (
    .S00_INI_internoc(S00_INI_internoc),
    .M00_AXI_awaddr(M00_AXI_awaddr),
    .M00_AXI_awlen(M00_AXI_awlen),
    .M00_AXI_awsize(M00_AXI_awsize),
    .M00_AXI_awburst(M00_AXI_awburst),
    .M00_AXI_awlock(M00_AXI_awlock),
    .M00_AXI_awcache(M00_AXI_awcache),
    .M00_AXI_awprot(M00_AXI_awprot),
    .M00_AXI_awregion(M00_AXI_awregion),
    .M00_AXI_awqos(M00_AXI_awqos),
    .M00_AXI_awvalid(M00_AXI_awvalid),
    .M00_AXI_awready(M00_AXI_awready),
    .M00_AXI_wdata(M00_AXI_wdata),
    .M00_AXI_wstrb(M00_AXI_wstrb),
    .M00_AXI_wlast(M00_AXI_wlast),
    .M00_AXI_wvalid(M00_AXI_wvalid),
    .M00_AXI_wready(M00_AXI_wready),
    .M00_AXI_bresp(M00_AXI_bresp),
    .M00_AXI_bvalid(M00_AXI_bvalid),
    .M00_AXI_bready(M00_AXI_bready),
    .M00_AXI_araddr(M00_AXI_araddr),
    .M00_AXI_arlen(M00_AXI_arlen),
    .M00_AXI_arsize(M00_AXI_arsize),
    .M00_AXI_arburst(M00_AXI_arburst),
    .M00_AXI_arlock(M00_AXI_arlock),
    .M00_AXI_arcache(M00_AXI_arcache),
    .M00_AXI_arprot(M00_AXI_arprot),
    .M00_AXI_arregion(M00_AXI_arregion),
    .M00_AXI_arqos(M00_AXI_arqos),
    .M00_AXI_arvalid(M00_AXI_arvalid),
    .M00_AXI_arready(M00_AXI_arready),
    .M00_AXI_rdata(M00_AXI_rdata),
    .M00_AXI_rresp(M00_AXI_rresp),
    .M00_AXI_rlast(M00_AXI_rlast),
    .M00_AXI_rvalid(M00_AXI_rvalid),
    .M00_AXI_rready(M00_AXI_rready),
    .aclk0(aclk0),
    .M00_AXI_arid(M00_AXI_arid),
    .M00_AXI_aruser(M00_AXI_aruser),
    .M00_AXI_awid(M00_AXI_awid),
    .M00_AXI_awuser(M00_AXI_awuser),
    .M00_AXI_bid(M00_AXI_bid),
    .M00_AXI_rid(M00_AXI_rid)
  );
endmodule
