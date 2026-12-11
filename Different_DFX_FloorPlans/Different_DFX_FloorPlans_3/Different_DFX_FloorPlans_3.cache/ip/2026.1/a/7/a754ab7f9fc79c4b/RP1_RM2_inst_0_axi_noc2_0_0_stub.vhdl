-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
-- Date        : Wed Nov 18 02:49:44 2026
-- Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ RP1_RM2_inst_0_axi_noc2_0_0_stub.vhdl
-- Design      : RP1_RM2_inst_0_axi_noc2_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc2ve3858-ssva2112-2MP-e-S
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    S00_INI_internoc : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 63 downto 0 );
    M00_AXI_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_awvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_awready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_wlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_wvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_wready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_bvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_bready : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_araddr : out STD_LOGIC_VECTOR ( 63 downto 0 );
    M00_AXI_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M00_AXI_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_arlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arregion : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_arvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_arready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_rvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_AXI_rready : out STD_LOGIC_VECTOR ( 0 to 0 );
    aclk0 : in STD_LOGIC;
    M00_AXI_arid : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_aruser : out STD_LOGIC_VECTOR ( 17 downto 0 );
    M00_AXI_awid : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_awuser : out STD_LOGIC_VECTOR ( 17 downto 0 );
    M00_AXI_bid : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rid : in STD_LOGIC_VECTOR ( 1 downto 0 )
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "RP1_RM2_inst_0_axi_noc2_0_0,bd_7909,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "RP1_RM2_inst_0_axi_noc2_0_0,bd_7909,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=ip,x_ipName=axi_noc2,x_ipVersion=1.1,x_ipCoreRevision=2,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,Component_Name=RP1_RM2_inst_0_axi_noc2_0_0,NUM_SI=0,NUM_MI=1,NUM_NSI=1,NUM_NMI=0,NUM_CLKS=1,SI_DESTID_PINS= ,SI_DEST_PORTS= ,SI_SIDEBAND_PINS= ,MI_SIDEBAND_PINS= ,SI_USR_INTR_PINS= ,MI_USR_INTR_PINS= ,MI_INFO_PINS= ,SI_NAMES= ,MI_NAMES= ,NSI_NAMES= ,NMI_NAMES= ,CLK_NAMES= ,NOC_RD_RATE= ,NOC_WR_RATE= ,NUM_MC=0,NUM_MCP=0,MC_GUI=0,MC_BOARD_INTRF_EN=false,MC_NAME=MC,LOGO_FILE=data/noc.png,DDR5_DEVICE_TYPE=None,DDRMC5_NUM_CH=0,DDRMC5_INTERLEAVE_SIZE=0,DDRMC5_CONFIG=DDRMC5_CONTROLLERTYPE NA,DDRMC5_CONFIG_INTERNAL=DDRMC5_ADDRESS_MAP NA_NA_NA_NA_NA_NA_NA_NA_RA15_RA14_RA13_RA12_RA11_RA10_RA9_RA8_RA7_RA6_RA5_RA4_RA3_RA2_RA1_RA0_BA1_BA0_BG1_BG0_CA5_CA4_CA3_CA2_CA1_CA0_NC_NC_NC_NC_NA_NA DDRMC5_AUTO_PRECHARGE true DDRMC5_BACKGROUND_SCRUB false DDRMC5_BA_ADDR_WIDTH 2 DDRMC5_BG_WIDTH 2 DDRMC5_BOARD_INTRF_EN false DDRMC5_BURST_ADDR_WIDTH 4 DDRMC5_CAL_MASK_POLL ENABLE DDRMC5_CLAMSHELL false DDRMC5_CLOCK_STOPPED_SR false DDRMC5_COL_ADDR_WIDTH 6 DDRMC5_CONFIG12_SWAP false DDRMC5_CONFIG13_OPT false DDRMC5_CONTROLLERTYPE NA DDRMC5_CRYPTO false DDRMC5_DATA_WIDTH 32 DDRMC5_DDR5_2T DISABLE DDRMC5_DDR5_PAR_RCD_EN false DDRMC5_DDR5_RDIMM_ADDR_MODE DDR DDRMC5_DDR5_TFAW_DLR 0 DDRMC5_DDR5_TREFSBRD 0 DDRMC5_DDR5_TREFSBRD_DLR 0 DDRMC5_DDR5_TREFSBRD_SLR 0 DDRMC5_DDR5_TRFC1 0 DDRMC5_DDR5_TRFC1_DLR 0 DDRMC5_DDR5_TRFC1_DPR 0 DDRMC5_DDR5_TRFC2 0 DDRMC5_DDR5_TRFC2_DLR 0 DDRMC5_DDR5_TRFC2_DPR 0 DDRMC5_DDR5_TRFCSB 0 DDRMC5_DDR5_TRFCSB_DLR 0 DDRMC5_DEVICE_TYPE Components DDRMC5_DIMM0_SLOT0_HID 000 DDRMC5_DIMM0_SLOT1_HID 010 DDRMC5_DIMM1_SLOT0_HID 001 DDRMC5_DIMM1_SLOT1_HID 011 DDRMC5_DM_EN true DDRMC5_DQS_OSCI_EN DISABLE DDRMC5_DRAM_SIZE 16Gb DDRMC5_DRAM_WIDTH x16 DDRMC5_EXTENDED_DDRMC5E false DDRMC5_F0_CL 64 DDRMC5_F0_CWL 0 DDRMC5_F0_DDR5_TCCD_L_WR 0 DDRMC5_F0_DDR5_TCCD_L_WR2 0 DDRMC5_F0_DDR5_TCCD_L_WR2_RU 16 DDRMC5_F0_DDR5_TCCD_L_WR_RU 32 DDRMC5_F0_DDR5_TPD 0 DDRMC5_F0_DDR5_TRP 18000 DDRMC5_F0_DDR5_TRRD_L 0 DDRMC5_F0_LP5_BANK_ARCH BG DDRMC5_F0_LP5_TCSPD 10938 DDRMC5_F0_LP5_TRPAB 21000 DDRMC5_F0_LP5_TRPPB 18000 DDRMC5_F0_LP5_TRRD 3750 DDRMC5_F0_RL 23 DDRMC5_F0_TCCD_L 4 DDRMC5_F0_TCK 938 DDRMC5_F0_TFAW 15000 DDRMC5_F0_TRAS 42000 DDRMC5_F0_TRCD 18000 DDRMC5_F0_TRTP 7500 DDRMC5_F0_TRTP_RU 24 DDRMC5_F0_TXP 7000 DDRMC5_F0_TZQLAT 30000 DDRMC5_F0_WL 12 DDRMC5_F1_CL 64 DDRMC5_F1_CWL 0 DDRMC5_F1_DDR5_TCCD_L_WR 0 DDRMC5_F1_DDR5_TCCD_L_WR2 0 DDRMC5_F1_DDR5_TCCD_L_WR2_RU 16 DDRMC5_F1_DDR5_TCCD_L_WR_RU 32 DDRMC5_F1_DDR5_TPD 0 DDRMC5_F1_DDR5_TRP 18000 DDRMC5_F1_DDR5_TRRD_L 0 DDRMC5_F1_LP5_BANK_ARCH BG DDRMC5_F1_LP5_TCSPD 10938 DDRMC5_F1_LP5_TRPAB 21000 DDRMC5_F1_LP5_TRPPB 18000 DDRMC5_F1_LP5_TRRD 3750 DDRMC5_F1_RL 23 DDRMC5_F1_TCCD_L 4 DDRMC5_F1_TCK 938 DDRMC5_F1_TFAW 15000 DDRMC5_F1_TRAS 42000 DDRMC5_F1_TRCD 18000 DDRMC5_F1_TRTP 7500 DDRMC5_F1_TRTP_RU 24 DDRMC5_F1_TXP 7000 DDRMC5_F1_TZQLAT 30000 DDRMC5_F1_WL 12 DDRMC5_FPGA_DEVICE_TYPE NON_KSB DDRMC5_FREQ_SWITCHING false DDRMC5_INIT_TIMEOUT 0x002DC6C0 DDRMC5_INLINE_ECC false DDRMC5_INPUTCLK0_PERIOD 9849 DDRMC5_INTERLEAVE_SIZE 0 DDRMC5_LATENCY_MODE x16 DDRMC5_LBDQ_SWAP false DDRMC5_LOW_TRFC_DPR false DDRMC5_LP5_TPBR2ACT 7500 DDRMC5_LP5_TPBR2PBR 90000 DDRMC5_LP5_TRFCAB 280000 DDRMC5_LP5_TRFCPB 140000 DDRMC5_LP5_TRFMAB 280000 DDRMC5_LP5_TRFMPB 190000 DDRMC5_LP5_X64_EN false DDRMC5_MAIN_DEVICE_TYPE Components DDRMC5_MC0_CONFIG_SEL config12 DDRMC5_MC1_CONFIG_SEL config12 DDRMC5_MC2_CONFIG_SEL config12 DDRMC5_MC3_CONFIG_SEL config12 DDRMC5_MC4_CONFIG_SEL config12 DDRMC5_MC5_CONFIG_SEL config12 DDRMC5_MC6_CONFIG_SEL config12 DDRMC5_MC7_CONFIG_SEL config12 DDRMC5_MEMORY_DENSITY 4GB DDRMC5_MEM_FILL false DDRMC5_NUM_CH 1 DDRMC5_NUM_CK 1 DDRMC5_NUM_MC 1 DDRMC5_NUM_MCP 1 DDRMC5_NUM_RANKS 1 DDRMC5_NUM_SLOTS 1 DDRMC5_ON_DIE_ECC false DDRMC5_OP_TEMPERATURE LOW DDRMC5_OTF_SCRUB false DDRMC5_PERIODIC_READ DISABLE DDRMC5_PRE_DEF_ADDR_MAP_SEL ROW_BANK_COLUMN DDRMC5_RDIMM_DUAL_SLOT false DDRMC5_RD_DBI false DDRMC5_REFRESH_MODE NORMAL DDRMC5_REFRESH_TYPE ALL_BANK DDRMC5_REF_AND_PER_CAL_INTF false DDRMC5_REG_SCRUB_INTVL 0x015180 DDRMC5_ROW_ADDR_WIDTH 16 DDRMC5_SCRUB_SIZE 1 DDRMC5_SELF_REFRESH DISABLE DDRMC5_SIDE_BAND_ECC false DDRMC5_SILICON_REVISION NA DDRMC5_SPEED_GRADE LPDDR5X-8533 DDRMC5_STACK_HEIGHT 1 DDRMC5_SYSTEM_CLOCK Differential DDRMC5_TREFI 3906000 DDRMC5_UBLAZE_BLI_INTF false DDRMC5_USER_DEFINED_ADDRESS_MAP None DDRMC5_USER_REFRESH false DDRMC5_WL_SET A DDRMC5_WR_DBI false,MC_CHAN_REGION0=DDR_CH0_LEGACY,MC_CHAN_REGION1=NONE,DDRMC5_SKIPCAL=false,DDRMC5_INLINE_ECC=0,DDRMC5_OFST_CANCEL_EN=false,DDRMC5_EXMON_CLR_PORTS_EN=false,DDRMC5_OUTPUT_IMPEDANCE_48_60=false,DDRMC5_OUTPUT_IMPEDANCE_60_60=false,DDRMC5_OUTPUT_IMPEDANCE_40_60=false,DDRMC5_CRYPTO=None,DDRMC5_RX_DFE_DIS=false,DDRMC5_TEMP_DIR_DELETE=true,DDRMC5_XCVRS_FOR_USED_IOS=false,MC_SHARED_SEGMENTS=1,C0_DDR5_BOARD_INTERFACE=Custom,C1_DDR5_BOARD_INTERFACE=Custom,C2_DDR5_BOARD_INTERFACE=Custom,C3_DDR5_BOARD_INTERFACE=Custom,C4_DDR5_BOARD_INTERFACE=Custom,C5_DDR5_BOARD_INTERFACE=Custom,C6_DDR5_BOARD_INTERFACE=Custom,C7_DDR5_BOARD_INTERFACE=Custom,C0_CH0_LPDDR5_BOARD_INTERFACE=Custom,C0_CH1_LPDDR5_BOARD_INTERFACE=Custom,C1_CH0_LPDDR5_BOARD_INTERFACE=Custom,C1_CH1_LPDDR5_BOARD_INTERFACE=Custom,C2_CH0_LPDDR5_BOARD_INTERFACE=Custom,C2_CH1_LPDDR5_BOARD_INTERFACE=Custom,C3_CH0_LPDDR5_BOARD_INTERFACE=Custom,C3_CH1_LPDDR5_BOARD_INTERFACE=Custom,C4_CH0_LPDDR5_BOARD_INTERFACE=Custom,C5_CH0_LPDDR5_BOARD_INTERFACE=Custom,C6_CH0_LPDDR5_BOARD_INTERFACE=Custom,C7_CH0_LPDDR5_BOARD_INTERFACE=Custom,sys_clk0_BOARD_INTERFACE=Custom,sys_clk1_BOARD_INTERFACE=Custom,sys_clk2_BOARD_INTERFACE=Custom,sys_clk3_BOARD_INTERFACE=Custom,sys_clk4_BOARD_INTERFACE=Custom,sys_clk5_BOARD_INTERFACE=Custom,sys_clk6_BOARD_INTERFACE=Custom,sys_clk7_BOARD_INTERFACE=Custom,DDRMC5_REG_SIDEFILE_LOAD=1,DDRMC5_C13_SHARED_CS=false,SI_FIREWALL_EN= ,MI_FIREWALL_EN= ,IS_DANGLING_NSU=0,DDRMC5_DDR5_PAR_RCD_EN=false,DDRMC5_EXTENDED_DDRMC5E=false,DDRMC5_LP5_X64_EN=false,DDRMC5_X64_SUPPORT=false,DDRMC5_RESP_CONN=false,INLINE_HDL=true,DDRMC5_I2C_MASTER=PMC,DDRMC5_DEBUG_ELF=false}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "S00_INI_internoc[0:0],M00_AXI_awaddr[63:0],M00_AXI_awlen[7:0],M00_AXI_awsize[2:0],M00_AXI_awburst[1:0],M00_AXI_awlock[0:0],M00_AXI_awcache[3:0],M00_AXI_awprot[2:0],M00_AXI_awregion[3:0],M00_AXI_awqos[3:0],M00_AXI_awvalid[0:0],M00_AXI_awready[0:0],M00_AXI_wdata[31:0],M00_AXI_wstrb[3:0],M00_AXI_wlast[0:0],M00_AXI_wvalid[0:0],M00_AXI_wready[0:0],M00_AXI_bresp[1:0],M00_AXI_bvalid[0:0],M00_AXI_bready[0:0],M00_AXI_araddr[63:0],M00_AXI_arlen[7:0],M00_AXI_arsize[2:0],M00_AXI_arburst[1:0],M00_AXI_arlock[0:0],M00_AXI_arcache[3:0],M00_AXI_arprot[2:0],M00_AXI_arregion[3:0],M00_AXI_arqos[3:0],M00_AXI_arvalid[0:0],M00_AXI_arready[0:0],M00_AXI_rdata[31:0],M00_AXI_rresp[1:0],M00_AXI_rlast[0:0],M00_AXI_rvalid[0:0],M00_AXI_rready[0:0],aclk0,M00_AXI_arid[1:0],M00_AXI_aruser[17:0],M00_AXI_awid[1:0],M00_AXI_awuser[17:0],M00_AXI_bid[1:0],M00_AXI_rid[1:0]";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of S00_INI_internoc : signal is "xilinx.com:interface:inimm:1.0 S00_INI INTERNOC";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of S00_INI_internoc : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of S00_INI_internoc : signal is "XIL_INTERFACENAME S00_INI, ADDR_WIDTH 64, INI_STRATEGY load, COMPUTED_STRATEGY load, R_TRAFFIC_CLASS BEST_EFFORT, W_TRAFFIC_CLASS BEST_EFFORT, R_LATENCY 300, R_RATE_LIMITER 10, W_RATE_LIMITER 10, R_MAX_BURST_LENGTH 256, W_MAX_BURST_LENGTH 256, CONNECTIONS M00_AXI {read_bw {500} write_bw {500} read_avg_burst {4} write_avg_burst {4} }, WRITE_BUFFER_SIZE 80, MY_CATEGORY pl";
  attribute X_INTERFACE_INFO of M00_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWADDR";
  attribute X_INTERFACE_MODE of M00_AXI_awaddr : signal is "master";
  attribute X_INTERFACE_PARAMETER of M00_AXI_awaddr : signal is "XIL_INTERFACENAME M00_AXI, DATA_WIDTH 32, PROTOCOL AXI4, FREQ_HZ 333329987, ID_WIDTH 2, ADDR_WIDTH 64, AWUSER_WIDTH 18, ARUSER_WIDTH 18, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 1, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 32, NUM_WRITE_OUTSTANDING 32, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, WRITE_BUFFER_SIZE 80, NOC_ID -1, APERTURES {0x801_0000_0000 64K}, MY_CATEGORY noc, CATEGORY pl";
  attribute X_INTERFACE_INFO of M00_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWLEN";
  attribute X_INTERFACE_INFO of M00_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWSIZE";
  attribute X_INTERFACE_INFO of M00_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWBURST";
  attribute X_INTERFACE_INFO of M00_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWLOCK";
  attribute X_INTERFACE_INFO of M00_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWCACHE";
  attribute X_INTERFACE_INFO of M00_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWPROT";
  attribute X_INTERFACE_INFO of M00_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWREGION";
  attribute X_INTERFACE_INFO of M00_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWQOS";
  attribute X_INTERFACE_INFO of M00_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWVALID";
  attribute X_INTERFACE_INFO of M00_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWREADY";
  attribute X_INTERFACE_INFO of M00_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 M00_AXI WDATA";
  attribute X_INTERFACE_INFO of M00_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 M00_AXI WSTRB";
  attribute X_INTERFACE_INFO of M00_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 M00_AXI WLAST";
  attribute X_INTERFACE_INFO of M00_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 M00_AXI WVALID";
  attribute X_INTERFACE_INFO of M00_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 M00_AXI WREADY";
  attribute X_INTERFACE_INFO of M00_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 M00_AXI BRESP";
  attribute X_INTERFACE_INFO of M00_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 M00_AXI BVALID";
  attribute X_INTERFACE_INFO of M00_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 M00_AXI BREADY";
  attribute X_INTERFACE_INFO of M00_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARADDR";
  attribute X_INTERFACE_INFO of M00_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARLEN";
  attribute X_INTERFACE_INFO of M00_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARSIZE";
  attribute X_INTERFACE_INFO of M00_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARBURST";
  attribute X_INTERFACE_INFO of M00_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARLOCK";
  attribute X_INTERFACE_INFO of M00_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARCACHE";
  attribute X_INTERFACE_INFO of M00_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARPROT";
  attribute X_INTERFACE_INFO of M00_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARREGION";
  attribute X_INTERFACE_INFO of M00_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARQOS";
  attribute X_INTERFACE_INFO of M00_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARVALID";
  attribute X_INTERFACE_INFO of M00_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARREADY";
  attribute X_INTERFACE_INFO of M00_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 M00_AXI RDATA";
  attribute X_INTERFACE_INFO of M00_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 M00_AXI RRESP";
  attribute X_INTERFACE_INFO of M00_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 M00_AXI RLAST";
  attribute X_INTERFACE_INFO of M00_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 M00_AXI RVALID";
  attribute X_INTERFACE_INFO of M00_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 M00_AXI RREADY";
  attribute X_INTERFACE_INFO of aclk0 : signal is "xilinx.com:signal:clock:1.0 CLK.aclk0 CLK";
  attribute X_INTERFACE_MODE of aclk0 : signal is "slave";
  attribute X_INTERFACE_PARAMETER of aclk0 : signal is "XIL_INTERFACENAME CLK.aclk0, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, ASSOCIATED_BUSIF M00_AXI, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of M00_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARID";
  attribute X_INTERFACE_INFO of M00_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARUSER";
  attribute X_INTERFACE_INFO of M00_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWID";
  attribute X_INTERFACE_INFO of M00_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWUSER";
  attribute X_INTERFACE_INFO of M00_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 M00_AXI BID";
  attribute X_INTERFACE_INFO of M00_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 M00_AXI RID";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "bd_7909,Vivado 2026.1";
begin
end;
