(* HW_HANDOFF = "bd_3838_ps11_0_0.hwdef" *)   
(* DONT_TOUCH = "TRUE" *)
(* DowngradeIPIdentifiedWarnings="yes" *)
module ps11_v1_0_5_ps11 #(
  parameter C_SUBCORE_NAME = "gt_quad_base",
  parameter C_VIP_SUBCORE_NAME = "ps11_vip",
  parameter C_CORE_NAME = "ps11_0",
  parameter C_SIM_DEVICE = "VERSAL_AI_EDGE",
  parameter C_SDIO_DATA_WIDTH = 8,
  parameter C_EMMC_DATA_WIDTH = 8,
  parameter C_FPD_AXI_PL_DATA_WIDTH = 128,
  parameter C_LPD_AXI_PL_DATA_WIDTH = 128,
  parameter C_PL_AXI_FPD1_DATA_WIDTH = 128,

  parameter C_PL_AXI_FPD0_DATA_WIDTH = 128,
  parameter C_PL_AXI_FPD2_DATA_WIDTH = 128,
  parameter C_PL_AXI_FPD3_DATA_WIDTH = 128,

  parameter C_PL_AXI_LPD_DATA_WIDTH = 128,
  parameter C_PL_ACP_APU_DATA_WIDTH = 128,
  parameter C_PS_NOC_CCI_DATA_WIDTH = 128,
  parameter C_PS_NOC_NCI_DATA_WIDTH = 128,
  parameter C_NOC_PS_CCI_DATA_WIDTH = 128,
  parameter C_PS_NOC_PCI_DATA_WIDTH = 128,
  parameter C_NOC_PS_PCI_DATA_WIDTH = 128,
  parameter C_PS_NOC_PMC_DATA_WIDTH = 128,
  parameter C_NOC_PS_PMC_DATA_WIDTH = 128,
  parameter C_PS_NOC_RPU_DATA_WIDTH = 128,
  parameter C_DIFF_RW_CLK_PL_AXI_FPD = 0,
  parameter C_DIFF_RW_CLK_PL_AXI_LPD = 0,
  parameter C_PMC_GPO_ENABLE = 0,
  parameter C_PMC_PL_GPO_ENABLE = 0,
  parameter C_PMC_GPO_WIDTH = 32,
  parameter C_PMC_GPI_WIDTH = 32,
  parameter C_LPD_GPIO0_EMIO_ENABLE = 0,
  parameter C_LPD_GPIO1_EMIO_ENABLE = 0,
  parameter C_PS_LPX_AFIFM_COH_DISABLE = 0,
  parameter C_PMC_GPIO_EMIO_ENABLE = 0,

  parameter C_PS_DTI0_ENABLE = 0,
  parameter C_PS_DTI1_ENABLE = 0,

  parameter C_LPD_EMIO_GPIO0_WIDTH = 32,
  parameter C_LPD_EMIO_GPIO1_WIDTH = 32,
  parameter C_PMC_EMIO_GPIO_WIDTH = 64,
  parameter C_PMC_NOC_ADDR_WIDTH = 64,
  parameter C_PMC_NOC_DATA_WIDTH = 128,
  parameter C_NOC_PMC_ADDR_WIDTH = 64,
  parameter C_NOC_PMC_DATA_WIDTH = 128,
  parameter C_NUM_F2P0_INTR_INPUTS = 1,
  parameter C_NUM_F2P1_INTR_INPUTS = 1,

  parameter C_ACE_LITE0 = 0,
  parameter C_ACE_LITE3 = 0,
  parameter C_ACE_LITE2 = 0,

  parameter C_ACE_LITE1 = 0, 
  parameter C_PS_USE_PL_AXI_FPD1 = 0,

  parameter C_PS_USE_PL_AXI_FPD0 = 0,
  parameter C_PS_USE_PL_AXI_FPD2 = 0,
  parameter C_PS_USE_PL_AXI_FPD3 = 0,

  parameter C_AXI4_EXT_USER_BITS = 0,

  parameter C_XDEVICE = "everest1",

  parameter C_PS_TRACE_WIDTH = 32,
  parameter C_PS_TRACE_PERIPHERAL = 0,
  parameter C_PS_GEM_TSU_CLK_PORT_PAIR_BUF = "false",
  parameter C_PMCPL_IRO_CLK_BUF = "true",
  parameter C_PMCPL_CLK0_BUF = "true",
  parameter C_PMCPL_CLK1_BUF = "true",
  parameter C_PMCPL_CLK2_BUF = "true",
  parameter C_PMCPL_CLK3_BUF = "true",
  parameter C_PMC_REF_CLK_BUF = "true",
  parameter C_PS_USE_STARTUP = 1'b0,
  parameter C_PS_USE_CAPTURE = 1'b0,
  parameter C_PS_USE_RPU_INTERRUPT = 1'b0,
  parameter C_PS_PCIE_EP_RESET1_IO = "PS_MIO_18",
  parameter C_PS_PCIE_EP_RESET2_IO = "PS_MIO_19",
  parameter C_PS_PCIE_EP_RESET3_IO = "PS_MIO_20",
  parameter C_PS_PCIE_EP_RESET4_IO = "PS_MIO_21",
  parameter C_PS_I2C0_PERIPHERAL_ENABLE = 0,
  parameter C_PS_I2C1_PERIPHERAL_ENABLE = 0,
  parameter C_PS_I3C0_PERIPHERAL_ENABLE = 0,
  parameter C_PS_I3C1_PERIPHERAL_ENABLE = 0,
  parameter C_PS_I2C2_PERIPHERAL_ENABLE = 0,
  parameter C_PS_I2C3_PERIPHERAL_ENABLE = 0,
  parameter C_PS_I3C2_PERIPHERAL_ENABLE = 0,
  parameter C_PS_I3C3_PERIPHERAL_ENABLE = 0,
  parameter C_PS_I2C4_PERIPHERAL_ENABLE = 0,
  parameter C_PS_I2C5_PERIPHERAL_ENABLE = 0,
  parameter C_PS_I3C4_PERIPHERAL_ENABLE = 0,
  parameter C_PS_I3C5_PERIPHERAL_ENABLE = 0,
  parameter C_PS_I2C6_PERIPHERAL_ENABLE = 0,
  parameter C_PS_I2C7_PERIPHERAL_ENABLE = 0,
  parameter C_PS_I3C6_PERIPHERAL_ENABLE = 0,
  parameter C_PS_I3C7_PERIPHERAL_ENABLE = 0,
  parameter C_GEM_TSU_ENABLE = 1,
  parameter [1:0] C_GEM0_TSU_INC_CTRL = 2'b11,
  parameter [1:0] C_GEM1_TSU_INC_CTRL = 2'b11,
  parameter C_PS_TIE_MJTAG_TCK_TO_GND = 1
  
)

(
//PL clocks and resets
output  pl0_ref_clk,
output  pl1_ref_clk,
output  pl2_ref_clk,
output  pl3_ref_clk,
output pmc_ref_clk,
output  pmc_iro_clk,
output pl0_resetn,
output pl1_resetn,
output pl2_resetn,
output pl3_resetn,

output pcie0_perst_n,
output pcie1_perst_n,

//PCIE PL Resets
output pl_pcie0_resetn,
output pl_pcie1_resetn,
output pl_pcie2_resetn,
output pl_pcie3_resetn,

//LPD_GPIO
  output [C_LPD_EMIO_GPIO0_WIDTH-1:0] lpd_gpio0_out,
  output [C_LPD_EMIO_GPIO0_WIDTH-1:0] lpd_gpio0_t,
  output [C_LPD_EMIO_GPIO0_WIDTH-1:0] lpd_gpio0_tn,
  input  [C_LPD_EMIO_GPIO0_WIDTH-1:0] lpd_gpio0_in,

  output [C_LPD_EMIO_GPIO1_WIDTH-1:0] lpd_gpio1_out,
  output [C_LPD_EMIO_GPIO1_WIDTH-1:0] lpd_gpio1_t,
  output [C_LPD_EMIO_GPIO1_WIDTH-1:0] lpd_gpio1_tn,
  input  [C_LPD_EMIO_GPIO1_WIDTH-1:0] lpd_gpio1_in,

//PMC GPIO
  output [C_PMC_EMIO_GPIO_WIDTH-1:0] pmc_gpio_oe,
  output [C_PMC_EMIO_GPIO_WIDTH-1:0] pmc_gpio_oen,
  output [C_PMC_EMIO_GPIO_WIDTH-1:0] pmc_gpio_out,
  input  [C_PMC_EMIO_GPIO_WIDTH-1:0] pmc_gpio_in,

//PS_DTI0
output dtidn0_tready,
output dtidn0_treadychk,
output [159:0] dtiup0_tdata,
output [159:0] dtiup0_tdatachk,
output [4:0] dtiup0_tdest,
output [4:0] dtiup0_tdestchk,
output [19:0] dtiup0_tkeep,
output [19:0] dtiup0_tkeepchk,
output dtiup0_tlast,
output dtiup0_tlastchk,
output dtiup0_tvalid,
output dtiup0_tvalidchk,
output dtiup0_twakeup,
output dtiup0_twakeupchk,
input [159:0] dtidn0_tdata,
input [159:0] dtidn0_tdatachk,
input [4:0] dtidn0_tid,
input [4:0] dtidn0_tidchk,
input [19:0] dtidn0_tkeep,
input [19:0] dtidn0_tkeepchk,
input dtidn0_tlast,
input dtidn0_tlastchk,
input dtidn0_tvalid,
input dtidn0_tvalidchk,
input dtidn0_twakeup,
input dtidn0_twakeupchk,
input dtiup0_tready,
input dtiup0_treadychk,
input xdti0_clk,

//PS_DTI1
output dtidn1_tready,
output dtidn1_treadychk,
output [159:0] dtiup1_tdata,
output [159:0] dtiup1_tdatachk,
output [4:0] dtiup1_tdest,
output [4:0] dtiup1_tdestchk,
output [19:0] dtiup1_tkeep,
output [19:0] dtiup1_tkeepchk,
output dtiup1_tlast,
output dtiup1_tlastchk,
output dtiup1_tvalid,
output dtiup1_tvalidchk,
output dtiup1_twakeup,
output dtiup1_twakeupchk,
input [159:0] dtidn1_tdata,
input [159:0] dtidn1_tdatachk,
input [4:0] dtidn1_tid,
input [4:0] dtidn1_tidchk,
input [19:0] dtidn1_tkeep,
input [19:0] dtidn1_tkeepchk,
input dtidn1_tlast,
input dtidn1_tlastchk,
input dtidn1_tvalid,
input dtidn1_tvalidchk,
input dtidn1_twakeup,
input dtidn1_twakeupchk,
input dtiup1_tready,
input dtiup1_treadychk,
input xdti1_clk,

//PMC_GPOs
  output [C_PMC_GPO_WIDTH-1:0] pmc_pl_gpo,
  output pl0_sem,
  output pl1_sem,
  output pl2_sem,
  output pl3_sem,

//LPD clock monitor ports for PL 
  input mon_pl0_clk,
  input mon_pl1_clk,
  input mon_pl2_clk,

  // SYSMON ports
  output pmc_pl_sysmon_i2c_scl_trib,
  output pmc_pl_sysmon_i2c_sda_trib,
  output pmc_pl_sysmon_i2c_smb_alert_trib,
  input  pmc_pl_sysmon_i2c_scl_input,
  input  pmc_pl_sysmon_i2c_sda_input,
  
  output [9:0]  pmc_pl_sysmon_root_alarm,
  output [3:0]  pmc_pl_sysmon_root_new_data,

//LPD DMA
  input  lpd_dma_clk0,
  input  lpd_dma_clk1,
  input  lpd_dma_clk2,
  input  lpd_dma_clk3,
  input  lpd_dma_clk4,
  input  lpd_dma_clk5,
  input  lpd_dma_clk6,
  input  lpd_dma_clk7,

  input  lpd_dma0_cvld,
  input  lpd_dma1_cvld,
  input  lpd_dma2_cvld,
  input  lpd_dma3_cvld,
  input  lpd_dma4_cvld,
  input  lpd_dma5_cvld,
  input  lpd_dma6_cvld,
  input  lpd_dma7_cvld,

  input  lpd_dma0_tack,
  input  lpd_dma1_tack,
  input  lpd_dma2_tack,
  input  lpd_dma3_tack,
  input  lpd_dma4_tack,
  input  lpd_dma5_tack,
  input  lpd_dma6_tack,
  input  lpd_dma7_tack,

  output lpd_dma0_cack,
  output lpd_dma1_cack,
  output lpd_dma2_cack,
  output lpd_dma3_cack,
  output lpd_dma4_cack,
  output lpd_dma5_cack,
  output lpd_dma6_cack,
  output lpd_dma7_cack,

  output lpd_dma0_tvld,
  output lpd_dma1_tvld,
  output lpd_dma2_tvld,
  output lpd_dma3_tvld,
  output lpd_dma4_tvld,
  output lpd_dma5_tvld,
  output lpd_dma6_tvld,
  output lpd_dma7_tvld,

//SDMA
  input  sdma_clk0,
  input  sdma_clk1,
  input  sdma_clk2,
  input  sdma_clk3,
  input  sdma_clk4,
  input  sdma_clk5,
  input  sdma_clk6,
  input  sdma_clk7,

  input  sdma0_cvld,
  input  sdma1_cvld,
  input  sdma2_cvld,
  input  sdma3_cvld,
  input  sdma4_cvld,
  input  sdma5_cvld,
  input  sdma6_cvld,
  input  sdma7_cvld,

  input  sdma0_tack,
  input  sdma1_tack,
  input  sdma2_tack,
  input  sdma3_tack,
  input  sdma4_tack,
  input  sdma5_tack,
  input  sdma6_tack,
  input  sdma7_tack,

  output sdma0_cack,
  output sdma1_cack,
  output sdma2_cack,
  output sdma3_cack,
  output sdma4_cack,
  output sdma5_cack,
  output sdma6_cack,
  output sdma7_cack,

  output sdma0_tvld,
  output sdma1_tvld,
  output sdma2_tvld,
  output sdma3_tvld,
  output sdma4_tvld,
  output sdma5_tvld,
  output sdma6_tvld,
  output sdma7_tvld,

//SDIO
output sdio_buspwr,
output [2:0] sdio_busvolt_sel,
output sdio_dll_test_clk0,
output sdio_dll_test_clk_rx,
output sdio_dll_test_clk_tx,
output [7:0] sdio_dll_test_out,
output sdio_led_ctrl,
output sdio_clk,
output sdio_cmd_oe,
output sdio_cmd_out,
output [C_SDIO_DATA_WIDTH-1:0] sdio_data_oe,
output [C_SDIO_DATA_WIDTH-1:0] sdio_data_out,
input  [3:0] sdio_dll_test_in,
input  sdio_cd_n,
input  sdio_cmd_in,
input  [C_SDIO_DATA_WIDTH-1:0] sdio_data_in,
input  sdio_wp,
input  sdio_rx_clk,

//EMMC
output emmc_hwrst_n,
output [2:0] emmc_busvolt_sel,
output emmc_dll_test_clk0,
output emmc_dll_test_clk_rx,
output emmc_dll_test_clk_tx,
output [7:0] emmc_dll_test_out,
output emmc_led_ctrl,
output emmc_clk,
output emmc_cmd_oe,
output emmc_cmd_out,
output [C_EMMC_DATA_WIDTH-1:0] emmc_data_oe,
output [C_EMMC_DATA_WIDTH-1:0] emmc_data_out,
input  [3:0] emmc_dll_test_in,
input  emmc_cd_n,
input  emmc_cmd_in,
input  [C_EMMC_DATA_WIDTH-1:0] emmc_data_in,
input  emmc_wp,
input  emmc_rx_clk,

//GEM

output [7:0] gem0_gmii_tx_d,
output gem0_gmii_tx_en,
output gem0_gmii_tx_err,
input  gem0_gmii_col,
input  gem0_gmii_crs,
input  gem0_gmii_rx_clk,
input  [7:0] gem0_gmii_rx_d,
input  gem0_gmii_rx_dv,
input  gem0_gmii_rx_err,
input  gem0_gmii_tx_clk,
output [3:0] gem0_gmii_speed_mode,
input  gem0_ext_int_in,
output [1:0] gem0_dma_bus_width,

output  gem0_mdio_mdc,
output  gem0_mdio_o,
output  gem0_mdio_tn,
input   gem0_mdio_i,

output  gem0_ptp_delay_req_rx,
output  gem0_ptp_delay_req_tx,
output  gem0_ptp_pdelay_req_rx,
output  gem0_ptp_pdelay_req_tx,
output  gem0_ptp_pdelay_resp_rx,
output  gem0_ptp_pdelay_resp_tx,
output  gem0_ptp_rx_sof,
output  gem0_ptp_sync_frame_rx,
output  gem0_ptp_sync_frame_tx,
output  gem0_ptp_tx_sof,

output  gem0_fifo_dma_tx_end_tog,
output [7:0] gem0_fifo_rx_w_data,
output  gem0_fifo_rx_w_eop,
output  gem0_fifo_rx_w_err,
output  gem0_fifo_rx_w_flush,
output  gem0_fifo_rx_w_sop,
output [44:0] gem0_fifo_rx_w_status,
output  gem0_fifo_rx_w_wr,
output  gem0_fifo_tx_r_rd,
output [3:0] gem0_fifo_tx_r_status,
input  gem0_fifo_dma_tx_status_tog,
input  gem0_fifo_rx_w_overflow,
input  gem0_fifo_tx_r_control,
input  [7:0] gem0_fifo_tx_r_data,
input  [1:0] gem0_fifo_tx_r_data_rdy,
input  gem0_fifo_tx_r_eop,
input  gem0_fifo_tx_r_err,
input  gem0_fifo_tx_r_flushed,
input  gem0_fifo_tx_r_sop,
input  gem0_fifo_tx_r_underflow,
input  gem0_fifo_tx_r_valid,
output gem0_fifo_tx_r_fixed_lat,
input  emio_gem0_fifo_rx_clk_from_pl,
input  emio_gem0_fifo_tx_clk_from_pl,
output gem0_fifo_rx_clk_to_pl,
output gem0_fifo_tx_clk_to_pl,

output [7:0] gem1_gmii_tx_d,
output gem1_gmii_tx_en,
output gem1_gmii_tx_err,
input  gem1_gmii_col,
input  gem1_gmii_crs,
input  gem1_gmii_rx_clk,
input  [7:0] gem1_gmii_rx_d,
input  gem1_gmii_rx_dv,
input  gem1_gmii_rx_err,
input  gem1_gmii_tx_clk,
output [3:0] gem1_gmii_speed_mode,
input  gem1_ext_int_in,
output [1:0] gem1_dma_bus_width,

output  gem1_mdio_mdc,
output  gem1_mdio_o,
output  gem1_mdio_tn,
input   gem1_mdio_i,

output  gem1_ptp_delay_req_rx,
output  gem1_ptp_delay_req_tx,
output  gem1_ptp_pdelay_req_rx,
output  gem1_ptp_pdelay_req_tx,
output  gem1_ptp_pdelay_resp_rx,
output  gem1_ptp_pdelay_resp_tx,
output  gem1_ptp_rx_sof,
output  gem1_ptp_sync_frame_rx,
output  gem1_ptp_sync_frame_tx,
output  gem1_ptp_tx_sof,

output  gem1_fifo_dma_tx_end_tog,
output [7:0] gem1_fifo_rx_w_data,
output  gem1_fifo_rx_w_eop,
output  gem1_fifo_rx_w_err,
output  gem1_fifo_rx_w_flush,
output  gem1_fifo_rx_w_sop,
output [44:0] gem1_fifo_rx_w_status,
output  gem1_fifo_rx_w_wr,
output  gem1_fifo_tx_r_rd,
output [3:0] gem1_fifo_tx_r_status,
input  gem1_fifo_dma_tx_status_tog,
input  gem1_fifo_rx_w_overflow,
input  gem1_fifo_tx_r_control,
input  [7:0] gem1_fifo_tx_r_data,
input  [1:0] gem1_fifo_tx_r_data_rdy,
input  gem1_fifo_tx_r_eop,
input  gem1_fifo_tx_r_err,
input  gem1_fifo_tx_r_flushed,
input  gem1_fifo_tx_r_sop,
input  gem1_fifo_tx_r_underflow,
input  gem1_fifo_tx_r_valid,
output gem1_fifo_tx_r_fixed_lat,
input  emio_gem1_fifo_rx_clk_from_pl,
input  emio_gem1_fifo_tx_clk_from_pl,
output gem1_fifo_rx_clk_to_pl,
output gem1_fifo_tx_clk_to_pl,

//TSU
output [93:0] gem0_tsu_timer_cnt,  //only for gem0
input   [1:0] gem0_tsu_inc_ctrl,
output  gem0_tsu_timer_cmp_val,

input   [1:0] gem1_tsu_inc_ctrl,
output  gem1_tsu_timer_cmp_val,

// Start up
output eos,
input  usrgsrb,
input  usrgtsb,

//Capture ports
input  captureb,
input  captureclk,

//TTC Ports
output [2:0] ttc0_waveo,
output [2:0] ttc1_waveo,
output [2:0] ttc2_waveo,
output [2:0] ttc3_waveo,
output [2:0] ttc4_waveo,
output [2:0] ttc5_waveo,
output [2:0] ttc6_waveo,
output [2:0] ttc7_waveo,
input  [2:0] ttc0_clk,
input  [2:0] ttc1_clk,
input  [2:0] ttc2_clk,
input  [2:0] ttc3_clk,
input  [2:0] ttc4_clk,
input  [2:0] ttc5_clk,
input  [2:0] ttc6_clk,
input  [2:0] ttc7_clk,

input  emio_enet_tsu_clk,
input  emio_gem_tsu_clk_from_pl,
output emio_gem_tsu_clk_to_pl,

//CAN
output canfd0_phy_tx,
input  canfd0_phy_rx,

output canfd1_phy_tx,
input  canfd1_phy_rx,

output canfd2_phy_tx,
input  canfd2_phy_rx,

output canfd3_phy_tx,
input  canfd3_phy_rx,

//UART
output uart0_sir_outn,
output uart0_dtrn,
output uart0_out1n,
output uart0_out2n,
output uart0_rtsn,
output uart0_txd,
input  uart0_ctsn,
input  uart0_dcdn,
input  uart0_dsrn,
input  uart0_rin,
input  uart0_rxd,
input  emio_uart0_sir_in,

output uart1_sir_outn,
output uart1_dtrn,
output uart1_out1n,
output uart1_out2n,
output uart1_rtsn,
output uart1_txd,
input  uart1_ctsn,
input  uart1_dcdn,
input  uart1_dsrn,
input  uart1_rin,
input  uart1_rxd,
input  emio_uart1_sir_in,

//SPI
output  spi0_m_o,
output  spi0_m_o_tn,
output  spi0_sclk_o,
output  spi0_sclk_tn,
output  spi0_s_o,
output  spi0_ss_n_tn,
output [2:0] spi0_ss_o_n,
output  spi0_s_tn,
input  spi0_m_i,
input  spi0_sclk_i,
input  spi0_s_i,
input  spi0_ss_i_n,

output  spi1_m_o,
output  spi1_m_o_tn,
output  spi1_sclk_o,
output  spi1_sclk_tn,
output  spi1_s_o,
output  spi1_ss_n_tn,
output [2:0] spi1_ss_o_n,
output  spi1_s_tn,
input  spi1_m_i,
input  spi1_sclk_i,
input  spi1_s_i,
input  spi1_ss_i_n,

//I3C_I2C
output  i3c0_scl_o,
output  i3c0_scl_t,
output  i3c0_scl_tn,
output  i3c0_sda_o,
output  i3c0_sda_t,
output  i3c0_sda_tn,
input   i3c0_scl_i,
input   i3c0_sda_i,

output  i2c0_scl_o,
output  i2c0_scl_t,
output  i2c0_scl_tn,
output  i2c0_sda_o,
output  i2c0_sda_t,
output  i2c0_sda_tn,
input   i2c0_scl_i,
input   i2c0_sda_i,

output  i3c1_scl_o,
output  i3c1_scl_t,
output  i3c1_scl_tn,
output  i3c1_sda_o,
output  i3c1_sda_t,
output  i3c1_sda_tn,
input   i3c1_scl_i,
input   i3c1_sda_i,

output  i2c1_scl_o,
output  i2c1_scl_t,
output  i2c1_scl_tn,
output  i2c1_sda_o,
output  i2c1_sda_t,
output  i2c1_sda_tn,
input   i2c1_scl_i,
input   i2c1_sda_i,

output  i3c2_scl_o,
output  i3c2_scl_t,
output  i3c2_scl_tn,
output  i3c2_sda_o,
output  i3c2_sda_t,
output  i3c2_sda_tn,
input   i3c2_scl_i,
input   i3c2_sda_i,

output  i2c2_scl_o,
output  i2c2_scl_t,
output  i2c2_scl_tn,
output  i2c2_sda_o,
output  i2c2_sda_t,
output  i2c2_sda_tn,
input   i2c2_scl_i,
input   i2c2_sda_i,

output  i3c3_scl_o,
output  i3c3_scl_t,
output  i3c3_scl_tn,
output  i3c3_sda_o,
output  i3c3_sda_t,
output  i3c3_sda_tn,
input   i3c3_scl_i,
input   i3c3_sda_i,

output  i2c3_scl_o,
output  i2c3_scl_t,
output  i2c3_scl_tn,
output  i2c3_sda_o,
output  i2c3_sda_t,
output  i2c3_sda_tn,
input   i2c3_scl_i,
input   i2c3_sda_i,

output  i3c4_scl_o,
output  i3c4_scl_t,
output  i3c4_scl_tn,
output  i3c4_sda_o,
output  i3c4_sda_t,
output  i3c4_sda_tn,
input   i3c4_scl_i,
input   i3c4_sda_i,

output  i2c4_scl_o,
output  i2c4_scl_t,
output  i2c4_scl_tn,
output  i2c4_sda_o,
output  i2c4_sda_t,
output  i2c4_sda_tn,
input   i2c4_scl_i,
input   i2c4_sda_i,

output  i3c5_scl_o,
output  i3c5_scl_t,
output  i3c5_scl_tn,
output  i3c5_sda_o,
output  i3c5_sda_t,
output  i3c5_sda_tn,
input   i3c5_scl_i,
input   i3c5_sda_i,

output  i2c5_scl_o,
output  i2c5_scl_t,
output  i2c5_scl_tn,
output  i2c5_sda_o,
output  i2c5_sda_t,
output  i2c5_sda_tn,
input   i2c5_scl_i,
input   i2c5_sda_i,

output  i3c6_scl_o,
output  i3c6_scl_t,
output  i3c6_scl_tn,
output  i3c6_sda_o,
output  i3c6_sda_t,
output  i3c6_sda_tn,
input   i3c6_scl_i,
input   i3c6_sda_i,

output  i2c6_scl_o,
output  i2c6_scl_t,
output  i2c6_scl_tn,
output  i2c6_sda_o,
output  i2c6_sda_t,
output  i2c6_sda_tn,
input   i2c6_scl_i,
input   i2c6_sda_i,

output  i3c7_scl_o,
output  i3c7_scl_t,
output  i3c7_scl_tn,
output  i3c7_sda_o,
output  i3c7_sda_t,
output  i3c7_sda_tn,
input   i3c7_scl_i,
input   i3c7_sda_i,

output  i2c7_scl_o,
output  i2c7_scl_t,
output  i2c7_scl_tn,
output  i2c7_sda_o,
output  i2c7_sda_t,
output  i2c7_sda_tn,
input   i2c7_scl_i,
input   i2c7_sda_i,

  //BSCAN0 ports
  output  bscan_user1_usr_capture,
  output  bscan_user1_usr_drck,
  output  bscan_user1_usr_reset,
  output  bscan_user1_usr_runtest,
  output  bscan_user1_usr_sel,
  output  bscan_user1_usr_shift,
  output  bscan_user1_usr_tck,
  output  bscan_user1_usr_tdi,
  output  bscan_user1_usr_tms,
  output  bscan_user1_usr_update,
  input   bscan_user1_usr_tdo,

  //BSCAN1 ports
  output  bscan_user2_usr_capture,
  output  bscan_user2_usr_drck,
  output  bscan_user2_usr_reset,
  output  bscan_user2_usr_runtest,
  output  bscan_user2_usr_sel,
  output  bscan_user2_usr_shift,
  output  bscan_user2_usr_tck,
  output  bscan_user2_usr_tdi,
  output  bscan_user2_usr_tms,
  output  bscan_user2_usr_update,
  input   bscan_user2_usr_tdo,

  //BSCAN2 ports
  output  bscan_user3_usr_capture,
  output  bscan_user3_usr_drck,
  output  bscan_user3_usr_reset,
  output  bscan_user3_usr_runtest,
  output  bscan_user3_usr_sel,
  output  bscan_user3_usr_shift,
  output  bscan_user3_usr_tck,
  output  bscan_user3_usr_tdi,
  output  bscan_user3_usr_tms,
  output  bscan_user3_usr_update,
  input   bscan_user3_usr_tdo,

  input pl_mmi_irq0,
  input pl_mmi_irq1,
  output pl_ps_mmi_irq0,
  output pl_ps_mmi_irq1,

  //BSCAN3 ports
  output  bscan_user4_usr_capture,
  output  bscan_user4_usr_drck,
  output  bscan_user4_usr_reset,
  output  bscan_user4_usr_runtest,
  output  bscan_user4_usr_sel,
  output  bscan_user4_usr_shift,
  output  bscan_user4_usr_tck,
  output  bscan_user4_usr_tdi,
  output  bscan_user4_usr_tms,
  output  bscan_user4_usr_update,
  input   bscan_user4_usr_tdo,

//HSDP
  output [63:0] hsdp_egress_axis_tdata,
  output [7:0]  hsdp_egress_axis_tkeep,
  output        hsdp_egress_axis_tlast,
  output [11:0] hsdp_egress_axis_tuser,
  output        hsdp_egress_axis_tvalid,
  output        hsdp_ingress_axis_tready,
  input         hsdp_ref_clk,
  input         hsdp_egress_axis_tready,
  input  [63:0] hsdp_ingress_axis_tdata,
  input  [7:0]  hsdp_ingress_axis_tkeep,
  input         hsdp_ingress_axis_tlast,
  input         hsdp_ingress_axis_tvalid,

//Cross Trigger
  input  ps_pl_trig0_ack,
  input  ps_pl_trig1_ack,
  input  ps_pl_trig2_ack,
  input  ps_pl_trig3_ack,

  input  pl_ps_trig0_req,
  input  pl_ps_trig1_req,
  input  pl_ps_trig2_req,
  input  pl_ps_trig3_req,

  output pl_ps_trig0_ack,
  output pl_ps_trig1_ack,
  output pl_ps_trig2_ack,
  output pl_ps_trig3_ack,

  output ps_pl_trig0_req,
  output ps_pl_trig1_req,
  output ps_pl_trig2_req,
  output ps_pl_trig3_req,

//WWDT

  output pmc_pl_wwdt_interrupt,


output  fpd_wwdt0_irq,
output  fpd_wwdt0_reset,
output  fpd_wwdt0_reset_pending,
output  lpd_wwdt0_irq,
output  lpd_wwdt0_reset,
output  lpd_wwdt0_reset_pending,
//input   fpd_wwdt0_clk,
//input   lpd_wwdt0_clk,
output lpd_gwdt0_ws0,
output lpd_gwdt0_ws1,
output fpd_gwdt0_ws0,
output fpd_gwdt0_ws1,

//TRACE ATB
  output  trace_ctrl,
  output  [C_PS_TRACE_WIDTH-1:0] trace_data,
  output  trace_clk,
  input  trace_ref_clk,


//ISOC ports
  output [63:0] fpd_axi_noc8_araddr,
  output [7:0] fpd_axi_noc8_araddrpar,
  output [1:0] fpd_axi_noc8_arburst,
  output [3:0] fpd_axi_noc8_arcache,
  output [15:0] fpd_axi_noc8_arid,
  output [7:0] fpd_axi_noc8_arlen,
  output [0:0] fpd_axi_noc8_arlock,
  output [2:0] fpd_axi_noc8_arprot,
  output [3:0] fpd_axi_noc8_arqos,
  output [3:0] fpd_axi_noc8_arregion,
  output [2:0] fpd_axi_noc8_arsize,
  output [15:0] fpd_axi_noc8_aruser,
  output fpd_axi_noc8_arvalid,
  output [63:0] fpd_axi_noc8_awaddr,
  output [7:0] fpd_axi_noc8_awaddrpar,
  output [1:0] fpd_axi_noc8_awburst,
  output [3:0] fpd_axi_noc8_awcache,
  output [15:0] fpd_axi_noc8_awid,
  output [7:0] fpd_axi_noc8_awlen,
  output [0:0] fpd_axi_noc8_awlock,
  output [2:0] fpd_axi_noc8_awprot,
  output [3:0] fpd_axi_noc8_awqos,
  output [3:0] fpd_axi_noc8_awregion,
  output [2:0] fpd_axi_noc8_awsize,
  output [15:0] fpd_axi_noc8_awuser,
  output fpd_axi_noc8_awvalid,
  output fpd_axi_noc8_bready,
  output fpd_axi_noc8_rready,
  output [9:0] fpd_axi_noc8_tdest, 
  output [127:0] fpd_axi_noc8_wdata,
  output [15:0] fpd_axi_noc8_wdatapar,
  output [15:0] fpd_axi_noc8_wid,
  output [0:0] fpd_axi_noc8_wlast,
  output [0:0] fpd_axi_noc8_wpoison,
  output [15:0] fpd_axi_noc8_wstrb,
  output [15:0] fpd_axi_noc8_wuser,
  output fpd_axi_noc8_clk,
  input fpd_axi_noc8_arready,
  input fpd_axi_noc8_awready,
  input [15:0] fpd_axi_noc8_bid,
  input [1:0] fpd_axi_noc8_bresp,
  input [15:0] fpd_axi_noc8_buser,
  input fpd_axi_noc8_bvalid,
  input [127:0] fpd_axi_noc8_rdata,
  input [15:0] fpd_axi_noc8_rdatapar,
  input [15:0] fpd_axi_noc8_rid,
  input [0:0] fpd_axi_noc8_rlast,
  input [0:0] fpd_axi_noc8_rpoison,
  input [1:0] fpd_axi_noc8_rresp,
  input [15:0] fpd_axi_noc8_ruser,
  input fpd_axi_noc8_rvalid,
  input fpd_axi_noc8_wready,

//PS(LPD) to PL Interrupts
output ps_pl_irq_lpd_rpua0_irq,
output ps_pl_irq_lpd_rpua1_irq,
output ps_pl_irq_lpd_rpub0_irq,
output ps_pl_irq_lpd_rpub1_irq,
output ps_pl_irq_lpd_rpuc0_irq,
output ps_pl_irq_lpd_rpuc1_irq,
output ps_pl_irq_lpd_rpud0_irq,
output ps_pl_irq_lpd_rpud1_irq,
output ps_pl_irq_lpd_rpue0_irq,
output ps_pl_irq_lpd_rpue1_irq,
output ps_pl_irq_lpd_asu_irq,
output ps_pl_irq_lpd_i2c2,
output ps_pl_irq_lpd_i2c3,
output ps_pl_irq_lpd_i2c4,
output ps_pl_irq_lpd_ocm2,
output ps_pl_irq_lpd_ocm3,
output ps_pl_irq_lpd_ocm0,
output ps_pl_irq_lpd_ocm1,
output ps_pl_irq_lpd_ams_sat,
output ps_pl_irq_lpd_gpio,
output ps_pl_irq_lpd_i2c0,
output ps_pl_irq_lpd_i2c1,
output ps_pl_irq_lpd_spi0,
output ps_pl_irq_lpd_spi1,
output ps_pl_irq_lpd_uart0,
output ps_pl_irq_lpd_uart1,
output ps_pl_irq_lpd_can0,
output ps_pl_irq_lpd_can1,
output ps_pl_irq_lpd_usb0_intr0,
output ps_pl_irq_lpd_usb0_intr1,
output ps_pl_irq_lpd_usb0_intr2,
output ps_pl_irq_lpd_usb0_intr3,
output ps_pl_irq_lpd_usb0_otg,
output ps_pl_irq_lpd_usb1_intr0,
output ps_pl_irq_lpd_usb1_intr1,
output ps_pl_irq_lpd_usb1_intr2,
output ps_pl_irq_lpd_usb1_intr3,
output ps_pl_irq_lpd_usb1_otg,
output ps_pl_irq_lpd_gem0_intr,
output ps_pl_irq_lpd_gem0_wake,
output ps_pl_irq_lpd_gem1_intr,
output ps_pl_irq_lpd_gem1_wake,
output ps_pl_irq_lpd_ttc0,
output ps_pl_irq_lpd_ttc1,
output ps_pl_irq_lpd_ttc2,
output ps_pl_irq_lpd_ttc3,
output ps_pl_irq_lpd_ttc4,
output ps_pl_irq_lpd_ttc5,
output ps_pl_irq_lpd_ttc6,
output ps_pl_irq_lpd_ttc7,
output ps_pl_irq_lpd_pl_intr0,
output ps_pl_irq_lpd_pl_intr1,
output ps_pl_irq_lpd_pl_intr2,
output ps_pl_irq_lpd_pl_intr3,
output ps_pl_irq_int_lpxiou,
output ps_pl_irq_lpd_afifm,
output ps_pl_irq_lpd_ipi0,
output ps_pl_irq_lpd_ipi1,
output ps_pl_irq_lpd_ipi2,
output ps_pl_irq_lpd_ipi3,
output ps_pl_irq_lpd_ipi4,
output ps_pl_irq_lpd_ipi5,
output ps_pl_irq_lpd_ipi6,
output ps_pl_irq_lpd_ipi_nobuf1,
output ps_pl_irq_lpd_ipi_nobuf2,
output ps_pl_irq_lpd_ipi_nobuf3,
output ps_pl_irq_lpd_ipi_nobuf4,
output ps_pl_irq_lpd_ipi_nobuf5,
output ps_pl_irq_lpd_ipi_nobuf6,
output ps_pl_irq_lpd_ipi_misc,
output ps_pl_irq_lpd_psm_done,
output ps_pl_irq_lpd_adma0,
output ps_pl_irq_lpd_adma1,
output ps_pl_irq_lpd_adma2,
output ps_pl_irq_lpd_adma3,
output ps_pl_irq_lpd_adma4,
output ps_pl_irq_lpd_adma5,
output ps_pl_irq_lpd_adma6,
output ps_pl_irq_lpd_adma7,
output ps_pl_irq_int_lpxasilb,
output ps_pl_irq_int_lpxasild,
output ps_pl_irq_lpd_pl_intr4,
output ps_pl_irq_lpd_pl_intr5,
output ps_pl_irq_lpd_pl_intr6,
output ps_pl_irq_lpd_pl_intr7,
output ps_pl_irq_lpd_pl_intr8,
output ps_pl_irq_lpd_pl_intr9,
output ps_pl_irq_lpd_pl_intr10,
output ps_pl_irq_lpd_pl_intr11,
output ps_pl_irq_lpd_pl_intr12,
output ps_pl_irq_lpd_pl_intr13,
output ps_pl_irq_lpd_pl_intr14,
output ps_pl_irq_lpd_pl_intr15,
output ps_pl_irq_lpd_afifs,
output ps_pl_irq_lpd_can2,
output ps_pl_irq_lpd_can3,
output ps_pl_irq_lpd_usb2_pme,
output ps_pl_irq_lpd_usb2_pme_usb1,
output ps_pl_irq_lpd_i2c5,
output ps_pl_irq_lpd_i2c6,
output ps_pl_irq_lpd_i2c7,
output ps_pl_irq_int_split_irq,
output ps_pl_irq_lpd_pl_intr16,
output ps_pl_irq_lpd_pl_intr17,
output ps_pl_irq_lpd_pl_intr18,
output ps_pl_irq_lpd_pl_intr19,
output ps_pl_irq_lpd_pl_intr20,
output ps_pl_irq_lpd_pl_intr21,
output ps_pl_irq_lpd_pl_intr22,
output ps_pl_irq_lpd_pl_intr23,
output ps_pl_irq_lpd_sdma0,
output ps_pl_irq_lpd_sdma1,
output ps_pl_irq_lpd_sdma2,
output ps_pl_irq_lpd_sdma3,
output ps_pl_irq_lpd_sdma4,
output ps_pl_irq_lpd_sdma5,
output ps_pl_irq_lpd_sdma6,
output ps_pl_irq_lpd_sdma7,
output ps_pl_irq_lpd_wwdt0_intr,
output ps_pl_irq_lpd_wwdt0_rst_pending,
output ps_pl_irq_lpd_gwdt0_ws0,
output ps_pl_irq_lpd_gwdt0_ws1,
output ps_pl_irq_lpd_wwdt1_intr,
output ps_pl_irq_lpd_wwdt1_rst_pending,
output ps_pl_irq_lpd_gwdt1_ws0,
output ps_pl_irq_lpd_gwdt1_ws1,
output ps_pl_irq_lpd_wwdt2_intr,
output ps_pl_irq_lpd_wwdt2_rst_pending,
output ps_pl_irq_lpd_gwdt2_ws0,
output ps_pl_irq_lpd_gwdt2_ws1,
output ps_pl_irq_lpd_wwdt3_intr,
output ps_pl_irq_lpd_wwdt3_rst_pending,
output ps_pl_irq_lpd_gwdt3_ws0,
output ps_pl_irq_lpd_gwdt3_ws1,
output ps_pl_irq_lpd_wwdt4_intr,
output ps_pl_irq_lpd_wwdt4_rst_pending,
output ps_pl_irq_lpd_gwdt4_ws0,
output ps_pl_irq_lpd_gwdt4_ws1,

//PS(FPD) to PL Interrupts
output ps_pl_irq_fpd_mmu_parity_irq,
output ps_pl_irq_fpd_ams_sat0,
output ps_pl_irq_fpd_ams_sat1,
output ps_pl_irq_fpd_ams_sat2,
output ps_pl_irq_fpd_ams_sat3,
output ps_pl_irq_fpd_gic_fault,
output ps_pl_irq_fpd_gic_err,
output ps_pl_irq_fpd_gic_pmu,
output ps_pl_irq_fpd_apu0_fhi,
output ps_pl_irq_fpd_apu0_pmu,
output ps_pl_irq_fpd_apu1_fhi,
output ps_pl_irq_fpd_apu1_pmu,
output ps_pl_irq_fpd_apu2_fhi,
output ps_pl_irq_fpd_apu2_pmu,
output ps_pl_irq_fpd_apu3_fhi,
output ps_pl_irq_fpd_apu3_pmu,
output ps_pl_irq_fpd_cmn_pmu_ppu,
output ps_pl_irq_fpd_mmu_ras,
output ps_pl_irq_int_fpxasilb_irq,
output ps_pl_irq_int_fpxasild_irq,
output ps_pl_irq_int_fpxnocsw_irq,
output ps_pl_irq_int_mmi_in_irq,
output ps_pl_irq_fpd_pl_intr0,
output ps_pl_irq_fpd_pl_intr1,
output ps_pl_irq_fpd_pl_intr2,
output ps_pl_irq_fpd_pl_intr3,
output ps_pl_irq_fpd_pl_intr4,
output ps_pl_irq_fpd_pl_intr5,
output ps_pl_irq_fpd_pl_intr6,
output ps_pl_irq_fpd_pl_intr7,
output ps_pl_irq_fpd_afifm0,
output ps_pl_irq_fpd_afifm1,
output ps_pl_irq_fpd_afifm2,
output ps_pl_irq_fpd_afifm3,
output ps_pl_irq_fpd_noc_splitter0,
output ps_pl_irq_fpd_noc_splitter1,
output ps_pl_irq_fpd_noc_splitter2,
output ps_pl_irq_fpd_noc_splitter3,
output ps_pl_irq_fpd_coresight_etr,
output ps_pl_irq_fpd_afifs,
output ps_pl_irq_mmi_misc_event,
output ps_pl_irq_mmi_gem_misc_event,
output ps_pl_irq_mmi_pcie0_misc_event,
output ps_pl_irq_mmi_pcie1_misc_event,
output ps_pl_irq_mmi_hdcp_misc_event,
output ps_pl_irq_fpd_mmu_s,
output ps_pl_irq_fpd_mmu_ns,
output ps_pl_irq_fpd_mmu_pmu,
output ps_pl_irq_fpd_cmn_eri,
output ps_pl_irq_fpd_cmn_fhi,
output ps_pl_irq_fpd_cmn_s,
output ps_pl_irq_fpd_cmn_ns,
output ps_pl_irq_fpd_gic_fmu_err,
output ps_pl_irq_fpd_gic_fmu_fault,
output ps_pl_irq_fpd_mmu_tcu_fmu_fault,
output ps_pl_irq_mmi_dp_misc_event,
output ps_pl_irq_mmi_dc_misc_event,
output ps_pl_irq_mmi_gpu_misc_event0,
output ps_pl_irq_mmi_gpu_misc_event1,
output ps_pl_irq_mmi_gpu_misc_event2,
output ps_pl_irq_mmi_gpu_misc_event3,
output ps_pl_irq_mmi_gpu_misc_event4,
output ps_pl_irq_mmi_gpu_misc_event5,
output ps_pl_irq_mmi_gpu_misc_event6,
output ps_pl_irq_mmi_gpu_misc_event7,
output ps_pl_irq_mmi_gpu_misc_event8,
output ps_pl_irq_mmi_gpu_misc_event9,
output ps_pl_irq_mmi_udh_misc_event,
output ps_pl_irq_mmi_usbdrd_misc_event,
output ps_pl_irq_mmi_usbphy_misc_event,
output ps_pl_irq_mmi_corr_event,
output ps_pl_irq_mmi_gem_cor_event,
output ps_pl_irq_mmi_pcie0_cor_event,
output ps_pl_irq_mmi_pcie1_cor_event,
output ps_pl_irq_mmi_dc_cor_event,
output ps_pl_irq_mmi_gpu_cor_event,
output ps_pl_irq_mmi_udh_cor_event,
output ps_pl_irq_fpd_wwdt0_intr,
output ps_pl_irq_fpd_wwdt0_rst_pending,
output ps_pl_irq_fpd_gwdt0_ws0,
output ps_pl_irq_fpd_gwdt0_ws1,
output ps_pl_irq_fpd_wwdt1_intr,
output ps_pl_irq_fpd_wwdt1_rst_pending,
output ps_pl_irq_fpd_gwdt1_ws0,
output ps_pl_irq_fpd_gwdt1_ws1,
output ps_pl_irq_fpd_wwdt2_intr,
output ps_pl_irq_fpd_wwdt2_rst_pending,
output ps_pl_irq_fpd_gwdt2_ws0,
output ps_pl_irq_fpd_gwdt2_ws1,
output ps_pl_irq_fpd_wwdt3_intr,
output ps_pl_irq_fpd_wwdt3_rst_pending,
output ps_pl_irq_fpd_gwdt3_ws0,
output ps_pl_irq_fpd_gwdt3_ws1,

//PS(PMC) to PL Interrupts
output ps_pl_irq_pmc_rtc_alarm,
output ps_pl_irq_pmc_rtc_seconds,
output ps_pl_irq_pmc_gpio,
output ps_pl_irq_pmc_i2c,
output ps_pl_irq_pmc_npi0,
output ps_pl_irq_pmc_npi1,
output ps_pl_irq_pmc_npi2,
output ps_pl_irq_pmc_npi3,
output ps_pl_irq_pmc_npi4,
output ps_pl_irq_pmc_npi5,
output ps_pl_irq_pmc_npi6,
output ps_pl_irq_pmc_npi7,
output ps_pl_irq_pmc_npi8,
output ps_pl_irq_pmc_npi9,
output ps_pl_irq_pmc_npi10,
output ps_pl_irq_pmc_npi11,
output ps_pl_irq_pmc_ospi,
output ps_pl_irq_pmc_qspi,
output ps_pl_irq_pmc_sd0_intr,
output ps_pl_irq_pmc_sd0_wake,
output ps_pl_irq_pmc_sd1_intr,
output ps_pl_irq_pmc_sd1_wake,
output ps_pl_irq_pmc_iou,
output ps_pl_irq_pmc_debug,
output ps_pl_irq_pmc_dma0,
output ps_pl_irq_pmc_dma1,
output ps_pl_irq_int_pmx_irq,
output ps_pl_irq_pmc_sbi,
output ps_pl_irq_pmc_aes,
output ps_pl_irq_pmc_ecdsa_rsa,
output ps_pl_irq_pmc_efuse,
output ps_pl_irq_pmc_sha0,
output ps_pl_irq_pmc_sha1,
output ps_pl_irq_pmc_trng,
output ps_pl_irq_pmc_ufshc_irq,
output ps_pl_irq_pmc_cfu,
output ps_pl_irq_pmc_wwdt0_intr,
output ps_pl_irq_pmc_wwdt0_rst_pending,
output ps_pl_irq_pmc_gwdt0_ws0,
output ps_pl_irq_pmc_gwdt0_ws1,

//PL to PS interrupts
  input  pl_lpd_irq0,
  input  pl_lpd_irq1,
  input  pl_lpd_irq2,
  input  pl_lpd_irq3,
  input  pl_lpd_irq4,
  input  pl_lpd_irq5,
  input  pl_lpd_irq6,
  input  pl_lpd_irq7,
  input  pl_lpd_irq8,
  input  pl_lpd_irq9,
  input  pl_lpd_irq10,
  input  pl_lpd_irq11,
  input  pl_lpd_irq12,
  input  pl_lpd_irq13,
  input  pl_lpd_irq14,
  input  pl_lpd_irq15,
  input  pl_lpd_irq16,
  input  pl_lpd_irq17,
  input  pl_lpd_irq18,
  input  pl_lpd_irq19,
  input  pl_lpd_irq20,
  input  pl_lpd_irq21,
  input  pl_lpd_irq22,
  input  pl_lpd_irq23,

  input  pl_fpd_irq0,
  input  pl_fpd_irq1,
  input  pl_fpd_irq2,
  input  pl_fpd_irq3,
  input  pl_fpd_irq4,
  input  pl_fpd_irq5,
  input  pl_fpd_irq6,
  input  pl_fpd_irq7,

  input         atb_clk,
  input  [1:0]  atbtbytes,
  input  [31:0] pl_ps_atdata,
  input  [6:0]  pl_ps_atid,
  input         pl_ps_atvalid,
  output        ps_pl_atready,
  
//Processor debug interrupts
  input  [3:0] apu_event_i,
  output [3:0] apu_event_o,
  
  input [1:0] apu_a_intr_irq,
  input [1:0] apu_a_intr_fiq,
  input [1:0] apu_b_intr_irq,
  input [1:0] apu_b_intr_fiq,
  input [1:0] apu_c_intr_irq,
  input [1:0] apu_c_intr_fiq,
  input [1:0] apu_d_intr_irq,
  input [1:0] apu_d_intr_fiq,
  
  input  [4:0] rpu_event_i,
  output [4:0] rpu_event_o,
  
  input rpu_a_intr_fiqn0,
  input rpu_a_intr_fiqn1,
  input rpu_b_intr_fiqn0,
  input rpu_b_intr_fiqn1,
  input rpu_a_intr_irqn0,
  input rpu_a_intr_irqn1,
  input rpu_b_intr_irqn0,
  input rpu_b_intr_irqn1,
  input rpu_c_intr_fiqn0,
  input rpu_c_intr_fiqn1,
  input rpu_d_intr_fiqn0,
  input rpu_d_intr_fiqn1,
  input rpu_c_intr_irqn0,
  input rpu_c_intr_irqn1,
  input rpu_d_intr_irqn0,
  input rpu_d_intr_irqn1,
  input rpu_e_intr_fiqn0,
  input rpu_e_intr_fiqn1,
  input rpu_e_intr_irqn0,
  input rpu_e_intr_irqn1,

  
  input  [59:0] stm_event,

//ASU Ports
output [31:0] asu_apb_pl_addr,
output asu_apb_pl_enable,
output [2:0] asu_apb_pl_prot,
output asu_apb_pl_psel,
output [3:0] asu_apb_pl_strb,
output [31:0] asu_apb_pl_wdata,
output asu_apb_pl_pwrite,
input [31:0] asu_apb_pl_rdata,
input asu_apb_pl_pready,
input asu_apb_pl_slverr,
input pl_asu_apb_clk,
output [127:0] asu_pl_data,
output asu_pl_last,
input asu_pl_ready,
output [15:0] asu_pl_strb,
output asu_pl_valid,
input [127:0] pl_asu_data,
input pl_asu_last,
output pl_asu_ready,
input [15:0] pl_asu_strb,
input pl_asu_stream_clk,
input pl_asu_valid,

output [255:0] asu_pl_keyout,

input pl_asu_irq0,
input pl_asu_irq1,
input pl_asu_irq2,
input pl_asu_irq3,

//MMI ports
output if_mmi_ps_gpu_acelite_arready,
output if_mmi_ps_gpu_acelite_arreadychk,
output if_mmi_ps_gpu_acelite_awready,
output if_mmi_ps_gpu_acelite_awreadychk,
output [5:0] if_mmi_ps_gpu_acelite_bid,
output if_mmi_ps_gpu_acelite_bidchk,
output [1:0] if_mmi_ps_gpu_acelite_bresp,
output if_mmi_ps_gpu_acelite_brespchk,
output if_mmi_ps_gpu_acelite_bvalid,
output if_mmi_ps_gpu_acelite_bvalidchk,
output [255:0] if_mmi_ps_gpu_acelite_rdata,
output [31:0] if_mmi_ps_gpu_acelite_rdatachk,
output [6:0] if_mmi_ps_gpu_acelite_rid,
output if_mmi_ps_gpu_acelite_ridchk,
output if_mmi_ps_gpu_acelite_rlast,
output if_mmi_ps_gpu_acelite_rlastchk,
output [1:0] if_mmi_ps_gpu_acelite_rresp,
output if_mmi_ps_gpu_acelite_rrespchk,
output if_mmi_ps_gpu_acelite_rvalid,
output if_mmi_ps_gpu_acelite_rvalidchk,
output if_mmi_ps_gpu_acelite_wready,
output if_mmi_ps_gpu_acelite_wreadychk,
input [39:0] if_mmi_ps_gpu_acelite_araddr,
input [4:0] if_mmi_ps_gpu_acelite_araddrchk,
input [1:0] if_mmi_ps_gpu_acelite_arburst,
input [3:0] if_mmi_ps_gpu_acelite_arcache,
input if_mmi_ps_gpu_acelite_arctlchk0,
input if_mmi_ps_gpu_acelite_arctlchk1,
input if_mmi_ps_gpu_acelite_arctlchk2,
input [1:0] if_mmi_ps_gpu_acelite_ardomain,
input [6:0] if_mmi_ps_gpu_acelite_arid,
input if_mmi_ps_gpu_acelite_aridchk,
input [7:0] if_mmi_ps_gpu_acelite_arlen,
input if_mmi_ps_gpu_acelite_arlenchk,
input if_mmi_ps_gpu_acelite_arlock,
input [2:0] if_mmi_ps_gpu_acelite_arprot,
input [3:0] if_mmi_ps_gpu_acelite_arqos,
input [2:0] if_mmi_ps_gpu_acelite_arsize,
input [3:0] if_mmi_ps_gpu_acelite_arsnoop,
input [31:0] if_mmi_ps_gpu_acelite_aruser,
input [3:0] if_mmi_ps_gpu_acelite_aruserchk,
input if_mmi_ps_gpu_acelite_arvalid,
input if_mmi_ps_gpu_acelite_arvalidchk,
input [39:0] if_mmi_ps_gpu_acelite_awaddr,
input [4:0] if_mmi_ps_gpu_acelite_awaddrchk,
input if_mmi_ps_gpu_acelite_awakeup,
input if_mmi_ps_gpu_acelite_awakeupchk,
input [1:0] if_mmi_ps_gpu_acelite_awburst,
input [3:0] if_mmi_ps_gpu_acelite_awcache,
input if_mmi_ps_gpu_acelite_awctlchk0,
input if_mmi_ps_gpu_acelite_awctlchk1,
input if_mmi_ps_gpu_acelite_awctlchk2,
input [1:0] if_mmi_ps_gpu_acelite_awdomain,
input [5:0] if_mmi_ps_gpu_acelite_awid,
input if_mmi_ps_gpu_acelite_awidchk,
input [7:0] if_mmi_ps_gpu_acelite_awlen,
input if_mmi_ps_gpu_acelite_awlenchk,
input if_mmi_ps_gpu_acelite_awlock,
input [2:0] if_mmi_ps_gpu_acelite_awprot,
input [3:0] if_mmi_ps_gpu_acelite_awqos,
input [2:0] if_mmi_ps_gpu_acelite_awsize,
input [3:0] if_mmi_ps_gpu_acelite_awsnoop,
input [31:0] if_mmi_ps_gpu_acelite_awuser,
input [3:0] if_mmi_ps_gpu_acelite_awuserchk,
input if_mmi_ps_gpu_acelite_awvalid,
input if_mmi_ps_gpu_acelite_awvalidchk,
input if_mmi_ps_gpu_acelite_bready,
input if_mmi_ps_gpu_acelite_breadychk,
input if_mmi_ps_gpu_acelite_rready,
input if_mmi_ps_gpu_acelite_rreadychk,
input [255:0] if_mmi_ps_gpu_acelite_wdata,
input [31:0] if_mmi_ps_gpu_acelite_wdatachk,
input if_mmi_ps_gpu_acelite_wlast,
input if_mmi_ps_gpu_acelite_wlastchk,
input [31:0] if_mmi_ps_gpu_acelite_wstrb,
input [3:0] if_mmi_ps_gpu_acelite_wstrbchk,
input if_mmi_ps_gpu_acelite_wvalid,
input if_mmi_ps_gpu_acelite_wvalidchk,

output if_mmi_ps_pcie_axi_arready,
output if_mmi_ps_pcie_axi_awready,
output [11:0] if_mmi_ps_pcie_axi_bid,
output [1:0] if_mmi_ps_pcie_axi_bresp,
output if_mmi_ps_pcie_axi_buser,
output if_mmi_ps_pcie_axi_bvalid,
output [255:0] if_mmi_ps_pcie_axi_rdata,
output [11:0] if_mmi_ps_pcie_axi_rid,
output if_mmi_ps_pcie_axi_rlast,
output [1:0] if_mmi_ps_pcie_axi_rresp,
output [3:0] if_mmi_ps_pcie_axi_ruser,
output if_mmi_ps_pcie_axi_rvalid,
output if_mmi_ps_pcie_axi_wready,
output [51:0] if_ps_mmi_pcie_axi_araddr,
output [1:0] if_ps_mmi_pcie_axi_arburst,
output [3:0] if_ps_mmi_pcie_axi_arcache,
output [11:0] if_ps_mmi_pcie_axi_arid,
output [7:0] if_ps_mmi_pcie_axi_arlen,
output if_ps_mmi_pcie_axi_arlock,
output [2:0] if_ps_mmi_pcie_axi_arprot,
output [3:0] if_ps_mmi_pcie_axi_arqos,
output [2:0] if_ps_mmi_pcie_axi_arsize,
output [31:0] if_ps_mmi_pcie_axi_aruser,
output if_ps_mmi_pcie_axi_arvalid,
output [51:0] if_ps_mmi_pcie_axi_awaddr,
output [1:0] if_ps_mmi_pcie_axi_awburst,
output [3:0] if_ps_mmi_pcie_axi_awcache,
output [11:0] if_ps_mmi_pcie_axi_awid,
output [7:0] if_ps_mmi_pcie_axi_awlen,
output if_ps_mmi_pcie_axi_awlock,
output [2:0] if_ps_mmi_pcie_axi_awprot,
output [3:0] if_ps_mmi_pcie_axi_awqos,
output [2:0] if_ps_mmi_pcie_axi_awsize,
output [31:0] if_ps_mmi_pcie_axi_awuser,
output if_ps_mmi_pcie_axi_awvalid,
output if_ps_mmi_pcie_axi_bready,
output if_ps_mmi_pcie_axi_rready,
output [255:0] if_ps_mmi_pcie_axi_wdata,
output if_ps_mmi_pcie_axi_wlast,
output [31:0] if_ps_mmi_pcie_axi_wstrb,
output [33:0] if_ps_mmi_pcie_axi_wuser,
output if_ps_mmi_pcie_axi_wvalid,
input [51:0] if_mmi_ps_pcie_axi_araddr,
input [1:0] if_mmi_ps_pcie_axi_arburst,
input [3:0] if_mmi_ps_pcie_axi_arcache,
input [11:0] if_mmi_ps_pcie_axi_arid,
input [7:0] if_mmi_ps_pcie_axi_arlen,
input if_mmi_ps_pcie_axi_arlock,
input [2:0] if_mmi_ps_pcie_axi_arprot,
input [3:0] if_mmi_ps_pcie_axi_arqos,
input [2:0] if_mmi_ps_pcie_axi_arsize,
input [56:0] if_mmi_ps_pcie_axi_aruser,
input if_mmi_ps_pcie_axi_arvalid,
input [51:0] if_mmi_ps_pcie_axi_awaddr,
input [1:0] if_mmi_ps_pcie_axi_awburst,
input [3:0] if_mmi_ps_pcie_axi_awcache,
input [11:0] if_mmi_ps_pcie_axi_awid,
input [7:0] if_mmi_ps_pcie_axi_awlen,
input if_mmi_ps_pcie_axi_awlock,
input [2:0] if_mmi_ps_pcie_axi_awprot,
input [3:0] if_mmi_ps_pcie_axi_awqos,
input [2:0] if_mmi_ps_pcie_axi_awsize,
input [56:0] if_mmi_ps_pcie_axi_awuser,
input if_mmi_ps_pcie_axi_awvalid,
input if_mmi_ps_pcie_axi_bready,
input if_mmi_ps_pcie_axi_rready,
input [255:0] if_mmi_ps_pcie_axi_wdata,
input if_mmi_ps_pcie_axi_wlast,
input [31:0] if_mmi_ps_pcie_axi_wstrb,
input [3:0] if_mmi_ps_pcie_axi_wuser,
input if_mmi_ps_pcie_axi_wvalid,
input if_ps_mmi_pcie_axi_arready,
input if_ps_mmi_pcie_axi_awready,
input [11:0] if_ps_mmi_pcie_axi_bid,
input [1:0] if_ps_mmi_pcie_axi_bresp,
input if_ps_mmi_pcie_axi_buser,
input if_ps_mmi_pcie_axi_bvalid,
input [255:0] if_ps_mmi_pcie_axi_rdata,
input [11:0] if_ps_mmi_pcie_axi_rid,
input if_ps_mmi_pcie_axi_rlast,
input [1:0] if_ps_mmi_pcie_axi_rresp,
input [33:0] if_ps_mmi_pcie_axi_ruser,
input if_ps_mmi_pcie_axi_rvalid,
input if_ps_mmi_pcie_axi_wready,

output if_mmi_ps_merged_axi_arready,
output if_mmi_ps_merged_axi_awready,
output [11:0] if_mmi_ps_merged_axi_bid,
output [1:0] if_mmi_ps_merged_axi_bresp,
output if_mmi_ps_merged_axi_buser,
output if_mmi_ps_merged_axi_bvalid,
output [127:0] if_mmi_ps_merged_axi_rdata,
output [11:0] if_mmi_ps_merged_axi_rid,
output if_mmi_ps_merged_axi_rlast,
output [1:0] if_mmi_ps_merged_axi_rresp,
output [17:0] if_mmi_ps_merged_axi_ruser,
output if_mmi_ps_merged_axi_rvalid,
output if_mmi_ps_merged_axi_wready,
input [51:0] if_mmi_ps_merged_axi_araddr,
input [1:0] if_mmi_ps_merged_axi_arburst,
input [3:0] if_mmi_ps_merged_axi_arcache,
input [11:0] if_mmi_ps_merged_axi_arid,
input [7:0] if_mmi_ps_merged_axi_arlen,
input if_mmi_ps_merged_axi_arlock,
input [2:0] if_mmi_ps_merged_axi_arprot,
input [3:0] if_mmi_ps_merged_axi_arqos,
input [2:0] if_mmi_ps_merged_axi_arsize,
input [15:0] if_mmi_ps_merged_axi_aruser,
input if_mmi_ps_merged_axi_arvalid,
input [51:0] if_mmi_ps_merged_axi_awaddr,
input [1:0] if_mmi_ps_merged_axi_awburst,
input [3:0] if_mmi_ps_merged_axi_awcache,
input [11:0] if_mmi_ps_merged_axi_awid,
input [7:0] if_mmi_ps_merged_axi_awlen,
input if_mmi_ps_merged_axi_awlock,
input [2:0] if_mmi_ps_merged_axi_awprot,
input [3:0] if_mmi_ps_merged_axi_awqos,
input [2:0] if_mmi_ps_merged_axi_awsize,
input [15:0] if_mmi_ps_merged_axi_awuser,
input if_mmi_ps_merged_axi_awvalid,
input if_mmi_ps_merged_axi_bready,
input if_mmi_ps_merged_axi_rready,
input [127:0] if_mmi_ps_merged_axi_wdata,
input if_mmi_ps_merged_axi_wlast,
input [15:0] if_mmi_ps_merged_axi_wstrb,
input [17:0] if_mmi_ps_merged_axi_wuser,
input if_mmi_ps_merged_axi_wvalid,

output if_mmi_ps_dc_axi_arready,
output if_mmi_ps_dc_axi_arreadychk,
output if_mmi_ps_dc_axi_awready,
output if_mmi_ps_dc_axi_awreadychk,
output [11:0] if_mmi_ps_dc_axi_bid,
output [1:0] if_mmi_ps_dc_axi_bidchk,
output [1:0] if_mmi_ps_dc_axi_bresp,
output [0:0] if_mmi_ps_dc_axi_brespchk,
output if_mmi_ps_dc_axi_buser,
output if_mmi_ps_dc_axi_buserchk,
output if_mmi_ps_dc_axi_bvalid,
output if_mmi_ps_dc_axi_bvalidchk,
output [127:0] if_mmi_ps_dc_axi_rdata,
output [15:0] if_mmi_ps_dc_axi_rdatachk,
output [11:0] if_mmi_ps_dc_axi_rid,
output [1:0] if_mmi_ps_dc_axi_ridchk,
output if_mmi_ps_dc_axi_rlast,
output if_mmi_ps_dc_axi_rlastchk,
output [1:0] if_mmi_ps_dc_axi_rresp,
output if_mmi_ps_dc_axi_rrespchk,
output [1:0] if_mmi_ps_dc_axi_ruser,
output if_mmi_ps_dc_axi_ruserchk,
output if_mmi_ps_dc_axi_rvalid,
output if_mmi_ps_dc_axi_rvalidchk,
output if_mmi_ps_dc_axi_wready,
output if_mmi_ps_dc_axi_wreadychk,
input [51:0] if_mmi_ps_dc_axi_araddr,
input [6:0] if_mmi_ps_dc_axi_araddrchk,
input [1:0] if_mmi_ps_dc_axi_arburst,
input [3:0] if_mmi_ps_dc_axi_arcache,
input if_mmi_ps_dc_axi_arctlchk0,
input if_mmi_ps_dc_axi_arctlchk1,
input [11:0] if_mmi_ps_dc_axi_arid,
input [1:0] if_mmi_ps_dc_axi_aridchk,
input [7:0] if_mmi_ps_dc_axi_arlen,
input if_mmi_ps_dc_axi_arlenchk,
input if_mmi_ps_dc_axi_arlock,
input [2:0] if_mmi_ps_dc_axi_arprot,
input [3:0] if_mmi_ps_dc_axi_arqos,
input [2:0] if_mmi_ps_dc_axi_arsize,
input [15:0] if_mmi_ps_dc_axi_aruser,
input [1:0] if_mmi_ps_dc_axi_aruserchk,
input if_mmi_ps_dc_axi_arvalid,
input if_mmi_ps_dc_axi_arvalidchk,
input [51:0] if_mmi_ps_dc_axi_awaddr,
input [6:0] if_mmi_ps_dc_axi_awaddrchk,
input [1:0] if_mmi_ps_dc_axi_awburst,
input [3:0] if_mmi_ps_dc_axi_awcache,
input if_mmi_ps_dc_axi_awctlchk0,
input if_mmi_ps_dc_axi_awctlchk1,
input [11:0] if_mmi_ps_dc_axi_awid,
input [1:0] if_mmi_ps_dc_axi_awidchk,
input [7:0] if_mmi_ps_dc_axi_awlen,
input if_mmi_ps_dc_axi_awlenchk,
input if_mmi_ps_dc_axi_awlock,
input [2:0] if_mmi_ps_dc_axi_awprot,
input [3:0] if_mmi_ps_dc_axi_awqos,
input [2:0] if_mmi_ps_dc_axi_awsize,
input [15:0] if_mmi_ps_dc_axi_awuser,
input [1:0] if_mmi_ps_dc_axi_awuserchk,
input if_mmi_ps_dc_axi_awvalid,
input if_mmi_ps_dc_axi_awvalidchk,
input if_mmi_ps_dc_axi_bready,
input if_mmi_ps_dc_axi_breadychk,
input if_mmi_ps_dc_axi_rready,
input if_mmi_ps_dc_axi_rreadychk,
input [127:0] if_mmi_ps_dc_axi_wdata,
input [15:0] if_mmi_ps_dc_axi_wdatachk,
input if_mmi_ps_dc_axi_wlast,
input if_mmi_ps_dc_axi_wlastchk,
input [15:0] if_mmi_ps_dc_axi_wstrb,
input [1:0] if_mmi_ps_dc_axi_wstrbchk,
input [1:0] if_mmi_ps_dc_axi_wuser,
input if_mmi_ps_dc_axi_wuserchk,
input if_mmi_ps_dc_axi_wvalid,
input if_mmi_ps_dc_axi_wvalidchk,

output [23:0] if_ps_mmi_cfg_axi_araddr,
output [1:0] if_ps_mmi_cfg_axi_arburst,
output [3:0] if_ps_mmi_cfg_axi_arcache,
output [3:0] if_ps_mmi_cfg_axi_arid,
output [3:0] if_ps_mmi_cfg_axi_arlen,
output [2:0] if_ps_mmi_cfg_axi_arprot,
output [2:0] if_ps_mmi_cfg_axi_arsize,
output [9:0] if_ps_mmi_cfg_axi_aruser,
output if_ps_mmi_cfg_axi_arvalid,
output [23:0] if_ps_mmi_cfg_axi_awaddr,
output [1:0] if_ps_mmi_cfg_axi_awburst,
output [3:0] if_ps_mmi_cfg_axi_awcache,
output [3:0] if_ps_mmi_cfg_axi_awid,
output [3:0] if_ps_mmi_cfg_axi_awlen,
output [2:0] if_ps_mmi_cfg_axi_awprot,
output [2:0] if_ps_mmi_cfg_axi_awsize,
output [9:0] if_ps_mmi_cfg_axi_awuser,
output if_ps_mmi_cfg_axi_awvalid,
output if_ps_mmi_cfg_axi_bready,
output if_ps_mmi_cfg_axi_rready,
output [31:0] if_ps_mmi_cfg_axi_wdata,
output [0:0] if_ps_mmi_cfg_axi_wlast,
output [3:0] if_ps_mmi_cfg_axi_wstrb,
output [3:0] if_ps_mmi_cfg_axi_wuser,
output if_ps_mmi_cfg_axi_wvalid,
input if_ps_mmi_cfg_axi_arready,
input if_ps_mmi_cfg_axi_awready,
input [3:0] if_ps_mmi_cfg_axi_bid,
input [1:0] if_ps_mmi_cfg_axi_bresp,
input if_ps_mmi_cfg_axi_bvalid,
input [31:0] if_ps_mmi_cfg_axi_rdata,
input [3:0] if_ps_mmi_cfg_axi_rid,
input [0:0] if_ps_mmi_cfg_axi_rlast,
input [1:0] if_ps_mmi_cfg_axi_rresp,
input [3:0] if_ps_mmi_cfg_axi_ruser,
input if_ps_mmi_cfg_axi_rvalid,
input if_ps_mmi_cfg_axi_wready,

output [1:0] if_ps_gtyp_hsdp_powerdown,
output if_ps_gtyp_hsdp_rxgearboxslip,
output if_ps_gtyp_hsdp_rxpcsreset,
output if_ps_gtyp_hsdp_rxpolarity,
output if_ps_gtyp_hsdp_rxtermination,
output [31:0] if_ps_gtyp_hsdp_txdata,
output if_ps_gtyp_hsdp_txdeemph,
output [1:0] if_ps_gtyp_hsdp_txheader,
output [6:0] if_ps_gtyp_hsdp_txmaincursor,
output [2:0] if_ps_gtyp_hsdp_txmargin,
output [4:0] if_ps_gtyp_hsdp_txpostcursor,
output [4:0] if_ps_gtyp_hsdp_txprecursor,
output [6:0] if_ps_gtyp_hsdp_txsequence,
output if_ps_gtyp_hsdp_txswing,
input if_ps_gtyp_hsdp_phyready,
input [31:0] if_ps_gtyp_hsdp_rxdata,
input if_ps_gtyp_hsdp_rxdatavalid,
input [1:0] if_ps_gtyp_hsdp_rxheader,
input if_ps_gtyp_hsdp_rxheadervalid,
input if_ps_gtyp_hsdp_rxresetdone,
input if_ps_gtyp_hsdp_txresetdone,
output hsdp_perst_n,
output [63:0] if_pl_gtyp_fti64_dmonitorout,
output if_pl_gtyp_fti64_dmonfiforeset,

output ps_axi_cfg_clk,
output ps_mmi_ref_clk,
output ps_mmi_dbg_raw_rst_n,
output fpd_mmi_por_n,
output fpx_mmi_topsw_clk,
output ps_mmi_stc_100mhz_clk,
output ps_mmi_stc_cnt_load,
output pspl_mmi_aux_ref_clk,
input if_mmi_ps_isr_corr_event,
input if_mmi_ps_isr_uncorr_event,
input if_mmi_ps_isr_misc_event,
input if_mmi_ps_isr_pcie0_misc_event,
input if_mmi_ps_isr_pcie1_misc_event,
input if_mmi_ps_isr_gem_misc_event,
input if_mmi_ps_isr_hdcp_misc_event,
input if_mmi_ps_isr_dp_misc_event,
input if_mmi_ps_isr_dc_misc_event,
input if_mmi_ps_isr_usbdrd_misc_event,
input if_mmi_ps_isr_usbphy_misc_event,
input if_mmi_ps_isr_pcie0_cor_event,
input if_mmi_ps_isr_pcie1_cor_event,
input if_mmi_ps_isr_gem_cor_event,
input if_mmi_ps_isr_dc_cor_event,
input if_mmi_ps_isr_udh_cor_event,
input if_mmi_ps_isr_udh_misc_event,
input [9:0] if_mmi_ps_isr_gpu_misc_event,
input if_mmi_ps_isr_gpu_cor_event,
output if_ps_mmi_pcsr_pcr_initstate,
output if_ps_mmi_pcsr_pcr_holdstate,
output if_ps_mmi_pcsr_pcr_fabricen,
output if_ps_mmi_pcsr_pcr_mmi_other_scanclr,
output [5:0] if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr,
input if_ps_mmi_pcsr_pcr_mmi_other_scanclrdone,
input if_ps_mmi_pcsr_pcr_mmi_other_scanclrpass,
input [5:0] if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrdone,
input [5:0] if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrpass,
output ps_gt_hsdp_pipeclk,
output ps_gt_hsdp_rxusrclk,
input [11:0] mmi_rclk_0,
output ps_mmi_dc_t10mode_clk,
output ps_mmi_dc_t10mode_i2s_clk,
output fpd_init_vccaux_lvlsh_b,
output ps_tsu_clk,
output ps_gem_tsu_rstn,
output [93:0] ps_mmi_ext_tsu_timer,
output [1:0] pspl_mmi_gem_tsu_inc_ctrl,
input mmi_ps_mdc,
input mmi_ps_mdio_en,
output ps_mmi_mdio_in,
input mmi_ps_mdio_out,
output lpd_mmi_switch_timeout_cnt,
output ps_mmi_mio_dp_sink_hpd_i,
output gt_ps_hsdp_txoutclk,
output gt_ps_hsdp_rxoutclk,
output ps_mmi_sysmon_clk,
output pspl_mmi_gt_fti_dmonitor_clk,
  
//PCIE -> NOC ports

output [63:0] mmi_dc_axi_noc0_araddr,
output [7:0] mmi_dc_axi_noc0_araddrpar,
output [1:0] mmi_dc_axi_noc0_arburst,
output [3:0] mmi_dc_axi_noc0_arcache,
output [15:0] mmi_dc_axi_noc0_arid,
output [7:0] mmi_dc_axi_noc0_arlen,
output [0:0] mmi_dc_axi_noc0_arlock,
output [2:0] mmi_dc_axi_noc0_arprot,
output [3:0] mmi_dc_axi_noc0_arqos,
output [3:0] mmi_dc_axi_noc0_arregion,
output [2:0] mmi_dc_axi_noc0_arsize,
output [15:0] mmi_dc_axi_noc0_aruser,
output mmi_dc_axi_noc0_arvalid,
output [63:0] mmi_dc_axi_noc0_awaddr,
output [7:0] mmi_dc_axi_noc0_awaddrpar,
output [1:0] mmi_dc_axi_noc0_awburst,
output [3:0] mmi_dc_axi_noc0_awcache,
output [15:0] mmi_dc_axi_noc0_awid,
output [7:0] mmi_dc_axi_noc0_awlen,
output [0:0] mmi_dc_axi_noc0_awlock,
output [2:0] mmi_dc_axi_noc0_awprot,
output [3:0] mmi_dc_axi_noc0_awqos,
output [3:0] mmi_dc_axi_noc0_awregion,
output [2:0] mmi_dc_axi_noc0_awsize,
output [15:0] mmi_dc_axi_noc0_awuser,
output mmi_dc_axi_noc0_awvalid,
output mmi_dc_axi_noc0_bready,
output mmi_dc_axi_noc0_rready,
output [9:0] mmi_dc_axi_noc0_tdest,
output [127:0] mmi_dc_axi_noc0_wdata,
output [15:0] mmi_dc_axi_noc0_wdatapar,
output [15:0] mmi_dc_axi_noc0_wid,
output [0:0] mmi_dc_axi_noc0_wlast,
output [0:0] mmi_dc_axi_noc0_wpoison,
output [15:0] mmi_dc_axi_noc0_wstrb,
output [15:0] mmi_dc_axi_noc0_wuser,
output mmi_dc_axi_noc0_clk,
input mmi_dc_axi_noc0_arready,
input mmi_dc_axi_noc0_awready,
input [15:0] mmi_dc_axi_noc0_bid,
input [1:0] mmi_dc_axi_noc0_bresp,
input [15:0] mmi_dc_axi_noc0_buser,
input mmi_dc_axi_noc0_bvalid,
input [127:0] mmi_dc_axi_noc0_rdata,
input [15:0] mmi_dc_axi_noc0_rdatapar,
input [15:0] mmi_dc_axi_noc0_rid,
input [0:0] mmi_dc_axi_noc0_rlast,
input [0:0] mmi_dc_axi_noc0_rpoison,
input [1:0] mmi_dc_axi_noc0_rresp,
input [15:0] mmi_dc_axi_noc0_ruser,
input mmi_dc_axi_noc0_rvalid,
input mmi_dc_axi_noc0_wready,
output mmi_dc_axi_noc0_wvalid,


//PSL ports
  (* DONT_TOUCH = "TRUE" *) output [63:0] pmc_axi_noc0_araddr,
  (* DONT_TOUCH = "TRUE" *) output [7:0] pmc_axi_noc0_araddrpar,
  (* DONT_TOUCH = "TRUE" *) output [1:0] pmc_axi_noc0_arburst,
  (* DONT_TOUCH = "TRUE" *) output [3:0] pmc_axi_noc0_arcache,
  (* DONT_TOUCH = "TRUE" *) output [15:0] pmc_axi_noc0_arid,
  (* DONT_TOUCH = "TRUE" *) output [7:0] pmc_axi_noc0_arlen,
  (* DONT_TOUCH = "TRUE" *) output [0:0] pmc_axi_noc0_arlock,
  (* DONT_TOUCH = "TRUE" *) output [2:0] pmc_axi_noc0_arprot,
  (* DONT_TOUCH = "TRUE" *) output [3:0] pmc_axi_noc0_arqos,
  (* DONT_TOUCH = "TRUE" *) output [3:0] pmc_axi_noc0_arregion,
  (* DONT_TOUCH = "TRUE" *) output [2:0] pmc_axi_noc0_arsize,
  (* DONT_TOUCH = "TRUE" *) output [15:0] pmc_axi_noc0_aruser,
  (* DONT_TOUCH = "TRUE" *) output pmc_axi_noc0_arvalid,
  (* DONT_TOUCH = "TRUE" *) output [63:0] pmc_axi_noc0_awaddr,
  (* DONT_TOUCH = "TRUE" *) output [7:0] pmc_axi_noc0_awaddrpar,
  (* DONT_TOUCH = "TRUE" *) output [1:0] pmc_axi_noc0_awburst,
  (* DONT_TOUCH = "TRUE" *) output [3:0] pmc_axi_noc0_awcache,
  (* DONT_TOUCH = "TRUE" *) output [15:0] pmc_axi_noc0_awid,
  (* DONT_TOUCH = "TRUE" *) output [7:0] pmc_axi_noc0_awlen,
  (* DONT_TOUCH = "TRUE" *) output [0:0] pmc_axi_noc0_awlock,
  (* DONT_TOUCH = "TRUE" *) output [2:0] pmc_axi_noc0_awprot,
  (* DONT_TOUCH = "TRUE" *) output [3:0] pmc_axi_noc0_awqos,
  (* DONT_TOUCH = "TRUE" *) output [3:0] pmc_axi_noc0_awregion,
  (* DONT_TOUCH = "TRUE" *) output [2:0] pmc_axi_noc0_awsize,
  (* DONT_TOUCH = "TRUE" *) output [15:0] pmc_axi_noc0_awuser,
  (* DONT_TOUCH = "TRUE" *) output pmc_axi_noc0_awvalid,
  (* DONT_TOUCH = "TRUE" *) output pmc_axi_noc0_bready,
  (* DONT_TOUCH = "TRUE" *) output pmc_axi_noc0_rready,
  (* DONT_TOUCH = "TRUE" *) output [9:0] pmc_axi_noc0_tdest,
  (* DONT_TOUCH = "TRUE" *) output [127:0] pmc_axi_noc0_wdata,
  (* DONT_TOUCH = "TRUE" *) output [15:0] pmc_axi_noc0_wdatapar,
  (* DONT_TOUCH = "TRUE" *) output [15:0] pmc_axi_noc0_wid,
  (* DONT_TOUCH = "TRUE" *) output [0:0] pmc_axi_noc0_wlast,
  (* DONT_TOUCH = "TRUE" *) output [0:0] pmc_axi_noc0_wpoison,
  (* DONT_TOUCH = "TRUE" *) output [15:0] pmc_axi_noc0_wstrb,
  (* DONT_TOUCH = "TRUE" *) output [15:0] pmc_axi_noc0_wuser,
  (* DONT_TOUCH = "TRUE" *) output pmc_axi_noc0_clk,
  (* DONT_TOUCH = "TRUE" *) input pmc_axi_noc0_arready,
  (* DONT_TOUCH = "TRUE" *) input pmc_axi_noc0_awready,
  (* DONT_TOUCH = "TRUE" *) input [15:0] pmc_axi_noc0_bid,
  (* DONT_TOUCH = "TRUE" *) input [1:0] pmc_axi_noc0_bresp,
  (* DONT_TOUCH = "TRUE" *) input [15:0] pmc_axi_noc0_buser,
  (* DONT_TOUCH = "TRUE" *) input pmc_axi_noc0_bvalid,
  (* DONT_TOUCH = "TRUE" *) input [127:0] pmc_axi_noc0_rdata,
  (* DONT_TOUCH = "TRUE" *) input [15:0] pmc_axi_noc0_rdatapar,
  (* DONT_TOUCH = "TRUE" *) input [15:0] pmc_axi_noc0_rid,
  (* DONT_TOUCH = "TRUE" *) input [0:0] pmc_axi_noc0_rlast,
  (* DONT_TOUCH = "TRUE" *) input [0:0] pmc_axi_noc0_rpoison,
  (* DONT_TOUCH = "TRUE" *) input [1:0] pmc_axi_noc0_rresp,
  (* DONT_TOUCH = "TRUE" *) input [15:0] pmc_axi_noc0_ruser,
  (* DONT_TOUCH = "TRUE" *) input pmc_axi_noc0_rvalid,
  (* DONT_TOUCH = "TRUE" *) input pmc_axi_noc0_wready,
  (* DONT_TOUCH = "TRUE" *) output pmc_axi_noc0_wvalid,

output noc_axi_pmc0_arready,
output noc_axi_pmc0_awready,
output [1:0] noc_axi_pmc0_bid,
output [1:0] noc_axi_pmc0_bresp,
output [15:0] noc_axi_pmc0_buser,
output noc_axi_pmc0_bvalid,
output [127:0] noc_axi_pmc0_rdata,
output [15:0] noc_axi_pmc0_rdatapar,
output [1:0] noc_axi_pmc0_rid,
output [0:0] noc_axi_pmc0_rlast,
output [0:0] noc_axi_pmc0_rpoison,
output [1:0] noc_axi_pmc0_rresp,
output [15:0] noc_axi_pmc0_ruser,
output noc_axi_pmc0_rvalid,
output noc_axi_pmc0_wready,
output noc_axi_pmc0_clk,
input [63:0] noc_axi_pmc0_araddr,
input [7:0] noc_axi_pmc0_araddrpar,
input [1:0] noc_axi_pmc0_arburst,
input [3:0] noc_axi_pmc0_arcache,
input [1:0] noc_axi_pmc0_arid,
input [7:0] noc_axi_pmc0_arlen,
input [0:0] noc_axi_pmc0_arlock,
input [2:0] noc_axi_pmc0_arprot,
input [3:0] noc_axi_pmc0_arqos,
input [3:0] noc_axi_pmc0_arregion,
input [2:0] noc_axi_pmc0_arsize,
input [15:0] noc_axi_pmc0_aruser,
input noc_axi_pmc0_arvalid,
input [63:0] noc_axi_pmc0_awaddr,
input [7:0] noc_axi_pmc0_awaddrpar,
input [1:0] noc_axi_pmc0_awburst,
input [3:0] noc_axi_pmc0_awcache,
input [1:0] noc_axi_pmc0_awid,
input [7:0] noc_axi_pmc0_awlen,
input [0:0] noc_axi_pmc0_awlock,
input [2:0] noc_axi_pmc0_awprot,
input [3:0] noc_axi_pmc0_awqos,
input [3:0] noc_axi_pmc0_awregion,
input [2:0] noc_axi_pmc0_awsize,
input [15:0] noc_axi_pmc0_awuser,
input noc_axi_pmc0_awvalid,
input noc_axi_pmc0_bready,
input noc_axi_pmc0_rready,
input [9:0] noc_axi_pmc0_tdest,
input [127:0] noc_axi_pmc0_wdata,
input [15:0] noc_axi_pmc0_wdatapar,
input [3:0] noc_axi_pmc0_wid,
input [0:0] noc_axi_pmc0_wlast,
input [0:0] noc_axi_pmc0_wpoison,
input [15:0] noc_axi_pmc0_wstrb,
input [15:0] noc_axi_pmc0_wuser,
input noc_axi_pmc0_wvalid,

output [63:0] lpd_axi_noc0_araddr,
output [7:0] lpd_axi_noc0_araddrpar,
output [1:0] lpd_axi_noc0_arburst,
output [3:0] lpd_axi_noc0_arcache,
output [15:0] lpd_axi_noc0_arid,
output [7:0] lpd_axi_noc0_arlen,
output [0:0] lpd_axi_noc0_arlock,
output [2:0] lpd_axi_noc0_arprot,
output [3:0] lpd_axi_noc0_arqos,
output [3:0] lpd_axi_noc0_arregion,
output [2:0] lpd_axi_noc0_arsize,
output [15:0] lpd_axi_noc0_aruser,
output lpd_axi_noc0_arvalid,
output [63:0] lpd_axi_noc0_awaddr,
output [7:0] lpd_axi_noc0_awaddrpar,
output [1:0] lpd_axi_noc0_awburst,
output [3:0] lpd_axi_noc0_awcache,
output [15:0] lpd_axi_noc0_awid,
output [7:0] lpd_axi_noc0_awlen,
output [0:0] lpd_axi_noc0_awlock,
output [2:0] lpd_axi_noc0_awprot,
output [3:0] lpd_axi_noc0_awqos,
output [3:0] lpd_axi_noc0_awregion,
output [2:0] lpd_axi_noc0_awsize,
output [15:0] lpd_axi_noc0_awuser,
output lpd_axi_noc0_awvalid,
output lpd_axi_noc0_bready,
output lpd_axi_noc0_rready,
output [9:0] lpd_axi_noc0_tdest,
output [127:0] lpd_axi_noc0_wdata,
output [15:0] lpd_axi_noc0_wdatapar,
output [15:0] lpd_axi_noc0_wid,
output [0:0] lpd_axi_noc0_wlast,
output [0:0] lpd_axi_noc0_wpoison,
output [15:0] lpd_axi_noc0_wstrb,
output [15:0] lpd_axi_noc0_wuser,
output lpd_axi_noc0_clk,
input lpd_axi_noc0_arready,
input lpd_axi_noc0_awready,
input [15:0] lpd_axi_noc0_bid,
input [1:0] lpd_axi_noc0_bresp,
input [15:0] lpd_axi_noc0_buser,
input lpd_axi_noc0_bvalid,
input [127:0] lpd_axi_noc0_rdata,
input [15:0] lpd_axi_noc0_rdatapar,
input [15:0] lpd_axi_noc0_rid,
input [0:0] lpd_axi_noc0_rlast,
input [0:0] lpd_axi_noc0_rpoison,
input [1:0] lpd_axi_noc0_rresp,
input [15:0] lpd_axi_noc0_ruser,
input lpd_axi_noc0_rvalid,
input lpd_axi_noc0_wready,
output lpd_axi_noc0_wvalid,

output [63:0] fpd_axi_noc0_araddr,
output [7:0] fpd_axi_noc0_araddrpar,
output [1:0] fpd_axi_noc0_arburst,
output [3:0] fpd_axi_noc0_arcache,
output [15:0] fpd_axi_noc0_arid,
output [7:0] fpd_axi_noc0_arlen,
output [0:0] fpd_axi_noc0_arlock,
output [2:0] fpd_axi_noc0_arprot,
output [3:0] fpd_axi_noc0_arqos,
output [3:0] fpd_axi_noc0_arregion,
output [2:0] fpd_axi_noc0_arsize,
output [15:0] fpd_axi_noc0_aruser,
output fpd_axi_noc0_arvalid,
output [63:0] fpd_axi_noc0_awaddr,
output [7:0] fpd_axi_noc0_awaddrpar,
output [1:0] fpd_axi_noc0_awburst,
output [3:0] fpd_axi_noc0_awcache,
output [15:0] fpd_axi_noc0_awid,
output [7:0] fpd_axi_noc0_awlen,
output [0:0] fpd_axi_noc0_awlock,
output [2:0] fpd_axi_noc0_awprot,
output [3:0] fpd_axi_noc0_awqos,
output [3:0] fpd_axi_noc0_awregion,
output [2:0] fpd_axi_noc0_awsize,
output [15:0] fpd_axi_noc0_awuser,
output fpd_axi_noc0_awvalid,
output fpd_axi_noc0_bready,
output fpd_axi_noc0_rready,
output [9:0] fpd_axi_noc0_tdest,
output [127:0] fpd_axi_noc0_wdata,
output [15:0] fpd_axi_noc0_wdatapar,
output [15:0] fpd_axi_noc0_wid,
output [0:0] fpd_axi_noc0_wlast,
output [0:0] fpd_axi_noc0_wpoison,
output [15:0] fpd_axi_noc0_wstrb,
output [15:0] fpd_axi_noc0_wuser,
output fpd_axi_noc0_clk,
input fpd_axi_noc0_arready,
input fpd_axi_noc0_awready,
input [15:0] fpd_axi_noc0_bid,
input [1:0] fpd_axi_noc0_bresp,
input [15:0] fpd_axi_noc0_buser,
input fpd_axi_noc0_bvalid,
input [127:0] fpd_axi_noc0_rdata,
input [15:0] fpd_axi_noc0_rdatapar,
input [15:0] fpd_axi_noc0_rid,
input [0:0] fpd_axi_noc0_rlast,
input [0:0] fpd_axi_noc0_rpoison,
input [1:0] fpd_axi_noc0_rresp,
input [15:0] fpd_axi_noc0_ruser,
input fpd_axi_noc0_rvalid,
input fpd_axi_noc0_wready,
output fpd_axi_noc0_wvalid,

output [63:0] fpd_axi_noc1_araddr,
output [7:0] fpd_axi_noc1_araddrpar,
output [1:0] fpd_axi_noc1_arburst,
output [3:0] fpd_axi_noc1_arcache,
output [15:0] fpd_axi_noc1_arid,
output [7:0] fpd_axi_noc1_arlen,
output [0:0] fpd_axi_noc1_arlock,
output [2:0] fpd_axi_noc1_arprot,
output [3:0] fpd_axi_noc1_arqos,
output [3:0] fpd_axi_noc1_arregion,
output [2:0] fpd_axi_noc1_arsize,
output [15:0] fpd_axi_noc1_aruser,
output fpd_axi_noc1_arvalid,
output [63:0] fpd_axi_noc1_awaddr,
output [7:0] fpd_axi_noc1_awaddrpar,
output [1:0] fpd_axi_noc1_awburst,
output [3:0] fpd_axi_noc1_awcache,
output [15:0] fpd_axi_noc1_awid,
output [7:0] fpd_axi_noc1_awlen,
output [0:0] fpd_axi_noc1_awlock,
output [2:0] fpd_axi_noc1_awprot,
output [3:0] fpd_axi_noc1_awqos,
output [3:0] fpd_axi_noc1_awregion,
output [2:0] fpd_axi_noc1_awsize,
output [15:0] fpd_axi_noc1_awuser,
output fpd_axi_noc1_awvalid,
output fpd_axi_noc1_bready,
output fpd_axi_noc1_rready,
output [9:0] fpd_axi_noc1_tdest,
output [127:0] fpd_axi_noc1_wdata,
output [15:0] fpd_axi_noc1_wdatapar,
output [15:0] fpd_axi_noc1_wid,
output [0:0] fpd_axi_noc1_wlast,
output [0:0] fpd_axi_noc1_wpoison,
output [15:0] fpd_axi_noc1_wstrb,
output [15:0] fpd_axi_noc1_wuser,
output fpd_axi_noc1_clk,
input fpd_axi_noc1_arready,
input fpd_axi_noc1_awready,
input [15:0] fpd_axi_noc1_bid,
input [1:0] fpd_axi_noc1_bresp,
input [15:0] fpd_axi_noc1_buser,
input fpd_axi_noc1_bvalid,
input [127:0] fpd_axi_noc1_rdata,
input [15:0] fpd_axi_noc1_rdatapar,
input [15:0] fpd_axi_noc1_rid,
input [0:0] fpd_axi_noc1_rlast,
input [0:0] fpd_axi_noc1_rpoison,
input [1:0] fpd_axi_noc1_rresp,
input [15:0] fpd_axi_noc1_ruser,
input fpd_axi_noc1_rvalid,
input fpd_axi_noc1_wready,
output fpd_axi_noc1_wvalid,

output [63:0] fpd_axi_noc2_araddr,
output [7:0] fpd_axi_noc2_araddrpar,
output [1:0] fpd_axi_noc2_arburst,
output [3:0] fpd_axi_noc2_arcache,
output [15:0] fpd_axi_noc2_arid,
output [7:0] fpd_axi_noc2_arlen,
output [0:0] fpd_axi_noc2_arlock,
output [2:0] fpd_axi_noc2_arprot,
output [3:0] fpd_axi_noc2_arqos,
output [3:0] fpd_axi_noc2_arregion,
output [2:0] fpd_axi_noc2_arsize,
output [15:0] fpd_axi_noc2_aruser,
output fpd_axi_noc2_arvalid,
output [63:0] fpd_axi_noc2_awaddr,
output [7:0] fpd_axi_noc2_awaddrpar,
output [1:0] fpd_axi_noc2_awburst,
output [3:0] fpd_axi_noc2_awcache,
output [15:0] fpd_axi_noc2_awid,
output [7:0] fpd_axi_noc2_awlen,
output [0:0] fpd_axi_noc2_awlock,
output [2:0] fpd_axi_noc2_awprot,
output [3:0] fpd_axi_noc2_awqos,
output [3:0] fpd_axi_noc2_awregion,
output [2:0] fpd_axi_noc2_awsize,
output [15:0] fpd_axi_noc2_awuser,
output fpd_axi_noc2_awvalid,
output fpd_axi_noc2_bready,
output fpd_axi_noc2_rready,
output [9:0] fpd_axi_noc2_tdest,
output [127:0] fpd_axi_noc2_wdata,
output [15:0] fpd_axi_noc2_wdatapar,
output [15:0] fpd_axi_noc2_wid,
output [0:0] fpd_axi_noc2_wlast,
output [0:0] fpd_axi_noc2_wpoison,
output [15:0] fpd_axi_noc2_wstrb,
output [15:0] fpd_axi_noc2_wuser,
output fpd_axi_noc2_clk,
input fpd_axi_noc2_arready,
input fpd_axi_noc2_awready,
input [15:0] fpd_axi_noc2_bid,
input [1:0] fpd_axi_noc2_bresp,
input [15:0] fpd_axi_noc2_buser,
input fpd_axi_noc2_bvalid,
input [127:0] fpd_axi_noc2_rdata,
input [15:0] fpd_axi_noc2_rdatapar,
input [15:0] fpd_axi_noc2_rid,
input [0:0] fpd_axi_noc2_rlast,
input [0:0] fpd_axi_noc2_rpoison,
input [1:0] fpd_axi_noc2_rresp,
input [15:0] fpd_axi_noc2_ruser,
input fpd_axi_noc2_rvalid,
input fpd_axi_noc2_wready,
output fpd_axi_noc2_wvalid,

output [63:0] fpd_axi_noc3_araddr,
output [7:0] fpd_axi_noc3_araddrpar,
output [1:0] fpd_axi_noc3_arburst,
output [3:0] fpd_axi_noc3_arcache,
output [15:0] fpd_axi_noc3_arid,
output [7:0] fpd_axi_noc3_arlen,
output [0:0] fpd_axi_noc3_arlock,
output [2:0] fpd_axi_noc3_arprot,
output [3:0] fpd_axi_noc3_arqos,
output [3:0] fpd_axi_noc3_arregion,
output [2:0] fpd_axi_noc3_arsize,
output [15:0] fpd_axi_noc3_aruser,
output fpd_axi_noc3_arvalid,
output [63:0] fpd_axi_noc3_awaddr,
output [7:0] fpd_axi_noc3_awaddrpar,
output [1:0] fpd_axi_noc3_awburst,
output [3:0] fpd_axi_noc3_awcache,
output [15:0] fpd_axi_noc3_awid,
output [7:0] fpd_axi_noc3_awlen,
output [0:0] fpd_axi_noc3_awlock,
output [2:0] fpd_axi_noc3_awprot,
output [3:0] fpd_axi_noc3_awqos,
output [3:0] fpd_axi_noc3_awregion,
output [2:0] fpd_axi_noc3_awsize,
output [15:0] fpd_axi_noc3_awuser,
output fpd_axi_noc3_awvalid,
output fpd_axi_noc3_bready,
output fpd_axi_noc3_rready,
output [9:0] fpd_axi_noc3_tdest,
output [127:0] fpd_axi_noc3_wdata,
output [15:0] fpd_axi_noc3_wdatapar,
output [15:0] fpd_axi_noc3_wid,
output [0:0] fpd_axi_noc3_wlast,
output [0:0] fpd_axi_noc3_wpoison,
output [15:0] fpd_axi_noc3_wstrb,
output [15:0] fpd_axi_noc3_wuser,
output fpd_axi_noc3_clk,
input fpd_axi_noc3_arready,
input fpd_axi_noc3_awready,
input [15:0] fpd_axi_noc3_bid,
input [1:0] fpd_axi_noc3_bresp,
input [15:0] fpd_axi_noc3_buser,
input fpd_axi_noc3_bvalid,
input [127:0] fpd_axi_noc3_rdata,
input [15:0] fpd_axi_noc3_rdatapar,
input [15:0] fpd_axi_noc3_rid,
input [0:0] fpd_axi_noc3_rlast,
input [0:0] fpd_axi_noc3_rpoison,
input [1:0] fpd_axi_noc3_rresp,
input [15:0] fpd_axi_noc3_ruser,
input fpd_axi_noc3_rvalid,
input fpd_axi_noc3_wready,
output fpd_axi_noc3_wvalid,

output [63:0] fpd_axi_noc4_araddr,
output [7:0] fpd_axi_noc4_araddrpar,
output [1:0] fpd_axi_noc4_arburst,
output [3:0] fpd_axi_noc4_arcache,
output [15:0] fpd_axi_noc4_arid,
output [7:0] fpd_axi_noc4_arlen,
output [0:0] fpd_axi_noc4_arlock,
output [2:0] fpd_axi_noc4_arprot,
output [3:0] fpd_axi_noc4_arqos,
output [3:0] fpd_axi_noc4_arregion,
output [2:0] fpd_axi_noc4_arsize,
output [15:0] fpd_axi_noc4_aruser,
output fpd_axi_noc4_arvalid,
output [63:0] fpd_axi_noc4_awaddr,
output [7:0] fpd_axi_noc4_awaddrpar,
output [1:0] fpd_axi_noc4_awburst,
output [3:0] fpd_axi_noc4_awcache,
output [15:0] fpd_axi_noc4_awid,
output [7:0] fpd_axi_noc4_awlen,
output [0:0] fpd_axi_noc4_awlock,
output [2:0] fpd_axi_noc4_awprot,
output [3:0] fpd_axi_noc4_awqos,
output [3:0] fpd_axi_noc4_awregion,
output [2:0] fpd_axi_noc4_awsize,
output [15:0] fpd_axi_noc4_awuser,
output fpd_axi_noc4_awvalid,
output fpd_axi_noc4_bready,
output fpd_axi_noc4_rready,
output [9:0] fpd_axi_noc4_tdest,
output [127:0] fpd_axi_noc4_wdata,
output [15:0] fpd_axi_noc4_wdatapar,
output [15:0] fpd_axi_noc4_wid,
output [0:0] fpd_axi_noc4_wlast,
output [0:0] fpd_axi_noc4_wpoison,
output [15:0] fpd_axi_noc4_wstrb,
output [15:0] fpd_axi_noc4_wuser,
output fpd_axi_noc4_clk,
input fpd_axi_noc4_arready,
input fpd_axi_noc4_awready,
input [15:0] fpd_axi_noc4_bid,
input [1:0] fpd_axi_noc4_bresp,
input [15:0] fpd_axi_noc4_buser,
input fpd_axi_noc4_bvalid,
input [127:0] fpd_axi_noc4_rdata,
input [15:0] fpd_axi_noc4_rdatapar,
input [15:0] fpd_axi_noc4_rid,
input [0:0] fpd_axi_noc4_rlast,
input [0:0] fpd_axi_noc4_rpoison,
input [1:0] fpd_axi_noc4_rresp,
input [15:0] fpd_axi_noc4_ruser,
input fpd_axi_noc4_rvalid,
input fpd_axi_noc4_wready,
output fpd_axi_noc4_wvalid,

output [63:0] fpd_axi_noc5_araddr,
output [7:0] fpd_axi_noc5_araddrpar,
output [1:0] fpd_axi_noc5_arburst,
output [3:0] fpd_axi_noc5_arcache,
output [15:0] fpd_axi_noc5_arid,
output [7:0] fpd_axi_noc5_arlen,
output [0:0] fpd_axi_noc5_arlock,
output [2:0] fpd_axi_noc5_arprot,
output [3:0] fpd_axi_noc5_arqos,
output [3:0] fpd_axi_noc5_arregion,
output [2:0] fpd_axi_noc5_arsize,
output [15:0] fpd_axi_noc5_aruser,
output fpd_axi_noc5_arvalid,
output [63:0] fpd_axi_noc5_awaddr,
output [7:0] fpd_axi_noc5_awaddrpar,
output [1:0] fpd_axi_noc5_awburst,
output [3:0] fpd_axi_noc5_awcache,
output [15:0] fpd_axi_noc5_awid,
output [7:0] fpd_axi_noc5_awlen,
output [0:0] fpd_axi_noc5_awlock,
output [2:0] fpd_axi_noc5_awprot,
output [3:0] fpd_axi_noc5_awqos,
output [3:0] fpd_axi_noc5_awregion,
output [2:0] fpd_axi_noc5_awsize,
output [15:0] fpd_axi_noc5_awuser,
output fpd_axi_noc5_awvalid,
output fpd_axi_noc5_bready,
output fpd_axi_noc5_rready,
output [9:0] fpd_axi_noc5_tdest,
output [127:0] fpd_axi_noc5_wdata,
output [15:0] fpd_axi_noc5_wdatapar,
output [15:0] fpd_axi_noc5_wid,
output [0:0] fpd_axi_noc5_wlast,
output [0:0] fpd_axi_noc5_wpoison,
output [15:0] fpd_axi_noc5_wstrb,
output [15:0] fpd_axi_noc5_wuser,
output fpd_axi_noc5_clk,
input fpd_axi_noc5_arready,
input fpd_axi_noc5_awready,
input [15:0] fpd_axi_noc5_bid,
input [1:0] fpd_axi_noc5_bresp,
input [15:0] fpd_axi_noc5_buser,
input fpd_axi_noc5_bvalid,
input [127:0] fpd_axi_noc5_rdata,
input [15:0] fpd_axi_noc5_rdatapar,
input [15:0] fpd_axi_noc5_rid,
input [0:0] fpd_axi_noc5_rlast,
input [0:0] fpd_axi_noc5_rpoison,
input [1:0] fpd_axi_noc5_rresp,
input [15:0] fpd_axi_noc5_ruser,
input fpd_axi_noc5_rvalid,
input fpd_axi_noc5_wready,
output fpd_axi_noc5_wvalid,

output [63:0] fpd_axi_noc6_araddr,
output [7:0] fpd_axi_noc6_araddrpar,
output [1:0] fpd_axi_noc6_arburst,
output [3:0] fpd_axi_noc6_arcache,
output [15:0] fpd_axi_noc6_arid,
output [7:0] fpd_axi_noc6_arlen,
output [0:0] fpd_axi_noc6_arlock,
output [2:0] fpd_axi_noc6_arprot,
output [3:0] fpd_axi_noc6_arqos,
output [3:0] fpd_axi_noc6_arregion,
output [2:0] fpd_axi_noc6_arsize,
output [15:0] fpd_axi_noc6_aruser,
output fpd_axi_noc6_arvalid,
output [63:0] fpd_axi_noc6_awaddr,
output [7:0] fpd_axi_noc6_awaddrpar,
output [1:0] fpd_axi_noc6_awburst,
output [3:0] fpd_axi_noc6_awcache,
output [15:0] fpd_axi_noc6_awid,
output [7:0] fpd_axi_noc6_awlen,
output [0:0] fpd_axi_noc6_awlock,
output [2:0] fpd_axi_noc6_awprot,
output [3:0] fpd_axi_noc6_awqos,
output [3:0] fpd_axi_noc6_awregion,
output [2:0] fpd_axi_noc6_awsize,
output [15:0] fpd_axi_noc6_awuser,
output fpd_axi_noc6_awvalid,
output fpd_axi_noc6_bready,
output fpd_axi_noc6_rready,
output [9:0] fpd_axi_noc6_tdest,
output [127:0] fpd_axi_noc6_wdata,
output [15:0] fpd_axi_noc6_wdatapar,
output [15:0] fpd_axi_noc6_wid,
output [0:0] fpd_axi_noc6_wlast,
output [0:0] fpd_axi_noc6_wpoison,
output [15:0] fpd_axi_noc6_wstrb,
output [15:0] fpd_axi_noc6_wuser,
output fpd_axi_noc6_clk,
input fpd_axi_noc6_arready,
input fpd_axi_noc6_awready,
input [15:0] fpd_axi_noc6_bid,
input [1:0] fpd_axi_noc6_bresp,
input [15:0] fpd_axi_noc6_buser,
input fpd_axi_noc6_bvalid,
input [127:0] fpd_axi_noc6_rdata,
input [15:0] fpd_axi_noc6_rdatapar,
input [15:0] fpd_axi_noc6_rid,
input [0:0] fpd_axi_noc6_rlast,
input [0:0] fpd_axi_noc6_rpoison,
input [1:0] fpd_axi_noc6_rresp,
input [15:0] fpd_axi_noc6_ruser,
input fpd_axi_noc6_rvalid,
input fpd_axi_noc6_wready,
output fpd_axi_noc6_wvalid,

output [63:0] fpd_axi_noc7_araddr,
output [7:0] fpd_axi_noc7_araddrpar,
output [1:0] fpd_axi_noc7_arburst,
output [3:0] fpd_axi_noc7_arcache,
output [15:0] fpd_axi_noc7_arid,
output [7:0] fpd_axi_noc7_arlen,
output [0:0] fpd_axi_noc7_arlock,
output [2:0] fpd_axi_noc7_arprot,
output [3:0] fpd_axi_noc7_arqos,
output [3:0] fpd_axi_noc7_arregion,
output [2:0] fpd_axi_noc7_arsize,
output [15:0] fpd_axi_noc7_aruser,
output fpd_axi_noc7_arvalid,
output [63:0] fpd_axi_noc7_awaddr,
output [7:0] fpd_axi_noc7_awaddrpar,
output [1:0] fpd_axi_noc7_awburst,
output [3:0] fpd_axi_noc7_awcache,
output [15:0] fpd_axi_noc7_awid,
output [7:0] fpd_axi_noc7_awlen,
output [0:0] fpd_axi_noc7_awlock,
output [2:0] fpd_axi_noc7_awprot,
output [3:0] fpd_axi_noc7_awqos,
output [3:0] fpd_axi_noc7_awregion,
output [2:0] fpd_axi_noc7_awsize,
output [15:0] fpd_axi_noc7_awuser,
output fpd_axi_noc7_awvalid,
output fpd_axi_noc7_bready,
output fpd_axi_noc7_rready,
output [9:0] fpd_axi_noc7_tdest,
output [127:0] fpd_axi_noc7_wdata,
output [15:0] fpd_axi_noc7_wdatapar,
output [15:0] fpd_axi_noc7_wid,
output [0:0] fpd_axi_noc7_wlast,
output [0:0] fpd_axi_noc7_wpoison,
output [15:0] fpd_axi_noc7_wstrb,
output [15:0] fpd_axi_noc7_wuser,
output fpd_axi_noc7_clk,
input fpd_axi_noc7_arready,
input fpd_axi_noc7_awready,
input [15:0] fpd_axi_noc7_bid,
input [1:0] fpd_axi_noc7_bresp,
input [15:0] fpd_axi_noc7_buser,
input fpd_axi_noc7_bvalid,
input [127:0] fpd_axi_noc7_rdata,
input [15:0] fpd_axi_noc7_rdatapar,
input [15:0] fpd_axi_noc7_rid,
input [0:0] fpd_axi_noc7_rlast,
input [0:0] fpd_axi_noc7_rpoison,
input [1:0] fpd_axi_noc7_rresp,
input [15:0] fpd_axi_noc7_ruser,
input fpd_axi_noc7_rvalid,
input fpd_axi_noc7_wready,
output fpd_axi_noc7_wvalid,

output noc_axi_fpd0_arready,
output noc_axi_fpd0_awready,
output [1:0] noc_axi_fpd0_bid,
output [1:0] noc_axi_fpd0_bresp,
output [15:0] noc_axi_fpd0_buser,
output noc_axi_fpd0_bvalid,
output [127:0] noc_axi_fpd0_rdata,
output [15:0] noc_axi_fpd0_rdatapar,
output [1:0] noc_axi_fpd0_rid,
output [0:0] noc_axi_fpd0_rlast,
output [0:0] noc_axi_fpd0_rpoison,
output [1:0] noc_axi_fpd0_rresp,
output [15:0] noc_axi_fpd0_ruser,
output noc_axi_fpd0_rvalid,
output noc_axi_fpd0_wready,
output noc_axi_fpd0_clk,
input [63:0] noc_axi_fpd0_araddr,
input [7:0] noc_axi_fpd0_araddrpar,
input [1:0] noc_axi_fpd0_arburst,
input [3:0] noc_axi_fpd0_arcache,
input [1:0] noc_axi_fpd0_arid,
input [7:0] noc_axi_fpd0_arlen,
input [0:0] noc_axi_fpd0_arlock,
input [2:0] noc_axi_fpd0_arprot,
input [3:0] noc_axi_fpd0_arqos,
input [3:0] noc_axi_fpd0_arregion,
input [2:0] noc_axi_fpd0_arsize,
input [15:0] noc_axi_fpd0_aruser,
input noc_axi_fpd0_arvalid,
input [63:0] noc_axi_fpd0_awaddr,
input [7:0] noc_axi_fpd0_awaddrpar,
input [1:0] noc_axi_fpd0_awburst,
input [3:0] noc_axi_fpd0_awcache,
input [1:0] noc_axi_fpd0_awid,
input [7:0] noc_axi_fpd0_awlen,
input [0:0] noc_axi_fpd0_awlock,
input [2:0] noc_axi_fpd0_awprot,
input [3:0] noc_axi_fpd0_awqos,
input [3:0] noc_axi_fpd0_awregion,
input [2:0] noc_axi_fpd0_awsize,
input [15:0] noc_axi_fpd0_awuser,
input noc_axi_fpd0_awvalid,
input noc_axi_fpd0_bready,
input noc_axi_fpd0_rready,
input [9:0] noc_axi_fpd0_tdest,
input [127:0] noc_axi_fpd0_wdata,
input [15:0] noc_axi_fpd0_wdatapar,
input [3:0] noc_axi_fpd0_wid,
input [0:0] noc_axi_fpd0_wlast,
input [0:0] noc_axi_fpd0_wpoison,
input [15:0] noc_axi_fpd0_wstrb,
input [15:0] noc_axi_fpd0_wuser,
input noc_axi_fpd0_wvalid,

output noc_axi_fpd1_arready,
output noc_axi_fpd1_awready,
output [1:0] noc_axi_fpd1_bid,
output [1:0] noc_axi_fpd1_bresp,
output [15:0] noc_axi_fpd1_buser,
output noc_axi_fpd1_bvalid,
output [127:0] noc_axi_fpd1_rdata,
output [15:0] noc_axi_fpd1_rdatapar,
output [1:0] noc_axi_fpd1_rid,
output [0:0] noc_axi_fpd1_rlast,
output [0:0] noc_axi_fpd1_rpoison,
output [1:0] noc_axi_fpd1_rresp,
output [15:0] noc_axi_fpd1_ruser,
output noc_axi_fpd1_rvalid,
output noc_axi_fpd1_wready,
output noc_axi_fpd1_clk,
input [63:0] noc_axi_fpd1_araddr,
input [7:0] noc_axi_fpd1_araddrpar,
input [1:0] noc_axi_fpd1_arburst,
input [3:0] noc_axi_fpd1_arcache,
input [1:0] noc_axi_fpd1_arid,
input [7:0] noc_axi_fpd1_arlen,
input [0:0] noc_axi_fpd1_arlock,
input [2:0] noc_axi_fpd1_arprot,
input [3:0] noc_axi_fpd1_arqos,
input [3:0] noc_axi_fpd1_arregion,
input [2:0] noc_axi_fpd1_arsize,
input [15:0] noc_axi_fpd1_aruser,
input noc_axi_fpd1_arvalid,
input [63:0] noc_axi_fpd1_awaddr,
input [7:0] noc_axi_fpd1_awaddrpar,
input [1:0] noc_axi_fpd1_awburst,
input [3:0] noc_axi_fpd1_awcache,
input [1:0] noc_axi_fpd1_awid,
input [7:0] noc_axi_fpd1_awlen,
input [0:0] noc_axi_fpd1_awlock,
input [2:0] noc_axi_fpd1_awprot,
input [3:0] noc_axi_fpd1_awqos,
input [3:0] noc_axi_fpd1_awregion,
input [2:0] noc_axi_fpd1_awsize,
input [15:0] noc_axi_fpd1_awuser,
input noc_axi_fpd1_awvalid,
input noc_axi_fpd1_bready,
input noc_axi_fpd1_rready,
input [9:0] noc_axi_fpd1_tdest,
input [127:0] noc_axi_fpd1_wdata,
input [15:0] noc_axi_fpd1_wdatapar,
input [3:0] noc_axi_fpd1_wid,
input [0:0] noc_axi_fpd1_wlast,
input [0:0] noc_axi_fpd1_wpoison,
input [15:0] noc_axi_fpd1_wstrb,
input [15:0] noc_axi_fpd1_wuser,
input noc_axi_fpd1_wvalid,

output noc_axi_fpd2_arready,
output noc_axi_fpd2_awready,
output [1:0] noc_axi_fpd2_bid,
output [1:0] noc_axi_fpd2_bresp,
output [15:0] noc_axi_fpd2_buser,
output noc_axi_fpd2_bvalid,
output [127:0] noc_axi_fpd2_rdata,
output [15:0] noc_axi_fpd2_rdatapar,
output [1:0] noc_axi_fpd2_rid,
output [0:0] noc_axi_fpd2_rlast,
output [0:0] noc_axi_fpd2_rpoison,
output [1:0] noc_axi_fpd2_rresp,
output [15:0] noc_axi_fpd2_ruser,
output noc_axi_fpd2_rvalid,
output noc_axi_fpd2_wready,
output noc_axi_fpd2_clk,
input [63:0] noc_axi_fpd2_araddr,
input [7:0] noc_axi_fpd2_araddrpar,
input [1:0] noc_axi_fpd2_arburst,
input [3:0] noc_axi_fpd2_arcache,
input [1:0] noc_axi_fpd2_arid,
input [7:0] noc_axi_fpd2_arlen,
input [0:0] noc_axi_fpd2_arlock,
input [2:0] noc_axi_fpd2_arprot,
input [3:0] noc_axi_fpd2_arqos,
input [3:0] noc_axi_fpd2_arregion,
input [2:0] noc_axi_fpd2_arsize,
input [15:0] noc_axi_fpd2_aruser,
input noc_axi_fpd2_arvalid,
input [63:0] noc_axi_fpd2_awaddr,
input [7:0] noc_axi_fpd2_awaddrpar,
input [1:0] noc_axi_fpd2_awburst,
input [3:0] noc_axi_fpd2_awcache,
input [1:0] noc_axi_fpd2_awid,
input [7:0] noc_axi_fpd2_awlen,
input [0:0] noc_axi_fpd2_awlock,
input [2:0] noc_axi_fpd2_awprot,
input [3:0] noc_axi_fpd2_awqos,
input [3:0] noc_axi_fpd2_awregion,
input [2:0] noc_axi_fpd2_awsize,
input [15:0] noc_axi_fpd2_awuser,
input noc_axi_fpd2_awvalid,
input noc_axi_fpd2_bready,
input noc_axi_fpd2_rready,
input [9:0] noc_axi_fpd2_tdest,
input [127:0] noc_axi_fpd2_wdata,
input [15:0] noc_axi_fpd2_wdatapar,
input [3:0] noc_axi_fpd2_wid,
input [0:0] noc_axi_fpd2_wlast,
input [0:0] noc_axi_fpd2_wpoison,
input [15:0] noc_axi_fpd2_wstrb,
input [15:0] noc_axi_fpd2_wuser,
input noc_axi_fpd2_wvalid,

output noc_axi_fpd3_arready,
output noc_axi_fpd3_awready,
output [1:0] noc_axi_fpd3_bid,
output [1:0] noc_axi_fpd3_bresp,
output [15:0] noc_axi_fpd3_buser,
output noc_axi_fpd3_bvalid,
output [127:0] noc_axi_fpd3_rdata,
output [15:0] noc_axi_fpd3_rdatapar,
output [1:0] noc_axi_fpd3_rid,
output [0:0] noc_axi_fpd3_rlast,
output [0:0] noc_axi_fpd3_rpoison,
output [1:0] noc_axi_fpd3_rresp,
output [15:0] noc_axi_fpd3_ruser,
output noc_axi_fpd3_rvalid,
output noc_axi_fpd3_wready,
output noc_axi_fpd3_clk,
input [63:0] noc_axi_fpd3_araddr,
input [7:0] noc_axi_fpd3_araddrpar,
input [1:0] noc_axi_fpd3_arburst,
input [3:0] noc_axi_fpd3_arcache,
input [1:0] noc_axi_fpd3_arid,
input [7:0] noc_axi_fpd3_arlen,
input [0:0] noc_axi_fpd3_arlock,
input [2:0] noc_axi_fpd3_arprot,
input [3:0] noc_axi_fpd3_arqos,
input [3:0] noc_axi_fpd3_arregion,
input [2:0] noc_axi_fpd3_arsize,
input [15:0] noc_axi_fpd3_aruser,
input noc_axi_fpd3_arvalid,
input [63:0] noc_axi_fpd3_awaddr,
input [7:0] noc_axi_fpd3_awaddrpar,
input [1:0] noc_axi_fpd3_awburst,
input [3:0] noc_axi_fpd3_awcache,
input [1:0] noc_axi_fpd3_awid,
input [7:0] noc_axi_fpd3_awlen,
input [0:0] noc_axi_fpd3_awlock,
input [2:0] noc_axi_fpd3_awprot,
input [3:0] noc_axi_fpd3_awqos,
input [3:0] noc_axi_fpd3_awregion,
input [2:0] noc_axi_fpd3_awsize,
input [15:0] noc_axi_fpd3_awuser,
input noc_axi_fpd3_awvalid,
input noc_axi_fpd3_bready,
input noc_axi_fpd3_rready,
input [9:0] noc_axi_fpd3_tdest,
input [127:0] noc_axi_fpd3_wdata,
input [15:0] noc_axi_fpd3_wdatapar,
input [3:0] noc_axi_fpd3_wid,
input [0:0] noc_axi_fpd3_wlast,
input [0:0] noc_axi_fpd3_wpoison,
input [15:0] noc_axi_fpd3_wstrb,
input [15:0] noc_axi_fpd3_wuser,
input noc_axi_fpd3_wvalid,

output [63:0] lpd_axi_pl_araddr,
output [7:0] lpd_axi_pl_araddrchk,
output [1:0] lpd_axi_pl_arburst,
output [3:0] lpd_axi_pl_arcache,
output lpd_axi_pl_arctlchk0,
output lpd_axi_pl_arctlchk1,
output [15:0] lpd_axi_pl_arid,
output [1:0] lpd_axi_pl_aridchk,
output [7:0] lpd_axi_pl_arlen,
output lpd_axi_pl_arlenchk,
output lpd_axi_pl_arlock,
output [2:0] lpd_axi_pl_arprot,
output [3:0] lpd_axi_pl_arqos,
output [3:0] lpd_axi_pl_arregion,
output [2:0] lpd_axi_pl_arsize,
output [15:0] lpd_axi_pl_aruser,
output [1:0] lpd_axi_pl_aruserchk,
output lpd_axi_pl_arvalid,
output lpd_axi_pl_arvalidchk,
output [63:0] lpd_axi_pl_awaddr,
output [7:0] lpd_axi_pl_awaddrchk,
output [1:0] lpd_axi_pl_awburst,
output [3:0] lpd_axi_pl_awcache,
output lpd_axi_pl_awctlchk0,
output lpd_axi_pl_awctlchk1,
output [15:0] lpd_axi_pl_awid,
output [1:0] lpd_axi_pl_awidchk,
output [7:0] lpd_axi_pl_awlen,
output lpd_axi_pl_awlenchk,
output lpd_axi_pl_awlock,
output [2:0] lpd_axi_pl_awprot,
output [3:0] lpd_axi_pl_awqos,
output [3:0] lpd_axi_pl_awregion,
output [2:0] lpd_axi_pl_awsize,
output [15:0] lpd_axi_pl_awuser,
output [1:0] lpd_axi_pl_awuserchk,
output lpd_axi_pl_awvalid,
output lpd_axi_pl_awvalidchk,
output lpd_axi_pl_bready,
output lpd_axi_pl_breadychk,
output lpd_axi_pl_rready,
output lpd_axi_pl_rreadychk,
output [C_LPD_AXI_PL_DATA_WIDTH-1:0] lpd_axi_pl_wdata,
output [15:0] lpd_axi_pl_wdatachk,
output [15:0] lpd_axi_pl_wid,
output [1:0] lpd_axi_pl_widchk,
output lpd_axi_pl_wlast,
output lpd_axi_pl_wlastchk,
output [(C_LPD_AXI_PL_DATA_WIDTH/8)-1:0] lpd_axi_pl_wstrb,
output [1:0] lpd_axi_pl_wstrbchk,
output [17:0] lpd_axi_pl_wuser,
output [2:0] lpd_axi_pl_wuserchk,
output lpd_axi_pl_wvalid,
output lpd_axi_pl_wvalidchk,
input lpd_axi_pl_arready,
input lpd_axi_pl_arreadychk,
input lpd_axi_pl_awready,
input lpd_axi_pl_awreadychk,
input [15:0] lpd_axi_pl_bid,
input [1:0] lpd_axi_pl_bidchk,
input [1:0] lpd_axi_pl_bresp,
input [0:0] lpd_axi_pl_brespchk,
input lpd_axi_pl_buser,
input lpd_axi_pl_buserchk,
input lpd_axi_pl_bvalid,
input lpd_axi_pl_bvalidchk,
input [C_LPD_AXI_PL_DATA_WIDTH-1:0] lpd_axi_pl_rdata,
input [15:0] lpd_axi_pl_rdatachk,
input [15:0] lpd_axi_pl_rid,
input [1:0] lpd_axi_pl_ridchk,
input lpd_axi_pl_rlast,
input lpd_axi_pl_rlastchk,
input [1:0] lpd_axi_pl_rresp,
input lpd_axi_pl_rrespchk,
input [17:0] lpd_axi_pl_ruser,
input [2:0] lpd_axi_pl_ruserchk,
input lpd_axi_pl_rvalid,
input lpd_axi_pl_rvalidchk,
input lpd_axi_pl_wready,
input lpd_axi_pl_wreadychk,
input lpd_axi_pl_aclk,

output pl_axi_lpd_arready,
output pl_axi_lpd_arreadychk,
output pl_axi_lpd_awready,
output pl_axi_lpd_awreadychk,
output [15:0] pl_axi_lpd_bid,
output [1:0] pl_axi_lpd_bidchk,
output [1:0] pl_axi_lpd_bresp,
output [0:0] pl_axi_lpd_brespchk,
output pl_axi_lpd_buser,
output pl_axi_lpd_buserchk,
output pl_axi_lpd_bvalid,
output pl_axi_lpd_bvalidchk,
output [C_PL_AXI_LPD_DATA_WIDTH-1:0] pl_axi_lpd_rdata,
output [31:0] pl_axi_lpd_rdatachk,
output [15:0] pl_axi_lpd_rid,
output [3:0] pl_axi_lpd_ridchk,
output pl_axi_lpd_rlast,
output pl_axi_lpd_rlastchk,
output [1:0] pl_axi_lpd_rresp,
output pl_axi_lpd_rrespchk,
output [17:0] pl_axi_lpd_ruser,
output [2:0] pl_axi_lpd_ruserchk,
output pl_axi_lpd_rvalid,
output pl_axi_lpd_rvalidchk,
output pl_axi_lpd_wready,
output pl_axi_lpd_wreadychk,
output [3:0] pl_axi_lpd_racount,
output pl_axi_lpd_racountchk,
output [7:0] pl_axi_lpd_rcount,
output pl_axi_lpd_rcountchk,
output [3:0] pl_axi_lpd_wacount,
output pl_axi_lpd_wacountchk,
output [7:0] pl_axi_lpd_wcount,
output pl_axi_lpd_wcountchk,
input [63:0] pl_axi_lpd_araddr,
input [7:0] pl_axi_lpd_araddrchk,
input [1:0] pl_axi_lpd_arburst,
input [3:0] pl_axi_lpd_arcache,
input pl_axi_lpd_arctlchk0,
input pl_axi_lpd_arctlchk1,
input [15:0] pl_axi_lpd_arid,
input [1:0] pl_axi_lpd_aridchk,
input [7:0] pl_axi_lpd_arlen,
input pl_axi_lpd_arlenchk,
input pl_axi_lpd_arlock,
input [2:0] pl_axi_lpd_arprot,
input [3:0] pl_axi_lpd_arqos,
input [3:0] pl_axi_lpd_arregion,
input [2:0] pl_axi_lpd_arsize,
input [31:0] pl_axi_lpd_aruser,
input [3:0] pl_axi_lpd_aruserchk,
input pl_axi_lpd_arvalid,
input pl_axi_lpd_arvalidchk,
input [63:0] pl_axi_lpd_awaddr,
input [7:0] pl_axi_lpd_awaddrchk,
input [1:0] pl_axi_lpd_awburst,
input [3:0] pl_axi_lpd_awcache,
input pl_axi_lpd_awctlchk0,
input pl_axi_lpd_awctlchk1,
input [15:0] pl_axi_lpd_awid,
input [1:0] pl_axi_lpd_awidchk,
input [7:0] pl_axi_lpd_awlen,
input pl_axi_lpd_awlenchk,
input pl_axi_lpd_awlock,
input [2:0] pl_axi_lpd_awprot,
input [3:0] pl_axi_lpd_awqos,
input [3:0] pl_axi_lpd_awregion,
input [2:0] pl_axi_lpd_awsize,
input [31:0] pl_axi_lpd_awuser,
input [3:0] pl_axi_lpd_awuserchk,
input pl_axi_lpd_awvalid,
input pl_axi_lpd_awvalidchk,
input pl_axi_lpd_bready,
input pl_axi_lpd_breadychk,
input pl_axi_lpd_rready,
input pl_axi_lpd_rreadychk,
input [C_PL_AXI_LPD_DATA_WIDTH-1:0] pl_axi_lpd_wdata,
input [31:0] pl_axi_lpd_wdatachk,
input [15:0] pl_axi_lpd_wid,
input [1:0] pl_axi_lpd_widchk,
input pl_axi_lpd_wlast,
input pl_axi_lpd_wlastchk,
input [(C_PL_AXI_LPD_DATA_WIDTH/8)-1:0] pl_axi_lpd_wstrb,
input [3:0] pl_axi_lpd_wstrbchk,
input [17:0] pl_axi_lpd_wuser,
input [2:0] pl_axi_lpd_wuserchk,
input pl_axi_lpd_wvalid,
input pl_axi_lpd_wvalidchk,
input pl_axi_lpd_awakeupchk,
input pl_axi_lpd_rclk,
input pl_axi_lpd_wclk,
input pl_axi_lpd_aclk,

output [63:0] fpd_axi_pl_araddr,
output [7:0] fpd_axi_pl_araddrchk,
output [1:0] fpd_axi_pl_arburst,
output [3:0] fpd_axi_pl_arcache,
output fpd_axi_pl_arctlchk0,
output fpd_axi_pl_arctlchk1,
output [15:0] fpd_axi_pl_arid,
output [1:0] fpd_axi_pl_aridchk,
output [7:0] fpd_axi_pl_arlen,
output fpd_axi_pl_arlenchk,
output fpd_axi_pl_arlock,
output [2:0] fpd_axi_pl_arprot,
output [3:0] fpd_axi_pl_arqos,
output [3:0] fpd_axi_pl_arregion,
output [2:0] fpd_axi_pl_arsize,
output [15:0] fpd_axi_pl_aruser,
output [1:0] fpd_axi_pl_aruserchk,
output fpd_axi_pl_arvalid,
output fpd_axi_pl_arvalidchk,
output [63:0] fpd_axi_pl_awaddr,
output [7:0] fpd_axi_pl_awaddrchk,
output [1:0] fpd_axi_pl_awburst,
output [3:0] fpd_axi_pl_awcache,
output fpd_axi_pl_awctlchk0,
output fpd_axi_pl_awctlchk1,
output [15:0] fpd_axi_pl_awid,
output [1:0] fpd_axi_pl_awidchk,
output [7:0] fpd_axi_pl_awlen,
output fpd_axi_pl_awlenchk,
output fpd_axi_pl_awlock,
output [2:0] fpd_axi_pl_awprot,
output [3:0] fpd_axi_pl_awqos,
output [3:0] fpd_axi_pl_awregion,
output [2:0] fpd_axi_pl_awsize,
output [15:0] fpd_axi_pl_awuser,
output [1:0] fpd_axi_pl_awuserchk,
output fpd_axi_pl_awvalid,
output fpd_axi_pl_awvalidchk,
output fpd_axi_pl_bready,
output fpd_axi_pl_breadychk,
output fpd_axi_pl_rready,
output fpd_axi_pl_rreadychk,
output [C_FPD_AXI_PL_DATA_WIDTH-1:0] fpd_axi_pl_wdata,
output [15:0] fpd_axi_pl_wdatachk,
output [15:0] fpd_axi_pl_wid,
output [1:0] fpd_axi_pl_widchk,
output fpd_axi_pl_wlast,
output fpd_axi_pl_wlastchk,
output [(C_FPD_AXI_PL_DATA_WIDTH/8)-1:0] fpd_axi_pl_wstrb,
output [1:0] fpd_axi_pl_wstrbchk,
output [17:0] fpd_axi_pl_wuser,
output [2:0] fpd_axi_pl_wuserchk,
output fpd_axi_pl_wvalid,
output fpd_axi_pl_wvalidchk,
input fpd_axi_pl_arready,
input fpd_axi_pl_arreadychk,
input fpd_axi_pl_awready,
input fpd_axi_pl_awreadychk,
input [15:0] fpd_axi_pl_bid,
input [1:0] fpd_axi_pl_bidchk,
input [1:0] fpd_axi_pl_bresp,
input [0:0] fpd_axi_pl_brespchk,
input fpd_axi_pl_buser,
input fpd_axi_pl_buserchk,
input fpd_axi_pl_bvalid,
input fpd_axi_pl_bvalidchk,
input [C_FPD_AXI_PL_DATA_WIDTH-1:0] fpd_axi_pl_rdata,
input [15:0] fpd_axi_pl_rdatachk,
input [15:0] fpd_axi_pl_rid,
input [1:0] fpd_axi_pl_ridchk,
input fpd_axi_pl_rlast,
input fpd_axi_pl_rlastchk,
input [1:0] fpd_axi_pl_rresp,
input fpd_axi_pl_rrespchk,
input [17:0] fpd_axi_pl_ruser,
input [2:0] fpd_axi_pl_ruserchk,
input fpd_axi_pl_rvalid,
input fpd_axi_pl_rvalidchk,
input fpd_axi_pl_wready,
input fpd_axi_pl_wreadychk,
input fpd_axi_pl_aclk,

output pl_acp_apu_arready,
output pl_acp_apu_arreadychk,
output pl_acp_apu_awready,
output pl_acp_apu_awreadychk,
output [7:0] pl_acp_apu_bid,
output pl_acp_apu_bidchk,
output [1:0] pl_acp_apu_bresp,
output pl_acp_apu_brespchk,
output pl_acp_apu_bvalid,
output pl_acp_apu_bvalidchk,
output [C_PL_ACP_APU_DATA_WIDTH-1:0] pl_acp_apu_rdata,
output [15:0] pl_acp_apu_rdatachk,
output [7:0] pl_acp_apu_rid,
output pl_acp_apu_ridchk,
output pl_acp_apu_rlast,
output pl_acp_apu_rlastchk,
output [1:0] pl_acp_apu_rresp,
output pl_acp_apu_rrespchk,
output pl_acp_apu_rvalid,
output pl_acp_apu_rvalidchk,
output pl_acp_apu_wready,
output pl_acp_apu_wreadychk,
input [47:0] pl_acp_apu_araddr,
input [5:0] pl_acp_apu_araddrchk,
input [3:0] pl_acp_apu_arcache,
input pl_acp_apu_arctlchk0,
input pl_acp_apu_arctlchk1,
input pl_acp_apu_arctlchk2,
input [1:0] pl_acp_apu_ardomain,
input [7:0] pl_acp_apu_arid,
input pl_acp_apu_aridchk,
input [7:0] pl_acp_apu_arlen,
input pl_acp_apu_arlenchk,
input [2:0] pl_acp_apu_arprot,
input pl_acp_apu_arvalid,
input pl_acp_apu_arvalidchk,
input [47:0] pl_acp_apu_awaddr,
input [5:0] pl_acp_apu_awaddrchk,
input pl_acp_apu_awakeup,
input pl_acp_apu_awakeupchk,
input [3:0] pl_acp_apu_awcache,
input pl_acp_apu_awctlchk0,
input pl_acp_apu_awctlchk1,
input pl_acp_apu_awctlchk2,
input [1:0] pl_acp_apu_awdomain,
input [7:0] pl_acp_apu_awid,
input pl_acp_apu_awidchk,
input [7:0] pl_acp_apu_awlen,
input pl_acp_apu_awlenchk,
input [2:0] pl_acp_apu_awprot,
input [3:0] pl_acp_apu_awsnoop,
input pl_acp_apu_awstashchk,
input [3:0] pl_acp_apu_awstashlpid,
input pl_acp_apu_awstashlpiden,
input pl_acp_apu_awvalid,
input pl_acp_apu_awvalidchk,
input pl_acp_apu_bready,
input pl_acp_apu_breadychk,
input pl_acp_apu_aclk,
input pl_acp_apu_rready,
input pl_acp_apu_rreadychk,
input pl_acp_apu_wakeup,
input [C_PL_ACP_APU_DATA_WIDTH-1:0] pl_acp_apu_wdata,
input [15:0] pl_acp_apu_wdatachk,
input pl_acp_apu_wlast,
input pl_acp_apu_wlastchk,
input [(C_PL_ACP_APU_DATA_WIDTH/8)-1:0] pl_acp_apu_wstrb,
input [1:0] pl_acp_apu_wstrbchk,
input pl_acp_apu_wvalid,
input pl_acp_apu_wvalidchk,

output pl_axi_fpd0_arready,
output pl_axi_fpd0_arreadychk,
output pl_axi_fpd0_awready,
output pl_axi_fpd0_awreadychk,
output [10:0] pl_axi_fpd0_bid,
output [1:0] pl_axi_fpd0_bidchk,
output [1:0] pl_axi_fpd0_bresp,
output pl_axi_fpd0_brespchk,
output pl_axi_fpd0_bvalid,
output pl_axi_fpd0_bvalidchk,
output [C_PL_AXI_FPD0_DATA_WIDTH-1:0] pl_axi_fpd0_rdata,
output [31:0] pl_axi_fpd0_rdatachk,
output [10:0] pl_axi_fpd0_rid,
output [1:0] pl_axi_fpd0_ridchk,
output pl_axi_fpd0_rlast,
output pl_axi_fpd0_rlastchk,
output [1:0] pl_axi_fpd0_rresp,
output pl_axi_fpd0_rrespchk,
output pl_axi_fpd0_rvalid,
output pl_axi_fpd0_rvalidchk,
output pl_axi_fpd0_wready,
output pl_axi_fpd0_wreadychk,
output [3:0] pl_axi_fpd0_racount,
output pl_axi_fpd0_racountchk,
output [3:0] pl_axi_fpd0_rcount,
output pl_axi_fpd0_rcountchk,
output [3:0] pl_axi_fpd0_wacount,
output pl_axi_fpd0_wacountchk,
output [6:0] pl_axi_fpd0_wcount,
output pl_axi_fpd0_wcountchk,
input [48:0] pl_axi_fpd0_araddr,
input [6:0] pl_axi_fpd0_araddrchk,
input [1:0] pl_axi_fpd0_arburst,
input [3:0] pl_axi_fpd0_arcache,
input pl_axi_fpd0_arctlchk0,
input pl_axi_fpd0_arctlchk1,
input pl_axi_fpd0_arctlchk2,
input [1:0] pl_axi_fpd0_ardomain,
input [10:0] pl_axi_fpd0_arid,
input [1:0] pl_axi_fpd0_aridchk,
input [7:0] pl_axi_fpd0_arlen,
input pl_axi_fpd0_arlenchk,
input pl_axi_fpd0_arlock,
input [2:0] pl_axi_fpd0_arprot,
input [3:0] pl_axi_fpd0_arqos,
input [2:0] pl_axi_fpd0_arsize,
input [3:0] pl_axi_fpd0_arsnoop,
input [11:0] pl_axi_fpd0_aruser,
input [1:0] pl_axi_fpd0_aruserchk,
input pl_axi_fpd0_arvalid,
input pl_axi_fpd0_arvalidchk,
input [48:0] pl_axi_fpd0_awaddr,
input [6:0] pl_axi_fpd0_awaddrchk,
input pl_axi_fpd0_awakeup,
input pl_axi_fpd0_awakeupchk,
input [1:0] pl_axi_fpd0_awburst,
input [3:0] pl_axi_fpd0_awcache,
input pl_axi_fpd0_awctlchk0,
input pl_axi_fpd0_awctlchk1,
input pl_axi_fpd0_awctlchk2,
input [1:0] pl_axi_fpd0_awdomain,
input [10:0] pl_axi_fpd0_awid,
input [1:0] pl_axi_fpd0_awidchk,
input [7:0] pl_axi_fpd0_awlen,
input pl_axi_fpd0_awlenchk,
input pl_axi_fpd0_awlock,
input [2:0] pl_axi_fpd0_awprot,
input [3:0] pl_axi_fpd0_awqos,
input [2:0] pl_axi_fpd0_awsize,
input [3:0] pl_axi_fpd0_awsnoop,
input [4:0] pl_axi_fpd0_awstashlpid,
input pl_axi_fpd0_awstashlpidchk,
input pl_axi_fpd0_awstashlpiden,
input [10:0] pl_axi_fpd0_awstashnid,
input pl_axi_fpd0_awstashnidchk,
input pl_axi_fpd0_awstashniden,
input [11:0] pl_axi_fpd0_awuser,
input [1:0] pl_axi_fpd0_awuserchk,
input pl_axi_fpd0_awvalid,
input pl_axi_fpd0_awvalidchk,
input pl_axi_fpd0_bready,
input pl_axi_fpd0_breadychk,
input pl_axi_fpd0_rready,
input pl_axi_fpd0_rreadychk,
input [C_PL_AXI_FPD0_DATA_WIDTH-1:0] pl_axi_fpd0_wdata,
input [31:0] pl_axi_fpd0_wdatachk,
input pl_axi_fpd0_wlast,
input pl_axi_fpd0_wlastchk,
input [(C_PL_AXI_FPD0_DATA_WIDTH/8)-1:0] pl_axi_fpd0_wstrb,
input [3:0] pl_axi_fpd0_wstrbchk,
input pl_axi_fpd0_wvalid,
input pl_axi_fpd0_wvalidchk,
input pl_axi_fpd0_rclk,
input pl_axi_fpd0_wclk,
input pl_axi_fpd0_aclk,

output pl_axi_fpd1_arready,
output pl_axi_fpd1_arreadychk,
output pl_axi_fpd1_awready,
output pl_axi_fpd1_awreadychk,
output [10:0] pl_axi_fpd1_bid,
output [1:0] pl_axi_fpd1_bidchk,
output [1:0] pl_axi_fpd1_bresp,
output pl_axi_fpd1_brespchk,
output pl_axi_fpd1_bvalid,
output pl_axi_fpd1_bvalidchk,
output [C_PL_AXI_FPD1_DATA_WIDTH-1:0] pl_axi_fpd1_rdata,
output [31:0] pl_axi_fpd1_rdatachk,
output [10:0] pl_axi_fpd1_rid,
output [1:0] pl_axi_fpd1_ridchk,
output pl_axi_fpd1_rlast,
output pl_axi_fpd1_rlastchk,
output [1:0] pl_axi_fpd1_rresp,
output pl_axi_fpd1_rrespchk,
output pl_axi_fpd1_rvalid,
output pl_axi_fpd1_rvalidchk,
output pl_axi_fpd1_wready,
output pl_axi_fpd1_wreadychk,
output [3:0] pl_axi_fpd1_racount,
output pl_axi_fpd1_racountchk,
output [3:0] pl_axi_fpd1_rcount,
output pl_axi_fpd1_rcountchk,
output [3:0] pl_axi_fpd1_wacount,
output pl_axi_fpd1_wacountchk,
output [6:0] pl_axi_fpd1_wcount,
output pl_axi_fpd1_wcountchk,
input [48:0] pl_axi_fpd1_araddr,
input [6:0] pl_axi_fpd1_araddrchk,
input [1:0] pl_axi_fpd1_arburst,
input [3:0] pl_axi_fpd1_arcache,
input pl_axi_fpd1_arctlchk0,
input pl_axi_fpd1_arctlchk1,
input pl_axi_fpd1_arctlchk2,
input [1:0] pl_axi_fpd1_ardomain,
input [10:0] pl_axi_fpd1_arid,
input [1:0] pl_axi_fpd1_aridchk,
input [7:0] pl_axi_fpd1_arlen,
input pl_axi_fpd1_arlenchk,
input pl_axi_fpd1_arlock,
input [2:0] pl_axi_fpd1_arprot,
input [3:0] pl_axi_fpd1_arqos,
input [2:0] pl_axi_fpd1_arsize,
input [3:0] pl_axi_fpd1_arsnoop,
input [11:0] pl_axi_fpd1_aruser,
input [1:0] pl_axi_fpd1_aruserchk,
input pl_axi_fpd1_arvalid,
input pl_axi_fpd1_arvalidchk,
input [48:0] pl_axi_fpd1_awaddr,
input [6:0] pl_axi_fpd1_awaddrchk,
input pl_axi_fpd1_awakeup,
input pl_axi_fpd1_awakeupchk,
input [1:0] pl_axi_fpd1_awburst,
input [3:0] pl_axi_fpd1_awcache,
input pl_axi_fpd1_awctlchk0,
input pl_axi_fpd1_awctlchk1,
input pl_axi_fpd1_awctlchk2,
input [1:0] pl_axi_fpd1_awdomain,
input [10:0] pl_axi_fpd1_awid,
input [1:0] pl_axi_fpd1_awidchk,
input [7:0] pl_axi_fpd1_awlen,
input pl_axi_fpd1_awlenchk,
input pl_axi_fpd1_awlock,
input [2:0] pl_axi_fpd1_awprot,
input [3:0] pl_axi_fpd1_awqos,
input [2:0] pl_axi_fpd1_awsize,
input [3:0] pl_axi_fpd1_awsnoop,
input [4:0] pl_axi_fpd1_awstashlpid,
input pl_axi_fpd1_awstashlpidchk,
input pl_axi_fpd1_awstashlpiden,
input [10:0] pl_axi_fpd1_awstashnid,
input pl_axi_fpd1_awstashnidchk,
input pl_axi_fpd1_awstashniden,
input [11:0] pl_axi_fpd1_awuser,
input [1:0] pl_axi_fpd1_awuserchk,
input pl_axi_fpd1_awvalid,
input pl_axi_fpd1_awvalidchk,
input pl_axi_fpd1_bready,
input pl_axi_fpd1_breadychk,
input pl_axi_fpd1_rready,
input pl_axi_fpd1_rreadychk,
input [C_PL_AXI_FPD1_DATA_WIDTH-1:0] pl_axi_fpd1_wdata,
input [31:0] pl_axi_fpd1_wdatachk,
input pl_axi_fpd1_wlast,
input pl_axi_fpd1_wlastchk,
input [(C_PL_AXI_FPD1_DATA_WIDTH/8)-1:0] pl_axi_fpd1_wstrb,
input [3:0] pl_axi_fpd1_wstrbchk,
input pl_axi_fpd1_wvalid,
input pl_axi_fpd1_wvalidchk,
input pl_axi_fpd1_rclk,
input pl_axi_fpd1_wclk,
input pl_axi_fpd1_aclk,

output pl_axi_fpd2_arready,
output pl_axi_fpd2_arreadychk,
output pl_axi_fpd2_awready,
output pl_axi_fpd2_awreadychk,
output [10:0] pl_axi_fpd2_bid,
output [1:0] pl_axi_fpd2_bidchk,
output [1:0] pl_axi_fpd2_bresp,
output pl_axi_fpd2_brespchk,
output pl_axi_fpd2_bvalid,
output pl_axi_fpd2_bvalidchk,
output [C_PL_AXI_FPD2_DATA_WIDTH-1:0] pl_axi_fpd2_rdata,
output [31:0] pl_axi_fpd2_rdatachk,
output [10:0] pl_axi_fpd2_rid,
output [1:0] pl_axi_fpd2_ridchk,
output pl_axi_fpd2_rlast,
output pl_axi_fpd2_rlastchk,
output [1:0] pl_axi_fpd2_rresp,
output pl_axi_fpd2_rrespchk,
output pl_axi_fpd2_rvalid,
output pl_axi_fpd2_rvalidchk,
output pl_axi_fpd2_wready,
output pl_axi_fpd2_wreadychk,
output [3:0] pl_axi_fpd2_racount,
output pl_axi_fpd2_racountchk,
output [3:0] pl_axi_fpd2_rcount,
output pl_axi_fpd2_rcountchk,
output [3:0] pl_axi_fpd2_wacount,
output pl_axi_fpd2_wacountchk,
output [6:0] pl_axi_fpd2_wcount,
output pl_axi_fpd2_wcountchk,
input [48:0] pl_axi_fpd2_araddr,
input [6:0] pl_axi_fpd2_araddrchk,
input [1:0] pl_axi_fpd2_arburst,
input [3:0] pl_axi_fpd2_arcache,
input pl_axi_fpd2_arctlchk0,
input pl_axi_fpd2_arctlchk1,
input pl_axi_fpd2_arctlchk2,
input [1:0] pl_axi_fpd2_ardomain,
input [10:0] pl_axi_fpd2_arid,
input [1:0] pl_axi_fpd2_aridchk,
input [7:0] pl_axi_fpd2_arlen,
input pl_axi_fpd2_arlenchk,
input pl_axi_fpd2_arlock,
input [2:0] pl_axi_fpd2_arprot,
input [3:0] pl_axi_fpd2_arqos,
input [2:0] pl_axi_fpd2_arsize,
input [3:0] pl_axi_fpd2_arsnoop,
input [11:0] pl_axi_fpd2_aruser,
input [1:0] pl_axi_fpd2_aruserchk,
input pl_axi_fpd2_arvalid,
input pl_axi_fpd2_arvalidchk,
input [48:0] pl_axi_fpd2_awaddr,
input [6:0] pl_axi_fpd2_awaddrchk,
input pl_axi_fpd2_awakeup,
input pl_axi_fpd2_awakeupchk,
input [1:0] pl_axi_fpd2_awburst,
input [3:0] pl_axi_fpd2_awcache,
input pl_axi_fpd2_awctlchk0,
input pl_axi_fpd2_awctlchk1,
input pl_axi_fpd2_awctlchk2,
input [1:0] pl_axi_fpd2_awdomain,
input [10:0] pl_axi_fpd2_awid,
input [1:0] pl_axi_fpd2_awidchk,
input [7:0] pl_axi_fpd2_awlen,
input pl_axi_fpd2_awlenchk,
input pl_axi_fpd2_awlock,
input [2:0] pl_axi_fpd2_awprot,
input [3:0] pl_axi_fpd2_awqos,
input [2:0] pl_axi_fpd2_awsize,
input [3:0] pl_axi_fpd2_awsnoop,
input [4:0] pl_axi_fpd2_awstashlpid,
input pl_axi_fpd2_awstashlpidchk,
input pl_axi_fpd2_awstashlpiden,
input [10:0] pl_axi_fpd2_awstashnid,
input pl_axi_fpd2_awstashnidchk,
input pl_axi_fpd2_awstashniden,
input [11:0] pl_axi_fpd2_awuser,
input [1:0] pl_axi_fpd2_awuserchk,
input pl_axi_fpd2_awvalid,
input pl_axi_fpd2_awvalidchk,
input pl_axi_fpd2_bready,
input pl_axi_fpd2_breadychk,
input pl_axi_fpd2_rready,
input pl_axi_fpd2_rreadychk,
input [C_PL_AXI_FPD2_DATA_WIDTH-1:0] pl_axi_fpd2_wdata,
input [31:0] pl_axi_fpd2_wdatachk,
input pl_axi_fpd2_wlast,
input pl_axi_fpd2_wlastchk,
input [(C_PL_AXI_FPD2_DATA_WIDTH/8)-1:0] pl_axi_fpd2_wstrb,
input [3:0] pl_axi_fpd2_wstrbchk,
input pl_axi_fpd2_wvalid,
input pl_axi_fpd2_wvalidchk,
input pl_axi_fpd2_rclk,
input pl_axi_fpd2_wclk,
input pl_axi_fpd2_aclk,

output pl_axi_fpd3_arready,
output pl_axi_fpd3_arreadychk,
output pl_axi_fpd3_awready,
output pl_axi_fpd3_awreadychk,
output [10:0] pl_axi_fpd3_bid,
output [1:0] pl_axi_fpd3_bidchk,
output [1:0] pl_axi_fpd3_bresp,
output pl_axi_fpd3_brespchk,
output pl_axi_fpd3_bvalid,
output pl_axi_fpd3_bvalidchk,
output [C_PL_AXI_FPD3_DATA_WIDTH-1:0] pl_axi_fpd3_rdata,
output [31:0] pl_axi_fpd3_rdatachk,
output [10:0] pl_axi_fpd3_rid,
output [1:0] pl_axi_fpd3_ridchk,
output pl_axi_fpd3_rlast,
output pl_axi_fpd3_rlastchk,
output [1:0] pl_axi_fpd3_rresp,
output pl_axi_fpd3_rrespchk,
output pl_axi_fpd3_rvalid,
output pl_axi_fpd3_rvalidchk,
output pl_axi_fpd3_wready,
output pl_axi_fpd3_wreadychk,
output [3:0] pl_axi_fpd3_racount,
output pl_axi_fpd3_racountchk,
output [3:0] pl_axi_fpd3_rcount,
output pl_axi_fpd3_rcountchk,
output [3:0] pl_axi_fpd3_wacount,
output pl_axi_fpd3_wacountchk,
output [6:0] pl_axi_fpd3_wcount,
output pl_axi_fpd3_wcountchk,
input [48:0] pl_axi_fpd3_araddr,
input [6:0] pl_axi_fpd3_araddrchk,
input [1:0] pl_axi_fpd3_arburst,
input [3:0] pl_axi_fpd3_arcache,
input pl_axi_fpd3_arctlchk0,
input pl_axi_fpd3_arctlchk1,
input pl_axi_fpd3_arctlchk2,
input [1:0] pl_axi_fpd3_ardomain,
input [10:0] pl_axi_fpd3_arid,
input [1:0] pl_axi_fpd3_aridchk,
input [7:0] pl_axi_fpd3_arlen,
input pl_axi_fpd3_arlenchk,
input pl_axi_fpd3_arlock,
input [2:0] pl_axi_fpd3_arprot,
input [3:0] pl_axi_fpd3_arqos,
input [2:0] pl_axi_fpd3_arsize,
input [3:0] pl_axi_fpd3_arsnoop,
input [11:0] pl_axi_fpd3_aruser,
input [1:0] pl_axi_fpd3_aruserchk,
input pl_axi_fpd3_arvalid,
input pl_axi_fpd3_arvalidchk,
input [48:0] pl_axi_fpd3_awaddr,
input [6:0] pl_axi_fpd3_awaddrchk,
input pl_axi_fpd3_awakeup,
input pl_axi_fpd3_awakeupchk,
input [1:0] pl_axi_fpd3_awburst,
input [3:0] pl_axi_fpd3_awcache,
input pl_axi_fpd3_awctlchk0,
input pl_axi_fpd3_awctlchk1,
input pl_axi_fpd3_awctlchk2,
input [1:0] pl_axi_fpd3_awdomain,
input [10:0] pl_axi_fpd3_awid,
input [1:0] pl_axi_fpd3_awidchk,
input [7:0] pl_axi_fpd3_awlen,
input pl_axi_fpd3_awlenchk,
input pl_axi_fpd3_awlock,
input [2:0] pl_axi_fpd3_awprot,
input [3:0] pl_axi_fpd3_awqos,
input [2:0] pl_axi_fpd3_awsize,
input [3:0] pl_axi_fpd3_awsnoop,
input [4:0] pl_axi_fpd3_awstashlpid,
input pl_axi_fpd3_awstashlpidchk,
input pl_axi_fpd3_awstashlpiden,
input [10:0] pl_axi_fpd3_awstashnid,
input pl_axi_fpd3_awstashnidchk,
input pl_axi_fpd3_awstashniden,
input [11:0] pl_axi_fpd3_awuser,
input [1:0] pl_axi_fpd3_awuserchk,
input pl_axi_fpd3_awvalid,
input pl_axi_fpd3_awvalidchk,
input pl_axi_fpd3_bready,
input pl_axi_fpd3_breadychk,
input pl_axi_fpd3_rready,
input pl_axi_fpd3_rreadychk,
input [C_PL_AXI_FPD3_DATA_WIDTH-1:0] pl_axi_fpd3_wdata,
input [31:0] pl_axi_fpd3_wdatachk,
input pl_axi_fpd3_wlast,
input pl_axi_fpd3_wlastchk,
input [(C_PL_AXI_FPD3_DATA_WIDTH/8)-1:0] pl_axi_fpd3_wstrb,
input [3:0] pl_axi_fpd3_wstrbchk,
input pl_axi_fpd3_wvalid,
input pl_axi_fpd3_wvalidchk,
input pl_axi_fpd3_rclk,
input pl_axi_fpd3_wclk,
input pl_axi_fpd3_aclk,

output pl_acelite_fpd0_arready,
output pl_acelite_fpd0_arreadychk,
output pl_acelite_fpd0_awready,
output pl_acelite_fpd0_awreadychk,
output [10:0] pl_acelite_fpd0_bid,
output [1:0] pl_acelite_fpd0_bidchk,
output [1:0] pl_acelite_fpd0_bresp,
output pl_acelite_fpd0_brespchk,
output pl_acelite_fpd0_bvalid,
output pl_acelite_fpd0_bvalidchk,
output [C_PL_AXI_FPD0_DATA_WIDTH-1:0] pl_acelite_fpd0_rdata,
output [31:0] pl_acelite_fpd0_rdatachk,
output [10:0] pl_acelite_fpd0_rid,
output [1:0] pl_acelite_fpd0_ridchk,
output pl_acelite_fpd0_rlast,
output pl_acelite_fpd0_rlastchk,
output [1:0] pl_acelite_fpd0_rresp,
output pl_acelite_fpd0_rrespchk,
output pl_acelite_fpd0_rvalid,
output pl_acelite_fpd0_rvalidchk,
output pl_acelite_fpd0_wready,
output pl_acelite_fpd0_wreadychk,
output [3:0] pl_acelite_fpd0_racount,
output pl_acelite_fpd0_racountchk,
output [3:0] pl_acelite_fpd0_rcount,
output pl_acelite_fpd0_rcountchk,
output [3:0] pl_acelite_fpd0_wacount,
output pl_acelite_fpd0_wacountchk,
output [6:0] pl_acelite_fpd0_wcount,
output pl_acelite_fpd0_wcountchk,
input [48:0] pl_acelite_fpd0_araddr,
input [6:0] pl_acelite_fpd0_araddrchk,
input [1:0] pl_acelite_fpd0_arburst,
input [3:0] pl_acelite_fpd0_arcache,
input pl_acelite_fpd0_arctlchk0,
input pl_acelite_fpd0_arctlchk1,
input pl_acelite_fpd0_arctlchk2,
input [1:0] pl_acelite_fpd0_ardomain,
input [10:0] pl_acelite_fpd0_arid,
input [1:0] pl_acelite_fpd0_aridchk,
input [7:0] pl_acelite_fpd0_arlen,
input pl_acelite_fpd0_arlenchk,
input pl_acelite_fpd0_arlock,
input [2:0] pl_acelite_fpd0_arprot,
input [3:0] pl_acelite_fpd0_arqos,
input [2:0] pl_acelite_fpd0_arsize,
input [3:0] pl_acelite_fpd0_arsnoop,
input [11:0] pl_acelite_fpd0_aruser,
input [1:0] pl_acelite_fpd0_aruserchk,
input pl_acelite_fpd0_arvalid,
input pl_acelite_fpd0_arvalidchk,
input [48:0] pl_acelite_fpd0_awaddr,
input [6:0] pl_acelite_fpd0_awaddrchk,
input pl_acelite_fpd0_awakeup,
input pl_acelite_fpd0_awakeupchk,
input [1:0] pl_acelite_fpd0_awburst,
input [3:0] pl_acelite_fpd0_awcache,
input pl_acelite_fpd0_awctlchk0,
input pl_acelite_fpd0_awctlchk1,
input pl_acelite_fpd0_awctlchk2,
input [1:0] pl_acelite_fpd0_awdomain,
input [10:0] pl_acelite_fpd0_awid,
input [1:0] pl_acelite_fpd0_awidchk,
input [7:0] pl_acelite_fpd0_awlen,
input pl_acelite_fpd0_awlenchk,
input pl_acelite_fpd0_awlock,
input [2:0] pl_acelite_fpd0_awprot,
input [3:0] pl_acelite_fpd0_awqos,
input [2:0] pl_acelite_fpd0_awsize,
input [3:0] pl_acelite_fpd0_awsnoop,
input [4:0] pl_acelite_fpd0_awstashlpid,
input pl_acelite_fpd0_awstashlpidchk,
input pl_acelite_fpd0_awstashlpiden,
input [10:0] pl_acelite_fpd0_awstashnid,
input pl_acelite_fpd0_awstashnidchk,
input pl_acelite_fpd0_awstashniden,
input [11:0] pl_acelite_fpd0_awuser,
input [1:0] pl_acelite_fpd0_awuserchk,
input pl_acelite_fpd0_awvalid,
input pl_acelite_fpd0_awvalidchk,
input pl_acelite_fpd0_bready,
input pl_acelite_fpd0_breadychk,
input pl_acelite_fpd0_rready,
input pl_acelite_fpd0_rreadychk,
input [C_PL_AXI_FPD0_DATA_WIDTH-1:0] pl_acelite_fpd0_wdata,
input [31:0] pl_acelite_fpd0_wdatachk,
input pl_acelite_fpd0_wlast,
input pl_acelite_fpd0_wlastchk,
input [(C_PL_AXI_FPD0_DATA_WIDTH/8)-1:0] pl_acelite_fpd0_wstrb,
input [3:0] pl_acelite_fpd0_wstrbchk,
input pl_acelite_fpd0_wvalid,
input pl_acelite_fpd0_wvalidchk,
//input [3:0] pl_acelite_fpd0_arsnoop,
//input [3:0] pl_acelite_fpd0_awsnoop,
//input [1:0] pl_acelite_fpd0_ardomain,
//input [1:0] pl_acelite_fpd0_awdomain,
//input [4:0] pl_acelite_fpd0_awstashlpid,
//input pl_acelite_fpd0_awstashlpidchk,
//input pl_acelite_fpd0_awstashlpiden,
//input [10:0] pl_acelite_fpd0_awstashnid,
//input pl_acelite_fpd0_awstashnidchk,
//input pl_acelite_fpd0_awstashniden,
input pl_acelite_fpd0_rclk,
input pl_acelite_fpd0_wclk,
input pl_acelite_fpd0_aclk,
input pl_error_pmc_0,
input pl_error_pmc_1,
input pl_error_pmc_2,
input pl_error_pmc_3,
input pl_pspl_mmi_dc_t10mode_clk,
input pl_pspl_mmi_dc_t10mode_i2sclk,
input pl_pmc_wwdt_clk,
input  [C_PMC_GPI_WIDTH-1:0] pmc_pl_gpi,
output rtc_clk,
output pl_acelite_fpd1_arready,
output pl_acelite_fpd1_arreadychk,
output pl_acelite_fpd1_awready,
output pl_acelite_fpd1_awreadychk,
output [10:0] pl_acelite_fpd1_bid,
output [1:0] pl_acelite_fpd1_bidchk,
output [1:0] pl_acelite_fpd1_bresp,
output pl_acelite_fpd1_brespchk,
output pl_acelite_fpd1_bvalid,
output pl_acelite_fpd1_bvalidchk,
output [C_PL_AXI_FPD1_DATA_WIDTH-1:0] pl_acelite_fpd1_rdata,
output [31:0] pl_acelite_fpd1_rdatachk,
output [10:0] pl_acelite_fpd1_rid,
output [1:0] pl_acelite_fpd1_ridchk,
output pl_acelite_fpd1_rlast,
output pl_acelite_fpd1_rlastchk,
output [1:0] pl_acelite_fpd1_rresp,
output pl_acelite_fpd1_rrespchk,
output pl_acelite_fpd1_rvalid,
output pl_acelite_fpd1_rvalidchk,
output pl_acelite_fpd1_wready,
output pl_acelite_fpd1_wreadychk,
output [3:0] pl_acelite_fpd1_racount,
output pl_acelite_fpd1_racountchk,
output [3:0] pl_acelite_fpd1_rcount,
output pl_acelite_fpd1_rcountchk,
output [3:0] pl_acelite_fpd1_wacount,
output pl_acelite_fpd1_wacountchk,
output [6:0] pl_acelite_fpd1_wcount,
output pl_acelite_fpd1_wcountchk,
input [48:0] pl_acelite_fpd1_araddr,
input [6:0] pl_acelite_fpd1_araddrchk,
input [1:0] pl_acelite_fpd1_arburst,
input [3:0] pl_acelite_fpd1_arcache,
input pl_acelite_fpd1_arctlchk0,
input pl_acelite_fpd1_arctlchk1,
input pl_acelite_fpd1_arctlchk2,
input [1:0] pl_acelite_fpd1_ardomain,
input [10:0] pl_acelite_fpd1_arid,
input [1:0] pl_acelite_fpd1_aridchk,
input [7:0] pl_acelite_fpd1_arlen,
input pl_acelite_fpd1_arlenchk,
input pl_acelite_fpd1_arlock,
input [2:0] pl_acelite_fpd1_arprot,
input [3:0] pl_acelite_fpd1_arqos,
input [2:0] pl_acelite_fpd1_arsize,
input [3:0] pl_acelite_fpd1_arsnoop,
input [11:0] pl_acelite_fpd1_aruser,
input [1:0] pl_acelite_fpd1_aruserchk,
input pl_acelite_fpd1_arvalid,
input pl_acelite_fpd1_arvalidchk,
input [48:0] pl_acelite_fpd1_awaddr,
input [6:0] pl_acelite_fpd1_awaddrchk,
input pl_acelite_fpd1_awakeup,
input pl_acelite_fpd1_awakeupchk,
input [1:0] pl_acelite_fpd1_awburst,
input [3:0] pl_acelite_fpd1_awcache,
input pl_acelite_fpd1_awctlchk0,
input pl_acelite_fpd1_awctlchk1,
input pl_acelite_fpd1_awctlchk2,
input [1:0] pl_acelite_fpd1_awdomain,
input [10:0] pl_acelite_fpd1_awid,
input [1:0] pl_acelite_fpd1_awidchk,
input [7:0] pl_acelite_fpd1_awlen,
input pl_acelite_fpd1_awlenchk,
input pl_acelite_fpd1_awlock,
input [2:0] pl_acelite_fpd1_awprot,
input [3:0] pl_acelite_fpd1_awqos,
input [2:0] pl_acelite_fpd1_awsize,
input [3:0] pl_acelite_fpd1_awsnoop,
input [4:0] pl_acelite_fpd1_awstashlpid,
input pl_acelite_fpd1_awstashlpidchk,
input pl_acelite_fpd1_awstashlpiden,
input [10:0] pl_acelite_fpd1_awstashnid,
input pl_acelite_fpd1_awstashnidchk,
input pl_acelite_fpd1_awstashniden,
input [11:0] pl_acelite_fpd1_awuser,
input [1:0] pl_acelite_fpd1_awuserchk,
input pl_acelite_fpd1_awvalid,
input pl_acelite_fpd1_awvalidchk,
input pl_acelite_fpd1_bready,
input pl_acelite_fpd1_breadychk,
input pl_acelite_fpd1_rready,
input pl_acelite_fpd1_rreadychk,
input [C_PL_AXI_FPD1_DATA_WIDTH-1:0] pl_acelite_fpd1_wdata,
input [31:0] pl_acelite_fpd1_wdatachk,
input pl_acelite_fpd1_wlast,
input pl_acelite_fpd1_wlastchk,
input [(C_PL_AXI_FPD1_DATA_WIDTH/8)-1:0] pl_acelite_fpd1_wstrb,
input [3:0] pl_acelite_fpd1_wstrbchk,
input pl_acelite_fpd1_wvalid,
input pl_acelite_fpd1_wvalidchk,
//input [3:0] pl_acelite_fpd1_arsnoop,
//input [3:0] pl_acelite_fpd1_awsnoop,
//input [1:0] pl_acelite_fpd1_ardomain,
//input [1:0] pl_acelite_fpd1_awdomain,
//input [4:0] pl_acelite_fpd1_awstashlpid,
//input pl_acelite_fpd1_awstashlpidchk,
//input pl_acelite_fpd1_awstashlpiden,
//input [10:0] pl_acelite_fpd1_awstashnid,
//input pl_acelite_fpd1_awstashnidchk,
//input pl_acelite_fpd1_awstashniden,
input pl_acelite_fpd1_rclk,
input pl_acelite_fpd1_wclk,
input pl_acelite_fpd1_aclk,
output  hsm0_ref_clk,
output  hsm1_ref_clk


,
output pl_acelite_fpd2_arready,
output pl_acelite_fpd2_arreadychk,
output pl_acelite_fpd2_awready,
output pl_acelite_fpd2_awreadychk,
output [10:0] pl_acelite_fpd2_bid,
output [1:0] pl_acelite_fpd2_bidchk,
output [1:0] pl_acelite_fpd2_bresp,
output pl_acelite_fpd2_brespchk,
output pl_acelite_fpd2_bvalid,
output pl_acelite_fpd2_bvalidchk,
output [C_PL_AXI_FPD2_DATA_WIDTH-1:0] pl_acelite_fpd2_rdata,
output [31:0] pl_acelite_fpd2_rdatachk,
output [10:0] pl_acelite_fpd2_rid,
output [1:0] pl_acelite_fpd2_ridchk,
output pl_acelite_fpd2_rlast,
output pl_acelite_fpd2_rlastchk,
output [1:0] pl_acelite_fpd2_rresp,
output pl_acelite_fpd2_rrespchk,
output pl_acelite_fpd2_rvalid,
output pl_acelite_fpd2_rvalidchk,
output pl_acelite_fpd2_wready,
output pl_acelite_fpd2_wreadychk,
output [3:0] pl_acelite_fpd2_racount,
output pl_acelite_fpd2_racountchk,
output [3:0] pl_acelite_fpd2_rcount,
output pl_acelite_fpd2_rcountchk,
output [3:0] pl_acelite_fpd2_wacount,
output pl_acelite_fpd2_wacountchk,
output [6:0] pl_acelite_fpd2_wcount,
output pl_acelite_fpd2_wcountchk,
input [48:0] pl_acelite_fpd2_araddr,
input [6:0] pl_acelite_fpd2_araddrchk,
input [1:0] pl_acelite_fpd2_arburst,
input [3:0] pl_acelite_fpd2_arcache,
input pl_acelite_fpd2_arctlchk0,
input pl_acelite_fpd2_arctlchk1,
input pl_acelite_fpd2_arctlchk2,
input [1:0] pl_acelite_fpd2_ardomain,
input [10:0] pl_acelite_fpd2_arid,
input [1:0] pl_acelite_fpd2_aridchk,
input [7:0] pl_acelite_fpd2_arlen,
input pl_acelite_fpd2_arlenchk,
input pl_acelite_fpd2_arlock,
input [2:0] pl_acelite_fpd2_arprot,
input [3:0] pl_acelite_fpd2_arqos,
input [2:0] pl_acelite_fpd2_arsize,
input [3:0] pl_acelite_fpd2_arsnoop,
input [11:0] pl_acelite_fpd2_aruser,
input [1:0] pl_acelite_fpd2_aruserchk,
input pl_acelite_fpd2_arvalid,
input pl_acelite_fpd2_arvalidchk,
input [48:0] pl_acelite_fpd2_awaddr,
input [6:0] pl_acelite_fpd2_awaddrchk,
input pl_acelite_fpd2_awakeup,
input pl_acelite_fpd2_awakeupchk,
input [1:0] pl_acelite_fpd2_awburst,
input [3:0] pl_acelite_fpd2_awcache,
input pl_acelite_fpd2_awctlchk0,
input pl_acelite_fpd2_awctlchk1,
input pl_acelite_fpd2_awctlchk2,
input [1:0] pl_acelite_fpd2_awdomain,
input [10:0] pl_acelite_fpd2_awid,
input [1:0] pl_acelite_fpd2_awidchk,
input [7:0] pl_acelite_fpd2_awlen,
input pl_acelite_fpd2_awlenchk,
input pl_acelite_fpd2_awlock,
input [2:0] pl_acelite_fpd2_awprot,
input [3:0] pl_acelite_fpd2_awqos,
input [2:0] pl_acelite_fpd2_awsize,
input [3:0] pl_acelite_fpd2_awsnoop,
input [4:0] pl_acelite_fpd2_awstashlpid,
input pl_acelite_fpd2_awstashlpidchk,
input pl_acelite_fpd2_awstashlpiden,
input [10:0] pl_acelite_fpd2_awstashnid,
input pl_acelite_fpd2_awstashnidchk,
input pl_acelite_fpd2_awstashniden,
input [11:0] pl_acelite_fpd2_awuser,
input [1:0] pl_acelite_fpd2_awuserchk,
input pl_acelite_fpd2_awvalid,
input pl_acelite_fpd2_awvalidchk,
input pl_acelite_fpd2_bready,
input pl_acelite_fpd2_breadychk,
input pl_acelite_fpd2_rready,
input pl_acelite_fpd2_rreadychk,
input [C_PL_AXI_FPD2_DATA_WIDTH-1:0] pl_acelite_fpd2_wdata,
input [31:0] pl_acelite_fpd2_wdatachk,
input pl_acelite_fpd2_wlast,
input pl_acelite_fpd2_wlastchk,
input [(C_PL_AXI_FPD2_DATA_WIDTH/8)-1:0] pl_acelite_fpd2_wstrb,
input [3:0] pl_acelite_fpd2_wstrbchk,
input pl_acelite_fpd2_wvalid,
input pl_acelite_fpd2_wvalidchk,
//input [3:0] pl_acelite_fpd2_arsnoop,
//input [3:0] pl_acelite_fpd2_awsnoop,
//input [1:0] pl_acelite_fpd2_ardomain,
//input [1:0] pl_acelite_fpd2_awdomain,
//input [4:0] pl_acelite_fpd2_awstashlpid,
//input pl_acelite_fpd2_awstashlpidchk,
//input pl_acelite_fpd2_awstashlpiden,
//input [10:0] pl_acelite_fpd2_awstashnid,
//input pl_acelite_fpd2_awstashnidchk,
//input pl_acelite_fpd2_awstashniden,
input pl_acelite_fpd2_rclk,
input pl_acelite_fpd2_wclk,
input pl_acelite_fpd2_aclk,
output pl_acelite_fpd3_arready,
output pl_acelite_fpd3_arreadychk,
output pl_acelite_fpd3_awready,
output pl_acelite_fpd3_awreadychk,
output [10:0] pl_acelite_fpd3_bid,
output [1:0] pl_acelite_fpd3_bidchk,
output [1:0] pl_acelite_fpd3_bresp,
output pl_acelite_fpd3_brespchk,
output pl_acelite_fpd3_bvalid,
output pl_acelite_fpd3_bvalidchk,
output [C_PL_AXI_FPD3_DATA_WIDTH-1:0] pl_acelite_fpd3_rdata,
output [31:0] pl_acelite_fpd3_rdatachk,
output [10:0] pl_acelite_fpd3_rid,
output [1:0] pl_acelite_fpd3_ridchk,
output pl_acelite_fpd3_rlast,
output pl_acelite_fpd3_rlastchk,
output [1:0] pl_acelite_fpd3_rresp,
output pl_acelite_fpd3_rrespchk,
output pl_acelite_fpd3_rvalid,
output pl_acelite_fpd3_rvalidchk,
output pl_acelite_fpd3_wready,
output pl_acelite_fpd3_wreadychk,
output [3:0] pl_acelite_fpd3_racount,
output pl_acelite_fpd3_racountchk,
output [3:0] pl_acelite_fpd3_rcount,
output pl_acelite_fpd3_rcountchk,
output [3:0] pl_acelite_fpd3_wacount,
output pl_acelite_fpd3_wacountchk,
output [6:0] pl_acelite_fpd3_wcount,
output pl_acelite_fpd3_wcountchk,
input [48:0] pl_acelite_fpd3_araddr,
input [6:0] pl_acelite_fpd3_araddrchk,
input [1:0] pl_acelite_fpd3_arburst,
input [3:0] pl_acelite_fpd3_arcache,
input pl_acelite_fpd3_arctlchk0,
input pl_acelite_fpd3_arctlchk1,
input pl_acelite_fpd3_arctlchk2,
input [1:0] pl_acelite_fpd3_ardomain,
input [10:0] pl_acelite_fpd3_arid,
input [1:0] pl_acelite_fpd3_aridchk,
input [7:0] pl_acelite_fpd3_arlen,
input pl_acelite_fpd3_arlenchk,
input pl_acelite_fpd3_arlock,
input [2:0] pl_acelite_fpd3_arprot,
input [3:0] pl_acelite_fpd3_arqos,
input [2:0] pl_acelite_fpd3_arsize,
input [3:0] pl_acelite_fpd3_arsnoop,
input [11:0] pl_acelite_fpd3_aruser,
input [1:0] pl_acelite_fpd3_aruserchk,
input pl_acelite_fpd3_arvalid,
input pl_acelite_fpd3_arvalidchk,
input [48:0] pl_acelite_fpd3_awaddr,
input [6:0] pl_acelite_fpd3_awaddrchk,
input pl_acelite_fpd3_awakeup,
input pl_acelite_fpd3_awakeupchk,
input [1:0] pl_acelite_fpd3_awburst,
input [3:0] pl_acelite_fpd3_awcache,
input pl_acelite_fpd3_awctlchk0,
input pl_acelite_fpd3_awctlchk1,
input pl_acelite_fpd3_awctlchk2,
input [1:0] pl_acelite_fpd3_awdomain,
input [10:0] pl_acelite_fpd3_awid,
input [1:0] pl_acelite_fpd3_awidchk,
input [7:0] pl_acelite_fpd3_awlen,
input pl_acelite_fpd3_awlenchk,
input pl_acelite_fpd3_awlock,
input [2:0] pl_acelite_fpd3_awprot,
input [3:0] pl_acelite_fpd3_awqos,
input [2:0] pl_acelite_fpd3_awsize,
input [3:0] pl_acelite_fpd3_awsnoop,
input [4:0] pl_acelite_fpd3_awstashlpid,
input pl_acelite_fpd3_awstashlpidchk,
input pl_acelite_fpd3_awstashlpiden,
input [10:0] pl_acelite_fpd3_awstashnid,
input pl_acelite_fpd3_awstashnidchk,
input pl_acelite_fpd3_awstashniden,
input [11:0] pl_acelite_fpd3_awuser,
input [1:0] pl_acelite_fpd3_awuserchk,
input pl_acelite_fpd3_awvalid,
input pl_acelite_fpd3_awvalidchk,
input pl_acelite_fpd3_bready,
input pl_acelite_fpd3_breadychk,
input pl_acelite_fpd3_rready,
input pl_acelite_fpd3_rreadychk,
input [C_PL_AXI_FPD3_DATA_WIDTH-1:0] pl_acelite_fpd3_wdata,
input [31:0] pl_acelite_fpd3_wdatachk,
input pl_acelite_fpd3_wlast,
input pl_acelite_fpd3_wlastchk,
input [(C_PL_AXI_FPD3_DATA_WIDTH/8)-1:0] pl_acelite_fpd3_wstrb,
input [3:0] pl_acelite_fpd3_wstrbchk,
input pl_acelite_fpd3_wvalid,
input pl_acelite_fpd3_wvalidchk,
//input [3:0] pl_acelite_fpd3_arsnoop,
//input [3:0] pl_acelite_fpd3_awsnoop,
//input [1:0] pl_acelite_fpd3_ardomain,
//input [1:0] pl_acelite_fpd3_awdomain,
//input [4:0] pl_acelite_fpd3_awstashlpid,
//input pl_acelite_fpd3_awstashlpidchk,
//input pl_acelite_fpd3_awstashlpiden,
//input [10:0] pl_acelite_fpd3_awstashnid,
//input pl_acelite_fpd3_awstashnidchk,
//input pl_acelite_fpd3_awstashniden,
input pl_acelite_fpd3_rclk,
input pl_acelite_fpd3_wclk,
input pl_acelite_fpd3_aclk,

output [58:0] pl_chi_fpd_rxrspflit,
output [7:0] pl_chi_fpd_rxrspflit_chk,
output pl_chi_fpd_rxrspflitpend,
output pl_chi_fpd_rxrspflitpend_chk,
output pl_chi_fpd_rxrspflitv,
output pl_chi_fpd_rxrspflitv_chk,
output pl_chi_fpd_txlinkactiveack,
output pl_chi_fpd_txlinkactiveack_chk,
output [652:0] pl_chi_fpd_rxdatflit,
output [81:0] pl_chi_fpd_rxdatflit_chk,
output pl_chi_fpd_rxdatflitpend,
output pl_chi_fpd_rxdatflitpend_chk,
output pl_chi_fpd_rxdatflitv,
output pl_chi_fpd_rxdatflitv_chk,
output pl_chi_fpd_txreqlcrdv,
output pl_chi_fpd_txreqlcrdv_chk,
output pl_chi_fpd_rxlinkactivereq,
output pl_chi_fpd_rxlinkactivereq_chk,
output [95:0] pl_chi_fpd_rxsnpflit,
output [11:0] pl_chi_fpd_rxsnpflit_chk,
output pl_chi_fpd_rxsnpflitpend,
output pl_chi_fpd_rxsnpflitpend_chk,
output pl_chi_fpd_rxsnpflitv,
output pl_chi_fpd_rxsnpflitv_chk,
output pl_chi_fpd_txrsplcrdv,
output pl_chi_fpd_txrsplcrdv_chk,
output pl_chi_fpd_rxsactive,
output pl_chi_fpd_rxsactive_chk,
output pl_chi_fpd_syscoack,
output pl_chi_fpd_syscoack_chk,
output pl_chi_fpd_txdatlcrdv,
output pl_chi_fpd_txdatlcrdv_chk,
input pl_chi_fpd_rxrsplcrdv,
input pl_chi_fpd_rxrsplcrdv_chk,
input pl_chi_fpd_txlinkactivereq,
input pl_chi_fpd_txlinkactivereq_chk,
input pl_chi_fpd_txsactive,
input pl_chi_fpd_txsactive_chk,
input pl_chi_fpd_rxdatlcrdv,
input pl_chi_fpd_rxdatlcrdv_chk,
input [144:0] pl_chi_fpd_txreqflit,
input [18:0] pl_chi_fpd_txreqflit_chk,
input pl_chi_fpd_txreqflitpend,
input pl_chi_fpd_txreqflitpend_chk,
input pl_chi_fpd_txreqflitv,
input pl_chi_fpd_txreqflitv_chk,
input pl_chi_fpd_rxlinkactiveack,
input pl_chi_fpd_rxlinkactiveack_chk,
input pl_chi_fpd_rxsnplcrdv,
input pl_chi_fpd_rxsnplcrdv_chk,
input [58:0] pl_chi_fpd_txrspflit,
input [7:0] pl_chi_fpd_txrspflit_chk,
input pl_chi_fpd_txrspflitpend,
input pl_chi_fpd_txrspflitpend_chk,
input pl_chi_fpd_txrspflitv,
input pl_chi_fpd_txrspflitv_chk,
input pl_chi_fpd_syscoreq,
input pl_chi_fpd_syscoreq_chk,
input [652:0] pl_chi_fpd_txdatflit,
input [81:0] pl_chi_fpd_txdatflit_chk,
input pl_chi_fpd_txdatflitpend,
input pl_chi_fpd_txdatflitpend_chk,
input pl_chi_fpd_txdatflitv,
input pl_chi_fpd_txdatflitv_chk,
input pl_chi_fpd_clk

  );

wire [5:0] pmc_pl_ref_clk;
wire gem0_mdio_t_tmp;
wire gem1_mdio_t_tmp;
wire [C_LPD_EMIO_GPIO0_WIDTH-1:0] lpd_gpio0_tn_temp;
wire [C_LPD_EMIO_GPIO1_WIDTH-1:0] lpd_gpio1_tn_temp;
wire ps_lpx_afifm_coh_disable;

wire [C_PMC_EMIO_GPIO_WIDTH-1:0] emio_pmc_gpio_oen_temp;
wire [C_PMC_EMIO_GPIO_WIDTH-1:0] emio_pmc_gpio_out_temp;
wire [C_PMC_EMIO_GPIO_WIDTH-1:0] emio_pmc_gpio_in_temp;

//PS_DTI0
wire dtidn0_tready_temp;
wire dtidn0_treadychk_temp;
wire [159:0] dtiup0_tdata_temp;
wire [159:0] dtiup0_tdatachk_temp;
wire [4:0] dtiup0_tdest_temp;
wire [4:0] dtiup0_tdestchk_temp;
wire [19:0] dtiup0_tkeep_temp;
wire [19:0] dtiup0_tkeepchk_temp;
wire dtiup0_tlast_temp;
wire dtiup0_tlastchk_temp;
wire dtiup0_tvalid_temp;
wire dtiup0_tvalidchk_temp;
wire dtiup0_twakeup_temp;
wire dtiup0_twakeupchk_temp;
wire [159:0] dtidn0_tdata_temp;
wire [159:0] dtidn0_tdatachk_temp;
wire [4:0] dtidn0_tid_temp;
wire [4:0] dtidn0_tidchk_temp;
wire [19:0] dtidn0_tkeep_temp;
wire [19:0] dtidn0_tkeepchk_temp;
wire dtidn0_tlast_temp;
wire dtidn0_tlastchk_temp;
wire dtidn0_tvalid_temp;
wire dtidn0_tvalidchk_temp;
wire dtidn0_twakeup_temp;
wire dtidn0_twakeupchk_temp;
wire dtiup0_tready_temp;
wire dtiup0_treadychk_temp;
wire xdti0_clk_temp;

//PMC_PL_GPO
wire [C_PMC_GPO_WIDTH-1:0] pmc_pl_gpo_temp;

//PS_DTI1
wire dtidn1_tready_temp;
wire dtidn1_treadychk_temp;
wire [159:0] dtiup1_tdata_temp;
wire [159:0] dtiup1_tdatachk_temp;
wire [4:0] dtiup1_tdest_temp;
wire [4:0] dtiup1_tdestchk_temp;
wire [19:0] dtiup1_tkeep_temp;
wire [19:0] dtiup1_tkeepchk_temp;
wire dtiup1_tlast_temp;
wire dtiup1_tlastchk_temp;
wire dtiup1_tvalid_temp;
wire dtiup1_tvalidchk_temp;
wire dtiup1_twakeup_temp;
wire dtiup1_twakeupchk_temp;
wire [159:0] dtidn1_tdata_temp;
wire [159:0] dtidn1_tdatachk_temp;
wire [4:0] dtidn1_tid_temp;
wire [4:0] dtidn1_tidchk_temp;
wire [19:0] dtidn1_tkeep_temp;
wire [19:0] dtidn1_tkeepchk_temp;
wire dtidn1_tlast_temp;
wire dtidn1_tlastchk_temp;
wire dtidn1_tvalid_temp;
wire dtidn1_tvalidchk_temp;
wire dtidn1_twakeup_temp;
wire dtidn1_twakeupchk_temp;
wire dtiup1_tready_temp;
wire dtiup1_treadychk_temp;
wire xdti1_clk_temp;

wire [95:0] ps_pl_irq_fpd;
wire [139:0] ps_pl_irq_lpd;
wire [39:0] ps_pl_irq_pmc;
wire [23:0] pl_ps_irq_lpd_i;
wire [7:0] pl_ps_irq_fpd_i;
wire [15:0] pl_ps_spare_irq_i;

wire [5:0] lpdrclkclk;

wire [7:0] sdio_data_oe_t;
wire [7:0] sdio_data_out_t;
wire [7:0] emmc_data_oe_t;
wire [7:0] emmc_data_out_t;

wire i2c0_scl_tn_temp;
wire i2c0_scl_o_temp;
wire i2c0_scl_i_temp;

wire i2c0_sda_tn_temp;
wire i2c0_sda_o_temp;
wire i2c0_sda_i_temp;

wire i2c1_scl_tn_temp;
wire i2c1_scl_o_temp;
wire i2c1_scl_i_temp;

wire i2c1_sda_tn_temp;
wire i2c1_sda_o_temp;
wire i2c1_sda_i_temp;

wire i2c2_scl_tn_temp;
wire i2c2_scl_o_temp;
wire i2c2_scl_i_temp;

wire i2c2_sda_tn_temp;
wire i2c2_sda_o_temp;
wire i2c2_sda_i_temp;

wire i2c3_scl_tn_temp;
wire i2c3_scl_o_temp;
wire i2c3_scl_i_temp;

wire i2c3_sda_tn_temp;
wire i2c3_sda_o_temp;
wire i2c3_sda_i_temp;

wire i2c4_scl_tn_temp;
wire i2c4_scl_o_temp;
wire i2c4_scl_i_temp;

wire i2c4_sda_tn_temp;
wire i2c4_sda_o_temp;
wire i2c4_sda_i_temp;

wire i2c5_scl_tn_temp;
wire i2c5_scl_o_temp;
wire i2c5_scl_i_temp;

wire i2c5_sda_tn_temp;
wire i2c5_sda_o_temp;
wire i2c5_sda_i_temp;

wire i2c6_scl_tn_temp;
wire i2c6_scl_o_temp;
wire i2c6_scl_i_temp;

wire i2c6_sda_tn_temp;
wire i2c6_sda_o_temp;
wire i2c6_sda_i_temp;

wire i2c7_scl_tn_temp;
wire i2c7_scl_o_temp;
wire i2c7_scl_i_temp;

wire i2c7_sda_tn_temp;
wire i2c7_sda_o_temp;
wire i2c7_sda_i_temp;

wire [3:0] usr_capture_i;
wire [3:0] usr_drck_i;
wire [3:0] usr_reset_i;
wire [3:0] usr_runtest_i;
wire [3:0] usr_sel_i;
wire [3:0] usr_shift_i;
wire [3:0] usr_tck_i;
wire [3:0] usr_tdi_i;
wire [3:0] usr_tms_i;
wire [3:0] usr_update_i;
wire [3:0] usr_tdo_i;


wire pl_axi_fpd1_rclk_temp;
wire pl_axi_fpd1_wclk_temp;

wire pl_axi_fpd0_rclk_temp;
wire pl_axi_fpd0_wclk_temp;
wire pl_axi_fpd2_rclk_temp;
wire pl_axi_fpd2_wclk_temp;
wire pl_axi_fpd3_rclk_temp;
wire pl_axi_fpd3_wclk_temp;

wire pl_axi_fpd0_arready_temp;
wire pl_axi_fpd0_arreadychk_temp;
wire pl_axi_fpd0_awready_temp;
wire pl_axi_fpd0_awreadychk_temp;
wire [10:0] pl_axi_fpd0_bid_temp;
wire [1:0] pl_axi_fpd0_bidchk_temp;
wire [1:0] pl_axi_fpd0_bresp_temp;
wire pl_axi_fpd0_brespchk_temp;
wire pl_axi_fpd0_bvalid_temp;
wire pl_axi_fpd0_bvalidchk_temp;
wire [C_PL_AXI_FPD0_DATA_WIDTH-1:0] pl_axi_fpd0_rdata_temp;
wire [31:0] pl_axi_fpd0_rdatachk_temp;
wire [10:0] pl_axi_fpd0_rid_temp;
wire [1:0] pl_axi_fpd0_ridchk_temp;
wire pl_axi_fpd0_rlast_temp;
wire pl_axi_fpd0_rlastchk_temp;
wire [1:0] pl_axi_fpd0_rresp_temp;
wire pl_axi_fpd0_rrespchk_temp;
wire pl_axi_fpd0_rvalid_temp;
wire pl_axi_fpd0_rvalidchk_temp;
wire pl_axi_fpd0_wready_temp;
wire pl_axi_fpd0_wreadychk_temp;
wire [3:0] pl_axi_fpd0_racount_temp;
wire pl_axi_fpd0_racountchk_temp;
wire [3:0] pl_axi_fpd0_rcount_temp;
wire pl_axi_fpd0_rcountchk_temp;
wire [3:0] pl_axi_fpd0_wacount_temp;
wire pl_axi_fpd0_wacountchk_temp;
wire [6:0] pl_axi_fpd0_wcount_temp;
wire pl_axi_fpd0_wcountchk_temp;
wire [48:0] pl_axi_fpd0_araddr_temp;
wire [6:0] pl_axi_fpd0_araddrchk_temp;
wire [1:0] pl_axi_fpd0_arburst_temp;
wire [3:0] pl_axi_fpd0_arcache_temp;
wire pl_axi_fpd0_arctlchk0_temp;
wire pl_axi_fpd0_arctlchk1_temp;
wire pl_axi_fpd0_arctlchk2_temp;
wire [1:0] pl_axi_fpd0_ardomain_temp;
wire [10:0] pl_axi_fpd0_arid_temp;
wire [1:0] pl_axi_fpd0_aridchk_temp;
wire [7:0] pl_axi_fpd0_arlen_temp;
wire pl_axi_fpd0_arlenchk_temp;
wire pl_axi_fpd0_arlock_temp;
wire [2:0] pl_axi_fpd0_arprot_temp;
wire [3:0] pl_axi_fpd0_arqos_temp;
wire [2:0] pl_axi_fpd0_arsize_temp;
wire [3:0] pl_axi_fpd0_arsnoop_temp;
wire [11:0] pl_axi_fpd0_aruser_temp;
wire [1:0] pl_axi_fpd0_aruserchk_temp;
wire pl_axi_fpd0_arvalid_temp;
wire pl_axi_fpd0_arvalidchk_temp;
wire [48:0] pl_axi_fpd0_awaddr_temp;
wire [6:0] pl_axi_fpd0_awaddrchk_temp;
wire pl_axi_fpd0_awakeup_temp;
wire pl_axi_fpd0_awakeupchk_temp;
wire [1:0] pl_axi_fpd0_awburst_temp;
wire [3:0] pl_axi_fpd0_awcache_temp;
wire pl_axi_fpd0_awctlchk0_temp;
wire pl_axi_fpd0_awctlchk1_temp;
wire pl_axi_fpd0_awctlchk2_temp;
wire [1:0] pl_axi_fpd0_awdomain_temp;
wire [10:0] pl_axi_fpd0_awid_temp;
wire [1:0] pl_axi_fpd0_awidchk_temp;
wire [7:0] pl_axi_fpd0_awlen_temp;
wire pl_axi_fpd0_awlenchk_temp;
wire pl_axi_fpd0_awlock_temp;
wire [2:0] pl_axi_fpd0_awprot_temp;
wire [3:0] pl_axi_fpd0_awqos_temp;
wire [2:0] pl_axi_fpd0_awsize_temp;
wire [3:0] pl_axi_fpd0_awsnoop_temp;
wire [4:0] pl_axi_fpd0_awstashlpid_temp;
wire pl_axi_fpd0_awstashlpidchk_temp;
wire pl_axi_fpd0_awstashlpiden_temp;
wire [10:0] pl_axi_fpd0_awstashnid_temp;
wire pl_axi_fpd0_awstashnidchk_temp;
wire pl_axi_fpd0_awstashniden_temp;
wire [11:0] pl_axi_fpd0_awuser_temp;
wire [1:0] pl_axi_fpd0_awuserchk_temp;
wire pl_axi_fpd0_awvalid_temp;
wire pl_axi_fpd0_awvalidchk_temp;
wire pl_axi_fpd0_bready_temp;
wire pl_axi_fpd0_breadychk_temp;
wire pl_axi_fpd0_rready_temp;
wire pl_axi_fpd0_rreadychk_temp;
wire [C_PL_AXI_FPD0_DATA_WIDTH-1:0] pl_axi_fpd0_wdata_temp;
wire [31:0] pl_axi_fpd0_wdatachk_temp;
wire pl_axi_fpd0_wlast_temp;
wire pl_axi_fpd0_wlastchk_temp;
wire [(C_PL_AXI_FPD0_DATA_WIDTH/8)-1:0] pl_axi_fpd0_wstrb_temp;
wire [3:0] pl_axi_fpd0_wstrbchk_temp;
wire pl_axi_fpd0_wvalid_temp;
wire pl_axi_fpd0_wvalidchk_temp;

wire pl_axi_fpd1_arready_temp;
wire pl_axi_fpd1_arreadychk_temp;
wire pl_axi_fpd1_awready_temp;
wire pl_axi_fpd1_awreadychk_temp;
wire [10:0] pl_axi_fpd1_bid_temp;
wire [1:0] pl_axi_fpd1_bidchk_temp;
wire [1:0] pl_axi_fpd1_bresp_temp;
wire pl_axi_fpd1_brespchk_temp;
wire pl_axi_fpd1_bvalid_temp;
wire pl_axi_fpd1_bvalidchk_temp;
wire [C_PL_AXI_FPD1_DATA_WIDTH-1:0] pl_axi_fpd1_rdata_temp;
wire [31:0] pl_axi_fpd1_rdatachk_temp;
wire [10:0] pl_axi_fpd1_rid_temp;
wire [1:0] pl_axi_fpd1_ridchk_temp;
wire pl_axi_fpd1_rlast_temp;
wire pl_axi_fpd1_rlastchk_temp;
wire [1:0] pl_axi_fpd1_rresp_temp;
wire pl_axi_fpd1_rrespchk_temp;
wire pl_axi_fpd1_rvalid_temp;
wire pl_axi_fpd1_rvalidchk_temp;
wire pl_axi_fpd1_wready_temp;
wire pl_axi_fpd1_wreadychk_temp;
wire [3:0] pl_axi_fpd1_racount_temp;
wire pl_axi_fpd1_racountchk_temp;
wire [3:0] pl_axi_fpd1_rcount_temp;
wire pl_axi_fpd1_rcountchk_temp;
wire [3:0] pl_axi_fpd1_wacount_temp;
wire pl_axi_fpd1_wacountchk_temp;
wire [6:0] pl_axi_fpd1_wcount_temp;
wire pl_axi_fpd1_wcountchk_temp;
wire [48:0] pl_axi_fpd1_araddr_temp;
wire [6:0] pl_axi_fpd1_araddrchk_temp;
wire [1:0] pl_axi_fpd1_arburst_temp;
wire [3:0] pl_axi_fpd1_arcache_temp;
wire pl_axi_fpd1_arctlchk0_temp;
wire pl_axi_fpd1_arctlchk1_temp;
wire pl_axi_fpd1_arctlchk2_temp;
wire [1:0] pl_axi_fpd1_ardomain_temp;
wire [10:0] pl_axi_fpd1_arid_temp;
wire [1:0] pl_axi_fpd1_aridchk_temp;
wire [7:0] pl_axi_fpd1_arlen_temp;
wire pl_axi_fpd1_arlenchk_temp;
wire pl_axi_fpd1_arlock_temp;
wire [2:0] pl_axi_fpd1_arprot_temp;
wire [3:0] pl_axi_fpd1_arqos_temp;
wire [2:0] pl_axi_fpd1_arsize_temp;
wire [3:0] pl_axi_fpd1_arsnoop_temp;
wire [11:0] pl_axi_fpd1_aruser_temp;
wire [1:0] pl_axi_fpd1_aruserchk_temp;
wire pl_axi_fpd1_arvalid_temp;
wire pl_axi_fpd1_arvalidchk_temp;
wire [48:0] pl_axi_fpd1_awaddr_temp;
wire [6:0] pl_axi_fpd1_awaddrchk_temp;
wire pl_axi_fpd1_awakeup_temp;
wire pl_axi_fpd1_awakeupchk_temp;
wire [1:0] pl_axi_fpd1_awburst_temp;
wire [3:0] pl_axi_fpd1_awcache_temp;
wire pl_axi_fpd1_awctlchk0_temp;
wire pl_axi_fpd1_awctlchk1_temp;
wire pl_axi_fpd1_awctlchk2_temp;
wire [1:0] pl_axi_fpd1_awdomain_temp;
wire [10:0] pl_axi_fpd1_awid_temp;
wire [1:0] pl_axi_fpd1_awidchk_temp;
wire [7:0] pl_axi_fpd1_awlen_temp;
wire pl_axi_fpd1_awlenchk_temp;
wire pl_axi_fpd1_awlock_temp;
wire [2:0] pl_axi_fpd1_awprot_temp;
wire [3:0] pl_axi_fpd1_awqos_temp;
wire [2:0] pl_axi_fpd1_awsize_temp;
wire [3:0] pl_axi_fpd1_awsnoop_temp;
wire [4:0] pl_axi_fpd1_awstashlpid_temp;
wire pl_axi_fpd1_awstashlpidchk_temp;
wire pl_axi_fpd1_awstashlpiden_temp;
wire [10:0] pl_axi_fpd1_awstashnid_temp;
wire pl_axi_fpd1_awstashnidchk_temp;
wire pl_axi_fpd1_awstashniden_temp;
wire [11:0] pl_axi_fpd1_awuser_temp;
wire [1:0] pl_axi_fpd1_awuserchk_temp;
wire pl_axi_fpd1_awvalid_temp;
wire pl_axi_fpd1_awvalidchk_temp;
wire pl_axi_fpd1_bready_temp;
wire pl_axi_fpd1_breadychk_temp;
wire pl_axi_fpd1_rready_temp;
wire pl_axi_fpd1_rreadychk_temp;
wire [C_PL_AXI_FPD1_DATA_WIDTH-1:0] pl_axi_fpd1_wdata_temp;
wire [31:0] pl_axi_fpd1_wdatachk_temp;
wire pl_axi_fpd1_wlast_temp;
wire pl_axi_fpd1_wlastchk_temp;
wire [(C_PL_AXI_FPD1_DATA_WIDTH/8)-1:0] pl_axi_fpd1_wstrb_temp;
wire [3:0] pl_axi_fpd1_wstrbchk_temp;
wire pl_axi_fpd1_wvalid_temp;
wire pl_axi_fpd1_wvalidchk_temp;

wire pl_axi_fpd2_arready_temp;
wire pl_axi_fpd2_arreadychk_temp;
wire pl_axi_fpd2_awready_temp;
wire pl_axi_fpd2_awreadychk_temp;
wire [10:0] pl_axi_fpd2_bid_temp;
wire [1:0] pl_axi_fpd2_bidchk_temp;
wire [1:0] pl_axi_fpd2_bresp_temp;
wire pl_axi_fpd2_brespchk_temp;
wire pl_axi_fpd2_bvalid_temp;
wire pl_axi_fpd2_bvalidchk_temp;
wire [C_PL_AXI_FPD2_DATA_WIDTH-1:0] pl_axi_fpd2_rdata_temp;
wire [31:0] pl_axi_fpd2_rdatachk_temp;
wire [10:0] pl_axi_fpd2_rid_temp;
wire [1:0] pl_axi_fpd2_ridchk_temp;
wire pl_axi_fpd2_rlast_temp;
wire pl_axi_fpd2_rlastchk_temp;
wire [1:0] pl_axi_fpd2_rresp_temp;
wire pl_axi_fpd2_rrespchk_temp;
wire pl_axi_fpd2_rvalid_temp;
wire pl_axi_fpd2_rvalidchk_temp;
wire pl_axi_fpd2_wready_temp;
wire pl_axi_fpd2_wreadychk_temp;
wire [3:0] pl_axi_fpd2_racount_temp;
wire pl_axi_fpd2_racountchk_temp;
wire [3:0] pl_axi_fpd2_rcount_temp;
wire pl_axi_fpd2_rcountchk_temp;
wire [3:0] pl_axi_fpd2_wacount_temp;
wire pl_axi_fpd2_wacountchk_temp;
wire [6:0] pl_axi_fpd2_wcount_temp;
wire pl_axi_fpd2_wcountchk_temp;
wire [48:0] pl_axi_fpd2_araddr_temp;
wire [6:0] pl_axi_fpd2_araddrchk_temp;
wire [1:0] pl_axi_fpd2_arburst_temp;
wire [3:0] pl_axi_fpd2_arcache_temp;
wire pl_axi_fpd2_arctlchk0_temp;
wire pl_axi_fpd2_arctlchk1_temp;
wire pl_axi_fpd2_arctlchk2_temp;
wire [1:0] pl_axi_fpd2_ardomain_temp;
wire [10:0] pl_axi_fpd2_arid_temp;
wire [1:0] pl_axi_fpd2_aridchk_temp;
wire [7:0] pl_axi_fpd2_arlen_temp;
wire pl_axi_fpd2_arlenchk_temp;
wire pl_axi_fpd2_arlock_temp;
wire [2:0] pl_axi_fpd2_arprot_temp;
wire [3:0] pl_axi_fpd2_arqos_temp;
wire [2:0] pl_axi_fpd2_arsize_temp;
wire [3:0] pl_axi_fpd2_arsnoop_temp;
wire [11:0] pl_axi_fpd2_aruser_temp;
wire [1:0] pl_axi_fpd2_aruserchk_temp;
wire pl_axi_fpd2_arvalid_temp;
wire pl_axi_fpd2_arvalidchk_temp;
wire [48:0] pl_axi_fpd2_awaddr_temp;
wire [6:0] pl_axi_fpd2_awaddrchk_temp;
wire pl_axi_fpd2_awakeup_temp;
wire pl_axi_fpd2_awakeupchk_temp;
wire [1:0] pl_axi_fpd2_awburst_temp;
wire [3:0] pl_axi_fpd2_awcache_temp;
wire pl_axi_fpd2_awctlchk0_temp;
wire pl_axi_fpd2_awctlchk1_temp;
wire pl_axi_fpd2_awctlchk2_temp;
wire [1:0] pl_axi_fpd2_awdomain_temp;
wire [10:0] pl_axi_fpd2_awid_temp;
wire [1:0] pl_axi_fpd2_awidchk_temp;
wire [7:0] pl_axi_fpd2_awlen_temp;
wire pl_axi_fpd2_awlenchk_temp;
wire pl_axi_fpd2_awlock_temp;
wire [2:0] pl_axi_fpd2_awprot_temp;
wire [3:0] pl_axi_fpd2_awqos_temp;
wire [2:0] pl_axi_fpd2_awsize_temp;
wire [3:0] pl_axi_fpd2_awsnoop_temp;
wire [4:0] pl_axi_fpd2_awstashlpid_temp;
wire pl_axi_fpd2_awstashlpidchk_temp;
wire pl_axi_fpd2_awstashlpiden_temp;
wire [10:0] pl_axi_fpd2_awstashnid_temp;
wire pl_axi_fpd2_awstashnidchk_temp;
wire pl_axi_fpd2_awstashniden_temp;
wire [11:0] pl_axi_fpd2_awuser_temp;
wire [1:0] pl_axi_fpd2_awuserchk_temp;
wire pl_axi_fpd2_awvalid_temp;
wire pl_axi_fpd2_awvalidchk_temp;
wire pl_axi_fpd2_bready_temp;
wire pl_axi_fpd2_breadychk_temp;
wire pl_axi_fpd2_rready_temp;
wire pl_axi_fpd2_rreadychk_temp;
wire [C_PL_AXI_FPD2_DATA_WIDTH-1:0] pl_axi_fpd2_wdata_temp;
wire [31:0] pl_axi_fpd2_wdatachk_temp;
wire pl_axi_fpd2_wlast_temp;
wire pl_axi_fpd2_wlastchk_temp;
wire [(C_PL_AXI_FPD2_DATA_WIDTH/8)-1:0] pl_axi_fpd2_wstrb_temp;
wire [3:0] pl_axi_fpd2_wstrbchk_temp;
wire pl_axi_fpd2_wvalid_temp;
wire pl_axi_fpd2_wvalidchk_temp;

wire pl_axi_fpd3_arready_temp;
wire pl_axi_fpd3_arreadychk_temp;
wire pl_axi_fpd3_awready_temp;
wire pl_axi_fpd3_awreadychk_temp;
wire [10:0] pl_axi_fpd3_bid_temp;
wire [1:0] pl_axi_fpd3_bidchk_temp;
wire [1:0] pl_axi_fpd3_bresp_temp;
wire pl_axi_fpd3_brespchk_temp;
wire pl_axi_fpd3_bvalid_temp;
wire pl_axi_fpd3_bvalidchk_temp;
wire [C_PL_AXI_FPD3_DATA_WIDTH-1:0] pl_axi_fpd3_rdata_temp;
wire [31:0] pl_axi_fpd3_rdatachk_temp;
wire [10:0] pl_axi_fpd3_rid_temp;
wire [1:0] pl_axi_fpd3_ridchk_temp;
wire pl_axi_fpd3_rlast_temp;
wire pl_axi_fpd3_rlastchk_temp;
wire [1:0] pl_axi_fpd3_rresp_temp;
wire pl_axi_fpd3_rrespchk_temp;
wire pl_axi_fpd3_rvalid_temp;
wire pl_axi_fpd3_rvalidchk_temp;
wire pl_axi_fpd3_wready_temp;
wire pl_axi_fpd3_wreadychk_temp;
wire [3:0] pl_axi_fpd3_racount_temp;
wire pl_axi_fpd3_racountchk_temp;
wire [3:0] pl_axi_fpd3_rcount_temp;
wire pl_axi_fpd3_rcountchk_temp;
wire [3:0] pl_axi_fpd3_wacount_temp;
wire pl_axi_fpd3_wacountchk_temp;
wire [6:0] pl_axi_fpd3_wcount_temp;
wire pl_axi_fpd3_wcountchk_temp;
wire [48:0] pl_axi_fpd3_araddr_temp;
wire [6:0] pl_axi_fpd3_araddrchk_temp;
wire [1:0] pl_axi_fpd3_arburst_temp;
wire [3:0] pl_axi_fpd3_arcache_temp;
wire pl_axi_fpd3_arctlchk0_temp;
wire pl_axi_fpd3_arctlchk1_temp;
wire pl_axi_fpd3_arctlchk2_temp;
wire [1:0] pl_axi_fpd3_ardomain_temp;
wire [10:0] pl_axi_fpd3_arid_temp;
wire [1:0] pl_axi_fpd3_aridchk_temp;
wire [7:0] pl_axi_fpd3_arlen_temp;
wire pl_axi_fpd3_arlenchk_temp;
wire pl_axi_fpd3_arlock_temp;
wire [2:0] pl_axi_fpd3_arprot_temp;
wire [3:0] pl_axi_fpd3_arqos_temp;
wire [2:0] pl_axi_fpd3_arsize_temp;
wire [3:0] pl_axi_fpd3_arsnoop_temp;
wire [11:0] pl_axi_fpd3_aruser_temp;
wire [1:0] pl_axi_fpd3_aruserchk_temp;
wire pl_axi_fpd3_arvalid_temp;
wire pl_axi_fpd3_arvalidchk_temp;
wire [48:0] pl_axi_fpd3_awaddr_temp;
wire [6:0] pl_axi_fpd3_awaddrchk_temp;
wire pl_axi_fpd3_awakeup_temp;
wire pl_axi_fpd3_awakeupchk_temp;
wire [1:0] pl_axi_fpd3_awburst_temp;
wire [3:0] pl_axi_fpd3_awcache_temp;
wire pl_axi_fpd3_awctlchk0_temp;
wire pl_axi_fpd3_awctlchk1_temp;
wire pl_axi_fpd3_awctlchk2_temp;
wire [1:0] pl_axi_fpd3_awdomain_temp;
wire [10:0] pl_axi_fpd3_awid_temp;
wire [1:0] pl_axi_fpd3_awidchk_temp;
wire [7:0] pl_axi_fpd3_awlen_temp;
wire pl_axi_fpd3_awlenchk_temp;
wire pl_axi_fpd3_awlock_temp;
wire [2:0] pl_axi_fpd3_awprot_temp;
wire [3:0] pl_axi_fpd3_awqos_temp;
wire [2:0] pl_axi_fpd3_awsize_temp;
wire [3:0] pl_axi_fpd3_awsnoop_temp;
wire [4:0] pl_axi_fpd3_awstashlpid_temp;
wire pl_axi_fpd3_awstashlpidchk_temp;
wire pl_axi_fpd3_awstashlpiden_temp;
wire [10:0] pl_axi_fpd3_awstashnid_temp;
wire pl_axi_fpd3_awstashnidchk_temp;
wire pl_axi_fpd3_awstashniden_temp;
wire [11:0] pl_axi_fpd3_awuser_temp;
wire [1:0] pl_axi_fpd3_awuserchk_temp;
wire pl_axi_fpd3_awvalid_temp;
wire pl_axi_fpd3_awvalidchk_temp;
wire pl_axi_fpd3_bready_temp;
wire pl_axi_fpd3_breadychk_temp;
wire pl_axi_fpd3_rready_temp;
wire pl_axi_fpd3_rreadychk_temp;
wire [C_PL_AXI_FPD3_DATA_WIDTH-1:0] pl_axi_fpd3_wdata_temp;
wire [31:0] pl_axi_fpd3_wdatachk_temp;
wire pl_axi_fpd3_wlast_temp;
wire pl_axi_fpd3_wlastchk_temp;
wire [(C_PL_AXI_FPD3_DATA_WIDTH/8)-1:0] pl_axi_fpd3_wstrb_temp;
wire [3:0] pl_axi_fpd3_wstrbchk_temp;
wire pl_axi_fpd3_wvalid_temp;
wire pl_axi_fpd3_wvalidchk_temp;

wire [3:0] pl_acelite_fpd0_arsnoop_temp;
wire [3:0] pl_acelite_fpd0_awsnoop_temp;
wire [1:0] pl_acelite_fpd0_ardomain_temp;
wire [1:0] pl_acelite_fpd0_awdomain_temp;
wire [4:0] pl_acelite_fpd0_awstashlpid_temp;
wire pl_acelite_fpd0_awstashlpidchk_temp;
wire pl_acelite_fpd0_awstashlpiden_temp;
wire [10:0] pl_acelite_fpd0_awstashnid_temp;
wire pl_acelite_fpd0_awstashnidchk_temp;
wire pl_acelite_fpd0_awstashniden_temp;


wire [3:0] pl_acelite_fpd1_arsnoop_temp;
wire [3:0] pl_acelite_fpd1_awsnoop_temp;
wire [1:0] pl_acelite_fpd1_ardomain_temp;
wire [1:0] pl_acelite_fpd1_awdomain_temp;
wire [4:0] pl_acelite_fpd1_awstashlpid_temp;
wire pl_acelite_fpd1_awstashlpidchk_temp;
wire pl_acelite_fpd1_awstashlpiden_temp;
wire [10:0] pl_acelite_fpd1_awstashnid_temp;
wire pl_acelite_fpd1_awstashnidchk_temp;
wire pl_acelite_fpd1_awstashniden_temp;


wire [3:0] pl_acelite_fpd2_arsnoop_temp;
wire [3:0] pl_acelite_fpd2_awsnoop_temp;
wire [1:0] pl_acelite_fpd2_ardomain_temp;
wire [1:0] pl_acelite_fpd2_awdomain_temp;
wire [4:0] pl_acelite_fpd2_awstashlpid_temp;
wire pl_acelite_fpd2_awstashlpidchk_temp;
wire pl_acelite_fpd2_awstashlpiden_temp;
wire [10:0] pl_acelite_fpd2_awstashnid_temp;
wire pl_acelite_fpd2_awstashnidchk_temp;
wire pl_acelite_fpd2_awstashniden_temp;

wire [3:0] pl_acelite_fpd3_arsnoop_temp;
wire [3:0] pl_acelite_fpd3_awsnoop_temp;
wire [1:0] pl_acelite_fpd3_ardomain_temp;
wire [1:0] pl_acelite_fpd3_awdomain_temp;
wire [4:0] pl_acelite_fpd3_awstashlpid_temp;
wire pl_acelite_fpd3_awstashlpidchk_temp;
wire pl_acelite_fpd3_awstashlpiden_temp;
wire [10:0] pl_acelite_fpd3_awstashnid_temp;
wire pl_acelite_fpd3_awstashnidchk_temp;
wire pl_acelite_fpd3_awstashniden_temp;


wire pl_axi_lpd_rclk_temp;
wire pl_axi_lpd_wclk_temp;

wire [1:0] gem0_tsu_inc_ctrl_wire;
wire [1:0] gem1_tsu_inc_ctrl_wire;

  wire ps_pl_trace_ctl_i;
  wire [C_PS_TRACE_WIDTH-1:0] ps_pl_trace_data_i;

  wire rpu_a_intr_fiqn0_temp;
  wire rpu_a_intr_fiqn1_temp;
  wire rpu_b_intr_fiqn0_temp;
  wire rpu_b_intr_fiqn1_temp;
  wire rpu_a_intr_irqn0_temp;
  wire rpu_a_intr_irqn1_temp;
  wire rpu_b_intr_irqn0_temp;
  wire rpu_b_intr_irqn1_temp;
  wire rpu_c_intr_fiqn0_temp;
  wire rpu_c_intr_fiqn1_temp;
  wire rpu_d_intr_fiqn0_temp;
  wire rpu_d_intr_fiqn1_temp;
  wire rpu_c_intr_irqn0_temp;
  wire rpu_c_intr_irqn1_temp;
  wire rpu_d_intr_irqn0_temp;
  wire rpu_d_intr_irqn1_temp;
  wire rpu_e_intr_fiqn0_temp;
  wire rpu_e_intr_irqn0_temp;
  wire rpu_e_intr_fiqn1_temp;
  wire rpu_e_intr_irqn1_temp;

wire captureclk_temp; 
wire captureb_temp;
wire usrgsrb_temp;
wire usrgtsb_temp;

  wire [7:0] pl_2_adma_cvld_i;
  wire [7:0] pl_2_adma_tack_i;
  wire [7:0] adma_2_pl_cack_i;
  wire [7:0] adma_2_pl_tvld_i;
  wire [7:0] adma_fci_clk_i;

  wire [7:0] pl_2_sdma_cvld_i;
  wire [7:0] pl_2_sdma_tack_i;
  wire [7:0] sdma_2_pl_cack_i;
  wire [7:0] sdma_2_pl_tvld_i;
  wire [7:0] sdma_fci_clk_i;
  wire [1:0] hsm_ref_clk;


  assign hsm0_ref_clk = hsm_ref_clk[0];
  assign hsm1_ref_clk = hsm_ref_clk[1];

  assign lpd_dma0_cack = adma_2_pl_cack_i[0];
  assign lpd_dma1_cack = adma_2_pl_cack_i[1];
  assign lpd_dma2_cack = adma_2_pl_cack_i[2];
  assign lpd_dma3_cack = adma_2_pl_cack_i[3];
  assign lpd_dma4_cack = adma_2_pl_cack_i[4];
  assign lpd_dma5_cack = adma_2_pl_cack_i[5];
  assign lpd_dma6_cack = adma_2_pl_cack_i[6];
  assign lpd_dma7_cack = adma_2_pl_cack_i[7];
  assign lpd_dma0_tvld = adma_2_pl_tvld_i[0];
  assign lpd_dma1_tvld = adma_2_pl_tvld_i[1];
  assign lpd_dma2_tvld = adma_2_pl_tvld_i[2];
  assign lpd_dma3_tvld = adma_2_pl_tvld_i[3];
  assign lpd_dma4_tvld = adma_2_pl_tvld_i[4];
  assign lpd_dma5_tvld = adma_2_pl_tvld_i[5];
  assign lpd_dma6_tvld = adma_2_pl_tvld_i[6];
  assign lpd_dma7_tvld = adma_2_pl_tvld_i[7];

  assign pl_2_adma_cvld_i[0] = lpd_dma0_cvld;
  assign pl_2_adma_cvld_i[1] = lpd_dma1_cvld;
  assign pl_2_adma_cvld_i[2] = lpd_dma2_cvld;
  assign pl_2_adma_cvld_i[3] = lpd_dma3_cvld;
  assign pl_2_adma_cvld_i[4] = lpd_dma4_cvld;
  assign pl_2_adma_cvld_i[5] = lpd_dma5_cvld;
  assign pl_2_adma_cvld_i[6] = lpd_dma6_cvld;
  assign pl_2_adma_cvld_i[7] = lpd_dma7_cvld;
  assign pl_2_adma_tack_i[0] = lpd_dma0_tack;
  assign pl_2_adma_tack_i[1] = lpd_dma1_tack;
  assign pl_2_adma_tack_i[2] = lpd_dma2_tack;
  assign pl_2_adma_tack_i[3] = lpd_dma3_tack;
  assign pl_2_adma_tack_i[4] = lpd_dma4_tack;
  assign pl_2_adma_tack_i[5] = lpd_dma5_tack;
  assign pl_2_adma_tack_i[6] = lpd_dma6_tack;
  assign pl_2_adma_tack_i[7] = lpd_dma7_tack;

  assign adma_fci_clk_i[0] = lpd_dma_clk0;
  assign adma_fci_clk_i[1] = lpd_dma_clk1;
  assign adma_fci_clk_i[2] = lpd_dma_clk2;
  assign adma_fci_clk_i[3] = lpd_dma_clk3;
  assign adma_fci_clk_i[4] = lpd_dma_clk4;
  assign adma_fci_clk_i[5] = lpd_dma_clk5;
  assign adma_fci_clk_i[6] = lpd_dma_clk6;
  assign adma_fci_clk_i[7] = lpd_dma_clk7;


  assign sdma0_cack = sdma_2_pl_cack_i[0];
  assign sdma1_cack = sdma_2_pl_cack_i[1];
  assign sdma2_cack = sdma_2_pl_cack_i[2];
  assign sdma3_cack = sdma_2_pl_cack_i[3];
  assign sdma4_cack = sdma_2_pl_cack_i[4];
  assign sdma5_cack = sdma_2_pl_cack_i[5];
  assign sdma6_cack = sdma_2_pl_cack_i[6];
  assign sdma7_cack = sdma_2_pl_cack_i[7];
  assign sdma0_tvld = sdma_2_pl_tvld_i[0];
  assign sdma1_tvld = sdma_2_pl_tvld_i[1];
  assign sdma2_tvld = sdma_2_pl_tvld_i[2];
  assign sdma3_tvld = sdma_2_pl_tvld_i[3];
  assign sdma4_tvld = sdma_2_pl_tvld_i[4];
  assign sdma5_tvld = sdma_2_pl_tvld_i[5];
  assign sdma6_tvld = sdma_2_pl_tvld_i[6];
  assign sdma7_tvld = sdma_2_pl_tvld_i[7];

  assign pl_2_sdma_cvld_i[0] = sdma0_cvld;
  assign pl_2_sdma_cvld_i[1] = sdma1_cvld;
  assign pl_2_sdma_cvld_i[2] = sdma2_cvld;
  assign pl_2_sdma_cvld_i[3] = sdma3_cvld;
  assign pl_2_sdma_cvld_i[4] = sdma4_cvld;
  assign pl_2_sdma_cvld_i[5] = sdma5_cvld;
  assign pl_2_sdma_cvld_i[6] = sdma6_cvld;
  assign pl_2_sdma_cvld_i[7] = sdma7_cvld;
  assign pl_2_sdma_tack_i[0] = sdma0_tack;
  assign pl_2_sdma_tack_i[1] = sdma1_tack;
  assign pl_2_sdma_tack_i[2] = sdma2_tack;
  assign pl_2_sdma_tack_i[3] = sdma3_tack;
  assign pl_2_sdma_tack_i[4] = sdma4_tack;
  assign pl_2_sdma_tack_i[5] = sdma5_tack;
  assign pl_2_sdma_tack_i[6] = sdma6_tack;
  assign pl_2_sdma_tack_i[7] = sdma7_tack;

  assign sdma_fci_clk_i[0] = sdma_clk0;
  assign sdma_fci_clk_i[1] = sdma_clk1;
  assign sdma_fci_clk_i[2] = sdma_clk2;
  assign sdma_fci_clk_i[3] = sdma_clk3;
  assign sdma_fci_clk_i[4] = sdma_clk4;
  assign sdma_fci_clk_i[5] = sdma_clk5;
  assign sdma_fci_clk_i[6] = sdma_clk6;
  assign sdma_fci_clk_i[7] = sdma_clk7;

  wire [1:0] pl_pspl_mmi_gem_tsu_inc_ctrl_temp;

  assign pl_pspl_mmi_gem_tsu_inc_ctrl_temp = 2'b11;

  wire [7:0] pmc_error_from_pl;
  assign pmc_error_from_pl[7:4] = {pl_error_pmc_3,pl_error_pmc_2,pl_error_pmc_1,pl_error_pmc_0};
  

  // PS to PL IINTERRUPT Mapping above
  localparam SPP_DEVICE = "xcvn3716";

  generate

    if ( (C_PMCPL_CLK0_BUF == "true")  | (C_PMCPL_CLK0_BUF == "TRUE") | (C_PMCPL_CLK0_BUF == 1) | (C_PMCPL_CLK0_BUF == 'b1) && ( SPP_DEVICE != "xcvu440") ) begin : buffer_pl_clk_0
      BUFG_PS #(.SIM_DEVICE(C_SIM_DEVICE) ) PL_CLK_0_BUFG (.I(pmc_pl_ref_clk[0]), .O(pl0_ref_clk));
    end
    else begin
      assign pl0_ref_clk = pmc_pl_ref_clk[0];
    end

    if ( (C_PMCPL_CLK1_BUF == "true")  | (C_PMCPL_CLK1_BUF == "TRUE") | (C_PMCPL_CLK1_BUF == 1) | (C_PMCPL_CLK1_BUF == 'b1) && ( SPP_DEVICE != "xcvu440") ) begin : buffer_pl_clk_1
      BUFG_PS #(.SIM_DEVICE(C_SIM_DEVICE) ) PL_CLK_1_BUFG (.I(pmc_pl_ref_clk[1]), .O(pl1_ref_clk));
    end
    else begin
      assign pl1_ref_clk = pmc_pl_ref_clk[1];
    end

    if ( (C_PMCPL_CLK2_BUF == "true")  | (C_PMCPL_CLK2_BUF == "TRUE") | (C_PMCPL_CLK2_BUF == 1) | (C_PMCPL_CLK2_BUF == 'b1) && ( SPP_DEVICE != "xcvu440")) begin : buffer_pl_clk_2
      BUFG_PS #(.SIM_DEVICE(C_SIM_DEVICE) ) PL_CLK_2_BUFG (.I(pmc_pl_ref_clk[2]), .O(pl2_ref_clk));
    end
    else begin
      assign pl2_ref_clk = pmc_pl_ref_clk[2];
    end

    if ( (C_PMCPL_CLK3_BUF == "true")  | (C_PMCPL_CLK3_BUF == "TRUE") | (C_PMCPL_CLK3_BUF == 1) | (C_PMCPL_CLK3_BUF == 'b1) && ( SPP_DEVICE != "xcvu440") ) begin : buffer_pl_clk_3
      BUFG_PS  #(.SIM_DEVICE(C_SIM_DEVICE) ) PL_CLK_3_BUFG (.I(pmc_pl_ref_clk[3]), .O(pl3_ref_clk));
    end
    else begin
      assign pl3_ref_clk = pmc_pl_ref_clk[3];
    end
    if ( (C_PMC_REF_CLK_BUF == "true")  | (C_PMC_REF_CLK_BUF == "TRUE") | (C_PMC_REF_CLK_BUF == 1) | (C_PMC_REF_CLK_BUF == 'b1) && ( SPP_DEVICE != "xcvu440") ) begin : buffer_pl_clk_4
      BUFG_PS  #(.SIM_DEVICE(C_SIM_DEVICE) ) PMC_REF_CLK_BUFG (.I(pmc_pl_ref_clk[4]), .O(pmc_iro_clk));
    end
    else begin
      assign pmc_iro_clk = pmc_pl_ref_clk[4];
    end

    if ( (C_PS_GEM_TSU_CLK_PORT_PAIR_BUF == "true")  | (C_PS_GEM_TSU_CLK_PORT_PAIR_BUF == "TRUE") | (C_PS_GEM_TSU_CLK_PORT_PAIR_BUF == 1) | (C_PS_GEM_TSU_CLK_PORT_PAIR_BUF == 'b1) && ( SPP_DEVICE != "xcvu440") ) begin : buffer_tsu_clk_0
      BUFG_PS #(.SIM_DEVICE(C_SIM_DEVICE) ) TSU_CLK_BUFG (.I(lpdrclkclk[4]), .O(emio_gem_tsu_clk_to_pl));
    end
    else begin
      assign emio_gem_tsu_clk_to_pl = lpdrclkclk[4];
    end


        assign gem0_fifo_tx_clk_to_pl = lpdrclkclk[0];
        assign gem0_fifo_rx_clk_to_pl = lpdrclkclk[1];

        assign gem1_fifo_tx_clk_to_pl = lpdrclkclk[2];
        assign gem1_fifo_rx_clk_to_pl = lpdrclkclk[3];
  endgenerate

  generate
    if (C_LPD_GPIO0_EMIO_ENABLE == 1) begin  
  assign lpd_gpio0_t = ~lpd_gpio0_tn_temp[C_LPD_EMIO_GPIO0_WIDTH-1:0];
  assign lpd_gpio0_tn = lpd_gpio0_tn_temp[C_LPD_EMIO_GPIO0_WIDTH-1:0];
    end
  endgenerate

  generate
    if (C_LPD_GPIO1_EMIO_ENABLE == 1) begin  
  assign lpd_gpio1_t = ~lpd_gpio1_tn_temp[C_LPD_EMIO_GPIO1_WIDTH-1:0];
  assign lpd_gpio1_tn = lpd_gpio1_tn_temp[C_LPD_EMIO_GPIO1_WIDTH-1:0];
    end
  endgenerate

	generate
	  if (C_PS_LPX_AFIFM_COH_DISABLE == 1) begin 
	    assign ps_lpx_afifm_coh_disable = 1'b1;
	  end
	  else begin
	    assign ps_lpx_afifm_coh_disable = 1'b0;
	  end
	endgenerate

  generate
    if(C_PMC_EMIO_GPIO_WIDTH <= 64 ) begin
      assign emio_pmc_gpio_in_temp =    {{(64-C_PMC_EMIO_GPIO_WIDTH){1'b0}},pmc_gpio_in};
    end
  endgenerate

  generate
    if (C_PMC_GPIO_EMIO_ENABLE == 1) begin
    assign pmc_gpio_out = emio_pmc_gpio_out_temp [C_PMC_EMIO_GPIO_WIDTH-1:0];
    assign pmc_gpio_oe = ~emio_pmc_gpio_oen_temp [C_PMC_EMIO_GPIO_WIDTH-1:0];
    assign pmc_gpio_oen = emio_pmc_gpio_oen_temp [C_PMC_EMIO_GPIO_WIDTH-1:0];
    end
  endgenerate

  generate
    if (C_PS_DTI0_ENABLE == 1) begin
      assign dtidn0_tready = dtidn0_tready_temp;
      assign dtidn0_treadychk = dtidn0_treadychk_temp;
      assign dtiup0_tdata = dtiup0_tdata_temp;
      assign dtiup0_tdatachk = dtiup0_tdatachk_temp;
      assign dtiup0_tdest = dtiup0_tdest_temp;
      assign dtiup0_tdestchk = dtiup0_tdestchk_temp;
      assign dtiup0_tkeep = dtiup0_tkeep_temp;
      assign dtiup0_tkeepchk = dtiup0_tkeepchk_temp;
      assign dtiup0_tlast = dtiup0_tlast_temp;
      assign dtiup0_tlastchk = dtiup0_tlastchk_temp;
      assign dtiup0_tvalid = dtiup0_tvalid_temp;
      assign dtiup0_tvalidchk = dtiup0_tvalidchk_temp;
      assign dtiup0_twakeup = dtiup0_twakeup_temp;
      assign dtiup0_twakeupchk = dtiup0_twakeupchk_temp;

      assign dtidn0_tdata_temp = dtidn0_tdata;
      assign dtidn0_tdatachk_temp = dtidn0_tdatachk;
      assign dtidn0_tid_temp = dtidn0_tid;
      assign dtidn0_tidchk_temp = dtidn0_tidchk;
      assign dtidn0_tkeep_temp = dtidn0_tkeep;
      assign dtidn0_tkeepchk_temp = dtidn0_tkeepchk;
      assign dtidn0_tlast_temp = dtidn0_tlast;
      assign dtidn0_tlastchk_temp = dtidn0_tlastchk;
      assign dtidn0_tvalid_temp = dtidn0_tvalid;
      assign dtidn0_tvalidchk_temp = dtidn0_tvalidchk;
      assign dtidn0_twakeup_temp = dtidn0_twakeup;
      assign dtidn0_twakeupchk_temp = dtidn0_twakeupchk;
      assign dtiup0_tready_temp = dtiup0_tready;
      assign dtiup0_treadychk_temp = dtiup0_treadychk;
      assign xdti0_clk_temp = xdti0_clk;
    end
  endgenerate

  generate
    if (C_PS_DTI1_ENABLE == 1) begin
      assign dtidn1_tready = dtidn1_tready_temp;
      assign dtidn1_treadychk = dtidn1_treadychk_temp;
      assign dtiup1_tdata = dtiup1_tdata_temp;
      assign dtiup1_tdatachk = dtiup1_tdatachk_temp;
      assign dtiup1_tdest = dtiup1_tdest_temp;
      assign dtiup1_tdestchk = dtiup1_tdestchk_temp;
      assign dtiup1_tkeep = dtiup1_tkeep_temp;
      assign dtiup1_tkeepchk = dtiup1_tkeepchk_temp;
      assign dtiup1_tlast = dtiup1_tlast_temp;
      assign dtiup1_tlastchk = dtiup1_tlastchk_temp;
      assign dtiup1_tvalid = dtiup1_tvalid_temp;
      assign dtiup1_tvalidchk = dtiup1_tvalidchk_temp;
      assign dtiup1_twakeup = dtiup1_twakeup_temp;
      assign dtiup1_twakeupchk = dtiup1_twakeupchk_temp;

      assign dtidn1_tdata_temp = dtidn1_tdata;
      assign dtidn1_tdatachk_temp = dtidn1_tdatachk;
      assign dtidn1_tid_temp = dtidn1_tid;
      assign dtidn1_tidchk_temp = dtidn1_tidchk;
      assign dtidn1_tkeep_temp = dtidn1_tkeep;
      assign dtidn1_tkeepchk_temp = dtidn1_tkeepchk;
      assign dtidn1_tlast_temp = dtidn1_tlast;
      assign dtidn1_tlastchk_temp = dtidn1_tlastchk;
      assign dtidn1_tvalid_temp = dtidn1_tvalid;
      assign dtidn1_tvalidchk_temp = dtidn1_tvalidchk;
      assign dtidn1_twakeup_temp = dtidn1_twakeup;
      assign dtidn1_twakeupchk_temp = dtidn1_twakeupchk;
      assign dtiup1_tready_temp = dtiup1_tready;
      assign dtiup1_treadychk_temp = dtiup1_treadychk;
      assign xdti1_clk_temp = xdti1_clk;
    end
  endgenerate

  generate 
    if (C_PMC_GPO_ENABLE == 1) begin
        assign pl0_sem = pmc_pl_gpo_temp[0];
        assign pl1_sem = pmc_pl_gpo_temp[1];
        assign pl2_sem = pmc_pl_gpo_temp[2];
        assign pl3_sem = pmc_pl_gpo_temp[3];
    end 
    assign pmc_pl_gpo = pmc_pl_gpo_temp;
  endgenerate

  generate 
   if( (C_PS_TRACE_PERIPHERAL == 1))
    begin
  	assign  trace_data = ps_pl_trace_data_i;
	assign  trace_ctrl = ps_pl_trace_ctl_i;
	assign  trace_clk  = trace_ref_clk;
    end
  endgenerate

//LPD to PL Interrupts mapping
assign ps_pl_irq_lpd_rpua0_irq			=	ps_pl_irq_lpd[0];
assign ps_pl_irq_lpd_rpua1_irq			=	ps_pl_irq_lpd[1];
assign ps_pl_irq_lpd_rpub0_irq			=	ps_pl_irq_lpd[2];
assign ps_pl_irq_lpd_rpub1_irq			=	ps_pl_irq_lpd[3];
assign ps_pl_irq_lpd_rpuc0_irq			=	ps_pl_irq_lpd[4];
assign ps_pl_irq_lpd_rpuc1_irq			=	ps_pl_irq_lpd[5];
assign ps_pl_irq_lpd_rpud0_irq			=	ps_pl_irq_lpd[6];
assign ps_pl_irq_lpd_rpud1_irq			=	ps_pl_irq_lpd[7];
assign ps_pl_irq_lpd_rpue0_irq			=	ps_pl_irq_lpd[8];
assign ps_pl_irq_lpd_rpue1_irq			=	ps_pl_irq_lpd[9];
assign ps_pl_irq_lpd_asu_irq			=	ps_pl_irq_lpd[10];
assign ps_pl_irq_lpd_i2c2			=	ps_pl_irq_lpd[11];
assign ps_pl_irq_lpd_i2c3			=	ps_pl_irq_lpd[12];
assign ps_pl_irq_lpd_i2c4			=	ps_pl_irq_lpd[13];
assign ps_pl_irq_lpd_ocm2			=	ps_pl_irq_lpd[14];
assign ps_pl_irq_lpd_ocm3			=	ps_pl_irq_lpd[15];
assign ps_pl_irq_lpd_ocm0			=	ps_pl_irq_lpd[16];
assign ps_pl_irq_lpd_ocm1			=	ps_pl_irq_lpd[17];
assign ps_pl_irq_lpd_ams_sat			=	ps_pl_irq_lpd[18];
assign ps_pl_irq_lpd_gpio			=	ps_pl_irq_lpd[20];
assign ps_pl_irq_lpd_i2c0			=	ps_pl_irq_lpd[21];
assign ps_pl_irq_lpd_i2c1			=	ps_pl_irq_lpd[22];
assign ps_pl_irq_lpd_spi0			=	ps_pl_irq_lpd[23];
assign ps_pl_irq_lpd_spi1			=	ps_pl_irq_lpd[24];
assign ps_pl_irq_lpd_uart0			=	ps_pl_irq_lpd[25];
assign ps_pl_irq_lpd_uart1			=	ps_pl_irq_lpd[26];
assign ps_pl_irq_lpd_can0			=	ps_pl_irq_lpd[27];
assign ps_pl_irq_lpd_can1			=	ps_pl_irq_lpd[28];
assign ps_pl_irq_lpd_usb0_intr0			=	ps_pl_irq_lpd[29];
assign ps_pl_irq_lpd_usb0_intr1			=	ps_pl_irq_lpd[30];
assign ps_pl_irq_lpd_usb0_intr2			=	ps_pl_irq_lpd[31];
assign ps_pl_irq_lpd_usb0_intr3			=	ps_pl_irq_lpd[32];
assign ps_pl_irq_lpd_usb0_otg			=	ps_pl_irq_lpd[33];
assign ps_pl_irq_lpd_usb1_intr0			=	ps_pl_irq_lpd[34];
assign ps_pl_irq_lpd_usb1_intr1			=	ps_pl_irq_lpd[35];
assign ps_pl_irq_lpd_usb1_intr2			=	ps_pl_irq_lpd[36];
assign ps_pl_irq_lpd_usb1_intr3			=	ps_pl_irq_lpd[37];
assign ps_pl_irq_lpd_usb1_otg			=	ps_pl_irq_lpd[38];
assign ps_pl_irq_lpd_gem0_intr			=	ps_pl_irq_lpd[39];
assign ps_pl_irq_lpd_gem0_wake			=	ps_pl_irq_lpd[40];
assign ps_pl_irq_lpd_gem1_intr			=	ps_pl_irq_lpd[41];
assign ps_pl_irq_lpd_gem1_wake			=	ps_pl_irq_lpd[42];
assign ps_pl_irq_lpd_ttc0			=	ps_pl_irq_lpd[43];
assign ps_pl_irq_lpd_ttc1			=	ps_pl_irq_lpd[44];
assign ps_pl_irq_lpd_ttc2			=	ps_pl_irq_lpd[45];
assign ps_pl_irq_lpd_ttc3			=	ps_pl_irq_lpd[46];
assign ps_pl_irq_lpd_ttc4			=	ps_pl_irq_lpd[47];
assign ps_pl_irq_lpd_ttc5			=	ps_pl_irq_lpd[48];
assign ps_pl_irq_lpd_ttc6			=	ps_pl_irq_lpd[49];
assign ps_pl_irq_lpd_ttc7			=	ps_pl_irq_lpd[50];
assign ps_pl_irq_lpd_pl_intr0			=	ps_pl_irq_lpd[51];
assign ps_pl_irq_lpd_pl_intr1			=	ps_pl_irq_lpd[52];
assign ps_pl_irq_lpd_pl_intr2			=	ps_pl_irq_lpd[53];
assign ps_pl_irq_lpd_pl_intr3			=	ps_pl_irq_lpd[54];
assign ps_pl_irq_int_lpxiou			=	ps_pl_irq_lpd[55];
assign ps_pl_irq_lpd_afifm			=	ps_pl_irq_lpd[56];
assign ps_pl_irq_lpd_ipi0			=	ps_pl_irq_lpd[57];
assign ps_pl_irq_lpd_ipi1			=	ps_pl_irq_lpd[58];
assign ps_pl_irq_lpd_ipi2			=	ps_pl_irq_lpd[59];
assign ps_pl_irq_lpd_ipi3			=	ps_pl_irq_lpd[60];
assign ps_pl_irq_lpd_ipi4			=	ps_pl_irq_lpd[61];
assign ps_pl_irq_lpd_ipi5			=	ps_pl_irq_lpd[62];
assign ps_pl_irq_lpd_ipi6			=	ps_pl_irq_lpd[63];
assign ps_pl_irq_lpd_ipi_nobuf1			=	ps_pl_irq_lpd[64];
assign ps_pl_irq_lpd_ipi_nobuf2			=	ps_pl_irq_lpd[65];
assign ps_pl_irq_lpd_ipi_nobuf3			=	ps_pl_irq_lpd[66];
assign ps_pl_irq_lpd_ipi_nobuf4			=	ps_pl_irq_lpd[67];
assign ps_pl_irq_lpd_ipi_nobuf5			=	ps_pl_irq_lpd[68];
assign ps_pl_irq_lpd_ipi_nobuf6			=	ps_pl_irq_lpd[69];
assign ps_pl_irq_lpd_ipi_misc			=	ps_pl_irq_lpd[70];
assign ps_pl_irq_lpd_psm_done			=	ps_pl_irq_lpd[71];
assign ps_pl_irq_lpd_adma0			=	ps_pl_irq_lpd[72];
assign ps_pl_irq_lpd_adma1			=	ps_pl_irq_lpd[73];
assign ps_pl_irq_lpd_adma2			=	ps_pl_irq_lpd[74];
assign ps_pl_irq_lpd_adma3			=	ps_pl_irq_lpd[75];
assign ps_pl_irq_lpd_adma4			=	ps_pl_irq_lpd[76];
assign ps_pl_irq_lpd_adma5			=	ps_pl_irq_lpd[77];
assign ps_pl_irq_lpd_adma6			=	ps_pl_irq_lpd[78];
assign ps_pl_irq_lpd_adma7			=	ps_pl_irq_lpd[79];
assign ps_pl_irq_int_lpxasilb			=	ps_pl_irq_lpd[80];
assign ps_pl_irq_int_lpxasild			=	ps_pl_irq_lpd[81];
assign ps_pl_irq_lpd_pl_intr4			=	ps_pl_irq_lpd[82];
assign ps_pl_irq_lpd_pl_intr5			=	ps_pl_irq_lpd[83];
assign ps_pl_irq_lpd_pl_intr6			=	ps_pl_irq_lpd[84];
assign ps_pl_irq_lpd_pl_intr7			=	ps_pl_irq_lpd[85];
assign ps_pl_irq_lpd_pl_intr8			=	ps_pl_irq_lpd[86];
assign ps_pl_irq_lpd_pl_intr9			=	ps_pl_irq_lpd[87];
assign ps_pl_irq_lpd_pl_intr10			=	ps_pl_irq_lpd[88];
assign ps_pl_irq_lpd_pl_intr11			=	ps_pl_irq_lpd[89];
assign ps_pl_irq_lpd_pl_intr12			=	ps_pl_irq_lpd[90];
assign ps_pl_irq_lpd_pl_intr13			=	ps_pl_irq_lpd[91];
assign ps_pl_irq_lpd_pl_intr14			=	ps_pl_irq_lpd[92];
assign ps_pl_irq_lpd_pl_intr15			=	ps_pl_irq_lpd[93];
assign ps_pl_irq_lpd_afifs			=	ps_pl_irq_lpd[94];
assign ps_pl_irq_lpd_can2			=	ps_pl_irq_lpd[95];
assign ps_pl_irq_lpd_can3			=	ps_pl_irq_lpd[96];
assign ps_pl_irq_lpd_usb2_pme			=	ps_pl_irq_lpd[98];
assign ps_pl_irq_lpd_usb2_pme_usb1		=	ps_pl_irq_lpd[99];
assign ps_pl_irq_lpd_i2c5			=	ps_pl_irq_lpd[100];
assign ps_pl_irq_lpd_i2c6			=	ps_pl_irq_lpd[101];
assign ps_pl_irq_lpd_i2c7			=	ps_pl_irq_lpd[102];
assign ps_pl_irq_int_split_irq			=	ps_pl_irq_lpd[103];
assign ps_pl_irq_lpd_pl_intr16			=	ps_pl_irq_lpd[104];
assign ps_pl_irq_lpd_pl_intr17			=	ps_pl_irq_lpd[105];
assign ps_pl_irq_lpd_pl_intr18			=	ps_pl_irq_lpd[106];
assign ps_pl_irq_lpd_pl_intr19			=	ps_pl_irq_lpd[107];
assign ps_pl_irq_lpd_pl_intr20			=	ps_pl_irq_lpd[108];
assign ps_pl_irq_lpd_pl_intr21			=	ps_pl_irq_lpd[109];
assign ps_pl_irq_lpd_pl_intr22			=	ps_pl_irq_lpd[110];
assign ps_pl_irq_lpd_pl_intr23			=	ps_pl_irq_lpd[111];
assign ps_pl_irq_lpd_sdma0			=	ps_pl_irq_lpd[112];
assign ps_pl_irq_lpd_sdma1			=	ps_pl_irq_lpd[113];
assign ps_pl_irq_lpd_sdma2			=	ps_pl_irq_lpd[114];
assign ps_pl_irq_lpd_sdma3			=	ps_pl_irq_lpd[115];
assign ps_pl_irq_lpd_sdma4			=	ps_pl_irq_lpd[116];
assign ps_pl_irq_lpd_sdma5			=	ps_pl_irq_lpd[117];
assign ps_pl_irq_lpd_sdma6			=	ps_pl_irq_lpd[118];
assign ps_pl_irq_lpd_sdma7			=	ps_pl_irq_lpd[119];
assign ps_pl_irq_lpd_wwdt0_intr			=	ps_pl_irq_lpd[120];
assign ps_pl_irq_lpd_wwdt0_rst_pending		=	ps_pl_irq_lpd[121];
assign ps_pl_irq_lpd_gwdt0_ws0			=	ps_pl_irq_lpd[122];
assign ps_pl_irq_lpd_gwdt0_ws1			=	ps_pl_irq_lpd[123];
assign ps_pl_irq_lpd_wwdt1_intr			=	ps_pl_irq_lpd[124];
assign ps_pl_irq_lpd_wwdt1_rst_pending		=	ps_pl_irq_lpd[125];
assign ps_pl_irq_lpd_gwdt1_ws0			=	ps_pl_irq_lpd[126];
assign ps_pl_irq_lpd_gwdt1_ws1			=	ps_pl_irq_lpd[127];
assign ps_pl_irq_lpd_wwdt2_intr			=	ps_pl_irq_lpd[128];
assign ps_pl_irq_lpd_wwdt2_rst_pending		=	ps_pl_irq_lpd[129];
assign ps_pl_irq_lpd_gwdt2_ws0			=	ps_pl_irq_lpd[130];
assign ps_pl_irq_lpd_gwdt2_ws1			=	ps_pl_irq_lpd[131];
assign ps_pl_irq_lpd_wwdt3_intr			=	ps_pl_irq_lpd[132];
assign ps_pl_irq_lpd_wwdt3_rst_pending		=	ps_pl_irq_lpd[133];
assign ps_pl_irq_lpd_gwdt3_ws0			=	ps_pl_irq_lpd[134];
assign ps_pl_irq_lpd_gwdt3_ws1			=	ps_pl_irq_lpd[135];
assign ps_pl_irq_lpd_wwdt4_intr			=	ps_pl_irq_lpd[136];
assign ps_pl_irq_lpd_wwdt4_rst_pending		=	ps_pl_irq_lpd[137];
assign ps_pl_irq_lpd_gwdt4_ws0			=	ps_pl_irq_lpd[138];
assign ps_pl_irq_lpd_gwdt4_ws1			=	ps_pl_irq_lpd[139];

  
//FPD to PL Interrupts mapping
assign ps_pl_irq_fpd_mmu_parity_irq		=	ps_pl_irq_fpd[0];
assign ps_pl_irq_fpd_ams_sat0			=	ps_pl_irq_fpd[1];
assign ps_pl_irq_fpd_ams_sat1			=	ps_pl_irq_fpd[2];
assign ps_pl_irq_fpd_ams_sat2			=	ps_pl_irq_fpd[3];
assign ps_pl_irq_fpd_ams_sat3			=	ps_pl_irq_fpd[4];
assign ps_pl_irq_fpd_gic_fault			=	ps_pl_irq_fpd[5];
assign ps_pl_irq_fpd_gic_err			=	ps_pl_irq_fpd[6];
assign ps_pl_irq_fpd_gic_pmu			=	ps_pl_irq_fpd[7];
assign ps_pl_irq_fpd_apu0_fhi			=	ps_pl_irq_fpd[8];
assign ps_pl_irq_fpd_apu0_pmu			=	ps_pl_irq_fpd[9];
assign ps_pl_irq_fpd_apu1_fhi			=	ps_pl_irq_fpd[10];
assign ps_pl_irq_fpd_apu1_pmu			=	ps_pl_irq_fpd[11];
assign ps_pl_irq_fpd_apu2_fhi			=	ps_pl_irq_fpd[12];
assign ps_pl_irq_fpd_apu2_pmu			=	ps_pl_irq_fpd[13];
assign ps_pl_irq_fpd_apu3_fhi			=	ps_pl_irq_fpd[14];
assign ps_pl_irq_fpd_apu3_pmu			=	ps_pl_irq_fpd[15];
assign ps_pl_irq_fpd_cmn_pmu_ppu		=	ps_pl_irq_fpd[17];
assign ps_pl_irq_fpd_mmu_ras			=	ps_pl_irq_fpd[18];
assign ps_pl_irq_int_fpxasilb_irq		=	ps_pl_irq_fpd[19];
assign ps_pl_irq_int_fpxasild_irq		=	ps_pl_irq_fpd[20];
assign ps_pl_irq_int_fpxnocsw_irq		=	ps_pl_irq_fpd[21];
assign ps_pl_irq_int_mmi_in_irq			=	ps_pl_irq_fpd[22];
assign ps_pl_irq_fpd_pl_intr0			=	ps_pl_irq_fpd[23];
assign ps_pl_irq_fpd_pl_intr1			=	ps_pl_irq_fpd[24];
assign ps_pl_irq_fpd_pl_intr2			=	ps_pl_irq_fpd[25];
assign ps_pl_irq_fpd_pl_intr3			=	ps_pl_irq_fpd[26];
assign ps_pl_irq_fpd_pl_intr4			=	ps_pl_irq_fpd[27];
assign ps_pl_irq_fpd_pl_intr5			=	ps_pl_irq_fpd[28];
assign ps_pl_irq_fpd_pl_intr6			=	ps_pl_irq_fpd[29];
assign ps_pl_irq_fpd_pl_intr7			=	ps_pl_irq_fpd[30];
assign ps_pl_irq_fpd_afifm0			=	ps_pl_irq_fpd[31];
assign ps_pl_irq_fpd_afifm1			=	ps_pl_irq_fpd[32];
assign ps_pl_irq_fpd_afifm2			=	ps_pl_irq_fpd[33];
assign ps_pl_irq_fpd_afifm3			=	ps_pl_irq_fpd[34];
assign ps_pl_irq_fpd_noc_splitter0		=	ps_pl_irq_fpd[37];
assign ps_pl_irq_fpd_noc_splitter1		=	ps_pl_irq_fpd[38];
assign ps_pl_irq_fpd_noc_splitter2		=	ps_pl_irq_fpd[39];
assign ps_pl_irq_fpd_noc_splitter3		=	ps_pl_irq_fpd[40];
assign ps_pl_irq_fpd_coresight_etr		=	ps_pl_irq_fpd[41];
assign ps_pl_irq_fpd_afifs			=	ps_pl_irq_fpd[42];
assign ps_pl_irq_mmi_misc_event			=	ps_pl_irq_fpd[43];
assign ps_pl_irq_mmi_gem_misc_event		=	ps_pl_irq_fpd[44];
assign ps_pl_irq_mmi_pcie0_misc_event		=	ps_pl_irq_fpd[45];
assign ps_pl_irq_mmi_pcie1_misc_event		=	ps_pl_irq_fpd[46];
assign ps_pl_irq_mmi_hdcp_misc_event		=	ps_pl_irq_fpd[47];
assign ps_pl_irq_fpd_mmu_s			=	ps_pl_irq_fpd[48];
assign ps_pl_irq_fpd_mmu_ns			=	ps_pl_irq_fpd[49];
assign ps_pl_irq_fpd_mmu_pmu			=	ps_pl_irq_fpd[50];
assign ps_pl_irq_fpd_cmn_eri			=	ps_pl_irq_fpd[51];
assign ps_pl_irq_fpd_cmn_fhi			=	ps_pl_irq_fpd[52];
assign ps_pl_irq_fpd_cmn_s			=	ps_pl_irq_fpd[53];
assign ps_pl_irq_fpd_cmn_ns			=	ps_pl_irq_fpd[54];
assign ps_pl_irq_fpd_gic_fmu_err		=	ps_pl_irq_fpd[55];
assign ps_pl_irq_fpd_gic_fmu_fault		=	ps_pl_irq_fpd[56];
assign ps_pl_irq_fpd_mmu_tcu_fmu_fault		=	ps_pl_irq_fpd[57];
assign ps_pl_irq_mmi_dp_misc_event		=	ps_pl_irq_fpd[58];
assign ps_pl_irq_mmi_dc_misc_event		=	ps_pl_irq_fpd[59];
assign ps_pl_irq_mmi_gpu_misc_event0		=	ps_pl_irq_fpd[60];
assign ps_pl_irq_mmi_gpu_misc_event1		=	ps_pl_irq_fpd[61];
assign ps_pl_irq_mmi_gpu_misc_event2		=	ps_pl_irq_fpd[62];
assign ps_pl_irq_mmi_gpu_misc_event3		=	ps_pl_irq_fpd[63];
assign ps_pl_irq_mmi_gpu_misc_event4		=	ps_pl_irq_fpd[64];
assign ps_pl_irq_mmi_gpu_misc_event5		=	ps_pl_irq_fpd[65];
assign ps_pl_irq_mmi_gpu_misc_event6		=	ps_pl_irq_fpd[66];
assign ps_pl_irq_mmi_gpu_misc_event7		=	ps_pl_irq_fpd[67];
assign ps_pl_irq_mmi_gpu_misc_event8		=	ps_pl_irq_fpd[68];
assign ps_pl_irq_mmi_gpu_misc_event9		=	ps_pl_irq_fpd[69];
assign ps_pl_irq_mmi_udh_misc_event		=	ps_pl_irq_fpd[70];
assign ps_pl_irq_mmi_usbdrd_misc_event		=	ps_pl_irq_fpd[71];
assign ps_pl_irq_mmi_usbphy_misc_event		=	ps_pl_irq_fpd[72];
assign ps_pl_irq_mmi_corr_event			=	ps_pl_irq_fpd[73];
assign ps_pl_irq_mmi_gem_cor_event		=	ps_pl_irq_fpd[74];
assign ps_pl_irq_mmi_pcie0_cor_event		=	ps_pl_irq_fpd[75];
assign ps_pl_irq_mmi_pcie1_cor_event		=	ps_pl_irq_fpd[76];
assign ps_pl_irq_mmi_dc_cor_event		=	ps_pl_irq_fpd[77];
assign ps_pl_irq_mmi_gpu_cor_event		=	ps_pl_irq_fpd[78];
assign ps_pl_irq_mmi_udh_cor_event		=	ps_pl_irq_fpd[79];
assign ps_pl_irq_fpd_wwdt0_intr			=	ps_pl_irq_fpd[80];
assign ps_pl_irq_fpd_wwdt0_rst_pending		=	ps_pl_irq_fpd[81];
assign ps_pl_irq_fpd_gwdt0_ws0			=	ps_pl_irq_fpd[82];
assign ps_pl_irq_fpd_gwdt0_ws1			=	ps_pl_irq_fpd[83];
assign ps_pl_irq_fpd_wwdt1_intr			=	ps_pl_irq_fpd[84];
assign ps_pl_irq_fpd_wwdt1_rst_pending		=	ps_pl_irq_fpd[85];
assign ps_pl_irq_fpd_gwdt1_ws0			=	ps_pl_irq_fpd[86];
assign ps_pl_irq_fpd_gwdt1_ws1			=	ps_pl_irq_fpd[87];
assign ps_pl_irq_fpd_wwdt2_intr			=	ps_pl_irq_fpd[88];
assign ps_pl_irq_fpd_wwdt2_rst_pending		=	ps_pl_irq_fpd[89];
assign ps_pl_irq_fpd_gwdt2_ws0			=	ps_pl_irq_fpd[90];
assign ps_pl_irq_fpd_gwdt2_ws1			=	ps_pl_irq_fpd[91];
assign ps_pl_irq_fpd_wwdt3_intr			=	ps_pl_irq_fpd[92];
assign ps_pl_irq_fpd_wwdt3_rst_pending		=	ps_pl_irq_fpd[93];
assign ps_pl_irq_fpd_gwdt3_ws0			=	ps_pl_irq_fpd[94];
assign ps_pl_irq_fpd_gwdt3_ws1			=	ps_pl_irq_fpd[95];


//PMC to PL Interrupts mapping
assign ps_pl_irq_pmc_rtc_alarm			=	ps_pl_irq_pmc[0];
assign ps_pl_irq_pmc_rtc_seconds		=	ps_pl_irq_pmc[1];
assign ps_pl_irq_pmc_gpio			=	ps_pl_irq_pmc[2];
assign ps_pl_irq_pmc_i2c			=	ps_pl_irq_pmc[3];
assign ps_pl_irq_pmc_npi0			=	ps_pl_irq_pmc[4];
assign ps_pl_irq_pmc_npi1			=	ps_pl_irq_pmc[5];
assign ps_pl_irq_pmc_npi2			=	ps_pl_irq_pmc[6];
assign ps_pl_irq_pmc_npi3			=	ps_pl_irq_pmc[7];
assign ps_pl_irq_pmc_npi4			=	ps_pl_irq_pmc[8];
assign ps_pl_irq_pmc_npi5			=	ps_pl_irq_pmc[9];
assign ps_pl_irq_pmc_npi6			=	ps_pl_irq_pmc[10];
assign ps_pl_irq_pmc_npi7			=	ps_pl_irq_pmc[11];
assign ps_pl_irq_pmc_npi8			=	ps_pl_irq_pmc[12];
assign ps_pl_irq_pmc_npi9			=	ps_pl_irq_pmc[13];
assign ps_pl_irq_pmc_npi10			=	ps_pl_irq_pmc[14];
assign ps_pl_irq_pmc_npi11			=	ps_pl_irq_pmc[15];
assign ps_pl_irq_pmc_ospi			=	ps_pl_irq_pmc[16];
assign ps_pl_irq_pmc_qspi			=	ps_pl_irq_pmc[17];
assign ps_pl_irq_pmc_sd0_intr			=	ps_pl_irq_pmc[18];
assign ps_pl_irq_pmc_sd0_wake			=	ps_pl_irq_pmc[19];
assign ps_pl_irq_pmc_sd1_intr			=	ps_pl_irq_pmc[20];
assign ps_pl_irq_pmc_sd1_wake			=	ps_pl_irq_pmc[21];
assign ps_pl_irq_pmc_iou			=	ps_pl_irq_pmc[22];
assign ps_pl_irq_pmc_debug			=	ps_pl_irq_pmc[23];
assign ps_pl_irq_pmc_dma0			=	ps_pl_irq_pmc[24];
assign ps_pl_irq_pmc_dma1			=	ps_pl_irq_pmc[25];
assign ps_pl_irq_int_pmx_irq			=	ps_pl_irq_pmc[26];
assign ps_pl_irq_pmc_sbi			=	ps_pl_irq_pmc[27];
assign ps_pl_irq_pmc_aes			=	ps_pl_irq_pmc[28];
assign ps_pl_irq_pmc_ecdsa_rsa			=	ps_pl_irq_pmc[29];
assign ps_pl_irq_pmc_efuse			=	ps_pl_irq_pmc[30];
assign ps_pl_irq_pmc_sha0			=	ps_pl_irq_pmc[31];
assign ps_pl_irq_pmc_sha1			=	ps_pl_irq_pmc[32];
assign ps_pl_irq_pmc_trng			=	ps_pl_irq_pmc[33];
assign ps_pl_irq_pmc_ufshc_irq			=	ps_pl_irq_pmc[34];
assign ps_pl_irq_pmc_cfu			=	ps_pl_irq_pmc[35];
assign ps_pl_irq_pmc_wwdt0_intr			=	ps_pl_irq_pmc[36];
assign ps_pl_irq_pmc_wwdt0_rst_pending		=	ps_pl_irq_pmc[37];
assign ps_pl_irq_pmc_gwdt0_ws0			=	ps_pl_irq_pmc[38];
assign ps_pl_irq_pmc_gwdt0_ws1			=	ps_pl_irq_pmc[39];

assign pl_ps_mmi_irq0 = pl_mmi_irq0;
assign pl_ps_mmi_irq1 = pl_mmi_irq1;
  
  assign pl_ps_irq_lpd_i = {
      pl_lpd_irq23,
      pl_lpd_irq22,
      pl_lpd_irq21,
      pl_lpd_irq20,
      pl_lpd_irq19,
      pl_lpd_irq18,
      pl_lpd_irq17,
      pl_lpd_irq16,
      pl_lpd_irq15,
      pl_lpd_irq14,
      pl_lpd_irq13,
      pl_lpd_irq12,
      pl_lpd_irq11,
      pl_lpd_irq10,
      pl_lpd_irq9,
      pl_lpd_irq8,
      pl_lpd_irq7,
      pl_lpd_irq6,
      pl_lpd_irq5,
      pl_lpd_irq4,
      pl_lpd_irq3,
      pl_lpd_irq2,
      pl_lpd_irq1,
      pl_lpd_irq0 };

  assign pl_ps_irq_fpd_i = {
      pl_fpd_irq7,
      pl_fpd_irq6,
      pl_fpd_irq5,
      pl_fpd_irq4,
      pl_fpd_irq3,
      pl_fpd_irq2,
      pl_fpd_irq1,
      pl_fpd_irq0 };


  generate
    if (C_PS_USE_CAPTURE == 1) begin 
      assign captureclk_temp  = captureclk ;
      assign captureb_temp  = captureb ;
    end
    else begin
      assign captureclk_temp  = 1'b1 ;
      assign captureb_temp  = 1'b1 ;
    end
  endgenerate

  generate
    if (C_PS_USE_STARTUP == 1) begin 
      assign usrgsrb_temp  = usrgsrb ;
      assign usrgtsb_temp  = usrgtsb ;
    end
    else begin
      assign usrgsrb_temp  = 1'b1 ;
      assign usrgtsb_temp  = 1'b1 ;
    end
  endgenerate

generate
    if (C_PS_USE_RPU_INTERRUPT == 1) begin 
      assign rpu_a_intr_fiqn0_temp  = rpu_a_intr_fiqn0 ;
      assign rpu_a_intr_fiqn1_temp  = rpu_a_intr_fiqn1 ;
      assign rpu_b_intr_fiqn0_temp  = rpu_b_intr_fiqn0 ;
      assign rpu_b_intr_fiqn1_temp  = rpu_b_intr_fiqn1 ;
    assign rpu_a_intr_irqn0_temp  = rpu_a_intr_irqn0 ;
    assign rpu_a_intr_irqn1_temp  = rpu_a_intr_irqn1 ;
    assign rpu_b_intr_irqn0_temp  = rpu_b_intr_irqn0 ;
    assign rpu_b_intr_irqn1_temp  = rpu_b_intr_irqn1 ;
      assign rpu_c_intr_fiqn0_temp  = rpu_c_intr_fiqn0 ;
      assign rpu_c_intr_fiqn1_temp  = rpu_c_intr_fiqn1 ;
      assign rpu_d_intr_fiqn0_temp  = rpu_d_intr_fiqn0 ;
      assign rpu_d_intr_fiqn1_temp  = rpu_d_intr_fiqn1 ;
    assign rpu_c_intr_irqn0_temp  = rpu_c_intr_irqn0 ;
    assign rpu_c_intr_irqn1_temp  = rpu_c_intr_irqn1 ;
    assign rpu_d_intr_irqn0_temp  = rpu_d_intr_irqn0 ;
    assign rpu_d_intr_irqn1_temp  = rpu_d_intr_irqn1 ;
    assign rpu_e_intr_fiqn0_temp  = rpu_e_intr_fiqn0 ;
    assign rpu_e_intr_irqn0_temp  = rpu_e_intr_irqn0 ;
    assign rpu_e_intr_fiqn1_temp  = rpu_e_intr_fiqn1 ;
    assign rpu_e_intr_irqn1_temp  = rpu_e_intr_irqn1 ;
    end
    else begin
      assign rpu_a_intr_fiqn0_temp  = 1'b1 ;
      assign rpu_a_intr_fiqn1_temp  = 1'b1 ;
    assign rpu_b_intr_fiqn0_temp  = 1'b1 ;
    assign rpu_b_intr_fiqn1_temp  = 1'b1 ;
    assign rpu_a_intr_irqn0_temp  = 1'b1 ;
    assign rpu_a_intr_irqn1_temp  = 1'b1 ;
    assign rpu_b_intr_irqn0_temp  = 1'b1 ;
    assign rpu_b_intr_irqn1_temp  = 1'b1 ;
      assign rpu_c_intr_fiqn0_temp  = 1'b1 ;
      assign rpu_c_intr_fiqn1_temp  = 1'b1 ;
    assign rpu_d_intr_fiqn0_temp  = 1'b1 ;
    assign rpu_d_intr_fiqn1_temp  = 1'b1 ;
    assign rpu_c_intr_irqn0_temp  = 1'b1 ;
    assign rpu_c_intr_irqn1_temp  = 1'b1 ;
    assign rpu_d_intr_irqn0_temp  = 1'b1 ;
    assign rpu_d_intr_irqn1_temp  = 1'b1 ;
    assign rpu_e_intr_fiqn0_temp  = 1'b1 ;
    assign rpu_e_intr_irqn0_temp  = 1'b1 ;
    assign rpu_e_intr_fiqn1_temp  = 1'b1 ;
    assign rpu_e_intr_irqn1_temp  = 1'b1 ;
    end
  endgenerate	  

  assign sdio_data_oe =   sdio_data_oe_t[C_SDIO_DATA_WIDTH-1:0 ];
  assign sdio_data_out =  sdio_data_out_t[C_SDIO_DATA_WIDTH-1:0 ];
  assign emmc_data_oe =   emmc_data_oe_t[C_EMMC_DATA_WIDTH-1:0 ];
  assign emmc_data_out =  emmc_data_out_t[C_EMMC_DATA_WIDTH-1:0 ];

 generate
  if ( C_GEM_TSU_ENABLE ==1 )
   begin
	assign gem0_tsu_inc_ctrl_wire = C_GEM0_TSU_INC_CTRL;
	assign gem1_tsu_inc_ctrl_wire = C_GEM1_TSU_INC_CTRL;
   end
  else
   begin
	assign gem0_tsu_inc_ctrl_wire = gem0_tsu_inc_ctrl;
	assign gem1_tsu_inc_ctrl_wire = gem1_tsu_inc_ctrl;
   end
 endgenerate

  generate
    assign gem0_mdio_tn = ~gem0_mdio_t_tmp;
    assign gem1_mdio_tn = ~gem1_mdio_t_tmp;
  endgenerate

  generate
    if (C_PS_I3C0_PERIPHERAL_ENABLE == 1) begin  
  assign i3c0_scl_t = ~i2c0_scl_tn_temp;
  assign i3c0_scl_tn = i2c0_scl_tn_temp;
  assign i3c0_scl_o  = i2c0_scl_o_temp;
  assign i3c0_scl_i  = i2c0_scl_i_temp;  
  assign i3c0_sda_tn = i2c0_sda_tn_temp;
  assign i3c0_sda_t = ~i2c0_sda_tn_temp;
  assign i3c0_sda_o  = i2c0_sda_o_temp;
  assign i3c0_sda_i  = i2c0_sda_i_temp;

    end
  endgenerate

  generate
    if (C_PS_I2C0_PERIPHERAL_ENABLE == 1) begin  
  assign i2c0_scl_t = ~i2c0_scl_tn_temp;
  assign i2c0_scl_tn = i2c0_scl_tn_temp;
  assign i2c0_scl_o  = i2c0_scl_o_temp;
  assign i2c0_scl_i  = i2c0_scl_i_temp;
  
  assign i2c0_sda_tn = i2c0_sda_tn_temp;
  assign i2c0_sda_t = ~i2c0_sda_tn_temp;
  assign i2c0_sda_o  = i2c0_sda_o_temp;
  assign i2c0_sda_i  = i2c0_sda_i_temp;

    end
  endgenerate

  generate
    if (C_PS_I3C1_PERIPHERAL_ENABLE == 1) begin  
  assign i3c1_scl_t = ~i2c1_scl_tn_temp;
  assign i3c1_scl_tn = i2c1_scl_tn_temp;
  assign i3c1_scl_o  = i2c1_scl_o_temp;
  assign i3c1_scl_i  = i2c1_scl_i_temp;  
  assign i3c1_sda_tn = i2c1_sda_tn_temp;
  assign i3c1_sda_t = ~i2c1_sda_tn_temp;
  assign i3c1_sda_o  = i2c1_sda_o_temp;
  assign i3c1_sda_i  = i2c1_sda_i_temp;

    end
  endgenerate

  generate
    if (C_PS_I2C1_PERIPHERAL_ENABLE == 1) begin  
  assign i2c1_scl_t = ~i2c1_scl_tn_temp;
  assign i2c1_scl_tn = i2c1_scl_tn_temp;
  assign i2c1_scl_o  = i2c1_scl_o_temp;
  assign i2c1_scl_i  = i2c1_scl_i_temp;
  
  assign i2c1_sda_tn = i2c1_sda_tn_temp;
  assign i2c1_sda_t = ~i2c1_sda_tn_temp;
  assign i2c1_sda_o  = i2c1_sda_o_temp;
  assign i2c1_sda_i  = i2c1_sda_i_temp;

    end
  endgenerate

  generate
    if (C_PS_I3C2_PERIPHERAL_ENABLE == 1) begin  
  assign i3c2_scl_t = ~i2c2_scl_tn_temp;
  assign i3c2_scl_tn = i2c2_scl_tn_temp;
  assign i3c2_scl_o  = i2c2_scl_o_temp;
  assign i3c2_scl_i  = i2c2_scl_i_temp;  
  assign i3c2_sda_tn = i2c2_sda_tn_temp;
  assign i3c2_sda_t = ~i2c2_sda_tn_temp;
  assign i3c2_sda_o  = i2c2_sda_o_temp;
  assign i3c2_sda_i  = i2c2_sda_i_temp;

    end
  endgenerate

  generate
    if (C_PS_I2C2_PERIPHERAL_ENABLE == 1) begin  
  assign i2c2_scl_t = ~i2c2_scl_tn_temp;
  assign i2c2_scl_tn = i2c2_scl_tn_temp;
  assign i2c2_scl_o  = i2c2_scl_o_temp;
  assign i2c2_scl_i  = i2c2_scl_i_temp;
  
  assign i2c2_sda_tn = i2c2_sda_tn_temp;
  assign i2c2_sda_t = ~i2c2_sda_tn_temp;
  assign i2c2_sda_o  = i2c2_sda_o_temp;
  assign i2c2_sda_i  = i2c2_sda_i_temp;

    end
  endgenerate

  generate
    if (C_PS_I3C3_PERIPHERAL_ENABLE == 1) begin  
  assign i3c3_scl_t = ~i2c3_scl_tn_temp;
  assign i3c3_scl_tn = i2c3_scl_tn_temp;
  assign i3c3_scl_o  = i2c3_scl_o_temp;
  assign i3c3_scl_i  = i2c3_scl_i_temp;  
  assign i3c3_sda_tn = i2c3_sda_tn_temp;
  assign i3c3_sda_t = ~i2c3_sda_tn_temp;
  assign i3c3_sda_o  = i2c3_sda_o_temp;
  assign i3c3_sda_i  = i2c3_sda_i_temp;

    end
  endgenerate

  generate
    if (C_PS_I2C3_PERIPHERAL_ENABLE == 1) begin  
  assign i2c3_scl_t = ~i2c3_scl_tn_temp;
  assign i2c3_scl_tn = i2c3_scl_tn_temp;
  assign i2c3_scl_o  = i2c3_scl_o_temp;
  assign i2c3_scl_i  = i2c3_scl_i_temp;
  
  assign i2c3_sda_tn = i2c3_sda_tn_temp;
  assign i2c3_sda_t = ~i2c3_sda_tn_temp;
  assign i2c3_sda_o  = i2c3_sda_o_temp;
  assign i2c3_sda_i  = i2c3_sda_i_temp;

    end
  endgenerate

  generate
    if (C_PS_I3C4_PERIPHERAL_ENABLE == 1) begin  
  assign i3c4_scl_t = ~i2c4_scl_tn_temp;
  assign i3c4_scl_tn = i2c4_scl_tn_temp;
  assign i3c4_scl_o  = i2c4_scl_o_temp;
  assign i3c4_scl_i  = i2c4_scl_i_temp;  
  assign i3c4_sda_tn = i2c4_sda_tn_temp;
  assign i3c4_sda_t = ~i2c4_sda_tn_temp;
  assign i3c4_sda_o  = i2c4_sda_o_temp;
  assign i3c4_sda_i  = i2c4_sda_i_temp;

    end
  endgenerate

  generate
    if (C_PS_I2C4_PERIPHERAL_ENABLE == 1) begin  
  assign i2c4_scl_t = ~i2c4_scl_tn_temp;
  assign i2c4_scl_tn = i2c4_scl_tn_temp;
  assign i2c4_scl_o  = i2c4_scl_o_temp;
  assign i2c4_scl_i  = i2c4_scl_i_temp;
  
  assign i2c4_sda_tn = i2c4_sda_tn_temp;
  assign i2c4_sda_t = ~i2c4_sda_tn_temp;
  assign i2c4_sda_o  = i2c4_sda_o_temp;
  assign i2c4_sda_i  = i2c4_sda_i_temp;

    end
  endgenerate

  generate
    if (C_PS_I3C5_PERIPHERAL_ENABLE == 1) begin  
  assign i3c5_scl_t = ~i2c5_scl_tn_temp;
  assign i3c5_scl_tn = i2c5_scl_tn_temp;
  assign i3c5_scl_o  = i2c5_scl_o_temp;
  assign i3c5_scl_i  = i2c5_scl_i_temp;  
  assign i3c5_sda_tn = i2c5_sda_tn_temp;
  assign i3c5_sda_t = ~i2c5_sda_tn_temp;
  assign i3c5_sda_o  = i2c5_sda_o_temp;
  assign i3c5_sda_i  = i2c5_sda_i_temp;

    end
  endgenerate

  generate
    if (C_PS_I2C5_PERIPHERAL_ENABLE == 1) begin  
  assign i2c5_scl_t = ~i2c5_scl_tn_temp;
  assign i2c5_scl_tn = i2c5_scl_tn_temp;
  assign i2c5_scl_o  = i2c5_scl_o_temp;
  assign i2c5_scl_i  = i2c5_scl_i_temp;
  
  assign i2c5_sda_tn = i2c5_sda_tn_temp;
  assign i2c5_sda_t = ~i2c5_sda_tn_temp;
  assign i2c5_sda_o  = i2c5_sda_o_temp;
  assign i2c5_sda_i  = i2c5_sda_i_temp;

    end
  endgenerate

  generate
    if (C_PS_I3C6_PERIPHERAL_ENABLE == 1) begin  
  assign i3c6_scl_t = ~i2c6_scl_tn_temp;
  assign i3c6_scl_tn = i2c6_scl_tn_temp;
  assign i3c6_scl_o  = i2c6_scl_o_temp;
  assign i3c6_scl_i  = i2c6_scl_i_temp;  
  assign i3c6_sda_tn = i2c6_sda_tn_temp;
  assign i3c6_sda_t = ~i2c6_sda_tn_temp;
  assign i3c6_sda_o  = i2c6_sda_o_temp;
  assign i3c6_sda_i  = i2c6_sda_i_temp;

    end
  endgenerate

  generate
    if (C_PS_I2C6_PERIPHERAL_ENABLE == 1) begin  
  assign i2c6_scl_t = ~i2c6_scl_tn_temp;
  assign i2c6_scl_tn = i2c6_scl_tn_temp;
  assign i2c6_scl_o  = i2c6_scl_o_temp;
  assign i2c6_scl_i  = i2c6_scl_i_temp;
  
  assign i2c6_sda_tn = i2c6_sda_tn_temp;
  assign i2c6_sda_t = ~i2c6_sda_tn_temp;
  assign i2c6_sda_o  = i2c6_sda_o_temp;
  assign i2c6_sda_i  = i2c6_sda_i_temp;

    end
  endgenerate

  generate
    if (C_PS_I3C7_PERIPHERAL_ENABLE == 1) begin  
  assign i3c7_scl_t = ~i2c7_scl_tn_temp;
  assign i3c7_scl_tn = i2c7_scl_tn_temp;
  assign i3c7_scl_o  = i2c7_scl_o_temp;
  assign i3c7_scl_i  = i2c7_scl_i_temp;  
  assign i3c7_sda_tn = i2c7_sda_tn_temp;
  assign i3c7_sda_t = ~i2c7_sda_tn_temp;
  assign i3c7_sda_o  = i2c7_sda_o_temp;
  assign i3c7_sda_i  = i2c7_sda_i_temp;

    end
  endgenerate

  generate
    if (C_PS_I2C7_PERIPHERAL_ENABLE == 1) begin  
  assign i2c7_scl_t = ~i2c7_scl_tn_temp;
  assign i2c7_scl_tn = i2c7_scl_tn_temp;
  assign i2c7_scl_o  = i2c7_scl_o_temp;
  assign i2c7_scl_i  = i2c7_scl_i_temp;
  
  assign i2c7_sda_tn = i2c7_sda_tn_temp;
  assign i2c7_sda_t = ~i2c7_sda_tn_temp;
  assign i2c7_sda_o  = i2c7_sda_o_temp;
  assign i2c7_sda_i  = i2c7_sda_i_temp;

    end
  endgenerate

 
  assign bscan_user1_usr_capture = usr_capture_i[0];
  assign bscan_user1_usr_drck    = usr_drck_i[0];
  assign bscan_user1_usr_reset   = usr_reset_i[0];
  assign bscan_user1_usr_runtest = usr_runtest_i[0];
  assign bscan_user1_usr_sel     = usr_sel_i[0];
  assign bscan_user1_usr_shift   = usr_shift_i[0];
  assign bscan_user1_usr_tck     = usr_tck_i[0];
  assign bscan_user1_usr_tdi     = usr_tdi_i[0];
  assign bscan_user1_usr_tms     = usr_tms_i[0];
  assign bscan_user1_usr_update  = usr_update_i[0];
  assign usr_tdo_i[0] = bscan_user1_usr_tdo;

  assign bscan_user2_usr_capture = usr_capture_i[1];
  assign bscan_user2_usr_drck    = usr_drck_i[1];
  assign bscan_user2_usr_reset   = usr_reset_i[1];
  assign bscan_user2_usr_runtest = usr_runtest_i[1];
  assign bscan_user2_usr_sel     = usr_sel_i[1];
  assign bscan_user2_usr_shift   = usr_shift_i[1];
  assign bscan_user2_usr_tck     = usr_tck_i[1];
  assign bscan_user2_usr_tdi     = usr_tdi_i[1];
  assign bscan_user2_usr_tms     = usr_tms_i[1];
  assign bscan_user2_usr_update  = usr_update_i[1];
  assign usr_tdo_i[1] = bscan_user2_usr_tdo;

  assign bscan_user3_usr_capture = usr_capture_i[2];
  assign bscan_user3_usr_drck    = usr_drck_i[2];
  assign bscan_user3_usr_reset   = usr_reset_i[2];
  assign bscan_user3_usr_runtest = usr_runtest_i[2];
  assign bscan_user3_usr_sel     = usr_sel_i[2];
  assign bscan_user3_usr_shift   = usr_shift_i[2];
  assign bscan_user3_usr_tck     = usr_tck_i[2];
  assign bscan_user3_usr_tdi     = usr_tdi_i[2];
  assign bscan_user3_usr_tms     = usr_tms_i[2];
  assign bscan_user3_usr_update  = usr_update_i[2];
  assign usr_tdo_i[2] = bscan_user3_usr_tdo;

  assign bscan_user4_usr_capture = usr_capture_i[3];
  assign bscan_user4_usr_drck    = usr_drck_i[3];
  assign bscan_user4_usr_reset   = usr_reset_i[3];
  assign bscan_user4_usr_runtest = usr_runtest_i[3];
  assign bscan_user4_usr_sel     = usr_sel_i[3];
  assign bscan_user4_usr_shift   = usr_shift_i[3];
  assign bscan_user4_usr_tck     = usr_tck_i[3];
  assign bscan_user4_usr_tdi     = usr_tdi_i[3];
  assign bscan_user4_usr_tms     = usr_tms_i[3];
  assign bscan_user4_usr_update  = usr_update_i[3];
  assign usr_tdo_i[3] = bscan_user4_usr_tdo;
 
generate
    if (C_DIFF_RW_CLK_PL_AXI_FPD == 0) begin : clk_assign0
    if(C_ACE_LITE0 == 1)
       begin
         assign pl_axi_fpd0_rclk_temp  =  pl_acelite_fpd0_aclk;
         assign pl_axi_fpd0_wclk_temp  =  pl_acelite_fpd0_aclk;
	   end
	   else 
	   begin
         assign pl_axi_fpd0_rclk_temp  =  pl_axi_fpd0_aclk;
         assign pl_axi_fpd0_wclk_temp  =  pl_axi_fpd0_aclk;
       end  
    if(C_ACE_LITE1 == 1)
       begin
         assign pl_axi_fpd1_rclk_temp  =  pl_acelite_fpd1_aclk;
         assign pl_axi_fpd1_wclk_temp  =  pl_acelite_fpd1_aclk;
	   end
	   else 
	   begin
         assign pl_axi_fpd1_rclk_temp  =  pl_axi_fpd1_aclk;
         assign pl_axi_fpd1_wclk_temp  =  pl_axi_fpd1_aclk;
       end  
    if(C_ACE_LITE2 == 1)
       begin
         assign pl_axi_fpd2_rclk_temp  =  pl_acelite_fpd2_aclk;
         assign pl_axi_fpd2_wclk_temp  =  pl_acelite_fpd2_aclk;
	   end
	   else 
	   begin
         assign pl_axi_fpd2_rclk_temp  =  pl_axi_fpd2_aclk;
         assign pl_axi_fpd2_wclk_temp  =  pl_axi_fpd2_aclk;
       end  
     if(C_ACE_LITE3 == 1)
       begin
         assign pl_axi_fpd3_rclk_temp  =  pl_acelite_fpd3_aclk;
         assign pl_axi_fpd3_wclk_temp  =  pl_acelite_fpd3_aclk;
	   end
	   else 
	   begin
         assign pl_axi_fpd3_rclk_temp  =  pl_axi_fpd3_aclk;
         assign pl_axi_fpd3_wclk_temp  =  pl_axi_fpd3_aclk;
       end
   end   
   else begin
     
	 if(C_ACE_LITE0 == 1)
       begin
         assign pl_axi_fpd0_rclk_temp  =  pl_acelite_fpd0_rclk;
         assign pl_axi_fpd0_wclk_temp  =  pl_acelite_fpd0_wclk;
	   end 
	   else
	   begin
         assign pl_axi_fpd0_rclk_temp  =  pl_axi_fpd0_rclk;
         assign pl_axi_fpd0_wclk_temp  =  pl_axi_fpd0_wclk;
	   end
    if(C_ACE_LITE1 == 1)
       begin
         assign pl_axi_fpd1_rclk_temp  =  pl_acelite_fpd1_rclk;
         assign pl_axi_fpd1_wclk_temp  =  pl_acelite_fpd1_wclk;
	   end
	   else 
	   begin
         assign pl_axi_fpd1_rclk_temp  =  pl_axi_fpd1_rclk;
         assign pl_axi_fpd1_wclk_temp  =  pl_axi_fpd1_wclk;
       end
  if(C_ACE_LITE2 == 1)
       begin
         assign pl_axi_fpd2_rclk_temp  =  pl_acelite_fpd2_rclk;
         assign pl_axi_fpd2_wclk_temp  =  pl_acelite_fpd2_wclk;
	   end 
	   else
	   begin
         assign pl_axi_fpd2_rclk_temp  =  pl_axi_fpd2_rclk;
         assign pl_axi_fpd2_wclk_temp  =  pl_axi_fpd2_wclk;
       end  
       
     if(C_ACE_LITE3 == 1)
       begin
         assign pl_axi_fpd3_rclk_temp  =  pl_acelite_fpd3_rclk;
         assign pl_axi_fpd3_wclk_temp  =  pl_acelite_fpd3_wclk;
	   end 
	   else
	   begin
         assign pl_axi_fpd3_rclk_temp  =  pl_axi_fpd3_rclk;
         assign pl_axi_fpd3_wclk_temp  =  pl_axi_fpd3_wclk;
       end
    end

    if (C_DIFF_RW_CLK_PL_AXI_LPD == 0) begin : clk_assign4
      assign pl_axi_lpd_rclk_temp  =  pl_axi_lpd_aclk;
      assign pl_axi_lpd_wclk_temp  =  pl_axi_lpd_aclk;
    end
    else begin
      assign pl_axi_lpd_rclk_temp  =  pl_axi_lpd_rclk;
      assign pl_axi_lpd_wclk_temp  =  pl_axi_lpd_wclk;
    end
  endgenerate

  generate 
   if(C_PS_USE_PL_AXI_FPD0 == 1)
   begin
     if(C_ACE_LITE0 == 1)
       begin
         assign pl_axi_fpd0_arready = 'b0;
         assign pl_axi_fpd0_arreadychk = 'b0;
         assign pl_axi_fpd0_awready = 'b0;
         assign pl_axi_fpd0_awreadychk = 'b0;
         assign pl_axi_fpd0_bid = 'b0;
         assign pl_axi_fpd0_bidchk = 'b0;
         assign pl_axi_fpd0_bresp = 'b0;
         assign pl_axi_fpd0_brespchk = 'b0;
         assign pl_axi_fpd0_bvalid = 'b0;
         assign pl_axi_fpd0_bvalidchk = 'b0;
         assign pl_axi_fpd0_rdata = 'b0;
         assign pl_axi_fpd0_rdatachk = 'b0;
         assign pl_axi_fpd0_rid = 'b0;
         assign pl_axi_fpd0_ridchk = 'b0;
         assign pl_axi_fpd0_rlast = 'b0;
         assign pl_axi_fpd0_rlastchk = 'b0;
         assign pl_axi_fpd0_rresp = 'b0;
         assign pl_axi_fpd0_rrespchk = 'b0;
         assign pl_axi_fpd0_rvalid = 'b0;
         assign pl_axi_fpd0_rvalidchk = 'b0;
         assign pl_axi_fpd0_wready = 'b0;
         assign pl_axi_fpd0_wreadychk = 'b0;
         assign pl_axi_fpd0_racount = 'b0;
         assign pl_axi_fpd0_racountchk = 'b0;
         assign pl_axi_fpd0_rcount = 'b0;
         assign pl_axi_fpd0_rcountchk = 'b0;
         assign pl_axi_fpd0_wacount = 'b0;
         assign pl_axi_fpd0_wacountchk = 'b0;
         assign pl_axi_fpd0_wcount = 'b0;
         assign pl_axi_fpd0_wcountchk = 'b0;
         
         assign pl_acelite_fpd0_arready    = pl_axi_fpd0_arready_temp;
         assign pl_acelite_fpd0_arreadychk = pl_axi_fpd0_arreadychk_temp;
         assign pl_acelite_fpd0_awready    = pl_axi_fpd0_awready_temp;
         assign pl_acelite_fpd0_awreadychk = pl_axi_fpd0_awreadychk_temp;
         assign pl_acelite_fpd0_bid        = pl_axi_fpd0_bid_temp;
         assign pl_acelite_fpd0_bidchk     = pl_axi_fpd0_bidchk_temp;
         assign pl_acelite_fpd0_bresp      = pl_axi_fpd0_bresp_temp;
         assign pl_acelite_fpd0_brespchk   = pl_axi_fpd0_brespchk_temp;
         assign pl_acelite_fpd0_bvalid     = pl_axi_fpd0_bvalid_temp;
         assign pl_acelite_fpd0_bvalidchk  = pl_axi_fpd0_bvalidchk_temp;
         assign pl_acelite_fpd0_rdata      = pl_axi_fpd0_rdata_temp;
         assign pl_acelite_fpd0_rdatachk   = pl_axi_fpd0_rdatachk_temp;
         assign pl_acelite_fpd0_rid        = pl_axi_fpd0_rid_temp;
         assign pl_acelite_fpd0_ridchk     = pl_axi_fpd0_ridchk_temp;
         assign pl_acelite_fpd0_rlast      = pl_axi_fpd0_rlast_temp;
         assign pl_acelite_fpd0_rlastchk   = pl_axi_fpd0_rlastchk_temp;
         assign pl_acelite_fpd0_rresp      = pl_axi_fpd0_rresp_temp;
         assign pl_acelite_fpd0_rrespchk   = pl_axi_fpd0_rrespchk_temp;
         assign pl_acelite_fpd0_rvalid     = pl_axi_fpd0_rvalid_temp;
         assign pl_acelite_fpd0_rvalidchk  = pl_axi_fpd0_rvalidchk_temp;
         assign pl_acelite_fpd0_wready     = pl_axi_fpd0_wready_temp;
         assign pl_acelite_fpd0_wreadychk  = pl_axi_fpd0_wreadychk_temp;
         assign pl_acelite_fpd0_racount    = pl_axi_fpd0_racount_temp;
         assign pl_acelite_fpd0_racountchk = pl_axi_fpd0_racountchk_temp;
         assign pl_acelite_fpd0_rcount     = pl_axi_fpd0_rcount_temp;
         assign pl_acelite_fpd0_rcountchk  = pl_axi_fpd0_rcountchk_temp;
         assign pl_acelite_fpd0_wacount    = pl_axi_fpd0_wacount_temp;
         assign pl_acelite_fpd0_wacountchk = pl_axi_fpd0_wacountchk_temp;
         assign pl_acelite_fpd0_wcount     = pl_axi_fpd0_wcount_temp;
         assign pl_acelite_fpd0_wcountchk  = pl_axi_fpd0_wcountchk_temp;
         	    
         assign pl_axi_fpd0_araddr_temp         = pl_acelite_fpd0_araddr;
         assign pl_axi_fpd0_araddrchk_temp      = pl_acelite_fpd0_araddrchk;
         assign pl_axi_fpd0_arburst_temp        = pl_acelite_fpd0_arburst;
         assign pl_axi_fpd0_arcache_temp        = pl_acelite_fpd0_arcache;
         assign pl_axi_fpd0_arctlchk0_temp      = pl_acelite_fpd0_arctlchk0;
         assign pl_axi_fpd0_arctlchk1_temp      = pl_acelite_fpd0_arctlchk1;
         assign pl_axi_fpd0_arctlchk2_temp      = pl_acelite_fpd0_arctlchk2;
         assign pl_axi_fpd0_ardomain_temp       = pl_acelite_fpd0_ardomain;
         assign pl_axi_fpd0_arid_temp           = pl_acelite_fpd0_arid;
         assign pl_axi_fpd0_aridchk_temp        = pl_acelite_fpd0_aridchk;
         assign pl_axi_fpd0_arlen_temp          = pl_acelite_fpd0_arlen;
         assign pl_axi_fpd0_arlenchk_temp       = pl_acelite_fpd0_arlenchk;
         assign pl_axi_fpd0_arlock_temp         = pl_acelite_fpd0_arlock;
         assign pl_axi_fpd0_arprot_temp         = pl_acelite_fpd0_arprot;
         assign pl_axi_fpd0_arqos_temp          = pl_acelite_fpd0_arqos;
         assign pl_axi_fpd0_arsize_temp         = pl_acelite_fpd0_arsize;
         assign pl_axi_fpd0_arsnoop_temp        = pl_acelite_fpd0_arsnoop;
         assign pl_axi_fpd0_aruser_temp         = pl_acelite_fpd0_aruser;
         assign pl_axi_fpd0_aruserchk_temp      = pl_acelite_fpd0_aruserchk;
         assign pl_axi_fpd0_arvalid_temp        = pl_acelite_fpd0_arvalid;
         assign pl_axi_fpd0_arvalidchk_temp     = pl_acelite_fpd0_arvalidchk;
         assign pl_axi_fpd0_awaddr_temp         = pl_acelite_fpd0_awaddr;
         assign pl_axi_fpd0_awaddrchk_temp      = pl_acelite_fpd0_awaddrchk;
         assign pl_axi_fpd0_awakeup_temp        = pl_acelite_fpd0_awakeup;
         assign pl_axi_fpd0_awakeupchk_temp     = pl_acelite_fpd0_awakeupchk;
         assign pl_axi_fpd0_awburst_temp        = pl_acelite_fpd0_awburst;
         assign pl_axi_fpd0_awcache_temp        = pl_acelite_fpd0_awcache;
         assign pl_axi_fpd0_awctlchk0_temp      = pl_acelite_fpd0_awctlchk0;
         assign pl_axi_fpd0_awctlchk1_temp      = pl_acelite_fpd0_awctlchk1;
         assign pl_axi_fpd0_awctlchk2_temp      = pl_acelite_fpd0_awctlchk2;
         assign pl_axi_fpd0_awdomain_temp       = pl_acelite_fpd0_awdomain;
         assign pl_axi_fpd0_awid_temp           = pl_acelite_fpd0_awid;
         assign pl_axi_fpd0_awidchk_temp        = pl_acelite_fpd0_awidchk;
         assign pl_axi_fpd0_awlen_temp          = pl_acelite_fpd0_awlen;
         assign pl_axi_fpd0_awlenchk_temp       = pl_acelite_fpd0_awlenchk;
         assign pl_axi_fpd0_awlock_temp         = pl_acelite_fpd0_awlock;
         assign pl_axi_fpd0_awprot_temp         = pl_acelite_fpd0_awprot;
         assign pl_axi_fpd0_awqos_temp          = pl_acelite_fpd0_awqos;
         assign pl_axi_fpd0_awsize_temp         = pl_acelite_fpd0_awsize;
         assign pl_axi_fpd0_awsnoop_temp        = pl_acelite_fpd0_awsnoop;
         assign pl_axi_fpd0_awstashlpid_temp    = pl_acelite_fpd0_awstashlpid;
         assign pl_axi_fpd0_awstashlpidchk_temp = pl_acelite_fpd0_awstashlpidchk;
         assign pl_axi_fpd0_awstashlpiden_temp  = pl_acelite_fpd0_awstashlpiden;
         assign pl_axi_fpd0_awstashnid_temp     = pl_acelite_fpd0_awstashnid;
         assign pl_axi_fpd0_awstashnidchk_temp  = pl_acelite_fpd0_awstashnidchk;
         assign pl_axi_fpd0_awstashniden_temp   = pl_acelite_fpd0_awstashniden;
         assign pl_axi_fpd0_awuser_temp         = pl_acelite_fpd0_awuser;
         assign pl_axi_fpd0_awuserchk_temp      = pl_acelite_fpd0_awuserchk;
         assign pl_axi_fpd0_awvalid_temp        = pl_acelite_fpd0_awvalid;
         assign pl_axi_fpd0_awvalidchk_temp     = pl_acelite_fpd0_awvalidchk;
         assign pl_axi_fpd0_bready_temp         = pl_acelite_fpd0_bready;
         assign pl_axi_fpd0_breadychk_temp      = pl_acelite_fpd0_breadychk;
         assign pl_axi_fpd0_rready_temp         = pl_acelite_fpd0_rready;
         assign pl_axi_fpd0_rreadychk_temp      = pl_acelite_fpd0_rreadychk;
         assign pl_axi_fpd0_wdata_temp          = pl_acelite_fpd0_wdata;
         assign pl_axi_fpd0_wdatachk_temp       = pl_acelite_fpd0_wdatachk;
         assign pl_axi_fpd0_wlast_temp          = pl_acelite_fpd0_wlast;
         assign pl_axi_fpd0_wlastchk_temp       = pl_acelite_fpd0_wlastchk;
         assign pl_axi_fpd0_wstrb_temp          = pl_acelite_fpd0_wstrb;
         assign pl_axi_fpd0_wstrbchk_temp       = pl_acelite_fpd0_wstrbchk;
         assign pl_axi_fpd0_wvalid_temp         = pl_acelite_fpd0_wvalid;
         assign pl_axi_fpd0_wvalidchk_temp      = pl_acelite_fpd0_wvalidchk;
	   end
     else
	   begin
         assign pl_axi_fpd0_arready    = pl_axi_fpd0_arready_temp;
         assign pl_axi_fpd0_arreadychk = pl_axi_fpd0_arreadychk_temp;
         assign pl_axi_fpd0_awready    = pl_axi_fpd0_awready_temp;
         assign pl_axi_fpd0_awreadychk = pl_axi_fpd0_awreadychk_temp;
         assign pl_axi_fpd0_bid        = pl_axi_fpd0_bid_temp;
         assign pl_axi_fpd0_bidchk     = pl_axi_fpd0_bidchk_temp;
         assign pl_axi_fpd0_bresp      = pl_axi_fpd0_bresp_temp;
         assign pl_axi_fpd0_brespchk   = pl_axi_fpd0_brespchk_temp;
         assign pl_axi_fpd0_bvalid     = pl_axi_fpd0_bvalid_temp;
         assign pl_axi_fpd0_bvalidchk  = pl_axi_fpd0_bvalidchk_temp;
         assign pl_axi_fpd0_rdata      = pl_axi_fpd0_rdata_temp;
         assign pl_axi_fpd0_rdatachk   = pl_axi_fpd0_rdatachk_temp;
         assign pl_axi_fpd0_rid        = pl_axi_fpd0_rid_temp;
         assign pl_axi_fpd0_ridchk     = pl_axi_fpd0_ridchk_temp;
         assign pl_axi_fpd0_rlast      = pl_axi_fpd0_rlast_temp;
         assign pl_axi_fpd0_rlastchk   = pl_axi_fpd0_rlastchk_temp;
         assign pl_axi_fpd0_rresp      = pl_axi_fpd0_rresp_temp;
         assign pl_axi_fpd0_rrespchk   = pl_axi_fpd0_rrespchk_temp;
         assign pl_axi_fpd0_rvalid     = pl_axi_fpd0_rvalid_temp;
         assign pl_axi_fpd0_rvalidchk  = pl_axi_fpd0_rvalidchk_temp;
         assign pl_axi_fpd0_wready     = pl_axi_fpd0_wready_temp;
         assign pl_axi_fpd0_wreadychk  = pl_axi_fpd0_wreadychk_temp;
         assign pl_axi_fpd0_racount    = pl_axi_fpd0_racount_temp;
         assign pl_axi_fpd0_racountchk = pl_axi_fpd0_racountchk_temp;
         assign pl_axi_fpd0_rcount     = pl_axi_fpd0_rcount_temp;
         assign pl_axi_fpd0_rcountchk  = pl_axi_fpd0_rcountchk_temp;
         assign pl_axi_fpd0_wacount    = pl_axi_fpd0_wacount_temp;
         assign pl_axi_fpd0_wacountchk = pl_axi_fpd0_wacountchk_temp;
         assign pl_axi_fpd0_wcount     = pl_axi_fpd0_wcount_temp;
         assign pl_axi_fpd0_wcountchk  = pl_axi_fpd0_wcountchk_temp;
         
         assign pl_acelite_fpd0_arready = 'b0;
         assign pl_acelite_fpd0_arreadychk = 'b0;
         assign pl_acelite_fpd0_awready = 'b0;
         assign pl_acelite_fpd0_awreadychk = 'b0;
         assign pl_acelite_fpd0_bid = 'b0;
         assign pl_acelite_fpd0_bidchk = 'b0;
         assign pl_acelite_fpd0_bresp = 'b0;
         assign pl_acelite_fpd0_brespchk = 'b0;
         assign pl_acelite_fpd0_bvalid = 'b0;
         assign pl_acelite_fpd0_bvalidchk = 'b0;
         assign pl_acelite_fpd0_rdata = 'b0;
         assign pl_acelite_fpd0_rdatachk = 'b0;
         assign pl_acelite_fpd0_rid = 'b0;
         assign pl_acelite_fpd0_ridchk = 'b0;
         assign pl_acelite_fpd0_rlast = 'b0;
         assign pl_acelite_fpd0_rlastchk = 'b0;
         assign pl_acelite_fpd0_rresp = 'b0;
         assign pl_acelite_fpd0_rrespchk = 'b0;
         assign pl_acelite_fpd0_rvalid = 'b0;
         assign pl_acelite_fpd0_rvalidchk = 'b0;
         assign pl_acelite_fpd0_wready = 'b0;
         assign pl_acelite_fpd0_wreadychk = 'b0;
         assign pl_acelite_fpd0_racount = 'b0;
         assign pl_acelite_fpd0_racountchk = 'b0;
         assign pl_acelite_fpd0_rcount = 'b0;
         assign pl_acelite_fpd0_rcountchk = 'b0;
         assign pl_acelite_fpd0_wacount = 'b0;
         assign pl_acelite_fpd0_wacountchk = 'b0;
         assign pl_acelite_fpd0_wcount = 'b0;
         assign pl_acelite_fpd0_wcountchk = 'b0;
        
         assign pl_axi_fpd0_araddr_temp         = pl_axi_fpd0_araddr;
         assign pl_axi_fpd0_araddrchk_temp      = pl_axi_fpd0_araddrchk;
         assign pl_axi_fpd0_arburst_temp        = pl_axi_fpd0_arburst;
         assign pl_axi_fpd0_arcache_temp        = pl_axi_fpd0_arcache;
         assign pl_axi_fpd0_arctlchk0_temp      = pl_axi_fpd0_arctlchk0;
         assign pl_axi_fpd0_arctlchk1_temp      = pl_axi_fpd0_arctlchk1;
         assign pl_axi_fpd0_arctlchk2_temp      = pl_axi_fpd0_arctlchk2;
         assign pl_axi_fpd0_ardomain_temp       = pl_axi_fpd0_ardomain;
         assign pl_axi_fpd0_arid_temp           = pl_axi_fpd0_arid;
         assign pl_axi_fpd0_aridchk_temp        = pl_axi_fpd0_aridchk;
         assign pl_axi_fpd0_arlen_temp          = pl_axi_fpd0_arlen;
         assign pl_axi_fpd0_arlenchk_temp       = pl_axi_fpd0_arlenchk;
         assign pl_axi_fpd0_arlock_temp         = pl_axi_fpd0_arlock;
         assign pl_axi_fpd0_arprot_temp         = pl_axi_fpd0_arprot;
         assign pl_axi_fpd0_arqos_temp          = pl_axi_fpd0_arqos;
         assign pl_axi_fpd0_arsize_temp         = pl_axi_fpd0_arsize;
         assign pl_axi_fpd0_arsnoop_temp        = pl_axi_fpd0_arsnoop;
         assign pl_axi_fpd0_aruser_temp         = pl_axi_fpd0_aruser;
         assign pl_axi_fpd0_aruserchk_temp      = pl_axi_fpd0_aruserchk;
         assign pl_axi_fpd0_arvalid_temp        = pl_axi_fpd0_arvalid;
         assign pl_axi_fpd0_arvalidchk_temp     = pl_axi_fpd0_arvalidchk;
         assign pl_axi_fpd0_awaddr_temp         = pl_axi_fpd0_awaddr;
         assign pl_axi_fpd0_awaddrchk_temp      = pl_axi_fpd0_awaddrchk;
         assign pl_axi_fpd0_awakeup_temp        = pl_axi_fpd0_awakeup;
         assign pl_axi_fpd0_awakeupchk_temp     = pl_axi_fpd0_awakeupchk;
         assign pl_axi_fpd0_awburst_temp        = pl_axi_fpd0_awburst;
         assign pl_axi_fpd0_awcache_temp        = pl_axi_fpd0_awcache;
         assign pl_axi_fpd0_awctlchk0_temp      = pl_axi_fpd0_awctlchk0;
         assign pl_axi_fpd0_awctlchk1_temp      = pl_axi_fpd0_awctlchk1;
         assign pl_axi_fpd0_awctlchk2_temp      = pl_axi_fpd0_awctlchk2;
         assign pl_axi_fpd0_awdomain_temp       = pl_axi_fpd0_awdomain;
         assign pl_axi_fpd0_awid_temp           = pl_axi_fpd0_awid;
         assign pl_axi_fpd0_awidchk_temp        = pl_axi_fpd0_awidchk;
         assign pl_axi_fpd0_awlen_temp          = pl_axi_fpd0_awlen;
         assign pl_axi_fpd0_awlenchk_temp       = pl_axi_fpd0_awlenchk;
         assign pl_axi_fpd0_awlock_temp         = pl_axi_fpd0_awlock;
         assign pl_axi_fpd0_awprot_temp         = pl_axi_fpd0_awprot;
         assign pl_axi_fpd0_awqos_temp          = pl_axi_fpd0_awqos;
         assign pl_axi_fpd0_awsize_temp         = pl_axi_fpd0_awsize;
         assign pl_axi_fpd0_awsnoop_temp        = pl_axi_fpd0_awsnoop;
         assign pl_axi_fpd0_awstashlpid_temp    = pl_axi_fpd0_awstashlpid;
         assign pl_axi_fpd0_awstashlpidchk_temp = pl_axi_fpd0_awstashlpidchk;
         assign pl_axi_fpd0_awstashlpiden_temp  = pl_axi_fpd0_awstashlpiden;
         assign pl_axi_fpd0_awstashnid_temp     = pl_axi_fpd0_awstashnid;
         assign pl_axi_fpd0_awstashnidchk_temp  = pl_axi_fpd0_awstashnidchk;
         assign pl_axi_fpd0_awstashniden_temp   = pl_axi_fpd0_awstashniden;
         assign pl_axi_fpd0_awuser_temp         = pl_axi_fpd0_awuser;
         assign pl_axi_fpd0_awuserchk_temp      = pl_axi_fpd0_awuserchk;
         assign pl_axi_fpd0_awvalid_temp        = pl_axi_fpd0_awvalid;
         assign pl_axi_fpd0_awvalidchk_temp     = pl_axi_fpd0_awvalidchk;
         assign pl_axi_fpd0_bready_temp         = pl_axi_fpd0_bready;
         assign pl_axi_fpd0_breadychk_temp      = pl_axi_fpd0_breadychk;
         assign pl_axi_fpd0_rready_temp         = pl_axi_fpd0_rready;
         assign pl_axi_fpd0_rreadychk_temp      = pl_axi_fpd0_rreadychk;
         assign pl_axi_fpd0_wdata_temp          = pl_axi_fpd0_wdata;
         assign pl_axi_fpd0_wdatachk_temp       = pl_axi_fpd0_wdatachk;
         assign pl_axi_fpd0_wlast_temp          = pl_axi_fpd0_wlast;
         assign pl_axi_fpd0_wlastchk_temp       = pl_axi_fpd0_wlastchk;
         assign pl_axi_fpd0_wstrb_temp          = pl_axi_fpd0_wstrb;
         assign pl_axi_fpd0_wstrbchk_temp       = pl_axi_fpd0_wstrbchk;
         assign pl_axi_fpd0_wvalid_temp         = pl_axi_fpd0_wvalid;
         assign pl_axi_fpd0_wvalidchk_temp      = pl_axi_fpd0_wvalidchk;
	   end
   end
  endgenerate
  
  generate 
   if(C_PS_USE_PL_AXI_FPD1 == 1)
   begin
     if(C_ACE_LITE1 == 1)
       begin
         assign pl_axi_fpd1_arready = 'b0;
         assign pl_axi_fpd1_arreadychk = 'b0;
         assign pl_axi_fpd1_awready = 'b0;
         assign pl_axi_fpd1_awreadychk = 'b0;
         assign pl_axi_fpd1_bid = 'b0;
         assign pl_axi_fpd1_bidchk = 'b0;
         assign pl_axi_fpd1_bresp = 'b0;
         assign pl_axi_fpd1_brespchk = 'b0;
         assign pl_axi_fpd1_bvalid = 'b0;
         assign pl_axi_fpd1_bvalidchk = 'b0;
         assign pl_axi_fpd1_rdata = 'b0;
         assign pl_axi_fpd1_rdatachk = 'b0;
         assign pl_axi_fpd1_rid = 'b0;
         assign pl_axi_fpd1_ridchk = 'b0;
         assign pl_axi_fpd1_rlast = 'b0;
         assign pl_axi_fpd1_rlastchk = 'b0;
         assign pl_axi_fpd1_rresp = 'b0;
         assign pl_axi_fpd1_rrespchk = 'b0;
         assign pl_axi_fpd1_rvalid = 'b0;
         assign pl_axi_fpd1_rvalidchk = 'b0;
         assign pl_axi_fpd1_wready = 'b0;
         assign pl_axi_fpd1_wreadychk = 'b0;
         assign pl_axi_fpd1_racount = 'b0;
         assign pl_axi_fpd1_racountchk = 'b0;
         assign pl_axi_fpd1_rcount = 'b0;
         assign pl_axi_fpd1_rcountchk = 'b0;
         assign pl_axi_fpd1_wacount = 'b0;
         assign pl_axi_fpd1_wacountchk = 'b0;
         assign pl_axi_fpd1_wcount = 'b0;
         assign pl_axi_fpd1_wcountchk = 'b0;
         
         assign pl_acelite_fpd1_arready    = pl_axi_fpd1_arready_temp;
         assign pl_acelite_fpd1_arreadychk = pl_axi_fpd1_arreadychk_temp;
         assign pl_acelite_fpd1_awready    = pl_axi_fpd1_awready_temp;
         assign pl_acelite_fpd1_awreadychk = pl_axi_fpd1_awreadychk_temp;
         assign pl_acelite_fpd1_bid        = pl_axi_fpd1_bid_temp;
         assign pl_acelite_fpd1_bidchk     = pl_axi_fpd1_bidchk_temp;
         assign pl_acelite_fpd1_bresp      = pl_axi_fpd1_bresp_temp;
         assign pl_acelite_fpd1_brespchk   = pl_axi_fpd1_brespchk_temp;
         assign pl_acelite_fpd1_bvalid     = pl_axi_fpd1_bvalid_temp;
         assign pl_acelite_fpd1_bvalidchk  = pl_axi_fpd1_bvalidchk_temp;
         assign pl_acelite_fpd1_rdata      = pl_axi_fpd1_rdata_temp;
         assign pl_acelite_fpd1_rdatachk   = pl_axi_fpd1_rdatachk_temp;
         assign pl_acelite_fpd1_rid        = pl_axi_fpd1_rid_temp;
         assign pl_acelite_fpd1_ridchk     = pl_axi_fpd1_ridchk_temp;
         assign pl_acelite_fpd1_rlast      = pl_axi_fpd1_rlast_temp;
         assign pl_acelite_fpd1_rlastchk   = pl_axi_fpd1_rlastchk_temp;
         assign pl_acelite_fpd1_rresp      = pl_axi_fpd1_rresp_temp;
         assign pl_acelite_fpd1_rrespchk   = pl_axi_fpd1_rrespchk_temp;
         assign pl_acelite_fpd1_rvalid     = pl_axi_fpd1_rvalid_temp;
         assign pl_acelite_fpd1_rvalidchk  = pl_axi_fpd1_rvalidchk_temp;
         assign pl_acelite_fpd1_wready     = pl_axi_fpd1_wready_temp;
         assign pl_acelite_fpd1_wreadychk  = pl_axi_fpd1_wreadychk_temp;
         assign pl_acelite_fpd1_racount    = pl_axi_fpd1_racount_temp;
         assign pl_acelite_fpd1_racountchk = pl_axi_fpd1_racountchk_temp;
         assign pl_acelite_fpd1_rcount     = pl_axi_fpd1_rcount_temp;
         assign pl_acelite_fpd1_rcountchk  = pl_axi_fpd1_rcountchk_temp;
         assign pl_acelite_fpd1_wacount    = pl_axi_fpd1_wacount_temp;
         assign pl_acelite_fpd1_wacountchk = pl_axi_fpd1_wacountchk_temp;
         assign pl_acelite_fpd1_wcount     = pl_axi_fpd1_wcount_temp;
         assign pl_acelite_fpd1_wcountchk  = pl_axi_fpd1_wcountchk_temp;
         	    
         assign pl_axi_fpd1_araddr_temp         = pl_acelite_fpd1_araddr;
         assign pl_axi_fpd1_araddrchk_temp      = pl_acelite_fpd1_araddrchk;
         assign pl_axi_fpd1_arburst_temp        = pl_acelite_fpd1_arburst;
         assign pl_axi_fpd1_arcache_temp        = pl_acelite_fpd1_arcache;
         assign pl_axi_fpd1_arctlchk0_temp      = pl_acelite_fpd1_arctlchk0;
         assign pl_axi_fpd1_arctlchk1_temp      = pl_acelite_fpd1_arctlchk1;
         assign pl_axi_fpd1_arctlchk2_temp      = pl_acelite_fpd1_arctlchk2;
         assign pl_axi_fpd1_ardomain_temp       = pl_acelite_fpd1_ardomain;
         assign pl_axi_fpd1_arid_temp           = pl_acelite_fpd1_arid;
         assign pl_axi_fpd1_aridchk_temp        = pl_acelite_fpd1_aridchk;
         assign pl_axi_fpd1_arlen_temp          = pl_acelite_fpd1_arlen;
         assign pl_axi_fpd1_arlenchk_temp       = pl_acelite_fpd1_arlenchk;
         assign pl_axi_fpd1_arlock_temp         = pl_acelite_fpd1_arlock;
         assign pl_axi_fpd1_arprot_temp         = pl_acelite_fpd1_arprot;
         assign pl_axi_fpd1_arqos_temp          = pl_acelite_fpd1_arqos;
         assign pl_axi_fpd1_arsize_temp         = pl_acelite_fpd1_arsize;
         assign pl_axi_fpd1_arsnoop_temp        = pl_acelite_fpd1_arsnoop;
         assign pl_axi_fpd1_aruser_temp         = pl_acelite_fpd1_aruser;
         assign pl_axi_fpd1_aruserchk_temp      = pl_acelite_fpd1_aruserchk;
         assign pl_axi_fpd1_arvalid_temp        = pl_acelite_fpd1_arvalid;
         assign pl_axi_fpd1_arvalidchk_temp     = pl_acelite_fpd1_arvalidchk;
         assign pl_axi_fpd1_awaddr_temp         = pl_acelite_fpd1_awaddr;
         assign pl_axi_fpd1_awaddrchk_temp      = pl_acelite_fpd1_awaddrchk;
         assign pl_axi_fpd1_awakeup_temp        = pl_acelite_fpd1_awakeup;
         assign pl_axi_fpd1_awakeupchk_temp     = pl_acelite_fpd1_awakeupchk;
         assign pl_axi_fpd1_awburst_temp        = pl_acelite_fpd1_awburst;
         assign pl_axi_fpd1_awcache_temp        = pl_acelite_fpd1_awcache;
         assign pl_axi_fpd1_awctlchk0_temp      = pl_acelite_fpd1_awctlchk0;
         assign pl_axi_fpd1_awctlchk1_temp      = pl_acelite_fpd1_awctlchk1;
         assign pl_axi_fpd1_awctlchk2_temp      = pl_acelite_fpd1_awctlchk2;
         assign pl_axi_fpd1_awdomain_temp       = pl_acelite_fpd1_awdomain;
         assign pl_axi_fpd1_awid_temp           = pl_acelite_fpd1_awid;
         assign pl_axi_fpd1_awidchk_temp        = pl_acelite_fpd1_awidchk;
         assign pl_axi_fpd1_awlen_temp          = pl_acelite_fpd1_awlen;
         assign pl_axi_fpd1_awlenchk_temp       = pl_acelite_fpd1_awlenchk;
         assign pl_axi_fpd1_awlock_temp         = pl_acelite_fpd1_awlock;
         assign pl_axi_fpd1_awprot_temp         = pl_acelite_fpd1_awprot;
         assign pl_axi_fpd1_awqos_temp          = pl_acelite_fpd1_awqos;
         assign pl_axi_fpd1_awsize_temp         = pl_acelite_fpd1_awsize;
         assign pl_axi_fpd1_awsnoop_temp        = pl_acelite_fpd1_awsnoop;
         assign pl_axi_fpd1_awstashlpid_temp    = pl_acelite_fpd1_awstashlpid;
         assign pl_axi_fpd1_awstashlpidchk_temp = pl_acelite_fpd1_awstashlpidchk;
         assign pl_axi_fpd1_awstashlpiden_temp  = pl_acelite_fpd1_awstashlpiden;
         assign pl_axi_fpd1_awstashnid_temp     = pl_acelite_fpd1_awstashnid;
         assign pl_axi_fpd1_awstashnidchk_temp  = pl_acelite_fpd1_awstashnidchk;
         assign pl_axi_fpd1_awstashniden_temp   = pl_acelite_fpd1_awstashniden;
         assign pl_axi_fpd1_awuser_temp         = pl_acelite_fpd1_awuser;
         assign pl_axi_fpd1_awuserchk_temp      = pl_acelite_fpd1_awuserchk;
         assign pl_axi_fpd1_awvalid_temp        = pl_acelite_fpd1_awvalid;
         assign pl_axi_fpd1_awvalidchk_temp     = pl_acelite_fpd1_awvalidchk;
         assign pl_axi_fpd1_bready_temp         = pl_acelite_fpd1_bready;
         assign pl_axi_fpd1_breadychk_temp      = pl_acelite_fpd1_breadychk;
         assign pl_axi_fpd1_rready_temp         = pl_acelite_fpd1_rready;
         assign pl_axi_fpd1_rreadychk_temp      = pl_acelite_fpd1_rreadychk;
         assign pl_axi_fpd1_wdata_temp          = pl_acelite_fpd1_wdata;
         assign pl_axi_fpd1_wdatachk_temp       = pl_acelite_fpd1_wdatachk;
         assign pl_axi_fpd1_wlast_temp          = pl_acelite_fpd1_wlast;
         assign pl_axi_fpd1_wlastchk_temp       = pl_acelite_fpd1_wlastchk;
         assign pl_axi_fpd1_wstrb_temp          = pl_acelite_fpd1_wstrb;
         assign pl_axi_fpd1_wstrbchk_temp       = pl_acelite_fpd1_wstrbchk;
         assign pl_axi_fpd1_wvalid_temp         = pl_acelite_fpd1_wvalid;
         assign pl_axi_fpd1_wvalidchk_temp      = pl_acelite_fpd1_wvalidchk;
	   end
     else
	   begin
         assign pl_axi_fpd1_arready    = pl_axi_fpd1_arready_temp;
         assign pl_axi_fpd1_arreadychk = pl_axi_fpd1_arreadychk_temp;
         assign pl_axi_fpd1_awready    = pl_axi_fpd1_awready_temp;
         assign pl_axi_fpd1_awreadychk = pl_axi_fpd1_awreadychk_temp;
         assign pl_axi_fpd1_bid        = pl_axi_fpd1_bid_temp;
         assign pl_axi_fpd1_bidchk     = pl_axi_fpd1_bidchk_temp;
         assign pl_axi_fpd1_bresp      = pl_axi_fpd1_bresp_temp;
         assign pl_axi_fpd1_brespchk   = pl_axi_fpd1_brespchk_temp;
         assign pl_axi_fpd1_bvalid     = pl_axi_fpd1_bvalid_temp;
         assign pl_axi_fpd1_bvalidchk  = pl_axi_fpd1_bvalidchk_temp;
         assign pl_axi_fpd1_rdata      = pl_axi_fpd1_rdata_temp;
         assign pl_axi_fpd1_rdatachk   = pl_axi_fpd1_rdatachk_temp;
         assign pl_axi_fpd1_rid        = pl_axi_fpd1_rid_temp;
         assign pl_axi_fpd1_ridchk     = pl_axi_fpd1_ridchk_temp;
         assign pl_axi_fpd1_rlast      = pl_axi_fpd1_rlast_temp;
         assign pl_axi_fpd1_rlastchk   = pl_axi_fpd1_rlastchk_temp;
         assign pl_axi_fpd1_rresp      = pl_axi_fpd1_rresp_temp;
         assign pl_axi_fpd1_rrespchk   = pl_axi_fpd1_rrespchk_temp;
         assign pl_axi_fpd1_rvalid     = pl_axi_fpd1_rvalid_temp;
         assign pl_axi_fpd1_rvalidchk  = pl_axi_fpd1_rvalidchk_temp;
         assign pl_axi_fpd1_wready     = pl_axi_fpd1_wready_temp;
         assign pl_axi_fpd1_wreadychk  = pl_axi_fpd1_wreadychk_temp;
         assign pl_axi_fpd1_racount    = pl_axi_fpd1_racount_temp;
         assign pl_axi_fpd1_racountchk = pl_axi_fpd1_racountchk_temp;
         assign pl_axi_fpd1_rcount     = pl_axi_fpd1_rcount_temp;
         assign pl_axi_fpd1_rcountchk  = pl_axi_fpd1_rcountchk_temp;
         assign pl_axi_fpd1_wacount    = pl_axi_fpd1_wacount_temp;
         assign pl_axi_fpd1_wacountchk = pl_axi_fpd1_wacountchk_temp;
         assign pl_axi_fpd1_wcount     = pl_axi_fpd1_wcount_temp;
         assign pl_axi_fpd1_wcountchk  = pl_axi_fpd1_wcountchk_temp;
         
         assign pl_acelite_fpd1_arready = 'b0;
         assign pl_acelite_fpd1_arreadychk = 'b0;
         assign pl_acelite_fpd1_awready = 'b0;
         assign pl_acelite_fpd1_awreadychk = 'b0;
         assign pl_acelite_fpd1_bid = 'b0;
         assign pl_acelite_fpd1_bidchk = 'b0;
         assign pl_acelite_fpd1_bresp = 'b0;
         assign pl_acelite_fpd1_brespchk = 'b0;
         assign pl_acelite_fpd1_bvalid = 'b0;
         assign pl_acelite_fpd1_bvalidchk = 'b0;
         assign pl_acelite_fpd1_rdata = 'b0;
         assign pl_acelite_fpd1_rdatachk = 'b0;
         assign pl_acelite_fpd1_rid = 'b0;
         assign pl_acelite_fpd1_ridchk = 'b0;
         assign pl_acelite_fpd1_rlast = 'b0;
         assign pl_acelite_fpd1_rlastchk = 'b0;
         assign pl_acelite_fpd1_rresp = 'b0;
         assign pl_acelite_fpd1_rrespchk = 'b0;
         assign pl_acelite_fpd1_rvalid = 'b0;
         assign pl_acelite_fpd1_rvalidchk = 'b0;
         assign pl_acelite_fpd1_wready = 'b0;
         assign pl_acelite_fpd1_wreadychk = 'b0;
         assign pl_acelite_fpd1_racount = 'b0;
         assign pl_acelite_fpd1_racountchk = 'b0;
         assign pl_acelite_fpd1_rcount = 'b0;
         assign pl_acelite_fpd1_rcountchk = 'b0;
         assign pl_acelite_fpd1_wacount = 'b0;
         assign pl_acelite_fpd1_wacountchk = 'b0;
         assign pl_acelite_fpd1_wcount = 'b0;
         assign pl_acelite_fpd1_wcountchk = 'b0;
        
         assign pl_axi_fpd1_araddr_temp         = pl_axi_fpd1_araddr;
         assign pl_axi_fpd1_araddrchk_temp      = pl_axi_fpd1_araddrchk;
         assign pl_axi_fpd1_arburst_temp        = pl_axi_fpd1_arburst;
         assign pl_axi_fpd1_arcache_temp        = pl_axi_fpd1_arcache;
         assign pl_axi_fpd1_arctlchk0_temp      = pl_axi_fpd1_arctlchk0;
         assign pl_axi_fpd1_arctlchk1_temp      = pl_axi_fpd1_arctlchk1;
         assign pl_axi_fpd1_arctlchk2_temp      = pl_axi_fpd1_arctlchk2;
         assign pl_axi_fpd1_ardomain_temp       = pl_axi_fpd1_ardomain;
         assign pl_axi_fpd1_arid_temp           = pl_axi_fpd1_arid;
         assign pl_axi_fpd1_aridchk_temp        = pl_axi_fpd1_aridchk;
         assign pl_axi_fpd1_arlen_temp          = pl_axi_fpd1_arlen;
         assign pl_axi_fpd1_arlenchk_temp       = pl_axi_fpd1_arlenchk;
         assign pl_axi_fpd1_arlock_temp         = pl_axi_fpd1_arlock;
         assign pl_axi_fpd1_arprot_temp         = pl_axi_fpd1_arprot;
         assign pl_axi_fpd1_arqos_temp          = pl_axi_fpd1_arqos;
         assign pl_axi_fpd1_arsize_temp         = pl_axi_fpd1_arsize;
         assign pl_axi_fpd1_arsnoop_temp        = pl_axi_fpd1_arsnoop;
         assign pl_axi_fpd1_aruser_temp         = pl_axi_fpd1_aruser;
         assign pl_axi_fpd1_aruserchk_temp      = pl_axi_fpd1_aruserchk;
         assign pl_axi_fpd1_arvalid_temp        = pl_axi_fpd1_arvalid;
         assign pl_axi_fpd1_arvalidchk_temp     = pl_axi_fpd1_arvalidchk;
         assign pl_axi_fpd1_awaddr_temp         = pl_axi_fpd1_awaddr;
         assign pl_axi_fpd1_awaddrchk_temp      = pl_axi_fpd1_awaddrchk;
         assign pl_axi_fpd1_awakeup_temp        = pl_axi_fpd1_awakeup;
         assign pl_axi_fpd1_awakeupchk_temp     = pl_axi_fpd1_awakeupchk;
         assign pl_axi_fpd1_awburst_temp        = pl_axi_fpd1_awburst;
         assign pl_axi_fpd1_awcache_temp        = pl_axi_fpd1_awcache;
         assign pl_axi_fpd1_awctlchk0_temp      = pl_axi_fpd1_awctlchk0;
         assign pl_axi_fpd1_awctlchk1_temp      = pl_axi_fpd1_awctlchk1;
         assign pl_axi_fpd1_awctlchk2_temp      = pl_axi_fpd1_awctlchk2;
         assign pl_axi_fpd1_awdomain_temp       = pl_axi_fpd1_awdomain;
         assign pl_axi_fpd1_awid_temp           = pl_axi_fpd1_awid;
         assign pl_axi_fpd1_awidchk_temp        = pl_axi_fpd1_awidchk;
         assign pl_axi_fpd1_awlen_temp          = pl_axi_fpd1_awlen;
         assign pl_axi_fpd1_awlenchk_temp       = pl_axi_fpd1_awlenchk;
         assign pl_axi_fpd1_awlock_temp         = pl_axi_fpd1_awlock;
         assign pl_axi_fpd1_awprot_temp         = pl_axi_fpd1_awprot;
         assign pl_axi_fpd1_awqos_temp          = pl_axi_fpd1_awqos;
         assign pl_axi_fpd1_awsize_temp         = pl_axi_fpd1_awsize;
         assign pl_axi_fpd1_awsnoop_temp        = pl_axi_fpd1_awsnoop;
         assign pl_axi_fpd1_awstashlpid_temp    = pl_axi_fpd1_awstashlpid;
         assign pl_axi_fpd1_awstashlpidchk_temp = pl_axi_fpd1_awstashlpidchk;
         assign pl_axi_fpd1_awstashlpiden_temp  = pl_axi_fpd1_awstashlpiden;
         assign pl_axi_fpd1_awstashnid_temp     = pl_axi_fpd1_awstashnid;
         assign pl_axi_fpd1_awstashnidchk_temp  = pl_axi_fpd1_awstashnidchk;
         assign pl_axi_fpd1_awstashniden_temp   = pl_axi_fpd1_awstashniden;
         assign pl_axi_fpd1_awuser_temp         = pl_axi_fpd1_awuser;
         assign pl_axi_fpd1_awuserchk_temp      = pl_axi_fpd1_awuserchk;
         assign pl_axi_fpd1_awvalid_temp        = pl_axi_fpd1_awvalid;
         assign pl_axi_fpd1_awvalidchk_temp     = pl_axi_fpd1_awvalidchk;
         assign pl_axi_fpd1_bready_temp         = pl_axi_fpd1_bready;
         assign pl_axi_fpd1_breadychk_temp      = pl_axi_fpd1_breadychk;
         assign pl_axi_fpd1_rready_temp         = pl_axi_fpd1_rready;
         assign pl_axi_fpd1_rreadychk_temp      = pl_axi_fpd1_rreadychk;
         assign pl_axi_fpd1_wdata_temp          = pl_axi_fpd1_wdata;
         assign pl_axi_fpd1_wdatachk_temp       = pl_axi_fpd1_wdatachk;
         assign pl_axi_fpd1_wlast_temp          = pl_axi_fpd1_wlast;
         assign pl_axi_fpd1_wlastchk_temp       = pl_axi_fpd1_wlastchk;
         assign pl_axi_fpd1_wstrb_temp          = pl_axi_fpd1_wstrb;
         assign pl_axi_fpd1_wstrbchk_temp       = pl_axi_fpd1_wstrbchk;
         assign pl_axi_fpd1_wvalid_temp         = pl_axi_fpd1_wvalid;
         assign pl_axi_fpd1_wvalidchk_temp      = pl_axi_fpd1_wvalidchk;
	   end
   end
  endgenerate

  generate 
   if(C_PS_USE_PL_AXI_FPD2 == 1)
   begin
     if(C_ACE_LITE2 == 1)
       begin
         assign pl_axi_fpd2_arready = 'b0;
         assign pl_axi_fpd2_arreadychk = 'b0;
         assign pl_axi_fpd2_awready = 'b0;
         assign pl_axi_fpd2_awreadychk = 'b0;
         assign pl_axi_fpd2_bid = 'b0;
         assign pl_axi_fpd2_bidchk = 'b0;
         assign pl_axi_fpd2_bresp = 'b0;
         assign pl_axi_fpd2_brespchk = 'b0;
         assign pl_axi_fpd2_bvalid = 'b0;
         assign pl_axi_fpd2_bvalidchk = 'b0;
         assign pl_axi_fpd2_rdata = 'b0;
         assign pl_axi_fpd2_rdatachk = 'b0;
         assign pl_axi_fpd2_rid = 'b0;
         assign pl_axi_fpd2_ridchk = 'b0;
         assign pl_axi_fpd2_rlast = 'b0;
         assign pl_axi_fpd2_rlastchk = 'b0;
         assign pl_axi_fpd2_rresp = 'b0;
         assign pl_axi_fpd2_rrespchk = 'b0;
         assign pl_axi_fpd2_rvalid = 'b0;
         assign pl_axi_fpd2_rvalidchk = 'b0;
         assign pl_axi_fpd2_wready = 'b0;
         assign pl_axi_fpd2_wreadychk = 'b0;
         assign pl_axi_fpd2_racount = 'b0;
         assign pl_axi_fpd2_racountchk = 'b0;
         assign pl_axi_fpd2_rcount = 'b0;
         assign pl_axi_fpd2_rcountchk = 'b0;
         assign pl_axi_fpd2_wacount = 'b0;
         assign pl_axi_fpd2_wacountchk = 'b0;
         assign pl_axi_fpd2_wcount = 'b0;
         assign pl_axi_fpd2_wcountchk = 'b0;
         
         assign pl_acelite_fpd2_arready    = pl_axi_fpd2_arready_temp;
         assign pl_acelite_fpd2_arreadychk = pl_axi_fpd2_arreadychk_temp;
         assign pl_acelite_fpd2_awready    = pl_axi_fpd2_awready_temp;
         assign pl_acelite_fpd2_awreadychk = pl_axi_fpd2_awreadychk_temp;
         assign pl_acelite_fpd2_bid        = pl_axi_fpd2_bid_temp;
         assign pl_acelite_fpd2_bidchk     = pl_axi_fpd2_bidchk_temp;
         assign pl_acelite_fpd2_bresp      = pl_axi_fpd2_bresp_temp;
         assign pl_acelite_fpd2_brespchk   = pl_axi_fpd2_brespchk_temp;
         assign pl_acelite_fpd2_bvalid     = pl_axi_fpd2_bvalid_temp;
         assign pl_acelite_fpd2_bvalidchk  = pl_axi_fpd2_bvalidchk_temp;
         assign pl_acelite_fpd2_rdata      = pl_axi_fpd2_rdata_temp;
         assign pl_acelite_fpd2_rdatachk   = pl_axi_fpd2_rdatachk_temp;
         assign pl_acelite_fpd2_rid        = pl_axi_fpd2_rid_temp;
         assign pl_acelite_fpd2_ridchk     = pl_axi_fpd2_ridchk_temp;
         assign pl_acelite_fpd2_rlast      = pl_axi_fpd2_rlast_temp;
         assign pl_acelite_fpd2_rlastchk   = pl_axi_fpd2_rlastchk_temp;
         assign pl_acelite_fpd2_rresp      = pl_axi_fpd2_rresp_temp;
         assign pl_acelite_fpd2_rrespchk   = pl_axi_fpd2_rrespchk_temp;
         assign pl_acelite_fpd2_rvalid     = pl_axi_fpd2_rvalid_temp;
         assign pl_acelite_fpd2_rvalidchk  = pl_axi_fpd2_rvalidchk_temp;
         assign pl_acelite_fpd2_wready     = pl_axi_fpd2_wready_temp;
         assign pl_acelite_fpd2_wreadychk  = pl_axi_fpd2_wreadychk_temp;
         assign pl_acelite_fpd2_racount    = pl_axi_fpd2_racount_temp;
         assign pl_acelite_fpd2_racountchk = pl_axi_fpd2_racountchk_temp;
         assign pl_acelite_fpd2_rcount     = pl_axi_fpd2_rcount_temp;
         assign pl_acelite_fpd2_rcountchk  = pl_axi_fpd2_rcountchk_temp;
         assign pl_acelite_fpd2_wacount    = pl_axi_fpd2_wacount_temp;
         assign pl_acelite_fpd2_wacountchk = pl_axi_fpd2_wacountchk_temp;
         assign pl_acelite_fpd2_wcount     = pl_axi_fpd2_wcount_temp;
         assign pl_acelite_fpd2_wcountchk  = pl_axi_fpd2_wcountchk_temp;
         	    
         assign pl_axi_fpd2_araddr_temp         = pl_acelite_fpd2_araddr;
         assign pl_axi_fpd2_araddrchk_temp      = pl_acelite_fpd2_araddrchk;
         assign pl_axi_fpd2_arburst_temp        = pl_acelite_fpd2_arburst;
         assign pl_axi_fpd2_arcache_temp        = pl_acelite_fpd2_arcache;
         assign pl_axi_fpd2_arctlchk0_temp      = pl_acelite_fpd2_arctlchk0;
         assign pl_axi_fpd2_arctlchk1_temp      = pl_acelite_fpd2_arctlchk1;
         assign pl_axi_fpd2_arctlchk2_temp      = pl_acelite_fpd2_arctlchk2;
         assign pl_axi_fpd2_ardomain_temp       = pl_acelite_fpd2_ardomain;
         assign pl_axi_fpd2_arid_temp           = pl_acelite_fpd2_arid;
         assign pl_axi_fpd2_aridchk_temp        = pl_acelite_fpd2_aridchk;
         assign pl_axi_fpd2_arlen_temp          = pl_acelite_fpd2_arlen;
         assign pl_axi_fpd2_arlenchk_temp       = pl_acelite_fpd2_arlenchk;
         assign pl_axi_fpd2_arlock_temp         = pl_acelite_fpd2_arlock;
         assign pl_axi_fpd2_arprot_temp         = pl_acelite_fpd2_arprot;
         assign pl_axi_fpd2_arqos_temp          = pl_acelite_fpd2_arqos;
         assign pl_axi_fpd2_arsize_temp         = pl_acelite_fpd2_arsize;
         assign pl_axi_fpd2_arsnoop_temp        = pl_acelite_fpd2_arsnoop;
         assign pl_axi_fpd2_aruser_temp         = pl_acelite_fpd2_aruser;
         assign pl_axi_fpd2_aruserchk_temp      = pl_acelite_fpd2_aruserchk;
         assign pl_axi_fpd2_arvalid_temp        = pl_acelite_fpd2_arvalid;
         assign pl_axi_fpd2_arvalidchk_temp     = pl_acelite_fpd2_arvalidchk;
         assign pl_axi_fpd2_awaddr_temp         = pl_acelite_fpd2_awaddr;
         assign pl_axi_fpd2_awaddrchk_temp      = pl_acelite_fpd2_awaddrchk;
         assign pl_axi_fpd2_awakeup_temp        = pl_acelite_fpd2_awakeup;
         assign pl_axi_fpd2_awakeupchk_temp     = pl_acelite_fpd2_awakeupchk;
         assign pl_axi_fpd2_awburst_temp        = pl_acelite_fpd2_awburst;
         assign pl_axi_fpd2_awcache_temp        = pl_acelite_fpd2_awcache;
         assign pl_axi_fpd2_awctlchk0_temp      = pl_acelite_fpd2_awctlchk0;
         assign pl_axi_fpd2_awctlchk1_temp      = pl_acelite_fpd2_awctlchk1;
         assign pl_axi_fpd2_awctlchk2_temp      = pl_acelite_fpd2_awctlchk2;
         assign pl_axi_fpd2_awdomain_temp       = pl_acelite_fpd2_awdomain;
         assign pl_axi_fpd2_awid_temp           = pl_acelite_fpd2_awid;
         assign pl_axi_fpd2_awidchk_temp        = pl_acelite_fpd2_awidchk;
         assign pl_axi_fpd2_awlen_temp          = pl_acelite_fpd2_awlen;
         assign pl_axi_fpd2_awlenchk_temp       = pl_acelite_fpd2_awlenchk;
         assign pl_axi_fpd2_awlock_temp         = pl_acelite_fpd2_awlock;
         assign pl_axi_fpd2_awprot_temp         = pl_acelite_fpd2_awprot;
         assign pl_axi_fpd2_awqos_temp          = pl_acelite_fpd2_awqos;
         assign pl_axi_fpd2_awsize_temp         = pl_acelite_fpd2_awsize;
         assign pl_axi_fpd2_awsnoop_temp        = pl_acelite_fpd2_awsnoop;
         assign pl_axi_fpd2_awstashlpid_temp    = pl_acelite_fpd2_awstashlpid;
         assign pl_axi_fpd2_awstashlpidchk_temp = pl_acelite_fpd2_awstashlpidchk;
         assign pl_axi_fpd2_awstashlpiden_temp  = pl_acelite_fpd2_awstashlpiden;
         assign pl_axi_fpd2_awstashnid_temp     = pl_acelite_fpd2_awstashnid;
         assign pl_axi_fpd2_awstashnidchk_temp  = pl_acelite_fpd2_awstashnidchk;
         assign pl_axi_fpd2_awstashniden_temp   = pl_acelite_fpd2_awstashniden;
         assign pl_axi_fpd2_awuser_temp         = pl_acelite_fpd2_awuser;
         assign pl_axi_fpd2_awuserchk_temp      = pl_acelite_fpd2_awuserchk;
         assign pl_axi_fpd2_awvalid_temp        = pl_acelite_fpd2_awvalid;
         assign pl_axi_fpd2_awvalidchk_temp     = pl_acelite_fpd2_awvalidchk;
         assign pl_axi_fpd2_bready_temp         = pl_acelite_fpd2_bready;
         assign pl_axi_fpd2_breadychk_temp      = pl_acelite_fpd2_breadychk;
         assign pl_axi_fpd2_rready_temp         = pl_acelite_fpd2_rready;
         assign pl_axi_fpd2_rreadychk_temp      = pl_acelite_fpd2_rreadychk;
         assign pl_axi_fpd2_wdata_temp          = pl_acelite_fpd2_wdata;
         assign pl_axi_fpd2_wdatachk_temp       = pl_acelite_fpd2_wdatachk;
         assign pl_axi_fpd2_wlast_temp          = pl_acelite_fpd2_wlast;
         assign pl_axi_fpd2_wlastchk_temp       = pl_acelite_fpd2_wlastchk;
         assign pl_axi_fpd2_wstrb_temp          = pl_acelite_fpd2_wstrb;
         assign pl_axi_fpd2_wstrbchk_temp       = pl_acelite_fpd2_wstrbchk;
         assign pl_axi_fpd2_wvalid_temp         = pl_acelite_fpd2_wvalid;
         assign pl_axi_fpd2_wvalidchk_temp      = pl_acelite_fpd2_wvalidchk;
	   end
     else
	   begin
         assign pl_axi_fpd2_arready    = pl_axi_fpd2_arready_temp;
         assign pl_axi_fpd2_arreadychk = pl_axi_fpd2_arreadychk_temp;
         assign pl_axi_fpd2_awready    = pl_axi_fpd2_awready_temp;
         assign pl_axi_fpd2_awreadychk = pl_axi_fpd2_awreadychk_temp;
         assign pl_axi_fpd2_bid        = pl_axi_fpd2_bid_temp;
         assign pl_axi_fpd2_bidchk     = pl_axi_fpd2_bidchk_temp;
         assign pl_axi_fpd2_bresp      = pl_axi_fpd2_bresp_temp;
         assign pl_axi_fpd2_brespchk   = pl_axi_fpd2_brespchk_temp;
         assign pl_axi_fpd2_bvalid     = pl_axi_fpd2_bvalid_temp;
         assign pl_axi_fpd2_bvalidchk  = pl_axi_fpd2_bvalidchk_temp;
         assign pl_axi_fpd2_rdata      = pl_axi_fpd2_rdata_temp;
         assign pl_axi_fpd2_rdatachk   = pl_axi_fpd2_rdatachk_temp;
         assign pl_axi_fpd2_rid        = pl_axi_fpd2_rid_temp;
         assign pl_axi_fpd2_ridchk     = pl_axi_fpd2_ridchk_temp;
         assign pl_axi_fpd2_rlast      = pl_axi_fpd2_rlast_temp;
         assign pl_axi_fpd2_rlastchk   = pl_axi_fpd2_rlastchk_temp;
         assign pl_axi_fpd2_rresp      = pl_axi_fpd2_rresp_temp;
         assign pl_axi_fpd2_rrespchk   = pl_axi_fpd2_rrespchk_temp;
         assign pl_axi_fpd2_rvalid     = pl_axi_fpd2_rvalid_temp;
         assign pl_axi_fpd2_rvalidchk  = pl_axi_fpd2_rvalidchk_temp;
         assign pl_axi_fpd2_wready     = pl_axi_fpd2_wready_temp;
         assign pl_axi_fpd2_wreadychk  = pl_axi_fpd2_wreadychk_temp;
         assign pl_axi_fpd2_racount    = pl_axi_fpd2_racount_temp;
         assign pl_axi_fpd2_racountchk = pl_axi_fpd2_racountchk_temp;
         assign pl_axi_fpd2_rcount     = pl_axi_fpd2_rcount_temp;
         assign pl_axi_fpd2_rcountchk  = pl_axi_fpd2_rcountchk_temp;
         assign pl_axi_fpd2_wacount    = pl_axi_fpd2_wacount_temp;
         assign pl_axi_fpd2_wacountchk = pl_axi_fpd2_wacountchk_temp;
         assign pl_axi_fpd2_wcount     = pl_axi_fpd2_wcount_temp;
         assign pl_axi_fpd2_wcountchk  = pl_axi_fpd2_wcountchk_temp;
         
         assign pl_acelite_fpd2_arready = 'b0;
         assign pl_acelite_fpd2_arreadychk = 'b0;
         assign pl_acelite_fpd2_awready = 'b0;
         assign pl_acelite_fpd2_awreadychk = 'b0;
         assign pl_acelite_fpd2_bid = 'b0;
         assign pl_acelite_fpd2_bidchk = 'b0;
         assign pl_acelite_fpd2_bresp = 'b0;
         assign pl_acelite_fpd2_brespchk = 'b0;
         assign pl_acelite_fpd2_bvalid = 'b0;
         assign pl_acelite_fpd2_bvalidchk = 'b0;
         assign pl_acelite_fpd2_rdata = 'b0;
         assign pl_acelite_fpd2_rdatachk = 'b0;
         assign pl_acelite_fpd2_rid = 'b0;
         assign pl_acelite_fpd2_ridchk = 'b0;
         assign pl_acelite_fpd2_rlast = 'b0;
         assign pl_acelite_fpd2_rlastchk = 'b0;
         assign pl_acelite_fpd2_rresp = 'b0;
         assign pl_acelite_fpd2_rrespchk = 'b0;
         assign pl_acelite_fpd2_rvalid = 'b0;
         assign pl_acelite_fpd2_rvalidchk = 'b0;
         assign pl_acelite_fpd2_wready = 'b0;
         assign pl_acelite_fpd2_wreadychk = 'b0;
         assign pl_acelite_fpd2_racount = 'b0;
         assign pl_acelite_fpd2_racountchk = 'b0;
         assign pl_acelite_fpd2_rcount = 'b0;
         assign pl_acelite_fpd2_rcountchk = 'b0;
         assign pl_acelite_fpd2_wacount = 'b0;
         assign pl_acelite_fpd2_wacountchk = 'b0;
         assign pl_acelite_fpd2_wcount = 'b0;
         assign pl_acelite_fpd2_wcountchk = 'b0;
        
         assign pl_axi_fpd2_araddr_temp         = pl_axi_fpd2_araddr;
         assign pl_axi_fpd2_araddrchk_temp      = pl_axi_fpd2_araddrchk;
         assign pl_axi_fpd2_arburst_temp        = pl_axi_fpd2_arburst;
         assign pl_axi_fpd2_arcache_temp        = pl_axi_fpd2_arcache;
         assign pl_axi_fpd2_arctlchk0_temp      = pl_axi_fpd2_arctlchk0;
         assign pl_axi_fpd2_arctlchk1_temp      = pl_axi_fpd2_arctlchk1;
         assign pl_axi_fpd2_arctlchk2_temp      = pl_axi_fpd2_arctlchk2;
         assign pl_axi_fpd2_ardomain_temp       = pl_axi_fpd2_ardomain;
         assign pl_axi_fpd2_arid_temp           = pl_axi_fpd2_arid;
         assign pl_axi_fpd2_aridchk_temp        = pl_axi_fpd2_aridchk;
         assign pl_axi_fpd2_arlen_temp          = pl_axi_fpd2_arlen;
         assign pl_axi_fpd2_arlenchk_temp       = pl_axi_fpd2_arlenchk;
         assign pl_axi_fpd2_arlock_temp         = pl_axi_fpd2_arlock;
         assign pl_axi_fpd2_arprot_temp         = pl_axi_fpd2_arprot;
         assign pl_axi_fpd2_arqos_temp          = pl_axi_fpd2_arqos;
         assign pl_axi_fpd2_arsize_temp         = pl_axi_fpd2_arsize;
         assign pl_axi_fpd2_arsnoop_temp        = pl_axi_fpd2_arsnoop;
         assign pl_axi_fpd2_aruser_temp         = pl_axi_fpd2_aruser;
         assign pl_axi_fpd2_aruserchk_temp      = pl_axi_fpd2_aruserchk;
         assign pl_axi_fpd2_arvalid_temp        = pl_axi_fpd2_arvalid;
         assign pl_axi_fpd2_arvalidchk_temp     = pl_axi_fpd2_arvalidchk;
         assign pl_axi_fpd2_awaddr_temp         = pl_axi_fpd2_awaddr;
         assign pl_axi_fpd2_awaddrchk_temp      = pl_axi_fpd2_awaddrchk;
         assign pl_axi_fpd2_awakeup_temp        = pl_axi_fpd2_awakeup;
         assign pl_axi_fpd2_awakeupchk_temp     = pl_axi_fpd2_awakeupchk;
         assign pl_axi_fpd2_awburst_temp        = pl_axi_fpd2_awburst;
         assign pl_axi_fpd2_awcache_temp        = pl_axi_fpd2_awcache;
         assign pl_axi_fpd2_awctlchk0_temp      = pl_axi_fpd2_awctlchk0;
         assign pl_axi_fpd2_awctlchk1_temp      = pl_axi_fpd2_awctlchk1;
         assign pl_axi_fpd2_awctlchk2_temp      = pl_axi_fpd2_awctlchk2;
         assign pl_axi_fpd2_awdomain_temp       = pl_axi_fpd2_awdomain;
         assign pl_axi_fpd2_awid_temp           = pl_axi_fpd2_awid;
         assign pl_axi_fpd2_awidchk_temp        = pl_axi_fpd2_awidchk;
         assign pl_axi_fpd2_awlen_temp          = pl_axi_fpd2_awlen;
         assign pl_axi_fpd2_awlenchk_temp       = pl_axi_fpd2_awlenchk;
         assign pl_axi_fpd2_awlock_temp         = pl_axi_fpd2_awlock;
         assign pl_axi_fpd2_awprot_temp         = pl_axi_fpd2_awprot;
         assign pl_axi_fpd2_awqos_temp          = pl_axi_fpd2_awqos;
         assign pl_axi_fpd2_awsize_temp         = pl_axi_fpd2_awsize;
         assign pl_axi_fpd2_awsnoop_temp        = pl_axi_fpd2_awsnoop;
         assign pl_axi_fpd2_awstashlpid_temp    = pl_axi_fpd2_awstashlpid;
         assign pl_axi_fpd2_awstashlpidchk_temp = pl_axi_fpd2_awstashlpidchk;
         assign pl_axi_fpd2_awstashlpiden_temp  = pl_axi_fpd2_awstashlpiden;
         assign pl_axi_fpd2_awstashnid_temp     = pl_axi_fpd2_awstashnid;
         assign pl_axi_fpd2_awstashnidchk_temp  = pl_axi_fpd2_awstashnidchk;
         assign pl_axi_fpd2_awstashniden_temp   = pl_axi_fpd2_awstashniden;
         assign pl_axi_fpd2_awuser_temp         = pl_axi_fpd2_awuser;
         assign pl_axi_fpd2_awuserchk_temp      = pl_axi_fpd2_awuserchk;
         assign pl_axi_fpd2_awvalid_temp        = pl_axi_fpd2_awvalid;
         assign pl_axi_fpd2_awvalidchk_temp     = pl_axi_fpd2_awvalidchk;
         assign pl_axi_fpd2_bready_temp         = pl_axi_fpd2_bready;
         assign pl_axi_fpd2_breadychk_temp      = pl_axi_fpd2_breadychk;
         assign pl_axi_fpd2_rready_temp         = pl_axi_fpd2_rready;
         assign pl_axi_fpd2_rreadychk_temp      = pl_axi_fpd2_rreadychk;
         assign pl_axi_fpd2_wdata_temp          = pl_axi_fpd2_wdata;
         assign pl_axi_fpd2_wdatachk_temp       = pl_axi_fpd2_wdatachk;
         assign pl_axi_fpd2_wlast_temp          = pl_axi_fpd2_wlast;
         assign pl_axi_fpd2_wlastchk_temp       = pl_axi_fpd2_wlastchk;
         assign pl_axi_fpd2_wstrb_temp          = pl_axi_fpd2_wstrb;
         assign pl_axi_fpd2_wstrbchk_temp       = pl_axi_fpd2_wstrbchk;
         assign pl_axi_fpd2_wvalid_temp         = pl_axi_fpd2_wvalid;
         assign pl_axi_fpd2_wvalidchk_temp      = pl_axi_fpd2_wvalidchk;
	   end
   end
  endgenerate
  
  generate 
   if(C_PS_USE_PL_AXI_FPD3 == 1)
   begin
     if(C_ACE_LITE3 == 1)
       begin
         assign pl_axi_fpd3_arready = 'b0;
         assign pl_axi_fpd3_arreadychk = 'b0;
         assign pl_axi_fpd3_awready = 'b0;
         assign pl_axi_fpd3_awreadychk = 'b0;
         assign pl_axi_fpd3_bid = 'b0;
         assign pl_axi_fpd3_bidchk = 'b0;
         assign pl_axi_fpd3_bresp = 'b0;
         assign pl_axi_fpd3_brespchk = 'b0;
         assign pl_axi_fpd3_bvalid = 'b0;
         assign pl_axi_fpd3_bvalidchk = 'b0;
         assign pl_axi_fpd3_rdata = 'b0;
         assign pl_axi_fpd3_rdatachk = 'b0;
         assign pl_axi_fpd3_rid = 'b0;
         assign pl_axi_fpd3_ridchk = 'b0;
         assign pl_axi_fpd3_rlast = 'b0;
         assign pl_axi_fpd3_rlastchk = 'b0;
         assign pl_axi_fpd3_rresp = 'b0;
         assign pl_axi_fpd3_rrespchk = 'b0;
         assign pl_axi_fpd3_rvalid = 'b0;
         assign pl_axi_fpd3_rvalidchk = 'b0;
         assign pl_axi_fpd3_wready = 'b0;
         assign pl_axi_fpd3_wreadychk = 'b0;
         assign pl_axi_fpd3_racount = 'b0;
         assign pl_axi_fpd3_racountchk = 'b0;
         assign pl_axi_fpd3_rcount = 'b0;
         assign pl_axi_fpd3_rcountchk = 'b0;
         assign pl_axi_fpd3_wacount = 'b0;
         assign pl_axi_fpd3_wacountchk = 'b0;
         assign pl_axi_fpd3_wcount = 'b0;
         assign pl_axi_fpd3_wcountchk = 'b0;
         
         assign pl_acelite_fpd3_arready    = pl_axi_fpd3_arready_temp;
         assign pl_acelite_fpd3_arreadychk = pl_axi_fpd3_arreadychk_temp;
         assign pl_acelite_fpd3_awready    = pl_axi_fpd3_awready_temp;
         assign pl_acelite_fpd3_awreadychk = pl_axi_fpd3_awreadychk_temp;
         assign pl_acelite_fpd3_bid        = pl_axi_fpd3_bid_temp;
         assign pl_acelite_fpd3_bidchk     = pl_axi_fpd3_bidchk_temp;
         assign pl_acelite_fpd3_bresp      = pl_axi_fpd3_bresp_temp;
         assign pl_acelite_fpd3_brespchk   = pl_axi_fpd3_brespchk_temp;
         assign pl_acelite_fpd3_bvalid     = pl_axi_fpd3_bvalid_temp;
         assign pl_acelite_fpd3_bvalidchk  = pl_axi_fpd3_bvalidchk_temp;
         assign pl_acelite_fpd3_rdata      = pl_axi_fpd3_rdata_temp;
         assign pl_acelite_fpd3_rdatachk   = pl_axi_fpd3_rdatachk_temp;
         assign pl_acelite_fpd3_rid        = pl_axi_fpd3_rid_temp;
         assign pl_acelite_fpd3_ridchk     = pl_axi_fpd3_ridchk_temp;
         assign pl_acelite_fpd3_rlast      = pl_axi_fpd3_rlast_temp;
         assign pl_acelite_fpd3_rlastchk   = pl_axi_fpd3_rlastchk_temp;
         assign pl_acelite_fpd3_rresp      = pl_axi_fpd3_rresp_temp;
         assign pl_acelite_fpd3_rrespchk   = pl_axi_fpd3_rrespchk_temp;
         assign pl_acelite_fpd3_rvalid     = pl_axi_fpd3_rvalid_temp;
         assign pl_acelite_fpd3_rvalidchk  = pl_axi_fpd3_rvalidchk_temp;
         assign pl_acelite_fpd3_wready     = pl_axi_fpd3_wready_temp;
         assign pl_acelite_fpd3_wreadychk  = pl_axi_fpd3_wreadychk_temp;
         assign pl_acelite_fpd3_racount    = pl_axi_fpd3_racount_temp;
         assign pl_acelite_fpd3_racountchk = pl_axi_fpd3_racountchk_temp;
         assign pl_acelite_fpd3_rcount     = pl_axi_fpd3_rcount_temp;
         assign pl_acelite_fpd3_rcountchk  = pl_axi_fpd3_rcountchk_temp;
         assign pl_acelite_fpd3_wacount    = pl_axi_fpd3_wacount_temp;
         assign pl_acelite_fpd3_wacountchk = pl_axi_fpd3_wacountchk_temp;
         assign pl_acelite_fpd3_wcount     = pl_axi_fpd3_wcount_temp;
         assign pl_acelite_fpd3_wcountchk  = pl_axi_fpd3_wcountchk_temp;
         	    
         assign pl_axi_fpd3_araddr_temp         = pl_acelite_fpd3_araddr;
         assign pl_axi_fpd3_araddrchk_temp      = pl_acelite_fpd3_araddrchk;
         assign pl_axi_fpd3_arburst_temp        = pl_acelite_fpd3_arburst;
         assign pl_axi_fpd3_arcache_temp        = pl_acelite_fpd3_arcache;
         assign pl_axi_fpd3_arctlchk0_temp      = pl_acelite_fpd3_arctlchk0;
         assign pl_axi_fpd3_arctlchk1_temp      = pl_acelite_fpd3_arctlchk1;
         assign pl_axi_fpd3_arctlchk2_temp      = pl_acelite_fpd3_arctlchk2;
         assign pl_axi_fpd3_ardomain_temp       = pl_acelite_fpd3_ardomain;
         assign pl_axi_fpd3_arid_temp           = pl_acelite_fpd3_arid;
         assign pl_axi_fpd3_aridchk_temp        = pl_acelite_fpd3_aridchk;
         assign pl_axi_fpd3_arlen_temp          = pl_acelite_fpd3_arlen;
         assign pl_axi_fpd3_arlenchk_temp       = pl_acelite_fpd3_arlenchk;
         assign pl_axi_fpd3_arlock_temp         = pl_acelite_fpd3_arlock;
         assign pl_axi_fpd3_arprot_temp         = pl_acelite_fpd3_arprot;
         assign pl_axi_fpd3_arqos_temp          = pl_acelite_fpd3_arqos;
         assign pl_axi_fpd3_arsize_temp         = pl_acelite_fpd3_arsize;
         assign pl_axi_fpd3_arsnoop_temp        = pl_acelite_fpd3_arsnoop;
         assign pl_axi_fpd3_aruser_temp         = pl_acelite_fpd3_aruser;
         assign pl_axi_fpd3_aruserchk_temp      = pl_acelite_fpd3_aruserchk;
         assign pl_axi_fpd3_arvalid_temp        = pl_acelite_fpd3_arvalid;
         assign pl_axi_fpd3_arvalidchk_temp     = pl_acelite_fpd3_arvalidchk;
         assign pl_axi_fpd3_awaddr_temp         = pl_acelite_fpd3_awaddr;
         assign pl_axi_fpd3_awaddrchk_temp      = pl_acelite_fpd3_awaddrchk;
         assign pl_axi_fpd3_awakeup_temp        = pl_acelite_fpd3_awakeup;
         assign pl_axi_fpd3_awakeupchk_temp     = pl_acelite_fpd3_awakeupchk;
         assign pl_axi_fpd3_awburst_temp        = pl_acelite_fpd3_awburst;
         assign pl_axi_fpd3_awcache_temp        = pl_acelite_fpd3_awcache;
         assign pl_axi_fpd3_awctlchk0_temp      = pl_acelite_fpd3_awctlchk0;
         assign pl_axi_fpd3_awctlchk1_temp      = pl_acelite_fpd3_awctlchk1;
         assign pl_axi_fpd3_awctlchk2_temp      = pl_acelite_fpd3_awctlchk2;
         assign pl_axi_fpd3_awdomain_temp       = pl_acelite_fpd3_awdomain;
         assign pl_axi_fpd3_awid_temp           = pl_acelite_fpd3_awid;
         assign pl_axi_fpd3_awidchk_temp        = pl_acelite_fpd3_awidchk;
         assign pl_axi_fpd3_awlen_temp          = pl_acelite_fpd3_awlen;
         assign pl_axi_fpd3_awlenchk_temp       = pl_acelite_fpd3_awlenchk;
         assign pl_axi_fpd3_awlock_temp         = pl_acelite_fpd3_awlock;
         assign pl_axi_fpd3_awprot_temp         = pl_acelite_fpd3_awprot;
         assign pl_axi_fpd3_awqos_temp          = pl_acelite_fpd3_awqos;
         assign pl_axi_fpd3_awsize_temp         = pl_acelite_fpd3_awsize;
         assign pl_axi_fpd3_awsnoop_temp        = pl_acelite_fpd3_awsnoop;
         assign pl_axi_fpd3_awstashlpid_temp    = pl_acelite_fpd3_awstashlpid;
         assign pl_axi_fpd3_awstashlpidchk_temp = pl_acelite_fpd3_awstashlpidchk;
         assign pl_axi_fpd3_awstashlpiden_temp  = pl_acelite_fpd3_awstashlpiden;
         assign pl_axi_fpd3_awstashnid_temp     = pl_acelite_fpd3_awstashnid;
         assign pl_axi_fpd3_awstashnidchk_temp  = pl_acelite_fpd3_awstashnidchk;
         assign pl_axi_fpd3_awstashniden_temp   = pl_acelite_fpd3_awstashniden;
         assign pl_axi_fpd3_awuser_temp         = pl_acelite_fpd3_awuser;
         assign pl_axi_fpd3_awuserchk_temp      = pl_acelite_fpd3_awuserchk;
         assign pl_axi_fpd3_awvalid_temp        = pl_acelite_fpd3_awvalid;
         assign pl_axi_fpd3_awvalidchk_temp     = pl_acelite_fpd3_awvalidchk;
         assign pl_axi_fpd3_bready_temp         = pl_acelite_fpd3_bready;
         assign pl_axi_fpd3_breadychk_temp      = pl_acelite_fpd3_breadychk;
         assign pl_axi_fpd3_rready_temp         = pl_acelite_fpd3_rready;
         assign pl_axi_fpd3_rreadychk_temp      = pl_acelite_fpd3_rreadychk;
         assign pl_axi_fpd3_wdata_temp          = pl_acelite_fpd3_wdata;
         assign pl_axi_fpd3_wdatachk_temp       = pl_acelite_fpd3_wdatachk;
         assign pl_axi_fpd3_wlast_temp          = pl_acelite_fpd3_wlast;
         assign pl_axi_fpd3_wlastchk_temp       = pl_acelite_fpd3_wlastchk;
         assign pl_axi_fpd3_wstrb_temp          = pl_acelite_fpd3_wstrb;
         assign pl_axi_fpd3_wstrbchk_temp       = pl_acelite_fpd3_wstrbchk;
         assign pl_axi_fpd3_wvalid_temp         = pl_acelite_fpd3_wvalid;
         assign pl_axi_fpd3_wvalidchk_temp      = pl_acelite_fpd3_wvalidchk;
	   end
     else
	   begin
         assign pl_axi_fpd3_arready    = pl_axi_fpd3_arready_temp;
         assign pl_axi_fpd3_arreadychk = pl_axi_fpd3_arreadychk_temp;
         assign pl_axi_fpd3_awready    = pl_axi_fpd3_awready_temp;
         assign pl_axi_fpd3_awreadychk = pl_axi_fpd3_awreadychk_temp;
         assign pl_axi_fpd3_bid        = pl_axi_fpd3_bid_temp;
         assign pl_axi_fpd3_bidchk     = pl_axi_fpd3_bidchk_temp;
         assign pl_axi_fpd3_bresp      = pl_axi_fpd3_bresp_temp;
         assign pl_axi_fpd3_brespchk   = pl_axi_fpd3_brespchk_temp;
         assign pl_axi_fpd3_bvalid     = pl_axi_fpd3_bvalid_temp;
         assign pl_axi_fpd3_bvalidchk  = pl_axi_fpd3_bvalidchk_temp;
         assign pl_axi_fpd3_rdata      = pl_axi_fpd3_rdata_temp;
         assign pl_axi_fpd3_rdatachk   = pl_axi_fpd3_rdatachk_temp;
         assign pl_axi_fpd3_rid        = pl_axi_fpd3_rid_temp;
         assign pl_axi_fpd3_ridchk     = pl_axi_fpd3_ridchk_temp;
         assign pl_axi_fpd3_rlast      = pl_axi_fpd3_rlast_temp;
         assign pl_axi_fpd3_rlastchk   = pl_axi_fpd3_rlastchk_temp;
         assign pl_axi_fpd3_rresp      = pl_axi_fpd3_rresp_temp;
         assign pl_axi_fpd3_rrespchk   = pl_axi_fpd3_rrespchk_temp;
         assign pl_axi_fpd3_rvalid     = pl_axi_fpd3_rvalid_temp;
         assign pl_axi_fpd3_rvalidchk  = pl_axi_fpd3_rvalidchk_temp;
         assign pl_axi_fpd3_wready     = pl_axi_fpd3_wready_temp;
         assign pl_axi_fpd3_wreadychk  = pl_axi_fpd3_wreadychk_temp;
         assign pl_axi_fpd3_racount    = pl_axi_fpd3_racount_temp;
         assign pl_axi_fpd3_racountchk = pl_axi_fpd3_racountchk_temp;
         assign pl_axi_fpd3_rcount     = pl_axi_fpd3_rcount_temp;
         assign pl_axi_fpd3_rcountchk  = pl_axi_fpd3_rcountchk_temp;
         assign pl_axi_fpd3_wacount    = pl_axi_fpd3_wacount_temp;
         assign pl_axi_fpd3_wacountchk = pl_axi_fpd3_wacountchk_temp;
         assign pl_axi_fpd3_wcount     = pl_axi_fpd3_wcount_temp;
         assign pl_axi_fpd3_wcountchk  = pl_axi_fpd3_wcountchk_temp;
         
         assign pl_acelite_fpd3_arready = 'b0;
         assign pl_acelite_fpd3_arreadychk = 'b0;
         assign pl_acelite_fpd3_awready = 'b0;
         assign pl_acelite_fpd3_awreadychk = 'b0;
         assign pl_acelite_fpd3_bid = 'b0;
         assign pl_acelite_fpd3_bidchk = 'b0;
         assign pl_acelite_fpd3_bresp = 'b0;
         assign pl_acelite_fpd3_brespchk = 'b0;
         assign pl_acelite_fpd3_bvalid = 'b0;
         assign pl_acelite_fpd3_bvalidchk = 'b0;
         assign pl_acelite_fpd3_rdata = 'b0;
         assign pl_acelite_fpd3_rdatachk = 'b0;
         assign pl_acelite_fpd3_rid = 'b0;
         assign pl_acelite_fpd3_ridchk = 'b0;
         assign pl_acelite_fpd3_rlast = 'b0;
         assign pl_acelite_fpd3_rlastchk = 'b0;
         assign pl_acelite_fpd3_rresp = 'b0;
         assign pl_acelite_fpd3_rrespchk = 'b0;
         assign pl_acelite_fpd3_rvalid = 'b0;
         assign pl_acelite_fpd3_rvalidchk = 'b0;
         assign pl_acelite_fpd3_wready = 'b0;
         assign pl_acelite_fpd3_wreadychk = 'b0;
         assign pl_acelite_fpd3_racount = 'b0;
         assign pl_acelite_fpd3_racountchk = 'b0;
         assign pl_acelite_fpd3_rcount = 'b0;
         assign pl_acelite_fpd3_rcountchk = 'b0;
         assign pl_acelite_fpd3_wacount = 'b0;
         assign pl_acelite_fpd3_wacountchk = 'b0;
         assign pl_acelite_fpd3_wcount = 'b0;
         assign pl_acelite_fpd3_wcountchk = 'b0;
        
         assign pl_axi_fpd3_araddr_temp         = pl_axi_fpd3_araddr;
         assign pl_axi_fpd3_araddrchk_temp      = pl_axi_fpd3_araddrchk;
         assign pl_axi_fpd3_arburst_temp        = pl_axi_fpd3_arburst;
         assign pl_axi_fpd3_arcache_temp        = pl_axi_fpd3_arcache;
         assign pl_axi_fpd3_arctlchk0_temp      = pl_axi_fpd3_arctlchk0;
         assign pl_axi_fpd3_arctlchk1_temp      = pl_axi_fpd3_arctlchk1;
         assign pl_axi_fpd3_arctlchk2_temp      = pl_axi_fpd3_arctlchk2;
         assign pl_axi_fpd3_ardomain_temp       = pl_axi_fpd3_ardomain;
         assign pl_axi_fpd3_arid_temp           = pl_axi_fpd3_arid;
         assign pl_axi_fpd3_aridchk_temp        = pl_axi_fpd3_aridchk;
         assign pl_axi_fpd3_arlen_temp          = pl_axi_fpd3_arlen;
         assign pl_axi_fpd3_arlenchk_temp       = pl_axi_fpd3_arlenchk;
         assign pl_axi_fpd3_arlock_temp         = pl_axi_fpd3_arlock;
         assign pl_axi_fpd3_arprot_temp         = pl_axi_fpd3_arprot;
         assign pl_axi_fpd3_arqos_temp          = pl_axi_fpd3_arqos;
         assign pl_axi_fpd3_arsize_temp         = pl_axi_fpd3_arsize;
         assign pl_axi_fpd3_arsnoop_temp        = pl_axi_fpd3_arsnoop;
         assign pl_axi_fpd3_aruser_temp         = pl_axi_fpd3_aruser;
         assign pl_axi_fpd3_aruserchk_temp      = pl_axi_fpd3_aruserchk;
         assign pl_axi_fpd3_arvalid_temp        = pl_axi_fpd3_arvalid;
         assign pl_axi_fpd3_arvalidchk_temp     = pl_axi_fpd3_arvalidchk;
         assign pl_axi_fpd3_awaddr_temp         = pl_axi_fpd3_awaddr;
         assign pl_axi_fpd3_awaddrchk_temp      = pl_axi_fpd3_awaddrchk;
         assign pl_axi_fpd3_awakeup_temp        = pl_axi_fpd3_awakeup;
         assign pl_axi_fpd3_awakeupchk_temp     = pl_axi_fpd3_awakeupchk;
         assign pl_axi_fpd3_awburst_temp        = pl_axi_fpd3_awburst;
         assign pl_axi_fpd3_awcache_temp        = pl_axi_fpd3_awcache;
         assign pl_axi_fpd3_awctlchk0_temp      = pl_axi_fpd3_awctlchk0;
         assign pl_axi_fpd3_awctlchk1_temp      = pl_axi_fpd3_awctlchk1;
         assign pl_axi_fpd3_awctlchk2_temp      = pl_axi_fpd3_awctlchk2;
         assign pl_axi_fpd3_awdomain_temp       = pl_axi_fpd3_awdomain;
         assign pl_axi_fpd3_awid_temp           = pl_axi_fpd3_awid;
         assign pl_axi_fpd3_awidchk_temp        = pl_axi_fpd3_awidchk;
         assign pl_axi_fpd3_awlen_temp          = pl_axi_fpd3_awlen;
         assign pl_axi_fpd3_awlenchk_temp       = pl_axi_fpd3_awlenchk;
         assign pl_axi_fpd3_awlock_temp         = pl_axi_fpd3_awlock;
         assign pl_axi_fpd3_awprot_temp         = pl_axi_fpd3_awprot;
         assign pl_axi_fpd3_awqos_temp          = pl_axi_fpd3_awqos;
         assign pl_axi_fpd3_awsize_temp         = pl_axi_fpd3_awsize;
         assign pl_axi_fpd3_awsnoop_temp        = pl_axi_fpd3_awsnoop;
         assign pl_axi_fpd3_awstashlpid_temp    = pl_axi_fpd3_awstashlpid;
         assign pl_axi_fpd3_awstashlpidchk_temp = pl_axi_fpd3_awstashlpidchk;
         assign pl_axi_fpd3_awstashlpiden_temp  = pl_axi_fpd3_awstashlpiden;
         assign pl_axi_fpd3_awstashnid_temp     = pl_axi_fpd3_awstashnid;
         assign pl_axi_fpd3_awstashnidchk_temp  = pl_axi_fpd3_awstashnidchk;
         assign pl_axi_fpd3_awstashniden_temp   = pl_axi_fpd3_awstashniden;
         assign pl_axi_fpd3_awuser_temp         = pl_axi_fpd3_awuser;
         assign pl_axi_fpd3_awuserchk_temp      = pl_axi_fpd3_awuserchk;
         assign pl_axi_fpd3_awvalid_temp        = pl_axi_fpd3_awvalid;
         assign pl_axi_fpd3_awvalidchk_temp     = pl_axi_fpd3_awvalidchk;
         assign pl_axi_fpd3_bready_temp         = pl_axi_fpd3_bready;
         assign pl_axi_fpd3_breadychk_temp      = pl_axi_fpd3_breadychk;
         assign pl_axi_fpd3_rready_temp         = pl_axi_fpd3_rready;
         assign pl_axi_fpd3_rreadychk_temp      = pl_axi_fpd3_rreadychk;
         assign pl_axi_fpd3_wdata_temp          = pl_axi_fpd3_wdata;
         assign pl_axi_fpd3_wdatachk_temp       = pl_axi_fpd3_wdatachk;
         assign pl_axi_fpd3_wlast_temp          = pl_axi_fpd3_wlast;
         assign pl_axi_fpd3_wlastchk_temp       = pl_axi_fpd3_wlastchk;
         assign pl_axi_fpd3_wstrb_temp          = pl_axi_fpd3_wstrb;
         assign pl_axi_fpd3_wstrbchk_temp       = pl_axi_fpd3_wstrbchk;
         assign pl_axi_fpd3_wvalid_temp         = pl_axi_fpd3_wvalid;
         assign pl_axi_fpd3_wvalidchk_temp      = pl_axi_fpd3_wvalidchk;
	   end
   end
  endgenerate

    PS11 PS11_inst (

.PMCRCLKCLK(pmc_pl_ref_clk),
.LPDRCLKCLK(lpdrclkclk),
.PLRST0N(pl0_resetn),
.PLRST1N(pl1_resetn),
.PLRST2N(pl2_resetn),
.PLRST3N(pl3_resetn),

//LPD DMA
.ADMA2PLCACK(adma_2_pl_cack_i),
.ADMA2PLTVLD(adma_2_pl_tvld_i),
.ADMAFCICLK(adma_fci_clk_i),
.PL2ADMACVLD(pl_2_adma_cvld_i),
.PL2ADMATACK(pl_2_adma_tack_i),

//SDMA
.SDMA2PLCACK(sdma_2_pl_cack_i),
.SDMA2PLTVLD(sdma_2_pl_tvld_i),
.SDMAFCICLK(sdma_fci_clk_i),
.PL2SDMACVLD(pl_2_sdma_cvld_i),
.PL2SDMATACK(pl_2_sdma_tack_i),

//LPX_AFIFM
.PLLPXAFIFMCOHDISABLE(ps_lpx_afifm_coh_disable),

//LPD GPIO
.EMIOGPIO2O(lpd_gpio1_out),
.EMIOGPIO2TN(lpd_gpio1_tn_temp),
.EMIOGPIO2I(lpd_gpio1_in),

.EMIOGPIO1O(lpd_gpio0_out),
.EMIOGPIO1TN(lpd_gpio0_tn_temp),
.EMIOGPIO1I(lpd_gpio0_in),

//PMC GPIO
.FMIOGPIOOEN(emio_pmc_gpio_oen_temp),
.FMIOGPIOOUT(emio_pmc_gpio_out_temp),
.FMIOGPIOIN(emio_pmc_gpio_in_temp),

//PS_DTI0
.IFPLPSDTIDN0TREADY(dtidn0_tready_temp),
.IFPLPSDTIDN0TREADYCHK(dtidn0_treadychk_temp),
.IFPSPLDTIUP0TDATA(dtiup0_tdata_temp),
.IFPSPLDTIUP0TDATACHK(dtiup0_tdatachk_temp),
.IFPSPLDTIUP0TDEST(dtiup0_tdest_temp),
.IFPSPLDTIUP0TDESTCHK(dtiup0_tdestchk_temp),
.IFPSPLDTIUP0TKEEP(dtiup0_tkeep_temp),
.IFPSPLDTIUP0TKEEPCHK(dtiup0_tkeepchk_temp),

.IFPSPLDTIUP0TLAST(dtiup0_tlast_temp),
.IFPSPLDTIUP0TLASTCHK(dtiup0_tlastchk_temp),
.IFPSPLDTIUP0TVALID(dtiup0_tvalid_temp),
.IFPSPLDTIUP0TVALIDCHK(dtiup0_tvalidchk_temp),
.IFPSPLDTIUP0TWAKEUP(dtiup0_twakeup_temp),
.IFPSPLDTIUP0TWAKEUPCHK(dtiup0_twakeupchk_temp),

.IFPLPSDTIDN0TDATA(dtidn0_tdata_temp),
.IFPLPSDTIDN0TDATACHK(dtidn0_tdatachk_temp),
.IFPLPSDTIDN0TID(dtidn0_tid_temp),
.IFPLPSDTIDN0TIDCHK(dtidn0_tidchk_temp),
.IFPLPSDTIDN0TKEEP(dtidn0_tkeep_temp),
.IFPLPSDTIDN0TKEEPCHK(dtidn0_tkeepchk_temp),

.IFPLPSDTIDN0TLAST(dtidn0_tlast_temp),
.IFPLPSDTIDN0TLASTCHK(dtidn0_tlastchk_temp),
.IFPLPSDTIDN0TVALID(dtidn0_tvalid_temp),
.IFPLPSDTIDN0TVALIDCHK(dtidn0_tvalidchk_temp),
.IFPLPSDTIDN0TWAKEUP(dtidn0_twakeup_temp),
.IFPLPSDTIDN0TWAKEUPCHK(dtidn0_twakeupchk_temp),
.IFPSPLDTIUP0TREADY(dtiup0_tready_temp),
.IFPSPLDTIUP0TREADYCHK(dtiup0_treadychk_temp),
.PLPSXDTI0CLK(xdti0_clk_temp),

//PS_DTI1
.IFPLPSDTIDN1TREADY(dtidn1_tready_temp),
.IFPLPSDTIDN1TREADYCHK(dtidn1_treadychk_temp),
.IFPSPLDTIUP1TDATA(dtiup1_tdata_temp),
.IFPSPLDTIUP1TDATACHK(dtiup1_tdatachk_temp),
.IFPSPLDTIUP1TDEST(dtiup1_tdest_temp),
.IFPSPLDTIUP1TDESTCHK(dtiup1_tdestchk_temp),
.IFPSPLDTIUP1TKEEP(dtiup1_tkeep_temp),
.IFPSPLDTIUP1TKEEPCHK(dtiup1_tkeepchk_temp),

.IFPSPLDTIUP1TLAST(dtiup1_tlast_temp),
.IFPSPLDTIUP1TLASTCHK(dtiup1_tlastchk_temp),
.IFPSPLDTIUP1TVALID(dtiup1_tvalid_temp),
.IFPSPLDTIUP1TVALIDCHK(dtiup1_tvalidchk_temp),
.IFPSPLDTIUP1TWAKEUP(dtiup1_twakeup_temp),
.IFPSPLDTIUP1TWAKEUPCHK(dtiup1_twakeupchk_temp),

.IFPLPSDTIDN1TDATA(dtidn1_tdata_temp),
.IFPLPSDTIDN1TDATACHK(dtidn1_tdatachk_temp),
.IFPLPSDTIDN1TID(dtidn1_tid_temp),
.IFPLPSDTIDN1TIDCHK(dtidn1_tidchk_temp),
.IFPLPSDTIDN1TKEEP(dtidn1_tkeep_temp),
.IFPLPSDTIDN1TKEEPCHK(dtidn1_tkeepchk_temp),

.IFPLPSDTIDN1TLAST(dtidn1_tlast_temp),
.IFPLPSDTIDN1TLASTCHK(dtidn1_tlastchk_temp),
.IFPLPSDTIDN1TVALID(dtidn1_tvalid_temp),
.IFPLPSDTIDN1TVALIDCHK(dtidn1_tvalidchk_temp),
.IFPLPSDTIDN1TWAKEUP(dtidn1_twakeup_temp),
.IFPLPSDTIDN1TWAKEUPCHK(dtidn1_twakeupchk_temp),
.IFPSPLDTIUP1TREADY(dtiup1_tready_temp),
.IFPSPLDTIUP1TREADYCHK(dtiup1_treadychk_temp),
.PLPSXDTI1CLK(xdti1_clk_temp),

//PMC GPO
.PMCPLGPO(pmc_pl_gpo_temp),

//LPD clk monitor ports for PL
.PL0CLKTOLCMON(mon_pl0_clk),
.PL1CLKTOLCMON(mon_pl1_clk),
.PL2CLKTOLCMON(mon_pl2_clk),

.PCIE0PERSTN(pcie0_perst_n),
.PCIE1PERSTN(pcie1_perst_n),

.PMCERRORTOPL(),

//SYSMON
.FMIOSYSMONI2CSCLTRIB(pmc_pl_sysmon_i2c_scl_trib),
.FMIOSYSMONI2CSDATRIB(pmc_pl_sysmon_i2c_sda_trib),
.FMIOSYSMONI2CSMBALERTTRIB(pmc_pl_sysmon_i2c_smb_alert_trib),
.FMIOSYSMONI2CSCLINPUT(pmc_pl_sysmon_i2c_scl_input),
.FMIOSYSMONI2CSDAINPUT(pmc_pl_sysmon_i2c_sda_input),
.PMCPLSYSMONROOTALARM(pmc_pl_sysmon_root_alarm),
.PMCPLSYSMONROOTNEWDATA(pmc_pl_sysmon_root_new_data),

//PL Interrupts

.PSPLIRQFPD(ps_pl_irq_fpd),

.PSPLIRQLPD(ps_pl_irq_lpd),
.PSPLIRQPMC(ps_pl_irq_pmc),
.PLPSIRQ0(pl_ps_irq_lpd_i[7:0]),
.PLPSIRQ1(pl_ps_irq_fpd_i),
.PLLPXSPARE({14'b0,2'b11,pl_ps_irq_lpd_i[23:8]}),

//TRACE ATB
.PLPSATBCLK(atb_clk),
.PLPSATBYTES(atbtbytes),
.PLPSATDATA(pl_ps_atdata),
.PLPSATID(pl_ps_atid),
.PLPSATVALID(pl_ps_atvalid),
.PSPLATREADY(ps_pl_atready),


//Cross Trigger
.PSPLTRIGACK ({pl_ps_trig3_ack, pl_ps_trig2_ack, pl_ps_trig1_ack, pl_ps_trig0_ack}),
.PSPLTRIGGER ({ps_pl_trig3_req, ps_pl_trig2_req, ps_pl_trig1_req, ps_pl_trig0_req}),
.PLPSTRIGACK ({ps_pl_trig3_ack, ps_pl_trig2_ack, ps_pl_trig1_ack, ps_pl_trig0_ack}),
.PLPSTRIGGER ({pl_ps_trig3_req, pl_ps_trig2_req, pl_ps_trig1_req, pl_ps_trig0_req}),

//Processor debug interrupts
.PLPSEVENTIREQ(apu_event_i),
.PSPLEVENTIACK(apu_event_o),

.PLPSAPU0GICFIQ(apu_a_intr_fiq),
.PLPSAPU0GICIRQ(apu_a_intr_irq),
.PLPSAPU1GICFIQ(apu_b_intr_fiq),
.PLPSAPU1GICIRQ(apu_b_intr_irq),
.PLPSAPU2GICFIQ(apu_c_intr_fiq),
.PLPSAPU2GICIRQ(apu_c_intr_irq),
.PLPSAPU3GICFIQ(apu_d_intr_fiq),
.PLPSAPU3GICIRQ(apu_d_intr_irq),

.RPUEVENTI(rpu_event_i),
.RPUEVENTO(rpu_event_o),

.PLRPUA0NFIQ(rpu_a_intr_fiqn0_temp),
.PLRPUA1NFIQ(rpu_a_intr_fiqn1_temp),
.PLRPUB0NFIQ(rpu_b_intr_fiqn0_temp),
.PLRPUB1NFIQ(rpu_b_intr_fiqn1_temp),
.PLRPUA0NIRQ(rpu_a_intr_irqn0_temp),
.PLRPUA1NIRQ(rpu_a_intr_irqn1_temp),
.PLRPUB0NIRQ(rpu_b_intr_irqn0_temp),
.PLRPUB1NIRQ(rpu_b_intr_irqn1_temp),
.PLRPUC0NFIQ(rpu_c_intr_fiqn0_temp),
.PLRPUC1NFIQ(rpu_c_intr_fiqn1_temp),
.PLRPUD0NFIQ(rpu_d_intr_fiqn0_temp),
.PLRPUD1NFIQ(rpu_d_intr_fiqn1_temp),
.PLRPUC0NIRQ(rpu_c_intr_irqn0_temp),
.PLRPUC1NIRQ(rpu_c_intr_irqn1_temp),
.PLRPUD0NIRQ(rpu_d_intr_irqn0_temp),
.PLRPUD1NIRQ(rpu_d_intr_irqn1_temp),
.PLRPUE0NFIQ(rpu_e_intr_fiqn0_temp),
.PLRPUE0NIRQ(rpu_e_intr_irqn0_temp),
.PLRPUE1NFIQ(rpu_e_intr_fiqn1_temp),
.PLRPUE1NIRQ(rpu_e_intr_irqn1_temp),


.STMEVENT(stm_event),

//SDIO
.FMIOSD0BUSPOWEROUT(sdio_buspwr), 
.FMIOSD0BUSVOLTAGEOUT(sdio_busvolt_sel), 
.FMIOSD0DLLTESTCLK0(sdio_dll_test_clk0), 
.FMIOSD0DLLTESTCLKRX(sdio_dll_test_clk_rx), 
.FMIOSD0DLLTESTCLKTX(sdio_dll_test_clk_tx), 
.FMIOSD0DLLTESTOUT(sdio_dll_test_out),
.FMIOSD0LEDCONTROLOUT(sdio_led_ctrl), 
.FMIOSD0SDIFCLKOUT(sdio_clk), 
.FMIOSD0SDIFCMDOE(sdio_cmd_oe), 
.FMIOSD0SDIFCMDOUT(sdio_cmd_out), 
.FMIOSD0SDIFDATOE(sdio_data_oe_t), 
.FMIOSD0SDIFDATOUT(sdio_data_out_t), 
.FMIOSD0DLLTESTIN(sdio_dll_test_in), 
.FMIOSD0SDIFCDNIN(sdio_cd_n), 
.FMIOSD0SDIFCMDIN(sdio_cmd_in), 
.FMIOSD0SDIFDATIN(sdio_data_in), 
.FMIOSD0SDIFWPIN(sdio_wp),
.FMIOSDIO0RXCLKIN(sdio_rx_clk), 

.CFUEOS(eos),
.CFUUSRGSRB(usrgsrb_temp),
.CFUUSRGTSB(usrgtsb_temp),
.CFUGCAPB(captureb_temp),
.GCAPCLK(captureclk_temp) ,

//EMMC
.FMIOSD1BUSPOWEROUT(emmc_hwrst_n), 
.FMIOSD1BUSVOLTAGEOUT(emmc_busvolt_sel), 
.FMIOSD1DLLTESTCLK0(emmc_dll_test_clk0), 
.FMIOSD1DLLTESTCLKRX(emmc_dll_test_clk_rx), 
.FMIOSD1DLLTESTCLKTX(emmc_dll_test_clk_tx), 
.FMIOSD1DLLTESTOUT(emmc_dll_test_out),
.FMIOSD1LEDCONTROLOUT(emmc_led_ctrl), 
.FMIOSD1SDIFCLKOUT(emmc_clk), 
.FMIOSD1SDIFCMDOE(emmc_cmd_oe), 
.FMIOSD1SDIFCMDOUT(emmc_cmd_out), 
.FMIOSD1SDIFDATOE(emmc_data_oe_t), 
.FMIOSD1SDIFDATOUT(emmc_data_out_t), 
.FMIOSD1DLLTESTIN(emmc_dll_test_in), 
.FMIOSD1SDIFCDNIN(emmc_cd_n), 
.FMIOSD1SDIFCMDIN(emmc_cmd_in), 
.FMIOSD1SDIFDATIN(emmc_data_in), 
.FMIOSD1SDIFWPIN(emmc_wp),
.FMIOSDIO1RXCLKIN(emmc_rx_clk), 

//WWDT

.PMXPLWWDTINTERRUPT(pmc_pl_wwdt_interrupt),

.FMIOFPDWWDTINTERRUPT(fpd_wwdt0_irq),
.FMIOFPDWWDTRESET(fpd_wwdt0_reset),
.FMIOFPDWWDTRESETPENDING(fpd_wwdt0_reset_pending),
.FMIOWWDT0INTERRUPT(lpd_wwdt0_irq),
.FMIOWWDT0RESET(lpd_wwdt0_reset),
.FMIOWWDT0RESETPENDING(lpd_wwdt0_reset_pending),
.FMIOGWDT0WS0(lpd_gwdt0_ws0),
.FMIOGWDT0WS1(lpd_gwdt0_ws1),
.FMIOFPDGWDTWS0(fpd_gwdt0_ws0),
.FMIOFPDGWDTWS1(fpd_gwdt0_ws1),

//TRACE ATB
.PSPLTRACECTL(ps_pl_trace_ctl_i),
.PSPLTRACEDATA(ps_pl_trace_data_i),
.PLPSTRACECLK(trace_ref_clk),

//GEM
.EMIOENET0GMIITXD(gem0_gmii_tx_d),
.EMIOENET0GMIITXEN(gem0_gmii_tx_en),
.EMIOENET0GMIITXER(gem0_gmii_tx_err),
.EMIOENET0GMIICOL(gem0_gmii_col),
.EMIOENET0GMIICRS(gem0_gmii_crs),
.EMIOENET0GMIIRXCLK(gem0_gmii_rx_clk),
.EMIOENET0GMIIRXD(gem0_gmii_rx_d),
.EMIOENET0GMIIRXDV(gem0_gmii_rx_dv),
.EMIOENET0GMIIRXER(gem0_gmii_rx_err),
.EMIOENET0GMIITXCLK(gem0_gmii_tx_clk),
.EMIOENET0SPEEDMODE(gem0_gmii_speed_mode),
.EMIOENET0EXTINTIN(gem0_ext_int_in),
.EMIOENET0DMABUSWIDTH(gem0_dma_bus_width),

.EMIOENET0MDIOMDC(gem0_mdio_mdc),
.EMIOENET0MDIOO(gem0_mdio_o),
.EMIOENET0MDIOTN(gem0_mdio_t_tmp),
.EMIOENET0MDIOI(gem0_mdio_i),

.EMIOGEM0DELAYREQRX(gem0_ptp_delay_req_rx),
.EMIOGEM0DELAYREQTX(gem0_ptp_delay_req_tx),
.EMIOGEM0PDELAYREQRX(gem0_ptp_pdelay_req_rx),
.EMIOGEM0PDELAYREQTX(gem0_ptp_pdelay_req_tx),
.EMIOGEM0PDELAYRESPRX(gem0_ptp_pdelay_resp_rx),
.EMIOGEM0PDELAYRESPTX(gem0_ptp_pdelay_resp_tx),
.EMIOGEM0RXSOF(gem0_ptp_rx_sof),
.EMIOGEM0SYNCFRAMERX(gem0_ptp_sync_frame_rx),
.EMIOGEM0SYNCFRAMETX(gem0_ptp_sync_frame_tx),
.EMIOGEM0TXSOF(gem0_ptp_tx_sof),

.EMIOENET0DMATXENDTOG(gem0_fifo_dma_tx_end_tog),
.EMIOENET0RXWDATA(gem0_fifo_rx_w_data),
.EMIOENET0RXWEOP(gem0_fifo_rx_w_eop),
.EMIOENET0RXWERR(gem0_fifo_rx_w_err),
.EMIOENET0RXWFLUSH(gem0_fifo_rx_w_flush),
.EMIOENET0RXWSOP(gem0_fifo_rx_w_sop),
.EMIOENET0RXWSTATUS(gem0_fifo_rx_w_status),
.EMIOENET0RXWWR(gem0_fifo_rx_w_wr),
.EMIOENET0TXRRD(gem0_fifo_tx_r_rd),
.EMIOENET0TXRSTATUS(gem0_fifo_tx_r_status),
.EMIOENET0DMATXSTATUSTOG(gem0_fifo_dma_tx_status_tog),
.EMIOENET0RXWOVERFLOW(gem0_fifo_rx_w_overflow),
.EMIOENET0TXRCONTROL(gem0_fifo_tx_r_control),
.EMIOENET0TXRDATA(gem0_fifo_tx_r_data),
.EMIOENET0TXRDATARDY(gem0_fifo_tx_r_data_rdy),
.EMIOENET0TXREOP(gem0_fifo_tx_r_eop),
.EMIOENET0TXRERR(gem0_fifo_tx_r_err),
.EMIOENET0TXRFLUSHED(gem0_fifo_tx_r_flushed),
.EMIOENET0TXRSOP(gem0_fifo_tx_r_sop),
.EMIOENET0TXRUNDERFLOW(gem0_fifo_tx_r_underflow),
.EMIOENET0TXRVALID(gem0_fifo_tx_r_valid),
.EMIOGEM0TXRFIXEDLAT(gem0_fifo_tx_r_fixed_lat),
.FMIOGEM0FIFORXCLKFROMPL(emio_gem0_fifo_rx_clk_from_pl),
.FMIOGEM0FIFOTXCLKFROMPL(emio_gem0_fifo_tx_clk_from_pl),

.EMIOENET1GMIITXD(gem1_gmii_tx_d),
.EMIOENET1GMIITXEN(gem1_gmii_tx_en),
.EMIOENET1GMIITXER(gem1_gmii_tx_err),
.EMIOENET1GMIICOL(gem1_gmii_col),
.EMIOENET1GMIICRS(gem1_gmii_crs),
.EMIOENET1GMIIRXCLK(gem1_gmii_rx_clk),
.EMIOENET1GMIIRXD(gem1_gmii_rx_d),
.EMIOENET1GMIIRXDV(gem1_gmii_rx_dv),
.EMIOENET1GMIIRXER(gem1_gmii_rx_err),
.EMIOENET1GMIITXCLK(gem1_gmii_tx_clk),
.EMIOENET1SPEEDMODE(gem1_gmii_speed_mode),
.EMIOENET1EXTINTIN(gem1_ext_int_in),
.EMIOENET1DMABUSWIDTH(gem1_dma_bus_width),

.EMIOENET1MDIOMDC(gem1_mdio_mdc),
.EMIOENET1MDIOO(gem1_mdio_o),
.EMIOENET1MDIOTN(gem1_mdio_t_tmp),
.EMIOENET1MDIOI(gem1_mdio_i),

.EMIOGEM1DELAYREQRX(gem1_ptp_delay_req_rx),
.EMIOGEM1DELAYREQTX(gem1_ptp_delay_req_tx),
.EMIOGEM1PDELAYREQRX(gem1_ptp_pdelay_req_rx),
.EMIOGEM1PDELAYREQTX(gem1_ptp_pdelay_req_tx),
.EMIOGEM1PDELAYRESPRX(gem1_ptp_pdelay_resp_rx),
.EMIOGEM1PDELAYRESPTX(gem1_ptp_pdelay_resp_tx),
.EMIOGEM1RXSOF(gem1_ptp_rx_sof),
.EMIOGEM1SYNCFRAMERX(gem1_ptp_sync_frame_rx),
.EMIOGEM1SYNCFRAMETX(gem1_ptp_sync_frame_tx),
.EMIOGEM1TXSOF(gem1_ptp_tx_sof),

.EMIOENET1DMATXENDTOG(gem1_fifo_dma_tx_end_tog),
.EMIOENET1RXWDATA(gem1_fifo_rx_w_data),
.EMIOENET1RXWEOP(gem1_fifo_rx_w_eop),
.EMIOENET1RXWERR(gem1_fifo_rx_w_err),
.EMIOENET1RXWFLUSH(gem1_fifo_rx_w_flush),
.EMIOENET1RXWSOP(gem1_fifo_rx_w_sop),
.EMIOENET1RXWSTATUS(gem1_fifo_rx_w_status),
.EMIOENET1RXWWR(gem1_fifo_rx_w_wr),
.EMIOENET1TXRRD(gem1_fifo_tx_r_rd),
.EMIOENET1TXRSTATUS(gem1_fifo_tx_r_status),
.EMIOENET1DMATXSTATUSTOG(gem1_fifo_dma_tx_status_tog),
.EMIOENET1RXWOVERFLOW(gem1_fifo_rx_w_overflow),
.EMIOENET1TXRCONTROL(gem1_fifo_tx_r_control),
.EMIOENET1TXRDATA(gem1_fifo_tx_r_data),
.EMIOENET1TXRDATARDY(gem1_fifo_tx_r_data_rdy),
.EMIOENET1TXREOP(gem1_fifo_tx_r_eop),
.EMIOENET1TXRERR(gem1_fifo_tx_r_err),
.EMIOENET1TXRFLUSHED(gem1_fifo_tx_r_flushed),
.EMIOENET1TXRSOP(gem1_fifo_tx_r_sop),
.EMIOENET1TXRUNDERFLOW(gem1_fifo_tx_r_underflow),
.EMIOENET1TXRVALID(gem1_fifo_tx_r_valid),
.EMIOGEM1TXRFIXEDLAT(gem1_fifo_tx_r_fixed_lat),
.FMIOGEM1FIFORXCLKFROMPL(emio_gem1_fifo_rx_clk_from_pl),
.FMIOGEM1FIFOTXCLKFROMPL(emio_gem1_fifo_tx_clk_from_pl),

//TSU
.EMIOENET0GEMTSUTIMERCNT(gem0_tsu_timer_cnt),
.EMIOGEM0TSUTIMERCMPVAL(gem0_tsu_timer_cmp_val),
.EMIOGEM0TSUINCCTRL(gem0_tsu_inc_ctrl_wire),

.EMIOGEM1TSUTIMERCMPVAL(gem1_tsu_timer_cmp_val),
.EMIOGEM1TSUINCCTRL(gem1_tsu_inc_ctrl_wire),

.EMIOENETTSUCLK(emio_enet_tsu_clk),
.FMIOGEMTSUCLKFROMPL(emio_gem_tsu_clk_from_pl),

//CAN
.EMIOCAN0PHYTX(canfd0_phy_tx),
.EMIOCAN0PHYRX(canfd0_phy_rx),

.EMIOCAN1PHYTX(canfd1_phy_tx),
.EMIOCAN1PHYRX(canfd1_phy_rx),

.EMIOCAN2PHYTX(canfd2_phy_tx),
.EMIOCAN2PHYRX(canfd2_phy_rx),

.EMIOCAN3PHYTX(canfd3_phy_tx),
.EMIOCAN3PHYRX(canfd3_phy_rx),


//UART
.FMIOUART0NSIROUT(uart0_sir_outn),
.FMIOUART0NUARTDTR(uart0_dtrn),
.FMIOUART0NUARTOUT1(uart0_out1n),
.FMIOUART0NUARTOUT2(uart0_out2n),
.FMIOUART0NUARTRTS(uart0_rtsn),
.FMIOUART0TXD(uart0_txd),
.FMIOUART0NUARTCTS(uart0_ctsn),
.FMIOUART0NUARTDCD(uart0_dcdn),
.FMIOUART0NUARTDSR(uart0_dsrn),
.FMIOUART0NUARTRI(uart0_rin),
.FMIOUART0RXD(uart0_rxd),
.FMIOUART0SIRIN(emio_uart0_sir_in),

.FMIOUART1NSIROUT(uart1_sir_outn),
.FMIOUART1NUARTDTR(uart1_dtrn),
.FMIOUART1NUARTOUT1(uart1_out1n),
.FMIOUART1NUARTOUT2(uart1_out2n),
.FMIOUART1NUARTRTS(uart1_rtsn),
.FMIOUART1TXD(uart1_txd),
.FMIOUART1NUARTCTS(uart1_ctsn),
.FMIOUART1NUARTDCD(uart1_dcdn),
.FMIOUART1NUARTDSR(uart1_dsrn),
.FMIOUART1NUARTRI(uart1_rin),
.FMIOUART1RXD(uart1_rxd),
.FMIOUART1SIRIN(emio_uart1_sir_in),

//SPI
.EMIOSPI0MO(spi0_m_o),
.EMIOSPI0MOTN(spi0_m_o_tn),
.EMIOSPI0SCLKO(spi0_sclk_o),
.EMIOSPI0SCLKTN(spi0_sclk_tn),
.EMIOSPI0SO(spi0_s_o),
.EMIOSPI0SSNTN(spi0_ss_n_tn),
.EMIOSPI0SSON(spi0_ss_o_n),
.EMIOSPI0STN(spi0_s_tn),
.EMIOSPI0MI(spi0_m_i),
.EMIOSPI0SCLKI(spi0_sclk_i),
.EMIOSPI0SI(spi0_s_i),
.EMIOSPI0SSIN(spi0_ss_i_n),

.EMIOSPI1MO(spi1_m_o),
.EMIOSPI1MOTN(spi1_m_o_tn),
.EMIOSPI1SCLKO(spi1_sclk_o),
.EMIOSPI1SCLKTN(spi1_sclk_tn),
.EMIOSPI1SO(spi1_s_o),
.EMIOSPI1SSNTN(spi1_ss_n_tn),
.EMIOSPI1SSON(spi1_ss_o_n),
.EMIOSPI1STN(spi1_s_tn),
.EMIOSPI1MI(spi1_m_i),
.EMIOSPI1SCLKI(spi1_sclk_i),
.EMIOSPI1SI(spi1_s_i),
.EMIOSPI1SSIN(spi1_ss_i_n),

//I3C_I2C
.EMIOI2C0SCLO(i2c0_scl_o_temp),
.EMIOI2C0SCLTN(i2c0_scl_tn_temp),
.EMIOI2C0SDAO(i2c0_sda_o_temp),
.EMIOI2C0SDATN(i2c0_sda_tn_temp),
.EMIOI2C0SCLI(i2c0_scl_i_temp),
.EMIOI2C0SDAI(i2c0_sda_i_temp),

.EMIOI2C1SCLO(i2c1_scl_o_temp),
.EMIOI2C1SCLTN(i2c1_scl_tn_temp),
.EMIOI2C1SDAO(i2c1_sda_o_temp),
.EMIOI2C1SDATN(i2c1_sda_tn_temp),
.EMIOI2C1SCLI(i2c1_scl_i_temp),
.EMIOI2C1SDAI(i2c1_sda_i_temp),

.EMIOI2C2SCLO(i2c2_scl_o_temp),
.EMIOI2C2SCLTN(i2c2_scl_tn_temp),
.EMIOI2C2SDAO(i2c2_sda_o_temp),
.EMIOI2C2SDATN(i2c2_sda_tn_temp),
.EMIOI2C2SCLI(i2c2_scl_i_temp),
.EMIOI2C2SDAI(i2c2_sda_i_temp),

.EMIOI2C3SCLO(i2c3_scl_o_temp),
.EMIOI2C3SCLTN(i2c3_scl_tn_temp),
.EMIOI2C3SDAO(i2c3_sda_o_temp),
.EMIOI2C3SDATN(i2c3_sda_tn_temp),
.EMIOI2C3SCLI(i2c3_scl_i_temp),
.EMIOI2C3SDAI(i2c3_sda_i_temp),

.EMIOI2C4SCLO(i2c4_scl_o_temp),
.EMIOI2C4SCLTN(i2c4_scl_tn_temp),
.EMIOI2C4SDAO(i2c4_sda_o_temp),
.EMIOI2C4SDATN(i2c4_sda_tn_temp),
.EMIOI2C4SCLI(i2c4_scl_i_temp),
.EMIOI2C4SDAI(i2c4_sda_i_temp),

.EMIOI2C5SCLO(i2c5_scl_o_temp),
.EMIOI2C5SCLTN(i2c5_scl_tn_temp),
.EMIOI2C5SDAO(i2c5_sda_o_temp),
.EMIOI2C5SDATN(i2c5_sda_tn_temp),
.EMIOI2C5SCLI(i2c5_scl_i_temp),
.EMIOI2C5SDAI(i2c5_sda_i_temp),

.EMIOI2C6SCLO(i2c6_scl_o_temp),
.EMIOI2C6SCLTN(i2c6_scl_tn_temp),
.EMIOI2C6SDAO(i2c6_sda_o_temp),
.EMIOI2C6SDATN(i2c6_sda_tn_temp),
.EMIOI2C6SCLI(i2c6_scl_i_temp),
.EMIOI2C6SDAI(i2c6_sda_i_temp),

.EMIOI2C7SCLO(i2c7_scl_o_temp),
.EMIOI2C7SCLTN(i2c7_scl_tn_temp),
.EMIOI2C7SDAO(i2c7_sda_o_temp),
.EMIOI2C7SDATN(i2c7_sda_tn_temp),
.EMIOI2C7SCLI(i2c7_scl_i_temp),
.EMIOI2C7SDAI(i2c7_sda_i_temp),


//TTC Ports
  .EMIOTTC0WAVEO(ttc0_waveo),
  .EMIOTTC1WAVEO(ttc1_waveo),
  .EMIOTTC2WAVEO(ttc2_waveo),
  .EMIOTTC3WAVEO(ttc3_waveo),
  .EMIOTTC4WAVEO(ttc4_waveo),
  .EMIOTTC5WAVEO(ttc5_waveo),
  .EMIOTTC6WAVEO(ttc6_waveo),
  .EMIOTTC7WAVEO(ttc7_waveo),

  .EMIOTTC0CLKI(ttc0_clk),
  .EMIOTTC1CLKI(ttc1_clk),
  .EMIOTTC2CLKI(ttc2_clk),
  .EMIOTTC3CLKI(ttc3_clk),
  .EMIOTTC4CLKI(ttc4_clk),
  .EMIOTTC5CLKI(ttc5_clk),
  .EMIOTTC6CLKI(ttc6_clk),
  .EMIOTTC7CLKI(ttc7_clk),

// BSCAN ports
.USRCAPTURE(usr_capture_i),
.USRDRCK(usr_drck_i),
.USRRESET(usr_reset_i),
.USRRUNTEST(usr_runtest_i),
.USRSEL(usr_sel_i),
.USRSHIFT(usr_shift_i),
.USRTCK(usr_tck_i),
.USRTDI(usr_tdi_i),
.USRTMS(usr_tms_i),
.USRUPDATE(usr_update_i),
.USRTDO(usr_tdo_i),

//HSDP
.PLHSDPEGRESSTDATA(hsdp_egress_axis_tdata),
.PLHSDPEGRESSTKEEP(hsdp_egress_axis_tkeep),
.PLHSDPEGRESSTLAST(hsdp_egress_axis_tlast),
.PLHSDPEGRESSTUSER(hsdp_egress_axis_tuser),
.PLHSDPEGRESSTVALID(hsdp_egress_axis_tvalid),
.PLHSDPINGRESSTREADY(hsdp_ingress_axis_tready),
.PLHSDPCLK(hsdp_ref_clk),
.PLHSDPEGRESSTREADY(hsdp_egress_axis_tready),
.PLHSDPINGRESSTDATA(hsdp_ingress_axis_tdata),
.PLHSDPINGRESSTKEEP(hsdp_ingress_axis_tkeep),
.PLHSDPINGRESSTLAST(hsdp_ingress_axis_tlast),
.PLHSDPINGRESSTVALID(hsdp_ingress_axis_tvalid),


//ISOC
  .IFPSXLNOCISOCAXIARADDR(fpd_axi_noc8_araddr),
  .IFPSXLNOCISOCAXIARADDRPAR(fpd_axi_noc8_araddrpar),
  .IFPSXLNOCISOCAXIARBURST(fpd_axi_noc8_arburst),
  .IFPSXLNOCISOCAXIARCACHE(fpd_axi_noc8_arcache),
  .IFPSXLNOCISOCAXIARID(fpd_axi_noc8_arid),
  .IFPSXLNOCISOCAXIARLEN(fpd_axi_noc8_arlen),
  .IFPSXLNOCISOCAXIARLOCK(fpd_axi_noc8_arlock),
  .IFPSXLNOCISOCAXIARPROT(fpd_axi_noc8_arprot),
  .IFPSXLNOCISOCAXIARQOS(fpd_axi_noc8_arqos),
  .IFPSXLNOCISOCAXIARREGION(fpd_axi_noc8_arregion),
  .IFPSXLNOCISOCAXIARSIZE(fpd_axi_noc8_arsize),
  .IFPSXLNOCISOCAXIARUSER(fpd_axi_noc8_aruser),
  .IFPSXLNOCISOCAXIARVALID(fpd_axi_noc8_arvalid),
  .IFPSXLNOCISOCAXIAWADDR(fpd_axi_noc8_awaddr),
  .IFPSXLNOCISOCAXIAWADDRPAR(fpd_axi_noc8_awaddrpar),
  .IFPSXLNOCISOCAXIAWBURST(fpd_axi_noc8_awburst),
  .IFPSXLNOCISOCAXIAWCACHE(fpd_axi_noc8_awcache),
  .IFPSXLNOCISOCAXIAWID(fpd_axi_noc8_awid),
  .IFPSXLNOCISOCAXIAWLEN(fpd_axi_noc8_awlen),
  .IFPSXLNOCISOCAXIAWLOCK(fpd_axi_noc8_awlock),
  .IFPSXLNOCISOCAXIAWPROT(fpd_axi_noc8_awprot),
  .IFPSXLNOCISOCAXIAWQOS(fpd_axi_noc8_awqos),
  .IFPSXLNOCISOCAXIAWREGION(fpd_axi_noc8_awregion),
  .IFPSXLNOCISOCAXIAWSIZE(fpd_axi_noc8_awsize),
  .IFPSXLNOCISOCAXIAWUSER(fpd_axi_noc8_awuser),
  .IFPSXLNOCISOCAXIAWVALID(fpd_axi_noc8_awvalid),
  .IFPSXLNOCISOCAXIBREADY(fpd_axi_noc8_bready),
  .IFPSXLNOCISOCAXIRREADY(fpd_axi_noc8_rready),
  .IFPSXLNOCISOCAXITDEST(fpd_axi_noc8_tdest), 
  .IFPSXLNOCISOCAXIWDATA(fpd_axi_noc8_wdata),
  .IFPSXLNOCISOCAXIWDATAPAR(fpd_axi_noc8_wdatapar),
  .IFPSXLNOCISOCAXIWID(fpd_axi_noc8_wid),
  .IFPSXLNOCISOCAXIWLAST(fpd_axi_noc8_wlast),
  .IFPSXLNOCISOCAXIWPOISON(fpd_axi_noc8_wpoison),
  .IFPSXLNOCISOCAXIWSTRB(fpd_axi_noc8_wstrb),
  .IFPSXLNOCISOCAXIWUSER(fpd_axi_noc8_wuser),
  .PSXLPSXLNOCISOCAXICLK(fpd_axi_noc8_clk),
  .IFPSXLNOCISOCAXIARREADY(fpd_axi_noc8_arready),
  .IFPSXLNOCISOCAXIAWREADY(fpd_axi_noc8_awready),
  .IFPSXLNOCISOCAXIBID(fpd_axi_noc8_bid),
  .IFPSXLNOCISOCAXIBRESP(fpd_axi_noc8_bresp),
  .IFPSXLNOCISOCAXIBUSER(fpd_axi_noc8_buser),
  .IFPSXLNOCISOCAXIBVALID(fpd_axi_noc8_bvalid),
  .IFPSXLNOCISOCAXIRDATA(fpd_axi_noc8_rdata),
  .IFPSXLNOCISOCAXIRDATAPAR(fpd_axi_noc8_rdatapar),
  .IFPSXLNOCISOCAXIRID(fpd_axi_noc8_rid),
  .IFPSXLNOCISOCAXIRLAST(fpd_axi_noc8_rlast),
  .IFPSXLNOCISOCAXIRPOISON(fpd_axi_noc8_rpoison),
  .IFPSXLNOCISOCAXIRRESP(fpd_axi_noc8_rresp),
  .IFPSXLNOCISOCAXIRUSER(fpd_axi_noc8_ruser),
  .IFPSXLNOCISOCAXIRVALID(fpd_axi_noc8_rvalid),
//  .IFPSXLNOCISOCAXIWREADY(fpd_axi_noc8_wready),

//ASU Ports
.IFASUPLCTRLAPBPADDR(asu_apb_pl_addr),
.IFASUPLCTRLAPBPENABLE(asu_apb_pl_enable),
.IFASUPLCTRLAPBPPROT(asu_apb_pl_prot),
.IFASUPLCTRLAPBPSEL(asu_apb_pl_psel),
.IFASUPLCTRLAPBPSTRB(asu_apb_pl_strb),
.IFASUPLCTRLAPBPWDATA(asu_apb_pl_wdata),
.IFASUPLCTRLAPBPWRITE(asu_apb_pl_pwrite),
.IFASUPLCTRLAPBPRDATA(asu_apb_pl_rdata),
.IFASUPLCTRLAPBPREADY(asu_apb_pl_pready),
.IFASUPLCTRLAPBPSLVERR(asu_apb_pl_slverr),
.PLASUAPBCLK(pl_asu_apb_clk),
.ASUPLDATA(asu_pl_data),
.ASUPLLAST(asu_pl_last),
.ASUPLREADYB(asu_pl_ready),
.ASUPLSTRB(asu_pl_strb),
.ASUPLVALID(asu_pl_valid),
.PLASUDATA(pl_asu_data),
.PLASULAST(pl_asu_last),
.PLASUREADYB(pl_asu_ready),
.PLASUSTRB(pl_asu_strb),
.PLASUSTREAMCLK(pl_asu_stream_clk),
.PLASUVALID(pl_asu_valid),
.ASUPLKEYOUT(asu_pl_keyout),

.PLASUIRQ0(pl_asu_irq0),
.PLASUIRQ1(pl_asu_irq1),
.PLASUIRQ2(pl_asu_irq2),
.PLASUIRQ3(pl_asu_irq3),

//MMI ports

.IFMMIPSGPUACELITEARREADY(if_mmi_ps_gpu_acelite_arready),
.IFMMIPSGPUACELITEARREADYCHK(if_mmi_ps_gpu_acelite_arreadychk),
.IFMMIPSGPUACELITEAWREADY(if_mmi_ps_gpu_acelite_awready),
.IFMMIPSGPUACELITEAWREADYCHK(if_mmi_ps_gpu_acelite_awreadychk),
.IFMMIPSGPUACELITEBID(if_mmi_ps_gpu_acelite_bid),
.IFMMIPSGPUACELITEBIDCHK(if_mmi_ps_gpu_acelite_bidchk),
.IFMMIPSGPUACELITEBRESP(if_mmi_ps_gpu_acelite_bresp),
.IFMMIPSGPUACELITEBRESPCHK(if_mmi_ps_gpu_acelite_brespchk),
.IFMMIPSGPUACELITEBVALID(if_mmi_ps_gpu_acelite_bvalid),
.IFMMIPSGPUACELITEBVALIDCHK(if_mmi_ps_gpu_acelite_bvalidchk),
.IFMMIPSGPUACELITERDATA(if_mmi_ps_gpu_acelite_rdata),
.IFMMIPSGPUACELITERDATACHK(if_mmi_ps_gpu_acelite_rdatachk),
.IFMMIPSGPUACELITERID(if_mmi_ps_gpu_acelite_rid),
.IFMMIPSGPUACELITERIDCHK(if_mmi_ps_gpu_acelite_ridchk),
.IFMMIPSGPUACELITERLAST(if_mmi_ps_gpu_acelite_rlast),
.IFMMIPSGPUACELITERLASTCHK(if_mmi_ps_gpu_acelite_rlastchk),
.IFMMIPSGPUACELITERRESP(if_mmi_ps_gpu_acelite_rresp),
.IFMMIPSGPUACELITERRESPCHK(if_mmi_ps_gpu_acelite_rrespchk),
.IFMMIPSGPUACELITERVALID(if_mmi_ps_gpu_acelite_rvalid),
.IFMMIPSGPUACELITERVALIDCHK(if_mmi_ps_gpu_acelite_rvalidchk),
.IFMMIPSGPUACELITEWREADY(if_mmi_ps_gpu_acelite_wready),
.IFMMIPSGPUACELITEWREADYCHK(if_mmi_ps_gpu_acelite_wreadychk),
.IFMMIPSGPUACELITEARADDR(if_mmi_ps_gpu_acelite_araddr),
.IFMMIPSGPUACELITEARADDRCHK(if_mmi_ps_gpu_acelite_araddrchk),
.IFMMIPSGPUACELITEARBURST(if_mmi_ps_gpu_acelite_arburst),
.IFMMIPSGPUACELITEARCACHE(if_mmi_ps_gpu_acelite_arcache),
.IFMMIPSGPUACELITEARCTLCHK0(if_mmi_ps_gpu_acelite_arctlchk0),
.IFMMIPSGPUACELITEARCTLCHK1(if_mmi_ps_gpu_acelite_arctlchk1),
.IFMMIPSGPUACELITEARCTLCHK2(if_mmi_ps_gpu_acelite_arctlchk2),
.IFMMIPSGPUACELITEARDOMAIN(if_mmi_ps_gpu_acelite_ardomain),
.IFMMIPSGPUACELITEARID(if_mmi_ps_gpu_acelite_arid),
.IFMMIPSGPUACELITEARIDCHK(if_mmi_ps_gpu_acelite_aridchk),
.IFMMIPSGPUACELITEARLEN(if_mmi_ps_gpu_acelite_arlen),
.IFMMIPSGPUACELITEARLENCHK(if_mmi_ps_gpu_acelite_arlenchk),
.IFMMIPSGPUACELITEARLOCK(if_mmi_ps_gpu_acelite_arlock),
.IFMMIPSGPUACELITEARPROT(if_mmi_ps_gpu_acelite_arprot),
.IFMMIPSGPUACELITEARQOS(if_mmi_ps_gpu_acelite_arqos),
.IFMMIPSGPUACELITEARSIZE(if_mmi_ps_gpu_acelite_arsize),
.IFMMIPSGPUACELITEARSNOOP(if_mmi_ps_gpu_acelite_arsnoop),
.IFMMIPSGPUACELITEARUSER(if_mmi_ps_gpu_acelite_aruser),
.IFMMIPSGPUACELITEARUSERCHK(if_mmi_ps_gpu_acelite_aruserchk),
.IFMMIPSGPUACELITEARVALID(if_mmi_ps_gpu_acelite_arvalid),
.IFMMIPSGPUACELITEARVALIDCHK(if_mmi_ps_gpu_acelite_arvalidchk),
.IFMMIPSGPUACELITEAWADDR(if_mmi_ps_gpu_acelite_awaddr),
.IFMMIPSGPUACELITEAWADDRCHK(if_mmi_ps_gpu_acelite_awaddrchk),
.IFMMIPSGPUACELITEAWAKEUP(if_mmi_ps_gpu_acelite_awakeup),
.IFMMIPSGPUACELITEAWAKEUPCHK(if_mmi_ps_gpu_acelite_awakeupchk),
.IFMMIPSGPUACELITEAWBURST(if_mmi_ps_gpu_acelite_awburst),
.IFMMIPSGPUACELITEAWCACHE(if_mmi_ps_gpu_acelite_awcache),
.IFMMIPSGPUACELITEAWCTLCHK0(if_mmi_ps_gpu_acelite_awctlchk0),
.IFMMIPSGPUACELITEAWCTLCHK1(if_mmi_ps_gpu_acelite_awctlchk1),
.IFMMIPSGPUACELITEAWCTLCHK2(if_mmi_ps_gpu_acelite_awctlchk2),
.IFMMIPSGPUACELITEAWDOMAIN(if_mmi_ps_gpu_acelite_awdomain),
.IFMMIPSGPUACELITEAWID(if_mmi_ps_gpu_acelite_awid),
.IFMMIPSGPUACELITEAWIDCHK(if_mmi_ps_gpu_acelite_awidchk),
.IFMMIPSGPUACELITEAWLEN(if_mmi_ps_gpu_acelite_awlen),
.IFMMIPSGPUACELITEAWLENCHK(if_mmi_ps_gpu_acelite_awlenchk),
.IFMMIPSGPUACELITEAWLOCK(if_mmi_ps_gpu_acelite_awlock),
.IFMMIPSGPUACELITEAWPROT(if_mmi_ps_gpu_acelite_awprot),
.IFMMIPSGPUACELITEAWQOS(if_mmi_ps_gpu_acelite_awqos),
.IFMMIPSGPUACELITEAWSIZE(if_mmi_ps_gpu_acelite_awsize),
.IFMMIPSGPUACELITEAWSNOOP(if_mmi_ps_gpu_acelite_awsnoop),
.IFMMIPSGPUACELITEAWUSER(if_mmi_ps_gpu_acelite_awuser),
.IFMMIPSGPUACELITEAWUSERCHK(if_mmi_ps_gpu_acelite_awuserchk),
.IFMMIPSGPUACELITEAWVALID(if_mmi_ps_gpu_acelite_awvalid),
.IFMMIPSGPUACELITEAWVALIDCHK(if_mmi_ps_gpu_acelite_awvalidchk),
.IFMMIPSGPUACELITEBREADY(if_mmi_ps_gpu_acelite_bready),
.IFMMIPSGPUACELITEBREADYCHK(if_mmi_ps_gpu_acelite_breadychk),
.IFMMIPSGPUACELITERREADY(if_mmi_ps_gpu_acelite_rready),
.IFMMIPSGPUACELITERREADYCHK(if_mmi_ps_gpu_acelite_rreadychk),
.IFMMIPSGPUACELITEWDATA(if_mmi_ps_gpu_acelite_wdata),
.IFMMIPSGPUACELITEWDATACHK(if_mmi_ps_gpu_acelite_wdatachk),
.IFMMIPSGPUACELITEWLAST(if_mmi_ps_gpu_acelite_wlast),
.IFMMIPSGPUACELITEWLASTCHK(if_mmi_ps_gpu_acelite_wlastchk),
.IFMMIPSGPUACELITEWSTRB(if_mmi_ps_gpu_acelite_wstrb),
.IFMMIPSGPUACELITEWSTRBCHK(if_mmi_ps_gpu_acelite_wstrbchk),
.IFMMIPSGPUACELITEWVALID(if_mmi_ps_gpu_acelite_wvalid),
.IFMMIPSGPUACELITEWVALIDCHK(if_mmi_ps_gpu_acelite_wvalidchk),

.IFMMIPSPCIEAXIARREADY(if_mmi_ps_pcie_axi_arready),
.IFMMIPSPCIEAXIAWREADY(if_mmi_ps_pcie_axi_awready),
.IFMMIPSPCIEAXIBID(if_mmi_ps_pcie_axi_bid),
.IFMMIPSPCIEAXIBRESP(if_mmi_ps_pcie_axi_bresp),
.IFMMIPSPCIEAXIBUSER(if_mmi_ps_pcie_axi_buser),
.IFMMIPSPCIEAXIBVALID(if_mmi_ps_pcie_axi_bvalid),
.IFMMIPSPCIEAXIRDATA(if_mmi_ps_pcie_axi_rdata),
.IFMMIPSPCIEAXIRID(if_mmi_ps_pcie_axi_rid),
.IFMMIPSPCIEAXIRLAST(if_mmi_ps_pcie_axi_rlast),
.IFMMIPSPCIEAXIRRESP(if_mmi_ps_pcie_axi_rresp),
.IFMMIPSPCIEAXIRUSER(if_mmi_ps_pcie_axi_ruser),
.IFMMIPSPCIEAXIRVALID(if_mmi_ps_pcie_axi_rvalid),
.IFMMIPSPCIEAXIWREADY(if_mmi_ps_pcie_axi_wready),
.IFPSMMIPCIEAXIARADDR(if_ps_mmi_pcie_axi_araddr),
.IFPSMMIPCIEAXIARBURST(if_ps_mmi_pcie_axi_arburst),
.IFPSMMIPCIEAXIARCACHE(if_ps_mmi_pcie_axi_arcache),
.IFPSMMIPCIEAXIARID(if_ps_mmi_pcie_axi_arid),
.IFPSMMIPCIEAXIARLEN(if_ps_mmi_pcie_axi_arlen),
.IFPSMMIPCIEAXIARLOCK(if_ps_mmi_pcie_axi_arlock),
.IFPSMMIPCIEAXIARPROT(if_ps_mmi_pcie_axi_arprot),
.IFPSMMIPCIEAXIARQOS(if_ps_mmi_pcie_axi_arqos),
.IFPSMMIPCIEAXIARSIZE(if_ps_mmi_pcie_axi_arsize),
.IFPSMMIPCIEAXIARUSER(if_ps_mmi_pcie_axi_aruser),
.IFPSMMIPCIEAXIARVALID(if_ps_mmi_pcie_axi_arvalid),
.IFPSMMIPCIEAXIAWADDR(if_ps_mmi_pcie_axi_awaddr),
.IFPSMMIPCIEAXIAWBURST(if_ps_mmi_pcie_axi_awburst),
.IFPSMMIPCIEAXIAWCACHE(if_ps_mmi_pcie_axi_awcache),
.IFPSMMIPCIEAXIAWID(if_ps_mmi_pcie_axi_awid),
.IFPSMMIPCIEAXIAWLEN(if_ps_mmi_pcie_axi_awlen),
.IFPSMMIPCIEAXIAWLOCK(if_ps_mmi_pcie_axi_awlock),
.IFPSMMIPCIEAXIAWPROT(if_ps_mmi_pcie_axi_awprot),
.IFPSMMIPCIEAXIAWQOS(if_ps_mmi_pcie_axi_awqos),
.IFPSMMIPCIEAXIAWSIZE(if_ps_mmi_pcie_axi_awsize),
.IFPSMMIPCIEAXIAWUSER(if_ps_mmi_pcie_axi_awuser),
.IFPSMMIPCIEAXIAWVALID(if_ps_mmi_pcie_axi_awvalid),
.IFPSMMIPCIEAXIBREADY(if_ps_mmi_pcie_axi_bready),
.IFPSMMIPCIEAXIRREADY(if_ps_mmi_pcie_axi_rready),
.IFPSMMIPCIEAXIWDATA(if_ps_mmi_pcie_axi_wdata),
.IFPSMMIPCIEAXIWLAST(if_ps_mmi_pcie_axi_wlast),
.IFPSMMIPCIEAXIWSTRB(if_ps_mmi_pcie_axi_wstrb),
.IFPSMMIPCIEAXIWUSER(if_ps_mmi_pcie_axi_wuser),
.IFPSMMIPCIEAXIWVALID(if_ps_mmi_pcie_axi_wvalid),
.IFMMIPSPCIEAXIARADDR(if_mmi_ps_pcie_axi_araddr),
.IFMMIPSPCIEAXIARBURST(if_mmi_ps_pcie_axi_arburst),
.IFMMIPSPCIEAXIARCACHE(if_mmi_ps_pcie_axi_arcache),
.IFMMIPSPCIEAXIARID(if_mmi_ps_pcie_axi_arid),
.IFMMIPSPCIEAXIARLEN(if_mmi_ps_pcie_axi_arlen),
.IFMMIPSPCIEAXIARLOCK(if_mmi_ps_pcie_axi_arlock),
.IFMMIPSPCIEAXIARPROT(if_mmi_ps_pcie_axi_arprot),
.IFMMIPSPCIEAXIARQOS(if_mmi_ps_pcie_axi_arqos),
.IFMMIPSPCIEAXIARSIZE(if_mmi_ps_pcie_axi_arsize),
.IFMMIPSPCIEAXIARUSER(if_mmi_ps_pcie_axi_aruser),
.IFMMIPSPCIEAXIARVALID(if_mmi_ps_pcie_axi_arvalid),
.IFMMIPSPCIEAXIAWADDR(if_mmi_ps_pcie_axi_awaddr),
.IFMMIPSPCIEAXIAWBURST(if_mmi_ps_pcie_axi_awburst),
.IFMMIPSPCIEAXIAWCACHE(if_mmi_ps_pcie_axi_awcache),
.IFMMIPSPCIEAXIAWID(if_mmi_ps_pcie_axi_awid),
.IFMMIPSPCIEAXIAWLEN(if_mmi_ps_pcie_axi_awlen),
.IFMMIPSPCIEAXIAWLOCK(if_mmi_ps_pcie_axi_awlock),
.IFMMIPSPCIEAXIAWPROT(if_mmi_ps_pcie_axi_awprot),
.IFMMIPSPCIEAXIAWQOS(if_mmi_ps_pcie_axi_awqos),
.IFMMIPSPCIEAXIAWSIZE(if_mmi_ps_pcie_axi_awsize),
.IFMMIPSPCIEAXIAWUSER(if_mmi_ps_pcie_axi_awuser),
.IFMMIPSPCIEAXIAWVALID(if_mmi_ps_pcie_axi_awvalid),
.IFMMIPSPCIEAXIBREADY(if_mmi_ps_pcie_axi_bready),
.IFMMIPSPCIEAXIRREADY(if_mmi_ps_pcie_axi_rready),
.IFMMIPSPCIEAXIWDATA(if_mmi_ps_pcie_axi_wdata),
.IFMMIPSPCIEAXIWLAST(if_mmi_ps_pcie_axi_wlast),
.IFMMIPSPCIEAXIWSTRB(if_mmi_ps_pcie_axi_wstrb),
.IFMMIPSPCIEAXIWUSER(if_mmi_ps_pcie_axi_wuser),
.IFMMIPSPCIEAXIWVALID(if_mmi_ps_pcie_axi_wvalid),
.IFPSMMIPCIEAXIARREADY(if_ps_mmi_pcie_axi_arready),
.IFPSMMIPCIEAXIAWREADY(if_ps_mmi_pcie_axi_awready),
.IFPSMMIPCIEAXIBID(if_ps_mmi_pcie_axi_bid),
.IFPSMMIPCIEAXIBRESP(if_ps_mmi_pcie_axi_bresp),
.IFPSMMIPCIEAXIBUSER(if_ps_mmi_pcie_axi_buser),
.IFPSMMIPCIEAXIBVALID(if_ps_mmi_pcie_axi_bvalid),
.IFPSMMIPCIEAXIRDATA(if_ps_mmi_pcie_axi_rdata),
.IFPSMMIPCIEAXIRID(if_ps_mmi_pcie_axi_rid),
.IFPSMMIPCIEAXIRLAST(if_ps_mmi_pcie_axi_rlast),
.IFPSMMIPCIEAXIRRESP(if_ps_mmi_pcie_axi_rresp),
.IFPSMMIPCIEAXIRUSER(if_ps_mmi_pcie_axi_ruser),
.IFPSMMIPCIEAXIRVALID(if_ps_mmi_pcie_axi_rvalid),
.IFPSMMIPCIEAXIWREADY(if_ps_mmi_pcie_axi_wready),

.IFMMIPSMERGEDAXIARREADY(if_mmi_ps_merged_axi_arready),
.IFMMIPSMERGEDAXIAWREADY(if_mmi_ps_merged_axi_awready),
.IFMMIPSMERGEDAXIBID(if_mmi_ps_merged_axi_bid),
.IFMMIPSMERGEDAXIBRESP(if_mmi_ps_merged_axi_bresp),
.IFMMIPSMERGEDAXIBUSER(if_mmi_ps_merged_axi_buser),
.IFMMIPSMERGEDAXIBVALID(if_mmi_ps_merged_axi_bvalid),
.IFMMIPSMERGEDAXIRDATA(if_mmi_ps_merged_axi_rdata),
.IFMMIPSMERGEDAXIRID(if_mmi_ps_merged_axi_rid),
.IFMMIPSMERGEDAXIRLAST(if_mmi_ps_merged_axi_rlast),
.IFMMIPSMERGEDAXIRRESP(if_mmi_ps_merged_axi_rresp),
.IFMMIPSMERGEDAXIRUSER(if_mmi_ps_merged_axi_ruser),
.IFMMIPSMERGEDAXIRVALID(if_mmi_ps_merged_axi_rvalid),
.IFMMIPSMERGEDAXIWREADY(if_mmi_ps_merged_axi_wready),
.IFMMIPSMERGEDAXIARADDR(if_mmi_ps_merged_axi_araddr),
.IFMMIPSMERGEDAXIARBURST(if_mmi_ps_merged_axi_arburst),
.IFMMIPSMERGEDAXIARCACHE(if_mmi_ps_merged_axi_arcache),
.IFMMIPSMERGEDAXIARID(if_mmi_ps_merged_axi_arid),
.IFMMIPSMERGEDAXIARLEN(if_mmi_ps_merged_axi_arlen),
.IFMMIPSMERGEDAXIARLOCK(if_mmi_ps_merged_axi_arlock),
.IFMMIPSMERGEDAXIARPROT(if_mmi_ps_merged_axi_arprot),
.IFMMIPSMERGEDAXIARQOS(if_mmi_ps_merged_axi_arqos),
.IFMMIPSMERGEDAXIARSIZE(if_mmi_ps_merged_axi_arsize),
.IFMMIPSMERGEDAXIARUSER(if_mmi_ps_merged_axi_aruser),
.IFMMIPSMERGEDAXIARVALID(if_mmi_ps_merged_axi_arvalid),
.IFMMIPSMERGEDAXIAWADDR(if_mmi_ps_merged_axi_awaddr),
.IFMMIPSMERGEDAXIAWBURST(if_mmi_ps_merged_axi_awburst),
.IFMMIPSMERGEDAXIAWCACHE(if_mmi_ps_merged_axi_awcache),
.IFMMIPSMERGEDAXIAWID(if_mmi_ps_merged_axi_awid),
.IFMMIPSMERGEDAXIAWLEN(if_mmi_ps_merged_axi_awlen),
.IFMMIPSMERGEDAXIAWLOCK(if_mmi_ps_merged_axi_awlock),
.IFMMIPSMERGEDAXIAWPROT(if_mmi_ps_merged_axi_awprot),
.IFMMIPSMERGEDAXIAWQOS(if_mmi_ps_merged_axi_awqos),
.IFMMIPSMERGEDAXIAWSIZE(if_mmi_ps_merged_axi_awsize),
.IFMMIPSMERGEDAXIAWUSER(if_mmi_ps_merged_axi_awuser),
.IFMMIPSMERGEDAXIAWVALID(if_mmi_ps_merged_axi_awvalid),
.IFMMIPSMERGEDAXIBREADY(if_mmi_ps_merged_axi_bready),
.IFMMIPSMERGEDAXIRREADY(if_mmi_ps_merged_axi_rready),
.IFMMIPSMERGEDAXIWDATA(if_mmi_ps_merged_axi_wdata),
.IFMMIPSMERGEDAXIWLAST(if_mmi_ps_merged_axi_wlast),
.IFMMIPSMERGEDAXIWSTRB(if_mmi_ps_merged_axi_wstrb),
.IFMMIPSMERGEDAXIWUSER(if_mmi_ps_merged_axi_wuser),
.IFMMIPSMERGEDAXIWVALID(if_mmi_ps_merged_axi_wvalid),

.IFMMIPSDCAXIARREADY(if_mmi_ps_dc_axi_arready),
.IFMMIPSDCAXIARREADYCHK(if_mmi_ps_dc_axi_arreadychk),
.IFMMIPSDCAXIAWREADY(if_mmi_ps_dc_axi_awready),
.IFMMIPSDCAXIAWREADYCHK(if_mmi_ps_dc_axi_awreadychk),
.IFMMIPSDCAXIBID(if_mmi_ps_dc_axi_bid),
.IFMMIPSDCAXIBIDCHK(if_mmi_ps_dc_axi_bidchk),
.IFMMIPSDCAXIBRESP(if_mmi_ps_dc_axi_bresp),
.IFMMIPSDCAXIBRESPCHK(if_mmi_ps_dc_axi_brespchk),
.IFMMIPSDCAXIBUSER(if_mmi_ps_dc_axi_buser),
.IFMMIPSDCAXIBUSERCHK(if_mmi_ps_dc_axi_buserchk),
.IFMMIPSDCAXIBVALID(if_mmi_ps_dc_axi_bvalid),
.IFMMIPSDCAXIBVALIDCHK(if_mmi_ps_dc_axi_bvalidchk),
.IFMMIPSDCAXIRDATA(if_mmi_ps_dc_axi_rdata),
.IFMMIPSDCAXIRDATACHK(if_mmi_ps_dc_axi_rdatachk),
.IFMMIPSDCAXIRID(if_mmi_ps_dc_axi_rid),
.IFMMIPSDCAXIRIDCHK(if_mmi_ps_dc_axi_ridchk),
.IFMMIPSDCAXIRLAST(if_mmi_ps_dc_axi_rlast),
.IFMMIPSDCAXIRLASTCHK(if_mmi_ps_dc_axi_rlastchk),
.IFMMIPSDCAXIRRESP(if_mmi_ps_dc_axi_rresp),
.IFMMIPSDCAXIRRESPCHK(if_mmi_ps_dc_axi_rrespchk),
.IFMMIPSDCAXIRUSER(if_mmi_ps_dc_axi_ruser),
.IFMMIPSDCAXIRUSERCHK(if_mmi_ps_dc_axi_ruserchk),
.IFMMIPSDCAXIRVALID(if_mmi_ps_dc_axi_rvalid),
.IFMMIPSDCAXIRVALIDCHK(if_mmi_ps_dc_axi_rvalidchk),
.IFMMIPSDCAXIWREADY(if_mmi_ps_dc_axi_wready),
.IFMMIPSDCAXIWREADYCHK(if_mmi_ps_dc_axi_wreadychk),
.IFMMIPSDCAXIARADDR(if_mmi_ps_dc_axi_araddr),
.IFMMIPSDCAXIARADDRCHK(if_mmi_ps_dc_axi_araddrchk),
.IFMMIPSDCAXIARBURST(if_mmi_ps_dc_axi_arburst),
.IFMMIPSDCAXIARCACHE(if_mmi_ps_dc_axi_arcache),
.IFMMIPSDCAXIARCTLCHK0(if_mmi_ps_dc_axi_arctlchk0),
.IFMMIPSDCAXIARCTLCHK1(if_mmi_ps_dc_axi_arctlchk1),
.IFMMIPSDCAXIARID(if_mmi_ps_dc_axi_arid),
.IFMMIPSDCAXIARIDCHK(if_mmi_ps_dc_axi_aridchk),
.IFMMIPSDCAXIARLEN(if_mmi_ps_dc_axi_arlen),
.IFMMIPSDCAXIARLENCHK(if_mmi_ps_dc_axi_arlenchk),
.IFMMIPSDCAXIARLOCK(if_mmi_ps_dc_axi_arlock),
.IFMMIPSDCAXIARPROT(if_mmi_ps_dc_axi_arprot),
.IFMMIPSDCAXIARQOS(if_mmi_ps_dc_axi_arqos),
.IFMMIPSDCAXIARSIZE(if_mmi_ps_dc_axi_arsize),
.IFMMIPSDCAXIARUSER(if_mmi_ps_dc_axi_aruser),
.IFMMIPSDCAXIARUSERCHK(if_mmi_ps_dc_axi_aruserchk),
.IFMMIPSDCAXIARVALID(if_mmi_ps_dc_axi_arvalid),
.IFMMIPSDCAXIARVALIDCHK(if_mmi_ps_dc_axi_arvalidchk),
.IFMMIPSDCAXIAWADDR(if_mmi_ps_dc_axi_awaddr),
.IFMMIPSDCAXIAWADDRCHK(if_mmi_ps_dc_axi_awaddrchk),
.IFMMIPSDCAXIAWBURST(if_mmi_ps_dc_axi_awburst),
.IFMMIPSDCAXIAWCACHE(if_mmi_ps_dc_axi_awcache),
.IFMMIPSDCAXIAWCTLCHK0(if_mmi_ps_dc_axi_awctlchk0),
.IFMMIPSDCAXIAWCTLCHK1(if_mmi_ps_dc_axi_awctlchk1),
.IFMMIPSDCAXIAWID(if_mmi_ps_dc_axi_awid),
.IFMMIPSDCAXIAWIDCHK(if_mmi_ps_dc_axi_awidchk),
.IFMMIPSDCAXIAWLEN(if_mmi_ps_dc_axi_awlen),
.IFMMIPSDCAXIAWLENCHK(if_mmi_ps_dc_axi_awlenchk),
.IFMMIPSDCAXIAWLOCK(if_mmi_ps_dc_axi_awlock),
.IFMMIPSDCAXIAWPROT(if_mmi_ps_dc_axi_awprot),
.IFMMIPSDCAXIAWQOS(if_mmi_ps_dc_axi_awqos),
.IFMMIPSDCAXIAWSIZE(if_mmi_ps_dc_axi_awsize),
.IFMMIPSDCAXIAWUSER(if_mmi_ps_dc_axi_awuser),
.IFMMIPSDCAXIAWUSERCHK(if_mmi_ps_dc_axi_awuserchk),
.IFMMIPSDCAXIAWVALID(if_mmi_ps_dc_axi_awvalid),
.IFMMIPSDCAXIAWVALIDCHK(if_mmi_ps_dc_axi_awvalidchk),
.IFMMIPSDCAXIBREADY(if_mmi_ps_dc_axi_bready),
.IFMMIPSDCAXIBREADYCHK(if_mmi_ps_dc_axi_breadychk),
.IFMMIPSDCAXIRREADY(if_mmi_ps_dc_axi_rready),
.IFMMIPSDCAXIRREADYCHK(if_mmi_ps_dc_axi_rreadychk),
.IFMMIPSDCAXIWDATA(if_mmi_ps_dc_axi_wdata),
.IFMMIPSDCAXIWDATACHK(if_mmi_ps_dc_axi_wdatachk),
.IFMMIPSDCAXIWLAST(if_mmi_ps_dc_axi_wlast),
.IFMMIPSDCAXIWLASTCHK(if_mmi_ps_dc_axi_wlastchk),
.IFMMIPSDCAXIWSTRB(if_mmi_ps_dc_axi_wstrb),
.IFMMIPSDCAXIWSTRBCHK(if_mmi_ps_dc_axi_wstrbchk),
.IFMMIPSDCAXIWUSER(if_mmi_ps_dc_axi_wuser),
.IFMMIPSDCAXIWUSERCHK(if_mmi_ps_dc_axi_wuserchk),
.IFMMIPSDCAXIWVALID(if_mmi_ps_dc_axi_wvalid),
.IFMMIPSDCAXIWVALIDCHK(if_mmi_ps_dc_axi_wvalidchk),

.IFPSMMICFGAXIARADDR(if_ps_mmi_cfg_axi_araddr),
.IFPSMMICFGAXIARBURST(if_ps_mmi_cfg_axi_arburst),
.IFPSMMICFGAXIARCACHE(if_ps_mmi_cfg_axi_arcache),
.IFPSMMICFGAXIARID(if_ps_mmi_cfg_axi_arid),
.IFPSMMICFGAXIARLEN(if_ps_mmi_cfg_axi_arlen),
.IFPSMMICFGAXIARPROT(if_ps_mmi_cfg_axi_arprot),
.IFPSMMICFGAXIARSIZE(if_ps_mmi_cfg_axi_arsize),
.IFPSMMICFGAXIARUSER(if_ps_mmi_cfg_axi_aruser),
.IFPSMMICFGAXIARVALID(if_ps_mmi_cfg_axi_arvalid),
.IFPSMMICFGAXIAWADDR(if_ps_mmi_cfg_axi_awaddr),
.IFPSMMICFGAXIAWBURST(if_ps_mmi_cfg_axi_awburst),
.IFPSMMICFGAXIAWCACHE(if_ps_mmi_cfg_axi_awcache),
.IFPSMMICFGAXIAWID(if_ps_mmi_cfg_axi_awid),
.IFPSMMICFGAXIAWLEN(if_ps_mmi_cfg_axi_awlen),
.IFPSMMICFGAXIAWPROT(if_ps_mmi_cfg_axi_awprot),
.IFPSMMICFGAXIAWSIZE(if_ps_mmi_cfg_axi_awsize),
.IFPSMMICFGAXIAWUSER(if_ps_mmi_cfg_axi_awuser),
.IFPSMMICFGAXIAWVALID(if_ps_mmi_cfg_axi_awvalid),
.IFPSMMICFGAXIBREADY(if_ps_mmi_cfg_axi_bready),
.IFPSMMICFGAXIRREADY(if_ps_mmi_cfg_axi_rready),
.IFPSMMICFGAXIWDATA(if_ps_mmi_cfg_axi_wdata),
.IFPSMMICFGAXIWLAST(if_ps_mmi_cfg_axi_wlast),
.IFPSMMICFGAXIWSTRB(if_ps_mmi_cfg_axi_wstrb),
.IFPSMMICFGAXIWUSER(if_ps_mmi_cfg_axi_wuser),
.IFPSMMICFGAXIWVALID(if_ps_mmi_cfg_axi_wvalid),
.IFPSMMICFGAXIARREADY(if_ps_mmi_cfg_axi_arready),
.IFPSMMICFGAXIAWREADY(if_ps_mmi_cfg_axi_awready),
.IFPSMMICFGAXIBID(if_ps_mmi_cfg_axi_bid),
.IFPSMMICFGAXIBRESP(if_ps_mmi_cfg_axi_bresp),
.IFPSMMICFGAXIBVALID(if_ps_mmi_cfg_axi_bvalid),
.IFPSMMICFGAXIRDATA(if_ps_mmi_cfg_axi_rdata),
.IFPSMMICFGAXIRID(if_ps_mmi_cfg_axi_rid),
.IFPSMMICFGAXIRLAST(if_ps_mmi_cfg_axi_rlast),
.IFPSMMICFGAXIRRESP(if_ps_mmi_cfg_axi_rresp),
.IFPSMMICFGAXIRUSER(if_ps_mmi_cfg_axi_ruser),
.IFPSMMICFGAXIRVALID(if_ps_mmi_cfg_axi_rvalid),
.IFPSMMICFGAXIWREADY(if_ps_mmi_cfg_axi_wready),

.IFPSGTYPHSDPPOWERDOWN(if_ps_gtyp_hsdp_powerdown),
.IFPSGTYPHSDPRXGEARBOXSLIP(if_ps_gtyp_hsdp_rxgearboxslip),
.IFPSGTYPHSDPRXPCSRESET(if_ps_gtyp_hsdp_rxpcsreset),
.IFPSGTYPHSDPRXPOLARITY(if_ps_gtyp_hsdp_rxpolarity),
.IFPSGTYPHSDPRXTERMINATION(if_ps_gtyp_hsdp_rxtermination),
.IFPSGTYPHSDPTXDATA(if_ps_gtyp_hsdp_txdata),
.IFPSGTYPHSDPTXDEEMPH(if_ps_gtyp_hsdp_txdeemph),
.IFPSGTYPHSDPTXHEADER(if_ps_gtyp_hsdp_txheader),
.IFPSGTYPHSDPTXMAINCURSOR(if_ps_gtyp_hsdp_txmaincursor),
.IFPSGTYPHSDPTXMARGIN(if_ps_gtyp_hsdp_txmargin),
.IFPSGTYPHSDPTXPOSTCURSOR(if_ps_gtyp_hsdp_txpostcursor),
.IFPSGTYPHSDPTXPRECURSOR(if_ps_gtyp_hsdp_txprecursor),
.IFPSGTYPHSDPTXSEQUENCE(if_ps_gtyp_hsdp_txsequence),
.IFPSGTYPHSDPTXSWING(if_ps_gtyp_hsdp_txswing),
.IFPSGTYPHSDPPHYREADY(if_ps_gtyp_hsdp_phyready),
.IFPSGTYPHSDPRXDATA(if_ps_gtyp_hsdp_rxdata),
.IFPSGTYPHSDPRXDATAVALID(if_ps_gtyp_hsdp_rxdatavalid),
.IFPSGTYPHSDPRXHEADER(if_ps_gtyp_hsdp_rxheader),
.IFPSGTYPHSDPRXHEADERVALID(if_ps_gtyp_hsdp_rxheadervalid),
.IFPSGTYPHSDPRXRESETDONE(if_ps_gtyp_hsdp_rxresetdone),
.IFPSGTYPHSDPTXRESETDONE(if_ps_gtyp_hsdp_txresetdone),
.HSDPPERSTN(hsdp_perst_n),
.IFPSPLMMIGTYPFTI64DMONFIFORESET(if_pl_gtyp_fti64_dmonfiforeset),
.IFPSPLMMIGTYPFTI64DMONITOROUT(if_pl_gtyp_fti64_dmonitorout),

.PSAXICFGCLK(ps_axi_cfg_clk),
.PSMMIREFCLK(ps_mmi_ref_clk),
.PSGTHSDPPIPECLK(ps_gt_hsdp_pipeclk),
.PSGTHSDPRXUSRCLK(ps_gt_hsdp_rxusrclk),
.GTPSHSDPTXOUTCLK(gt_ps_hsdp_txoutclk),
.GTPSHSDPRXOUTCLK(gt_ps_hsdp_rxoutclk),
.PSPLMMIGTFTIDMONITORCLK(pspl_mmi_gt_fti_dmonitor_clk),
.PSMMISYSMONCLK(ps_mmi_sysmon_clk),
.MMIRCLK0(mmi_rclk_0),
.FPDMMIPORN(fpd_mmi_por_n),
.FPDINITVCCAUXLVLSHB(fpd_init_vccaux_lvlsh_b),
.PSMMISWITCHTIMEOUTCNT(lpd_mmi_switch_timeout_cnt),
.FPXMMITOPSWCLK(fpx_mmi_topsw_clk),
.PSMMIDBGRAWRSTN(ps_mmi_dbg_raw_rst_n),
.IFPSMMIPCSRPCRINITSTATE(if_ps_mmi_pcsr_pcr_initstate),
.IFPSMMIPCSRPCRHOLDSTATE(if_ps_mmi_pcsr_pcr_holdstate),
.IFPSMMIPCSRPCRFABRICEN(if_ps_mmi_pcsr_pcr_fabricen),
.IFPSMMIPCSRPCRMMIOTHERSCANCLR(if_ps_mmi_pcsr_pcr_mmi_other_scanclr),
.IFPSMMIPCSRPCRMMIGPUSCANCLR(if_ps_mmi_pcsr_pcr_mmi_gpu_scanclr),
.IFPSMMIPCSRPSRMMIOTHERSCANCLRDONE(if_ps_mmi_pcsr_pcr_mmi_other_scanclrdone),
.IFPSMMIPCSRPSRMMIOTHERSCANCLRPASS(if_ps_mmi_pcsr_pcr_mmi_other_scanclrpass),
.IFPSMMIPCSRPSRMMIGPUSCANCLRDONE(if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrdone),
.IFPSMMIPCSRPSRMMIGPUSCANCLRPASS(if_ps_mmi_pcsr_pcr_mmi_gpu_scanclrpass),
.IFMMIPSISRCORREVENT(if_mmi_ps_isr_corr_event),
.IFMMIPSISRUNCORREVENT(if_mmi_ps_isr_uncorr_event),
.IFMMIPSISRMISCEVENT(if_mmi_ps_isr_misc_event),
.IFMMIPSISRPCIE0MISCEVENT(if_mmi_ps_isr_pcie0_misc_event),
.IFMMIPSISRPCIE1MISCEVENT(if_mmi_ps_isr_pcie1_misc_event),
.IFMMIPSISRGEMMISCEVENT(if_mmi_ps_isr_gem_misc_event),
.IFMMIPSISRHDCPMISCEVENT(if_mmi_ps_isr_hdcp_misc_event),
.IFMMIPSISRDPMISCEVENT(if_mmi_ps_isr_dp_misc_event),
.IFMMIPSISRDCMISCEVENT(if_mmi_ps_isr_dc_misc_event),
.IFMMIPSISRUSBDRDMISCEVENT(if_mmi_ps_isr_usbdrd_misc_event),
.IFMMIPSISRUSBPHYMISCEVENT(if_mmi_ps_isr_usbphy_misc_event),
.IFMMIPSISRPCIE0COREVENT(if_mmi_ps_isr_pcie0_cor_event),
.IFMMIPSISRPCIE1COREVENT(if_mmi_ps_isr_pcie1_cor_event),
.IFMMIPSISRGEMCOREVENT(if_mmi_ps_isr_gem_cor_event),
.IFMMIPSISRDCCOREVENT(if_mmi_ps_isr_dc_cor_event),
.IFMMIPSISRUDHCOREVENT(if_mmi_ps_isr_udh_cor_event),
.IFMMIPSISRUDHMISCEVENT(if_mmi_ps_isr_udh_misc_event),
.IFMMIPSISRGPUMISCEVENT(if_mmi_ps_isr_gpu_misc_event),
.IFMMIPSISRGPUCOREVENT(if_mmi_ps_isr_gpu_cor_event),
.PSMMISTC100MHZCLK(ps_mmi_stc_100mhz_clk),
.PSMMISTCCNTLOAD(ps_mmi_stc_cnt_load),
.PSPLMMIDCT10MODECLK(ps_mmi_dc_t10mode_clk),
.PSPLMMIDCT10MODEI2SCLK(ps_mmi_dc_t10mode_i2s_clk),
.PSTSUCLK(ps_tsu_clk),
.PSGEMTSURSTN(ps_gem_tsu_rstn),
.PSMMIEXTTSUTIMER(ps_mmi_ext_tsu_timer),
.PSPLMMIGEMTSUINCCTRL(pspl_mmi_gem_tsu_inc_ctrl),
.MMIPSMDC(mmi_ps_mdc),
.MMIPSMDIOEN(mmi_ps_mdio_en),
.PSMMIMDIOIN(ps_mmi_mdio_in),
.MMIPSMDIOOUT(mmi_ps_mdio_out),
.PSPLMMIAUXREFCLK(pspl_mmi_aux_ref_clk),
.PSMMIMIODPSINKHPDI(ps_mmi_mio_dp_sink_hpd_i),

 
//PCIE -> NOC ports
.IFPSXLNOCMMIAXIARADDR(mmi_dc_axi_noc0_araddr),
.IFPSXLNOCMMIAXIARADDRPAR(mmi_dc_axi_noc0_araddrpar),
.IFPSXLNOCMMIAXIARBURST(mmi_dc_axi_noc0_arburst),
.IFPSXLNOCMMIAXIARCACHE(mmi_dc_axi_noc0_arcache),
.IFPSXLNOCMMIAXIARID(mmi_dc_axi_noc0_arid),
.IFPSXLNOCMMIAXIARLEN(mmi_dc_axi_noc0_arlen),
.IFPSXLNOCMMIAXIARLOCK(mmi_dc_axi_noc0_arlock),
.IFPSXLNOCMMIAXIARPROT(mmi_dc_axi_noc0_arprot),
.IFPSXLNOCMMIAXIARQOS(mmi_dc_axi_noc0_arqos),
.IFPSXLNOCMMIAXIARREGION(mmi_dc_axi_noc0_arregion),
.IFPSXLNOCMMIAXIARSIZE(mmi_dc_axi_noc0_arsize),
.IFPSXLNOCMMIAXIARUSER(mmi_dc_axi_noc0_aruser),
.IFPSXLNOCMMIAXIARVALID(mmi_dc_axi_noc0_arvalid),
.IFPSXLNOCMMIAXIAWADDR(mmi_dc_axi_noc0_awaddr),
.IFPSXLNOCMMIAXIAWADDRPAR(mmi_dc_axi_noc0_awaddrpar),
.IFPSXLNOCMMIAXIAWBURST(mmi_dc_axi_noc0_awburst),
.IFPSXLNOCMMIAXIAWCACHE(mmi_dc_axi_noc0_awcache),
.IFPSXLNOCMMIAXIAWID(mmi_dc_axi_noc0_awid),
.IFPSXLNOCMMIAXIAWLEN(mmi_dc_axi_noc0_awlen),
.IFPSXLNOCMMIAXIAWLOCK(mmi_dc_axi_noc0_awlock),
.IFPSXLNOCMMIAXIAWPROT(mmi_dc_axi_noc0_awprot),
.IFPSXLNOCMMIAXIAWQOS(mmi_dc_axi_noc0_awqos),
.IFPSXLNOCMMIAXIAWREGION(mmi_dc_axi_noc0_awregion),
.IFPSXLNOCMMIAXIAWSIZE(mmi_dc_axi_noc0_awsize),
.IFPSXLNOCMMIAXIAWUSER(mmi_dc_axi_noc0_awuser),
.IFPSXLNOCMMIAXIAWVALID(mmi_dc_axi_noc0_awvalid),
.IFPSXLNOCMMIAXIBREADY(mmi_dc_axi_noc0_bready),
.IFPSXLNOCMMIAXIRREADY(mmi_dc_axi_noc0_rready),
.IFPSXLNOCMMIAXITDEST(mmi_dc_axi_noc0_tdest),
.IFPSXLNOCMMIAXIWDATA(mmi_dc_axi_noc0_wdata),
.IFPSXLNOCMMIAXIWDATAPAR(mmi_dc_axi_noc0_wdatapar),
.IFPSXLNOCMMIAXIWID(mmi_dc_axi_noc0_wid),
.IFPSXLNOCMMIAXIWLAST(mmi_dc_axi_noc0_wlast),
.IFPSXLNOCMMIAXIWPOISON(mmi_dc_axi_noc0_wpoison),
.IFPSXLNOCMMIAXIWSTRB(mmi_dc_axi_noc0_wstrb),
.IFPSXLNOCMMIAXIWUSER(mmi_dc_axi_noc0_wuser),
.PSXLPSXLNOCMMIAXICLK(mmi_dc_axi_noc0_clk),
.IFPSXLNOCMMIAXIARREADY(mmi_dc_axi_noc0_arready),
.IFPSXLNOCMMIAXIAWREADY(mmi_dc_axi_noc0_awready),
.IFPSXLNOCMMIAXIBID(mmi_dc_axi_noc0_bid),
.IFPSXLNOCMMIAXIBRESP(mmi_dc_axi_noc0_bresp),
.IFPSXLNOCMMIAXIBUSER(mmi_dc_axi_noc0_buser),
.IFPSXLNOCMMIAXIBVALID(mmi_dc_axi_noc0_bvalid),
.IFPSXLNOCMMIAXIRDATA(mmi_dc_axi_noc0_rdata),
.IFPSXLNOCMMIAXIRDATAPAR(mmi_dc_axi_noc0_rdatapar),
.IFPSXLNOCMMIAXIRID(mmi_dc_axi_noc0_rid),
.IFPSXLNOCMMIAXIRLAST(mmi_dc_axi_noc0_rlast),
.IFPSXLNOCMMIAXIRPOISON(mmi_dc_axi_noc0_rpoison),
.IFPSXLNOCMMIAXIRRESP(mmi_dc_axi_noc0_rresp),
.IFPSXLNOCMMIAXIRUSER(mmi_dc_axi_noc0_ruser),
.IFPSXLNOCMMIAXIRVALID(mmi_dc_axi_noc0_rvalid),
.IFPSXLNOCMMIAXIWREADY(mmi_dc_axi_noc0_wready),
.IFPSXLNOCMMIAXIWVALID(mmi_dc_axi_noc0_wvalid),

//PSXL ports

.IFPMXNOCAXI0ARADDR(pmc_axi_noc0_araddr),
.IFPMXNOCAXI0ARADDRPAR(pmc_axi_noc0_araddrpar),
.IFPMXNOCAXI0ARBURST(pmc_axi_noc0_arburst),
.IFPMXNOCAXI0ARCACHE(pmc_axi_noc0_arcache),
.IFPMXNOCAXI0ARID(pmc_axi_noc0_arid),
.IFPMXNOCAXI0ARLEN(pmc_axi_noc0_arlen),
.IFPMXNOCAXI0ARLOCK(pmc_axi_noc0_arlock),
.IFPMXNOCAXI0ARPROT(pmc_axi_noc0_arprot),
.IFPMXNOCAXI0ARQOS(pmc_axi_noc0_arqos),
.IFPMXNOCAXI0ARREGION(pmc_axi_noc0_arregion),
.IFPMXNOCAXI0ARSIZE(pmc_axi_noc0_arsize),
.IFPMXNOCAXI0ARUSER(pmc_axi_noc0_aruser),
.IFPMXNOCAXI0ARVALID(pmc_axi_noc0_arvalid),
.IFPMXNOCAXI0AWADDR(pmc_axi_noc0_awaddr),
.IFPMXNOCAXI0AWADDRPAR(pmc_axi_noc0_awaddrpar),
.IFPMXNOCAXI0AWBURST(pmc_axi_noc0_awburst),
.IFPMXNOCAXI0AWCACHE(pmc_axi_noc0_awcache),
.IFPMXNOCAXI0AWID(pmc_axi_noc0_awid),
.IFPMXNOCAXI0AWLEN(pmc_axi_noc0_awlen),
.IFPMXNOCAXI0AWLOCK(pmc_axi_noc0_awlock),
.IFPMXNOCAXI0AWPROT(pmc_axi_noc0_awprot),
.IFPMXNOCAXI0AWQOS(pmc_axi_noc0_awqos),
.IFPMXNOCAXI0AWREGION(pmc_axi_noc0_awregion),
.IFPMXNOCAXI0AWSIZE(pmc_axi_noc0_awsize),
.IFPMXNOCAXI0AWUSER(pmc_axi_noc0_awuser),
.IFPMXNOCAXI0AWVALID(pmc_axi_noc0_awvalid),
.IFPMXNOCAXI0BREADY(pmc_axi_noc0_bready),
.IFPMXNOCAXI0RREADY(pmc_axi_noc0_rready),
.IFPMXNOCAXI0TDEST(pmc_axi_noc0_tdest),
.IFPMXNOCAXI0WDATA(pmc_axi_noc0_wdata),
.IFPMXNOCAXI0WDATAPAR(pmc_axi_noc0_wdatapar),
.IFPMXNOCAXI0WID(pmc_axi_noc0_wid),
.IFPMXNOCAXI0WLAST(pmc_axi_noc0_wlast),
.IFPMXNOCAXI0WPOISON(pmc_axi_noc0_wpoison),
.IFPMXNOCAXI0WSTRB(pmc_axi_noc0_wstrb),
.IFPMXNOCAXI0WUSER(pmc_axi_noc0_wuser),
.PSXLPMXNOCAXI0CLK(pmc_axi_noc0_clk),
.IFPMXNOCAXI0ARREADY(pmc_axi_noc0_arready),
.IFPMXNOCAXI0AWREADY(pmc_axi_noc0_awready),
.IFPMXNOCAXI0BID(pmc_axi_noc0_bid),
.IFPMXNOCAXI0BRESP(pmc_axi_noc0_bresp),
.IFPMXNOCAXI0BUSER(pmc_axi_noc0_buser),
.IFPMXNOCAXI0BVALID(pmc_axi_noc0_bvalid),
.IFPMXNOCAXI0RDATA(pmc_axi_noc0_rdata),
.IFPMXNOCAXI0RDATAPAR(pmc_axi_noc0_rdatapar),
.IFPMXNOCAXI0RID(pmc_axi_noc0_rid),
.IFPMXNOCAXI0RLAST(pmc_axi_noc0_rlast),
.IFPMXNOCAXI0RPOISON(pmc_axi_noc0_rpoison),
.IFPMXNOCAXI0RRESP(pmc_axi_noc0_rresp),
.IFPMXNOCAXI0RUSER(pmc_axi_noc0_ruser),
.IFPMXNOCAXI0RVALID(pmc_axi_noc0_rvalid),
.IFPMXNOCAXI0WREADY(pmc_axi_noc0_wready),
.IFPMXNOCAXI0WVALID(pmc_axi_noc0_wvalid),

.IFNOCPMXAXI0ARREADY(noc_axi_pmc0_arready),
.IFNOCPMXAXI0AWREADY(noc_axi_pmc0_awready),
.IFNOCPMXAXI0BID(noc_axi_pmc0_bid),
.IFNOCPMXAXI0BRESP(noc_axi_pmc0_bresp),
.IFNOCPMXAXI0BUSER(noc_axi_pmc0_buser),
.IFNOCPMXAXI0BVALID(noc_axi_pmc0_bvalid),
.IFNOCPMXAXI0RDATA(noc_axi_pmc0_rdata),
.IFNOCPMXAXI0RDATAPAR(noc_axi_pmc0_rdatapar),
.IFNOCPMXAXI0RID(noc_axi_pmc0_rid),
.IFNOCPMXAXI0RLAST(noc_axi_pmc0_rlast),
.IFNOCPMXAXI0RPOISON(noc_axi_pmc0_rpoison),
.IFNOCPMXAXI0RRESP(noc_axi_pmc0_rresp),
.IFNOCPMXAXI0RUSER(noc_axi_pmc0_ruser),
.IFNOCPMXAXI0RVALID(noc_axi_pmc0_rvalid),
.IFNOCPMXAXI0WREADY(noc_axi_pmc0_wready),
.PSXLNOCPMXAXI0CLK(noc_axi_pmc0_clk),
.IFNOCPMXAXI0ARADDR(noc_axi_pmc0_araddr),
.IFNOCPMXAXI0ARADDRPAR(noc_axi_pmc0_araddrpar),
.IFNOCPMXAXI0ARBURST(noc_axi_pmc0_arburst),
.IFNOCPMXAXI0ARCACHE(noc_axi_pmc0_arcache),
.IFNOCPMXAXI0ARID(noc_axi_pmc0_arid),
.IFNOCPMXAXI0ARLEN(noc_axi_pmc0_arlen),
.IFNOCPMXAXI0ARLOCK(noc_axi_pmc0_arlock),
.IFNOCPMXAXI0ARPROT(noc_axi_pmc0_arprot),
.IFNOCPMXAXI0ARQOS(noc_axi_pmc0_arqos),
.IFNOCPMXAXI0ARREGION(noc_axi_pmc0_arregion),
.IFNOCPMXAXI0ARSIZE(noc_axi_pmc0_arsize),
.IFNOCPMXAXI0ARUSER(noc_axi_pmc0_aruser),


.IFNOCPMXAXI0ARVALID(noc_axi_pmc0_arvalid),
.IFNOCPMXAXI0AWADDR(noc_axi_pmc0_awaddr),
.IFNOCPMXAXI0AWADDRPAR(noc_axi_pmc0_awaddrpar),
.IFNOCPMXAXI0AWBURST(noc_axi_pmc0_awburst),
.IFNOCPMXAXI0AWCACHE(noc_axi_pmc0_awcache),
.IFNOCPMXAXI0AWID(noc_axi_pmc0_awid),
.IFNOCPMXAXI0AWLEN(noc_axi_pmc0_awlen),
.IFNOCPMXAXI0AWLOCK(noc_axi_pmc0_awlock),
.IFNOCPMXAXI0AWPROT(noc_axi_pmc0_awprot),
.IFNOCPMXAXI0AWQOS(noc_axi_pmc0_awqos),
.IFNOCPMXAXI0AWREGION(noc_axi_pmc0_awregion),
.IFNOCPMXAXI0AWSIZE(noc_axi_pmc0_awsize),
.IFNOCPMXAXI0AWUSER(noc_axi_pmc0_awuser),
.IFNOCPMXAXI0AWVALID(noc_axi_pmc0_awvalid),
.IFNOCPMXAXI0BREADY(noc_axi_pmc0_bready),
.IFNOCPMXAXI0RREADY(noc_axi_pmc0_rready),
.IFNOCPMXAXI0TDEST(noc_axi_pmc0_tdest),
.IFNOCPMXAXI0WDATA(noc_axi_pmc0_wdata),
.IFNOCPMXAXI0WDATAPAR(noc_axi_pmc0_wdatapar),
.IFNOCPMXAXI0WID(noc_axi_pmc0_wid),
.IFNOCPMXAXI0WLAST(noc_axi_pmc0_wlast),
.IFNOCPMXAXI0WPOISON(noc_axi_pmc0_wpoison),
.IFNOCPMXAXI0WSTRB(noc_axi_pmc0_wstrb),
.IFNOCPMXAXI0WUSER(noc_axi_pmc0_wuser),
.IFNOCPMXAXI0WVALID(noc_axi_pmc0_wvalid),
.IFPSXLNOCRPUAXI0ARADDR(lpd_axi_noc0_araddr),
.IFPSXLNOCRPUAXI0ARADDRPAR(lpd_axi_noc0_araddrpar),
.IFPSXLNOCRPUAXI0ARBURST(lpd_axi_noc0_arburst),
.IFPSXLNOCRPUAXI0ARCACHE(lpd_axi_noc0_arcache),
.IFPSXLNOCRPUAXI0ARID(lpd_axi_noc0_arid),
.IFPSXLNOCRPUAXI0ARLEN(lpd_axi_noc0_arlen),
.IFPSXLNOCRPUAXI0ARLOCK(lpd_axi_noc0_arlock),
.IFPSXLNOCRPUAXI0ARPROT(lpd_axi_noc0_arprot),
.IFPSXLNOCRPUAXI0ARQOS(lpd_axi_noc0_arqos),
.IFPSXLNOCRPUAXI0ARREGION(lpd_axi_noc0_arregion),
.IFPSXLNOCRPUAXI0ARSIZE(lpd_axi_noc0_arsize),
.IFPSXLNOCRPUAXI0ARUSER(lpd_axi_noc0_aruser),
.IFPSXLNOCRPUAXI0ARVALID(lpd_axi_noc0_arvalid),
.IFPSXLNOCRPUAXI0AWADDR(lpd_axi_noc0_awaddr),
.IFPSXLNOCRPUAXI0AWADDRPAR(lpd_axi_noc0_awaddrpar),
.IFPSXLNOCRPUAXI0AWBURST(lpd_axi_noc0_awburst),
.IFPSXLNOCRPUAXI0AWCACHE(lpd_axi_noc0_awcache),
.IFPSXLNOCRPUAXI0AWID(lpd_axi_noc0_awid),
.IFPSXLNOCRPUAXI0AWLEN(lpd_axi_noc0_awlen),
.IFPSXLNOCRPUAXI0AWLOCK(lpd_axi_noc0_awlock),
.IFPSXLNOCRPUAXI0AWPROT(lpd_axi_noc0_awprot),
.IFPSXLNOCRPUAXI0AWQOS(lpd_axi_noc0_awqos),
.IFPSXLNOCRPUAXI0AWREGION(lpd_axi_noc0_awregion),
.IFPSXLNOCRPUAXI0AWSIZE(lpd_axi_noc0_awsize),
.IFPSXLNOCRPUAXI0AWUSER(lpd_axi_noc0_awuser),
.IFPSXLNOCRPUAXI0AWVALID(lpd_axi_noc0_awvalid),
.IFPSXLNOCRPUAXI0BREADY(lpd_axi_noc0_bready),
.IFPSXLNOCRPUAXI0RREADY(lpd_axi_noc0_rready),
.IFPSXLNOCRPUAXI0TDEST(lpd_axi_noc0_tdest),
.IFPSXLNOCRPUAXI0WDATA(lpd_axi_noc0_wdata),
.IFPSXLNOCRPUAXI0WDATAPAR(lpd_axi_noc0_wdatapar),
.IFPSXLNOCRPUAXI0WID(lpd_axi_noc0_wid),
.IFPSXLNOCRPUAXI0WLAST(lpd_axi_noc0_wlast),
.IFPSXLNOCRPUAXI0WPOISON(lpd_axi_noc0_wpoison),
.IFPSXLNOCRPUAXI0WSTRB(lpd_axi_noc0_wstrb),
.IFPSXLNOCRPUAXI0WUSER(lpd_axi_noc0_wuser),
.PSXLPSXLNOCRPUAXI0CLK(lpd_axi_noc0_clk),
.IFPSXLNOCRPUAXI0ARREADY(lpd_axi_noc0_arready),
.IFPSXLNOCRPUAXI0AWREADY(lpd_axi_noc0_awready),
.IFPSXLNOCRPUAXI0BID(lpd_axi_noc0_bid),
.IFPSXLNOCRPUAXI0BRESP(lpd_axi_noc0_bresp),
.IFPSXLNOCRPUAXI0BUSER(lpd_axi_noc0_buser),
.IFPSXLNOCRPUAXI0BVALID(lpd_axi_noc0_bvalid),
.IFPSXLNOCRPUAXI0RDATA(lpd_axi_noc0_rdata),
.IFPSXLNOCRPUAXI0RDATAPAR(lpd_axi_noc0_rdatapar),
.IFPSXLNOCRPUAXI0RID(lpd_axi_noc0_rid),
.IFPSXLNOCRPUAXI0RLAST(lpd_axi_noc0_rlast),
.IFPSXLNOCRPUAXI0RPOISON(lpd_axi_noc0_rpoison),
.IFPSXLNOCRPUAXI0RRESP(lpd_axi_noc0_rresp),
.IFPSXLNOCRPUAXI0RUSER(lpd_axi_noc0_ruser),
.IFPSXLNOCRPUAXI0RVALID(lpd_axi_noc0_rvalid),
.IFPSXLNOCRPUAXI0WREADY(lpd_axi_noc0_wready),


.IFPSXLNOCRPUAXI0WVALID(lpd_axi_noc0_wvalid),
.IFPSXLNOCCCIAXI0ARADDR(fpd_axi_noc0_araddr),
.IFPSXLNOCCCIAXI0ARADDRPAR(fpd_axi_noc0_araddrpar),
.IFPSXLNOCCCIAXI0ARBURST(fpd_axi_noc0_arburst),
.IFPSXLNOCCCIAXI0ARCACHE(fpd_axi_noc0_arcache),
.IFPSXLNOCCCIAXI0ARID(fpd_axi_noc0_arid),
.IFPSXLNOCCCIAXI0ARLEN(fpd_axi_noc0_arlen),
.IFPSXLNOCCCIAXI0ARLOCK(fpd_axi_noc0_arlock),
.IFPSXLNOCCCIAXI0ARPROT(fpd_axi_noc0_arprot),
.IFPSXLNOCCCIAXI0ARQOS(fpd_axi_noc0_arqos),
.IFPSXLNOCCCIAXI0ARREGION(fpd_axi_noc0_arregion),
.IFPSXLNOCCCIAXI0ARSIZE(fpd_axi_noc0_arsize),
.IFPSXLNOCCCIAXI0ARUSER(fpd_axi_noc0_aruser),
.IFPSXLNOCCCIAXI0ARVALID(fpd_axi_noc0_arvalid),
.IFPSXLNOCCCIAXI0AWADDR(fpd_axi_noc0_awaddr),
.IFPSXLNOCCCIAXI0AWADDRPAR(fpd_axi_noc0_awaddrpar),
.IFPSXLNOCCCIAXI0AWBURST(fpd_axi_noc0_awburst),
.IFPSXLNOCCCIAXI0AWCACHE(fpd_axi_noc0_awcache),
.IFPSXLNOCCCIAXI0AWID(fpd_axi_noc0_awid),
.IFPSXLNOCCCIAXI0AWLEN(fpd_axi_noc0_awlen),
.IFPSXLNOCCCIAXI0AWLOCK(fpd_axi_noc0_awlock),
.IFPSXLNOCCCIAXI0AWPROT(fpd_axi_noc0_awprot),
.IFPSXLNOCCCIAXI0AWQOS(fpd_axi_noc0_awqos),
.IFPSXLNOCCCIAXI0AWREGION(fpd_axi_noc0_awregion),
.IFPSXLNOCCCIAXI0AWSIZE(fpd_axi_noc0_awsize),
.IFPSXLNOCCCIAXI0AWUSER(fpd_axi_noc0_awuser),
.IFPSXLNOCCCIAXI0AWVALID(fpd_axi_noc0_awvalid),
.IFPSXLNOCCCIAXI0BREADY(fpd_axi_noc0_bready),
.IFPSXLNOCCCIAXI0RREADY(fpd_axi_noc0_rready),
.IFPSXLNOCCCIAXI0TDEST(fpd_axi_noc0_tdest),
.IFPSXLNOCCCIAXI0WDATA(fpd_axi_noc0_wdata),
.IFPSXLNOCCCIAXI0WDATAPAR(fpd_axi_noc0_wdatapar),
.IFPSXLNOCCCIAXI0WID(fpd_axi_noc0_wid),
.IFPSXLNOCCCIAXI0WLAST(fpd_axi_noc0_wlast),
.IFPSXLNOCCCIAXI0WPOISON(fpd_axi_noc0_wpoison),
.IFPSXLNOCCCIAXI0WSTRB(fpd_axi_noc0_wstrb),
.IFPSXLNOCCCIAXI0WUSER(fpd_axi_noc0_wuser),
.PSXLPSXLNOCCCIAXI0CLK(fpd_axi_noc0_clk),

.IFPSXLNOCCCIAXI0ARREADY(fpd_axi_noc0_arready),
.IFPSXLNOCCCIAXI0AWREADY(fpd_axi_noc0_awready),
.IFPSXLNOCCCIAXI0BID(fpd_axi_noc0_bid),
.IFPSXLNOCCCIAXI0BRESP(fpd_axi_noc0_bresp),
.IFPSXLNOCCCIAXI0BUSER(fpd_axi_noc0_buser),
.IFPSXLNOCCCIAXI0BVALID(fpd_axi_noc0_bvalid),
.IFPSXLNOCCCIAXI0RDATA(fpd_axi_noc0_rdata),
.IFPSXLNOCCCIAXI0RDATAPAR(fpd_axi_noc0_rdatapar),
.IFPSXLNOCCCIAXI0RID(fpd_axi_noc0_rid),
.IFPSXLNOCCCIAXI0RLAST(fpd_axi_noc0_rlast),
.IFPSXLNOCCCIAXI0RPOISON(fpd_axi_noc0_rpoison),
.IFPSXLNOCCCIAXI0RRESP(fpd_axi_noc0_rresp),
.IFPSXLNOCCCIAXI0RUSER(fpd_axi_noc0_ruser),
.IFPSXLNOCCCIAXI0RVALID(fpd_axi_noc0_rvalid),
.IFPSXLNOCCCIAXI0WREADY(fpd_axi_noc0_wready),

.IFPSXLNOCCCIAXI0WVALID(fpd_axi_noc0_wvalid),

.IFPSXLNOCCCIAXI1ARADDR(fpd_axi_noc1_araddr),
.IFPSXLNOCCCIAXI1ARADDRPAR(fpd_axi_noc1_araddrpar),
.IFPSXLNOCCCIAXI1ARBURST(fpd_axi_noc1_arburst),
.IFPSXLNOCCCIAXI1ARCACHE(fpd_axi_noc1_arcache),
.IFPSXLNOCCCIAXI1ARID(fpd_axi_noc1_arid),
.IFPSXLNOCCCIAXI1ARLEN(fpd_axi_noc1_arlen),
.IFPSXLNOCCCIAXI1ARLOCK(fpd_axi_noc1_arlock),
.IFPSXLNOCCCIAXI1ARPROT(fpd_axi_noc1_arprot),
.IFPSXLNOCCCIAXI1ARQOS(fpd_axi_noc1_arqos),
.IFPSXLNOCCCIAXI1ARREGION(fpd_axi_noc1_arregion),
.IFPSXLNOCCCIAXI1ARSIZE(fpd_axi_noc1_arsize),
.IFPSXLNOCCCIAXI1ARUSER(fpd_axi_noc1_aruser),
.IFPSXLNOCCCIAXI1ARVALID(fpd_axi_noc1_arvalid),
.IFPSXLNOCCCIAXI1AWADDR(fpd_axi_noc1_awaddr),
.IFPSXLNOCCCIAXI1AWADDRPAR(fpd_axi_noc1_awaddrpar),
.IFPSXLNOCCCIAXI1AWBURST(fpd_axi_noc1_awburst),
.IFPSXLNOCCCIAXI1AWCACHE(fpd_axi_noc1_awcache),
.IFPSXLNOCCCIAXI1AWID(fpd_axi_noc1_awid),
.IFPSXLNOCCCIAXI1AWLEN(fpd_axi_noc1_awlen),
.IFPSXLNOCCCIAXI1AWLOCK(fpd_axi_noc1_awlock),
.IFPSXLNOCCCIAXI1AWPROT(fpd_axi_noc1_awprot),
.IFPSXLNOCCCIAXI1AWQOS(fpd_axi_noc1_awqos),
.IFPSXLNOCCCIAXI1AWREGION(fpd_axi_noc1_awregion),
.IFPSXLNOCCCIAXI1AWSIZE(fpd_axi_noc1_awsize),
.IFPSXLNOCCCIAXI1AWUSER(fpd_axi_noc1_awuser),
.IFPSXLNOCCCIAXI1AWVALID(fpd_axi_noc1_awvalid),
.IFPSXLNOCCCIAXI1BREADY(fpd_axi_noc1_bready),
.IFPSXLNOCCCIAXI1RREADY(fpd_axi_noc1_rready),
.IFPSXLNOCCCIAXI1TDEST(fpd_axi_noc1_tdest),
.IFPSXLNOCCCIAXI1WDATA(fpd_axi_noc1_wdata),
.IFPSXLNOCCCIAXI1WDATAPAR(fpd_axi_noc1_wdatapar),
.IFPSXLNOCCCIAXI1WID(fpd_axi_noc1_wid),
.IFPSXLNOCCCIAXI1WLAST(fpd_axi_noc1_wlast),
.IFPSXLNOCCCIAXI1WPOISON(fpd_axi_noc1_wpoison),
.IFPSXLNOCCCIAXI1WSTRB(fpd_axi_noc1_wstrb),
.IFPSXLNOCCCIAXI1WUSER(fpd_axi_noc1_wuser),
.PSXLPSXLNOCCCIAXI1CLK(fpd_axi_noc1_clk),

.IFPSXLNOCCCIAXI1ARREADY(fpd_axi_noc1_arready),
.IFPSXLNOCCCIAXI1AWREADY(fpd_axi_noc1_awready),
.IFPSXLNOCCCIAXI1BID(fpd_axi_noc1_bid),
.IFPSXLNOCCCIAXI1BRESP(fpd_axi_noc1_bresp),
.IFPSXLNOCCCIAXI1BUSER(fpd_axi_noc1_buser),
.IFPSXLNOCCCIAXI1BVALID(fpd_axi_noc1_bvalid),
.IFPSXLNOCCCIAXI1RDATA(fpd_axi_noc1_rdata),
.IFPSXLNOCCCIAXI1RDATAPAR(fpd_axi_noc1_rdatapar),
.IFPSXLNOCCCIAXI1RID(fpd_axi_noc1_rid),
.IFPSXLNOCCCIAXI1RLAST(fpd_axi_noc1_rlast),
.IFPSXLNOCCCIAXI1RPOISON(fpd_axi_noc1_rpoison),
.IFPSXLNOCCCIAXI1RRESP(fpd_axi_noc1_rresp),
.IFPSXLNOCCCIAXI1RUSER(fpd_axi_noc1_ruser),
.IFPSXLNOCCCIAXI1RVALID(fpd_axi_noc1_rvalid),
.IFPSXLNOCCCIAXI1WREADY(fpd_axi_noc1_wready),

.IFPSXLNOCCCIAXI1WVALID(fpd_axi_noc1_wvalid),

.IFPSXLNOCCCIAXI2ARADDR(fpd_axi_noc2_araddr),
.IFPSXLNOCCCIAXI2ARADDRPAR(fpd_axi_noc2_araddrpar),
.IFPSXLNOCCCIAXI2ARBURST(fpd_axi_noc2_arburst),
.IFPSXLNOCCCIAXI2ARCACHE(fpd_axi_noc2_arcache),
.IFPSXLNOCCCIAXI2ARID(fpd_axi_noc2_arid),
.IFPSXLNOCCCIAXI2ARLEN(fpd_axi_noc2_arlen),
.IFPSXLNOCCCIAXI2ARLOCK(fpd_axi_noc2_arlock),
.IFPSXLNOCCCIAXI2ARPROT(fpd_axi_noc2_arprot),
.IFPSXLNOCCCIAXI2ARQOS(fpd_axi_noc2_arqos),
.IFPSXLNOCCCIAXI2ARREGION(fpd_axi_noc2_arregion),
.IFPSXLNOCCCIAXI2ARSIZE(fpd_axi_noc2_arsize),
.IFPSXLNOCCCIAXI2ARUSER(fpd_axi_noc2_aruser),
.IFPSXLNOCCCIAXI2ARVALID(fpd_axi_noc2_arvalid),
.IFPSXLNOCCCIAXI2AWADDR(fpd_axi_noc2_awaddr),
.IFPSXLNOCCCIAXI2AWADDRPAR(fpd_axi_noc2_awaddrpar),
.IFPSXLNOCCCIAXI2AWBURST(fpd_axi_noc2_awburst),
.IFPSXLNOCCCIAXI2AWCACHE(fpd_axi_noc2_awcache),
.IFPSXLNOCCCIAXI2AWID(fpd_axi_noc2_awid),
.IFPSXLNOCCCIAXI2AWLEN(fpd_axi_noc2_awlen),
.IFPSXLNOCCCIAXI2AWLOCK(fpd_axi_noc2_awlock),
.IFPSXLNOCCCIAXI2AWPROT(fpd_axi_noc2_awprot),
.IFPSXLNOCCCIAXI2AWQOS(fpd_axi_noc2_awqos),
.IFPSXLNOCCCIAXI2AWREGION(fpd_axi_noc2_awregion),
.IFPSXLNOCCCIAXI2AWSIZE(fpd_axi_noc2_awsize),
.IFPSXLNOCCCIAXI2AWUSER(fpd_axi_noc2_awuser),
.IFPSXLNOCCCIAXI2AWVALID(fpd_axi_noc2_awvalid),
.IFPSXLNOCCCIAXI2BREADY(fpd_axi_noc2_bready),
.IFPSXLNOCCCIAXI2RREADY(fpd_axi_noc2_rready),
.IFPSXLNOCCCIAXI2TDEST(fpd_axi_noc2_tdest),
.IFPSXLNOCCCIAXI2WDATA(fpd_axi_noc2_wdata),
.IFPSXLNOCCCIAXI2WDATAPAR(fpd_axi_noc2_wdatapar),
.IFPSXLNOCCCIAXI2WID(fpd_axi_noc2_wid),
.IFPSXLNOCCCIAXI2WLAST(fpd_axi_noc2_wlast),
.IFPSXLNOCCCIAXI2WPOISON(fpd_axi_noc2_wpoison),
.IFPSXLNOCCCIAXI2WSTRB(fpd_axi_noc2_wstrb),
.IFPSXLNOCCCIAXI2WUSER(fpd_axi_noc2_wuser),
.PSXLPSXLNOCCCIAXI2CLK(fpd_axi_noc2_clk),

.IFPSXLNOCCCIAXI2ARREADY(fpd_axi_noc2_arready),
.IFPSXLNOCCCIAXI2AWREADY(fpd_axi_noc2_awready),
.IFPSXLNOCCCIAXI2BID(fpd_axi_noc2_bid),
.IFPSXLNOCCCIAXI2BRESP(fpd_axi_noc2_bresp),
.IFPSXLNOCCCIAXI2BUSER(fpd_axi_noc2_buser),
.IFPSXLNOCCCIAXI2BVALID(fpd_axi_noc2_bvalid),
.IFPSXLNOCCCIAXI2RDATA(fpd_axi_noc2_rdata),
.IFPSXLNOCCCIAXI2RDATAPAR(fpd_axi_noc2_rdatapar),
.IFPSXLNOCCCIAXI2RID(fpd_axi_noc2_rid),
.IFPSXLNOCCCIAXI2RLAST(fpd_axi_noc2_rlast),
.IFPSXLNOCCCIAXI2RPOISON(fpd_axi_noc2_rpoison),
.IFPSXLNOCCCIAXI2RRESP(fpd_axi_noc2_rresp),
.IFPSXLNOCCCIAXI2RUSER(fpd_axi_noc2_ruser),
.IFPSXLNOCCCIAXI2RVALID(fpd_axi_noc2_rvalid),
.IFPSXLNOCCCIAXI2WREADY(fpd_axi_noc2_wready),

.IFPSXLNOCCCIAXI2WVALID(fpd_axi_noc2_wvalid),

.IFPSXLNOCCCIAXI3ARADDR(fpd_axi_noc3_araddr),
.IFPSXLNOCCCIAXI3ARADDRPAR(fpd_axi_noc3_araddrpar),
.IFPSXLNOCCCIAXI3ARBURST(fpd_axi_noc3_arburst),
.IFPSXLNOCCCIAXI3ARCACHE(fpd_axi_noc3_arcache),
.IFPSXLNOCCCIAXI3ARID(fpd_axi_noc3_arid),
.IFPSXLNOCCCIAXI3ARLEN(fpd_axi_noc3_arlen),
.IFPSXLNOCCCIAXI3ARLOCK(fpd_axi_noc3_arlock),
.IFPSXLNOCCCIAXI3ARPROT(fpd_axi_noc3_arprot),
.IFPSXLNOCCCIAXI3ARQOS(fpd_axi_noc3_arqos),
.IFPSXLNOCCCIAXI3ARREGION(fpd_axi_noc3_arregion),
.IFPSXLNOCCCIAXI3ARSIZE(fpd_axi_noc3_arsize),
.IFPSXLNOCCCIAXI3ARUSER(fpd_axi_noc3_aruser),
.IFPSXLNOCCCIAXI3ARVALID(fpd_axi_noc3_arvalid),
.IFPSXLNOCCCIAXI3AWADDR(fpd_axi_noc3_awaddr),
.IFPSXLNOCCCIAXI3AWADDRPAR(fpd_axi_noc3_awaddrpar),
.IFPSXLNOCCCIAXI3AWBURST(fpd_axi_noc3_awburst),
.IFPSXLNOCCCIAXI3AWCACHE(fpd_axi_noc3_awcache),
.IFPSXLNOCCCIAXI3AWID(fpd_axi_noc3_awid),
.IFPSXLNOCCCIAXI3AWLEN(fpd_axi_noc3_awlen),
.IFPSXLNOCCCIAXI3AWLOCK(fpd_axi_noc3_awlock),
.IFPSXLNOCCCIAXI3AWPROT(fpd_axi_noc3_awprot),
.IFPSXLNOCCCIAXI3AWQOS(fpd_axi_noc3_awqos),
.IFPSXLNOCCCIAXI3AWREGION(fpd_axi_noc3_awregion),
.IFPSXLNOCCCIAXI3AWSIZE(fpd_axi_noc3_awsize),
.IFPSXLNOCCCIAXI3AWUSER(fpd_axi_noc3_awuser),
.IFPSXLNOCCCIAXI3AWVALID(fpd_axi_noc3_awvalid),
.IFPSXLNOCCCIAXI3BREADY(fpd_axi_noc3_bready),
.IFPSXLNOCCCIAXI3RREADY(fpd_axi_noc3_rready),
.IFPSXLNOCCCIAXI3TDEST(fpd_axi_noc3_tdest),
.IFPSXLNOCCCIAXI3WDATA(fpd_axi_noc3_wdata),
.IFPSXLNOCCCIAXI3WDATAPAR(fpd_axi_noc3_wdatapar),
.IFPSXLNOCCCIAXI3WID(fpd_axi_noc3_wid),
.IFPSXLNOCCCIAXI3WLAST(fpd_axi_noc3_wlast),
.IFPSXLNOCCCIAXI3WPOISON(fpd_axi_noc3_wpoison),
.IFPSXLNOCCCIAXI3WSTRB(fpd_axi_noc3_wstrb),
.IFPSXLNOCCCIAXI3WUSER(fpd_axi_noc3_wuser),
.PSXLPSXLNOCCCIAXI3CLK(fpd_axi_noc3_clk),

.IFPSXLNOCCCIAXI3ARREADY(fpd_axi_noc3_arready),
.IFPSXLNOCCCIAXI3AWREADY(fpd_axi_noc3_awready),
.IFPSXLNOCCCIAXI3BID(fpd_axi_noc3_bid),
.IFPSXLNOCCCIAXI3BRESP(fpd_axi_noc3_bresp),
.IFPSXLNOCCCIAXI3BUSER(fpd_axi_noc3_buser),
.IFPSXLNOCCCIAXI3BVALID(fpd_axi_noc3_bvalid),
.IFPSXLNOCCCIAXI3RDATA(fpd_axi_noc3_rdata),
.IFPSXLNOCCCIAXI3RDATAPAR(fpd_axi_noc3_rdatapar),
.IFPSXLNOCCCIAXI3RID(fpd_axi_noc3_rid),
.IFPSXLNOCCCIAXI3RLAST(fpd_axi_noc3_rlast),
.IFPSXLNOCCCIAXI3RPOISON(fpd_axi_noc3_rpoison),
.IFPSXLNOCCCIAXI3RRESP(fpd_axi_noc3_rresp),
.IFPSXLNOCCCIAXI3RUSER(fpd_axi_noc3_ruser),
.IFPSXLNOCCCIAXI3RVALID(fpd_axi_noc3_rvalid),
.IFPSXLNOCCCIAXI3WREADY(fpd_axi_noc3_wready),

.IFPSXLNOCCCIAXI3WVALID(fpd_axi_noc3_wvalid),

.IFPSXLNOCCCIAXI4ARADDR(fpd_axi_noc4_araddr),
.IFPSXLNOCCCIAXI4ARADDRPAR(fpd_axi_noc4_araddrpar),
.IFPSXLNOCCCIAXI4ARBURST(fpd_axi_noc4_arburst),
.IFPSXLNOCCCIAXI4ARCACHE(fpd_axi_noc4_arcache),
.IFPSXLNOCCCIAXI4ARID(fpd_axi_noc4_arid),
.IFPSXLNOCCCIAXI4ARLEN(fpd_axi_noc4_arlen),
.IFPSXLNOCCCIAXI4ARLOCK(fpd_axi_noc4_arlock),
.IFPSXLNOCCCIAXI4ARPROT(fpd_axi_noc4_arprot),
.IFPSXLNOCCCIAXI4ARQOS(fpd_axi_noc4_arqos),
.IFPSXLNOCCCIAXI4ARREGION(fpd_axi_noc4_arregion),
.IFPSXLNOCCCIAXI4ARSIZE(fpd_axi_noc4_arsize),
.IFPSXLNOCCCIAXI4ARUSER(fpd_axi_noc4_aruser),
.IFPSXLNOCCCIAXI4ARVALID(fpd_axi_noc4_arvalid),
.IFPSXLNOCCCIAXI4AWADDR(fpd_axi_noc4_awaddr),
.IFPSXLNOCCCIAXI4AWADDRPAR(fpd_axi_noc4_awaddrpar),
.IFPSXLNOCCCIAXI4AWBURST(fpd_axi_noc4_awburst),
.IFPSXLNOCCCIAXI4AWCACHE(fpd_axi_noc4_awcache),
.IFPSXLNOCCCIAXI4AWID(fpd_axi_noc4_awid),
.IFPSXLNOCCCIAXI4AWLEN(fpd_axi_noc4_awlen),
.IFPSXLNOCCCIAXI4AWLOCK(fpd_axi_noc4_awlock),
.IFPSXLNOCCCIAXI4AWPROT(fpd_axi_noc4_awprot),
.IFPSXLNOCCCIAXI4AWQOS(fpd_axi_noc4_awqos),
.IFPSXLNOCCCIAXI4AWREGION(fpd_axi_noc4_awregion),
.IFPSXLNOCCCIAXI4AWSIZE(fpd_axi_noc4_awsize),
.IFPSXLNOCCCIAXI4AWUSER(fpd_axi_noc4_awuser),
.IFPSXLNOCCCIAXI4AWVALID(fpd_axi_noc4_awvalid),
.IFPSXLNOCCCIAXI4BREADY(fpd_axi_noc4_bready),
.IFPSXLNOCCCIAXI4RREADY(fpd_axi_noc4_rready),
.IFPSXLNOCCCIAXI4TDEST(fpd_axi_noc4_tdest),
.IFPSXLNOCCCIAXI4WDATA(fpd_axi_noc4_wdata),
.IFPSXLNOCCCIAXI4WDATAPAR(fpd_axi_noc4_wdatapar),
.IFPSXLNOCCCIAXI4WID(fpd_axi_noc4_wid),
.IFPSXLNOCCCIAXI4WLAST(fpd_axi_noc4_wlast),
.IFPSXLNOCCCIAXI4WPOISON(fpd_axi_noc4_wpoison),
.IFPSXLNOCCCIAXI4WSTRB(fpd_axi_noc4_wstrb),
.IFPSXLNOCCCIAXI4WUSER(fpd_axi_noc4_wuser),

.PSXLPSXLNOCCCIAXI4CLK(fpd_axi_noc4_clk),
.IFPSXLNOCCCIAXI4ARREADY(fpd_axi_noc4_arready),
.IFPSXLNOCCCIAXI4AWREADY(fpd_axi_noc4_awready),
.IFPSXLNOCCCIAXI4BID(fpd_axi_noc4_bid),
.IFPSXLNOCCCIAXI4BRESP(fpd_axi_noc4_bresp),
.IFPSXLNOCCCIAXI4BUSER(fpd_axi_noc4_buser),
.IFPSXLNOCCCIAXI4BVALID(fpd_axi_noc4_bvalid),
.IFPSXLNOCCCIAXI4RDATA(fpd_axi_noc4_rdata),
.IFPSXLNOCCCIAXI4RDATAPAR(fpd_axi_noc4_rdatapar),
.IFPSXLNOCCCIAXI4RID(fpd_axi_noc4_rid),
.IFPSXLNOCCCIAXI4RLAST(fpd_axi_noc4_rlast),
.IFPSXLNOCCCIAXI4RPOISON(fpd_axi_noc4_rpoison),
.IFPSXLNOCCCIAXI4RRESP(fpd_axi_noc4_rresp),
.IFPSXLNOCCCIAXI4RUSER(fpd_axi_noc4_ruser),
.IFPSXLNOCCCIAXI4RVALID(fpd_axi_noc4_rvalid),
.IFPSXLNOCCCIAXI4WREADY(fpd_axi_noc4_wready),

.IFPSXLNOCCCIAXI4WVALID(fpd_axi_noc4_wvalid),

.IFPSXLNOCCCIAXI5ARADDR(fpd_axi_noc5_araddr),
.IFPSXLNOCCCIAXI5ARADDRPAR(fpd_axi_noc5_araddrpar),
.IFPSXLNOCCCIAXI5ARBURST(fpd_axi_noc5_arburst),
.IFPSXLNOCCCIAXI5ARCACHE(fpd_axi_noc5_arcache),
.IFPSXLNOCCCIAXI5ARID(fpd_axi_noc5_arid),
.IFPSXLNOCCCIAXI5ARLEN(fpd_axi_noc5_arlen),
.IFPSXLNOCCCIAXI5ARLOCK(fpd_axi_noc5_arlock),
.IFPSXLNOCCCIAXI5ARPROT(fpd_axi_noc5_arprot),
.IFPSXLNOCCCIAXI5ARQOS(fpd_axi_noc5_arqos),
.IFPSXLNOCCCIAXI5ARREGION(fpd_axi_noc5_arregion),
.IFPSXLNOCCCIAXI5ARSIZE(fpd_axi_noc5_arsize),
.IFPSXLNOCCCIAXI5ARUSER(fpd_axi_noc5_aruser),
.IFPSXLNOCCCIAXI5ARVALID(fpd_axi_noc5_arvalid),
.IFPSXLNOCCCIAXI5AWADDR(fpd_axi_noc5_awaddr),
.IFPSXLNOCCCIAXI5AWADDRPAR(fpd_axi_noc5_awaddrpar),
.IFPSXLNOCCCIAXI5AWBURST(fpd_axi_noc5_awburst),
.IFPSXLNOCCCIAXI5AWCACHE(fpd_axi_noc5_awcache),
.IFPSXLNOCCCIAXI5AWID(fpd_axi_noc5_awid),
.IFPSXLNOCCCIAXI5AWLEN(fpd_axi_noc5_awlen),
.IFPSXLNOCCCIAXI5AWLOCK(fpd_axi_noc5_awlock),
.IFPSXLNOCCCIAXI5AWPROT(fpd_axi_noc5_awprot),
.IFPSXLNOCCCIAXI5AWQOS(fpd_axi_noc5_awqos),
.IFPSXLNOCCCIAXI5AWREGION(fpd_axi_noc5_awregion),
.IFPSXLNOCCCIAXI5AWSIZE(fpd_axi_noc5_awsize),
.IFPSXLNOCCCIAXI5AWUSER(fpd_axi_noc5_awuser),
.IFPSXLNOCCCIAXI5AWVALID(fpd_axi_noc5_awvalid),
.IFPSXLNOCCCIAXI5BREADY(fpd_axi_noc5_bready),
.IFPSXLNOCCCIAXI5RREADY(fpd_axi_noc5_rready),
.IFPSXLNOCCCIAXI5TDEST(fpd_axi_noc5_tdest),
.IFPSXLNOCCCIAXI5WDATA(fpd_axi_noc5_wdata),
.IFPSXLNOCCCIAXI5WDATAPAR(fpd_axi_noc5_wdatapar),
.IFPSXLNOCCCIAXI5WID(fpd_axi_noc5_wid),
.IFPSXLNOCCCIAXI5WLAST(fpd_axi_noc5_wlast),
.IFPSXLNOCCCIAXI5WPOISON(fpd_axi_noc5_wpoison),
.IFPSXLNOCCCIAXI5WSTRB(fpd_axi_noc5_wstrb),
.IFPSXLNOCCCIAXI5WUSER(fpd_axi_noc5_wuser),

.PSXLPSXLNOCCCIAXI5CLK(fpd_axi_noc5_clk),
.IFPSXLNOCCCIAXI5ARREADY(fpd_axi_noc5_arready),
.IFPSXLNOCCCIAXI5AWREADY(fpd_axi_noc5_awready),
.IFPSXLNOCCCIAXI5BID(fpd_axi_noc5_bid),
.IFPSXLNOCCCIAXI5BRESP(fpd_axi_noc5_bresp),
.IFPSXLNOCCCIAXI5BUSER(fpd_axi_noc5_buser),
.IFPSXLNOCCCIAXI5BVALID(fpd_axi_noc5_bvalid),
.IFPSXLNOCCCIAXI5RDATA(fpd_axi_noc5_rdata),
.IFPSXLNOCCCIAXI5RDATAPAR(fpd_axi_noc5_rdatapar),
.IFPSXLNOCCCIAXI5RID(fpd_axi_noc5_rid),
.IFPSXLNOCCCIAXI5RLAST(fpd_axi_noc5_rlast),
.IFPSXLNOCCCIAXI5RPOISON(fpd_axi_noc5_rpoison),
.IFPSXLNOCCCIAXI5RRESP(fpd_axi_noc5_rresp),
.IFPSXLNOCCCIAXI5RUSER(fpd_axi_noc5_ruser),
.IFPSXLNOCCCIAXI5RVALID(fpd_axi_noc5_rvalid),
.IFPSXLNOCCCIAXI5WREADY(fpd_axi_noc5_wready),

.IFPSXLNOCCCIAXI5WVALID(fpd_axi_noc5_wvalid),

.IFPSXLNOCCCIAXI6ARADDR(fpd_axi_noc6_araddr),
.IFPSXLNOCCCIAXI6ARADDRPAR(fpd_axi_noc6_araddrpar),
.IFPSXLNOCCCIAXI6ARBURST(fpd_axi_noc6_arburst),
.IFPSXLNOCCCIAXI6ARCACHE(fpd_axi_noc6_arcache),
.IFPSXLNOCCCIAXI6ARID(fpd_axi_noc6_arid),
.IFPSXLNOCCCIAXI6ARLEN(fpd_axi_noc6_arlen),
.IFPSXLNOCCCIAXI6ARLOCK(fpd_axi_noc6_arlock),
.IFPSXLNOCCCIAXI6ARPROT(fpd_axi_noc6_arprot),
.IFPSXLNOCCCIAXI6ARQOS(fpd_axi_noc6_arqos),
.IFPSXLNOCCCIAXI6ARREGION(fpd_axi_noc6_arregion),
.IFPSXLNOCCCIAXI6ARSIZE(fpd_axi_noc6_arsize),
.IFPSXLNOCCCIAXI6ARUSER(fpd_axi_noc6_aruser),
.IFPSXLNOCCCIAXI6ARVALID(fpd_axi_noc6_arvalid),
.IFPSXLNOCCCIAXI6AWADDR(fpd_axi_noc6_awaddr),
.IFPSXLNOCCCIAXI6AWADDRPAR(fpd_axi_noc6_awaddrpar),
.IFPSXLNOCCCIAXI6AWBURST(fpd_axi_noc6_awburst),
.IFPSXLNOCCCIAXI6AWCACHE(fpd_axi_noc6_awcache),
.IFPSXLNOCCCIAXI6AWID(fpd_axi_noc6_awid),
.IFPSXLNOCCCIAXI6AWLEN(fpd_axi_noc6_awlen),
.IFPSXLNOCCCIAXI6AWLOCK(fpd_axi_noc6_awlock),
.IFPSXLNOCCCIAXI6AWPROT(fpd_axi_noc6_awprot),
.IFPSXLNOCCCIAXI6AWQOS(fpd_axi_noc6_awqos),
.IFPSXLNOCCCIAXI6AWREGION(fpd_axi_noc6_awregion),
.IFPSXLNOCCCIAXI6AWSIZE(fpd_axi_noc6_awsize),
.IFPSXLNOCCCIAXI6AWUSER(fpd_axi_noc6_awuser),
.IFPSXLNOCCCIAXI6AWVALID(fpd_axi_noc6_awvalid),
.IFPSXLNOCCCIAXI6BREADY(fpd_axi_noc6_bready),
.IFPSXLNOCCCIAXI6RREADY(fpd_axi_noc6_rready),
.IFPSXLNOCCCIAXI6TDEST(fpd_axi_noc6_tdest),
.IFPSXLNOCCCIAXI6WDATA(fpd_axi_noc6_wdata),
.IFPSXLNOCCCIAXI6WDATAPAR(fpd_axi_noc6_wdatapar),
.IFPSXLNOCCCIAXI6WID(fpd_axi_noc6_wid),
.IFPSXLNOCCCIAXI6WLAST(fpd_axi_noc6_wlast),
.IFPSXLNOCCCIAXI6WPOISON(fpd_axi_noc6_wpoison),
.IFPSXLNOCCCIAXI6WSTRB(fpd_axi_noc6_wstrb),
.IFPSXLNOCCCIAXI6WUSER(fpd_axi_noc6_wuser),

.PSXLPSXLNOCCCIAXI6CLK(fpd_axi_noc6_clk),
.IFPSXLNOCCCIAXI6ARREADY(fpd_axi_noc6_arready),
.IFPSXLNOCCCIAXI6AWREADY(fpd_axi_noc6_awready),
.IFPSXLNOCCCIAXI6BID(fpd_axi_noc6_bid),
.IFPSXLNOCCCIAXI6BRESP(fpd_axi_noc6_bresp),
.IFPSXLNOCCCIAXI6BUSER(fpd_axi_noc6_buser),
.IFPSXLNOCCCIAXI6BVALID(fpd_axi_noc6_bvalid),
.IFPSXLNOCCCIAXI6RDATA(fpd_axi_noc6_rdata),
.IFPSXLNOCCCIAXI6RDATAPAR(fpd_axi_noc6_rdatapar),
.IFPSXLNOCCCIAXI6RID(fpd_axi_noc6_rid),
.IFPSXLNOCCCIAXI6RLAST(fpd_axi_noc6_rlast),
.IFPSXLNOCCCIAXI6RPOISON(fpd_axi_noc6_rpoison),
.IFPSXLNOCCCIAXI6RRESP(fpd_axi_noc6_rresp),
.IFPSXLNOCCCIAXI6RUSER(fpd_axi_noc6_ruser),
.IFPSXLNOCCCIAXI6RVALID(fpd_axi_noc6_rvalid),
.IFPSXLNOCCCIAXI6WREADY(fpd_axi_noc6_wready),

.IFPSXLNOCCCIAXI6WVALID(fpd_axi_noc6_wvalid),

.IFPSXLNOCCCIAXI7ARADDR(fpd_axi_noc7_araddr),
.IFPSXLNOCCCIAXI7ARADDRPAR(fpd_axi_noc7_araddrpar),
.IFPSXLNOCCCIAXI7ARBURST(fpd_axi_noc7_arburst),
.IFPSXLNOCCCIAXI7ARCACHE(fpd_axi_noc7_arcache),
.IFPSXLNOCCCIAXI7ARID(fpd_axi_noc7_arid),
.IFPSXLNOCCCIAXI7ARLEN(fpd_axi_noc7_arlen),
.IFPSXLNOCCCIAXI7ARLOCK(fpd_axi_noc7_arlock),
.IFPSXLNOCCCIAXI7ARPROT(fpd_axi_noc7_arprot),
.IFPSXLNOCCCIAXI7ARQOS(fpd_axi_noc7_arqos),
.IFPSXLNOCCCIAXI7ARREGION(fpd_axi_noc7_arregion),
.IFPSXLNOCCCIAXI7ARSIZE(fpd_axi_noc7_arsize),
.IFPSXLNOCCCIAXI7ARUSER(fpd_axi_noc7_aruser),
.IFPSXLNOCCCIAXI7ARVALID(fpd_axi_noc7_arvalid),
.IFPSXLNOCCCIAXI7AWADDR(fpd_axi_noc7_awaddr),
.IFPSXLNOCCCIAXI7AWADDRPAR(fpd_axi_noc7_awaddrpar),
.IFPSXLNOCCCIAXI7AWBURST(fpd_axi_noc7_awburst),
.IFPSXLNOCCCIAXI7AWCACHE(fpd_axi_noc7_awcache),
.IFPSXLNOCCCIAXI7AWID(fpd_axi_noc7_awid),
.IFPSXLNOCCCIAXI7AWLEN(fpd_axi_noc7_awlen),
.IFPSXLNOCCCIAXI7AWLOCK(fpd_axi_noc7_awlock),
.IFPSXLNOCCCIAXI7AWPROT(fpd_axi_noc7_awprot),
.IFPSXLNOCCCIAXI7AWQOS(fpd_axi_noc7_awqos),
.IFPSXLNOCCCIAXI7AWREGION(fpd_axi_noc7_awregion),
.IFPSXLNOCCCIAXI7AWSIZE(fpd_axi_noc7_awsize),
.IFPSXLNOCCCIAXI7AWUSER(fpd_axi_noc7_awuser),
.IFPSXLNOCCCIAXI7AWVALID(fpd_axi_noc7_awvalid),
.IFPSXLNOCCCIAXI7BREADY(fpd_axi_noc7_bready),
.IFPSXLNOCCCIAXI7RREADY(fpd_axi_noc7_rready),
.IFPSXLNOCCCIAXI7TDEST(fpd_axi_noc7_tdest),
.IFPSXLNOCCCIAXI7WDATA(fpd_axi_noc7_wdata),
.IFPSXLNOCCCIAXI7WDATAPAR(fpd_axi_noc7_wdatapar),
.IFPSXLNOCCCIAXI7WID(fpd_axi_noc7_wid),
.IFPSXLNOCCCIAXI7WLAST(fpd_axi_noc7_wlast),
.IFPSXLNOCCCIAXI7WPOISON(fpd_axi_noc7_wpoison),
.IFPSXLNOCCCIAXI7WSTRB(fpd_axi_noc7_wstrb),
.IFPSXLNOCCCIAXI7WUSER(fpd_axi_noc7_wuser),

.PSXLPSXLNOCCCIAXI7CLK(fpd_axi_noc7_clk),
.IFPSXLNOCCCIAXI7ARREADY(fpd_axi_noc7_arready),
.IFPSXLNOCCCIAXI7AWREADY(fpd_axi_noc7_awready),
.IFPSXLNOCCCIAXI7BID(fpd_axi_noc7_bid),
.IFPSXLNOCCCIAXI7BRESP(fpd_axi_noc7_bresp),
.IFPSXLNOCCCIAXI7BUSER(fpd_axi_noc7_buser),
.IFPSXLNOCCCIAXI7BVALID(fpd_axi_noc7_bvalid),
.IFPSXLNOCCCIAXI7RDATA(fpd_axi_noc7_rdata),
.IFPSXLNOCCCIAXI7RDATAPAR(fpd_axi_noc7_rdatapar),
.IFPSXLNOCCCIAXI7RID(fpd_axi_noc7_rid),
.IFPSXLNOCCCIAXI7RLAST(fpd_axi_noc7_rlast),
.IFPSXLNOCCCIAXI7RPOISON(fpd_axi_noc7_rpoison),
.IFPSXLNOCCCIAXI7RRESP(fpd_axi_noc7_rresp),
.IFPSXLNOCCCIAXI7RUSER(fpd_axi_noc7_ruser),
.IFPSXLNOCCCIAXI7RVALID(fpd_axi_noc7_rvalid),
.IFPSXLNOCCCIAXI7WREADY(fpd_axi_noc7_wready),


.IFPSXLNOCCCIAXI7WVALID(fpd_axi_noc7_wvalid),
.IFNOCPSXLCCIAXI0ARREADY(noc_axi_fpd0_arready),
.IFNOCPSXLCCIAXI0AWREADY(noc_axi_fpd0_awready),
.IFNOCPSXLCCIAXI0BID(noc_axi_fpd0_bid),
.IFNOCPSXLCCIAXI0BRESP(noc_axi_fpd0_bresp),
.IFNOCPSXLCCIAXI0BUSER(noc_axi_fpd0_buser),
.IFNOCPSXLCCIAXI0BVALID(noc_axi_fpd0_bvalid),
.IFNOCPSXLCCIAXI0RDATA(noc_axi_fpd0_rdata),
.IFNOCPSXLCCIAXI0RDATAPAR(noc_axi_fpd0_rdatapar),
.IFNOCPSXLCCIAXI0RID(noc_axi_fpd0_rid),
.IFNOCPSXLCCIAXI0RLAST(noc_axi_fpd0_rlast),
.IFNOCPSXLCCIAXI0RPOISON(noc_axi_fpd0_rpoison),
.IFNOCPSXLCCIAXI0RRESP(noc_axi_fpd0_rresp),
.IFNOCPSXLCCIAXI0RUSER(noc_axi_fpd0_ruser),
.IFNOCPSXLCCIAXI0RVALID(noc_axi_fpd0_rvalid),
.IFNOCPSXLCCIAXI0WREADY(noc_axi_fpd0_wready),
.PSXLNOCPSXLCCIAXI0CLK(noc_axi_fpd0_clk),


.IFNOCPSXLCCIAXI0ARADDR(noc_axi_fpd0_araddr),
.IFNOCPSXLCCIAXI0ARADDRPAR(noc_axi_fpd0_araddrpar),
.IFNOCPSXLCCIAXI0ARBURST(noc_axi_fpd0_arburst),
.IFNOCPSXLCCIAXI0ARCACHE(noc_axi_fpd0_arcache),
.IFNOCPSXLCCIAXI0ARID(noc_axi_fpd0_arid),
.IFNOCPSXLCCIAXI0ARLEN(noc_axi_fpd0_arlen),
.IFNOCPSXLCCIAXI0ARLOCK(noc_axi_fpd0_arlock),
.IFNOCPSXLCCIAXI0ARPROT(noc_axi_fpd0_arprot),
.IFNOCPSXLCCIAXI0ARQOS(noc_axi_fpd0_arqos),
.IFNOCPSXLCCIAXI0ARREGION(noc_axi_fpd0_arregion),
.IFNOCPSXLCCIAXI0ARSIZE(noc_axi_fpd0_arsize),
.IFNOCPSXLCCIAXI0ARUSER(noc_axi_fpd0_aruser),
.IFNOCPSXLCCIAXI0ARVALID(noc_axi_fpd0_arvalid),
.IFNOCPSXLCCIAXI0AWADDR(noc_axi_fpd0_awaddr),
.IFNOCPSXLCCIAXI0AWADDRPAR(noc_axi_fpd0_awaddrpar),
.IFNOCPSXLCCIAXI0AWBURST(noc_axi_fpd0_awburst),
.IFNOCPSXLCCIAXI0AWCACHE(noc_axi_fpd0_awcache),
.IFNOCPSXLCCIAXI0AWID(noc_axi_fpd0_awid),
.IFNOCPSXLCCIAXI0AWLEN(noc_axi_fpd0_awlen),
.IFNOCPSXLCCIAXI0AWLOCK(noc_axi_fpd0_awlock),
.IFNOCPSXLCCIAXI0AWPROT(noc_axi_fpd0_awprot),
.IFNOCPSXLCCIAXI0AWQOS(noc_axi_fpd0_awqos),
.IFNOCPSXLCCIAXI0AWREGION(noc_axi_fpd0_awregion),
.IFNOCPSXLCCIAXI0AWSIZE(noc_axi_fpd0_awsize),
.IFNOCPSXLCCIAXI0AWUSER(noc_axi_fpd0_awuser),
.IFNOCPSXLCCIAXI0AWVALID(noc_axi_fpd0_awvalid),
.IFNOCPSXLCCIAXI0BREADY(noc_axi_fpd0_bready),
.IFNOCPSXLCCIAXI0RREADY(noc_axi_fpd0_rready),
.IFNOCPSXLCCIAXI0TDEST(noc_axi_fpd0_tdest),
.IFNOCPSXLCCIAXI0WDATA(noc_axi_fpd0_wdata),
.IFNOCPSXLCCIAXI0WDATAPAR(noc_axi_fpd0_wdatapar),
.IFNOCPSXLCCIAXI0WID(noc_axi_fpd0_wid),
.IFNOCPSXLCCIAXI0WLAST(noc_axi_fpd0_wlast),
.IFNOCPSXLCCIAXI0WPOISON(noc_axi_fpd0_wpoison),
.IFNOCPSXLCCIAXI0WSTRB(noc_axi_fpd0_wstrb),
.IFNOCPSXLCCIAXI0WUSER(noc_axi_fpd0_wuser),
.IFNOCPSXLCCIAXI0WVALID(noc_axi_fpd0_wvalid),
.IFNOCPSXLCCIAXI1ARREADY(noc_axi_fpd1_arready),
.IFNOCPSXLCCIAXI1AWREADY(noc_axi_fpd1_awready),
.IFNOCPSXLCCIAXI1BID(noc_axi_fpd1_bid),
.IFNOCPSXLCCIAXI1BRESP(noc_axi_fpd1_bresp),
.IFNOCPSXLCCIAXI1BUSER(noc_axi_fpd1_buser),
.IFNOCPSXLCCIAXI1BVALID(noc_axi_fpd1_bvalid),
.IFNOCPSXLCCIAXI1RDATA(noc_axi_fpd1_rdata),
.IFNOCPSXLCCIAXI1RDATAPAR(noc_axi_fpd1_rdatapar),
.IFNOCPSXLCCIAXI1RID(noc_axi_fpd1_rid),
.IFNOCPSXLCCIAXI1RLAST(noc_axi_fpd1_rlast),
.IFNOCPSXLCCIAXI1RPOISON(noc_axi_fpd1_rpoison),
.IFNOCPSXLCCIAXI1RRESP(noc_axi_fpd1_rresp),
.IFNOCPSXLCCIAXI1RUSER(noc_axi_fpd1_ruser),
.IFNOCPSXLCCIAXI1RVALID(noc_axi_fpd1_rvalid),
.IFNOCPSXLCCIAXI1WREADY(noc_axi_fpd1_wready),

.PSXLNOCPSXLCCIAXI1CLK(noc_axi_fpd1_clk),

.IFNOCPSXLCCIAXI1ARADDR(noc_axi_fpd1_araddr),
.IFNOCPSXLCCIAXI1ARADDRPAR(noc_axi_fpd1_araddrpar),
.IFNOCPSXLCCIAXI1ARBURST(noc_axi_fpd1_arburst),
.IFNOCPSXLCCIAXI1ARCACHE(noc_axi_fpd1_arcache),
.IFNOCPSXLCCIAXI1ARID(noc_axi_fpd1_arid),
.IFNOCPSXLCCIAXI1ARLEN(noc_axi_fpd1_arlen),
.IFNOCPSXLCCIAXI1ARLOCK(noc_axi_fpd1_arlock),
.IFNOCPSXLCCIAXI1ARPROT(noc_axi_fpd1_arprot),
.IFNOCPSXLCCIAXI1ARQOS(noc_axi_fpd1_arqos),
.IFNOCPSXLCCIAXI1ARREGION(noc_axi_fpd1_arregion),
.IFNOCPSXLCCIAXI1ARSIZE(noc_axi_fpd1_arsize),
.IFNOCPSXLCCIAXI1ARUSER(noc_axi_fpd1_aruser),
.IFNOCPSXLCCIAXI1ARVALID(noc_axi_fpd1_arvalid),
.IFNOCPSXLCCIAXI1AWADDR(noc_axi_fpd1_awaddr),
.IFNOCPSXLCCIAXI1AWADDRPAR(noc_axi_fpd1_awaddrpar),
.IFNOCPSXLCCIAXI1AWBURST(noc_axi_fpd1_awburst),
.IFNOCPSXLCCIAXI1AWCACHE(noc_axi_fpd1_awcache),
.IFNOCPSXLCCIAXI1AWID(noc_axi_fpd1_awid),
.IFNOCPSXLCCIAXI1AWLEN(noc_axi_fpd1_awlen),
.IFNOCPSXLCCIAXI1AWLOCK(noc_axi_fpd1_awlock),
.IFNOCPSXLCCIAXI1AWPROT(noc_axi_fpd1_awprot),
.IFNOCPSXLCCIAXI1AWQOS(noc_axi_fpd1_awqos),
.IFNOCPSXLCCIAXI1AWREGION(noc_axi_fpd1_awregion),
.IFNOCPSXLCCIAXI1AWSIZE(noc_axi_fpd1_awsize),
.IFNOCPSXLCCIAXI1AWUSER(noc_axi_fpd1_awuser),
.IFNOCPSXLCCIAXI1AWVALID(noc_axi_fpd1_awvalid),
.IFNOCPSXLCCIAXI1BREADY(noc_axi_fpd1_bready),
.IFNOCPSXLCCIAXI1RREADY(noc_axi_fpd1_rready),
.IFNOCPSXLCCIAXI1TDEST(noc_axi_fpd1_tdest),
.IFNOCPSXLCCIAXI1WDATA(noc_axi_fpd1_wdata),
.IFNOCPSXLCCIAXI1WDATAPAR(noc_axi_fpd1_wdatapar),
.IFNOCPSXLCCIAXI1WID(noc_axi_fpd1_wid),
.IFNOCPSXLCCIAXI1WLAST(noc_axi_fpd1_wlast),
.IFNOCPSXLCCIAXI1WPOISON(noc_axi_fpd1_wpoison),
.IFNOCPSXLCCIAXI1WSTRB(noc_axi_fpd1_wstrb),
.IFNOCPSXLCCIAXI1WUSER(noc_axi_fpd1_wuser),
.IFNOCPSXLCCIAXI1WVALID(noc_axi_fpd1_wvalid),

.IFNOCPSXLCCIAXI2ARREADY(noc_axi_fpd2_arready),
.IFNOCPSXLCCIAXI2AWREADY(noc_axi_fpd2_awready),
.IFNOCPSXLCCIAXI2BID(noc_axi_fpd2_bid),
.IFNOCPSXLCCIAXI2BRESP(noc_axi_fpd2_bresp),
.IFNOCPSXLCCIAXI2BUSER(noc_axi_fpd2_buser),
.IFNOCPSXLCCIAXI2BVALID(noc_axi_fpd2_bvalid),
.IFNOCPSXLCCIAXI2RDATA(noc_axi_fpd2_rdata),
.IFNOCPSXLCCIAXI2RDATAPAR(noc_axi_fpd2_rdatapar),
.IFNOCPSXLCCIAXI2RID(noc_axi_fpd2_rid),
.IFNOCPSXLCCIAXI2RLAST(noc_axi_fpd2_rlast),
.IFNOCPSXLCCIAXI2RPOISON(noc_axi_fpd2_rpoison),
.IFNOCPSXLCCIAXI2RRESP(noc_axi_fpd2_rresp),
.IFNOCPSXLCCIAXI2RUSER(noc_axi_fpd2_ruser),
.IFNOCPSXLCCIAXI2RVALID(noc_axi_fpd2_rvalid),
.IFNOCPSXLCCIAXI2WREADY(noc_axi_fpd2_wready),
.PSXLNOCPSXLCCIAXI2CLK(noc_axi_fpd2_clk),


.IFNOCPSXLCCIAXI2ARADDR(noc_axi_fpd2_araddr),
.IFNOCPSXLCCIAXI2ARADDRPAR(noc_axi_fpd2_araddrpar),
.IFNOCPSXLCCIAXI2ARBURST(noc_axi_fpd2_arburst),
.IFNOCPSXLCCIAXI2ARCACHE(noc_axi_fpd2_arcache),
.IFNOCPSXLCCIAXI2ARID(noc_axi_fpd2_arid),
.IFNOCPSXLCCIAXI2ARLEN(noc_axi_fpd2_arlen),
.IFNOCPSXLCCIAXI2ARLOCK(noc_axi_fpd2_arlock),
.IFNOCPSXLCCIAXI2ARPROT(noc_axi_fpd2_arprot),
.IFNOCPSXLCCIAXI2ARQOS(noc_axi_fpd2_arqos),
.IFNOCPSXLCCIAXI2ARREGION(noc_axi_fpd2_arregion),
.IFNOCPSXLCCIAXI2ARSIZE(noc_axi_fpd2_arsize),
.IFNOCPSXLCCIAXI2ARUSER(noc_axi_fpd2_aruser),
.IFNOCPSXLCCIAXI2ARVALID(noc_axi_fpd2_arvalid),
.IFNOCPSXLCCIAXI2AWADDR(noc_axi_fpd2_awaddr),
.IFNOCPSXLCCIAXI2AWADDRPAR(noc_axi_fpd2_awaddrpar),
.IFNOCPSXLCCIAXI2AWBURST(noc_axi_fpd2_awburst),
.IFNOCPSXLCCIAXI2AWCACHE(noc_axi_fpd2_awcache),
.IFNOCPSXLCCIAXI2AWID(noc_axi_fpd2_awid),
.IFNOCPSXLCCIAXI2AWLEN(noc_axi_fpd2_awlen),
.IFNOCPSXLCCIAXI2AWLOCK(noc_axi_fpd2_awlock),
.IFNOCPSXLCCIAXI2AWPROT(noc_axi_fpd2_awprot),
.IFNOCPSXLCCIAXI2AWQOS(noc_axi_fpd2_awqos),
.IFNOCPSXLCCIAXI2AWREGION(noc_axi_fpd2_awregion),
.IFNOCPSXLCCIAXI2AWSIZE(noc_axi_fpd2_awsize),
.IFNOCPSXLCCIAXI2AWUSER(noc_axi_fpd2_awuser),
.IFNOCPSXLCCIAXI2AWVALID(noc_axi_fpd2_awvalid),
.IFNOCPSXLCCIAXI2BREADY(noc_axi_fpd2_bready),
.IFNOCPSXLCCIAXI2RREADY(noc_axi_fpd2_rready),
.IFNOCPSXLCCIAXI2TDEST(noc_axi_fpd2_tdest),
.IFNOCPSXLCCIAXI2WDATA(noc_axi_fpd2_wdata),
.IFNOCPSXLCCIAXI2WDATAPAR(noc_axi_fpd2_wdatapar),
.IFNOCPSXLCCIAXI2WID(noc_axi_fpd2_wid),
.IFNOCPSXLCCIAXI2WLAST(noc_axi_fpd2_wlast),
.IFNOCPSXLCCIAXI2WPOISON(noc_axi_fpd2_wpoison),
.IFNOCPSXLCCIAXI2WSTRB(noc_axi_fpd2_wstrb),
.IFNOCPSXLCCIAXI2WUSER(noc_axi_fpd2_wuser),
.IFNOCPSXLCCIAXI2WVALID(noc_axi_fpd2_wvalid),
.IFNOCPSXLCCIAXI3ARREADY(noc_axi_fpd3_arready),
.IFNOCPSXLCCIAXI3AWREADY(noc_axi_fpd3_awready),
.IFNOCPSXLCCIAXI3BID(noc_axi_fpd3_bid),
.IFNOCPSXLCCIAXI3BRESP(noc_axi_fpd3_bresp),
.IFNOCPSXLCCIAXI3BUSER(noc_axi_fpd3_buser),
.IFNOCPSXLCCIAXI3BVALID(noc_axi_fpd3_bvalid),
.IFNOCPSXLCCIAXI3RDATA(noc_axi_fpd3_rdata),
.IFNOCPSXLCCIAXI3RDATAPAR(noc_axi_fpd3_rdatapar),
.IFNOCPSXLCCIAXI3RID(noc_axi_fpd3_rid),
.IFNOCPSXLCCIAXI3RLAST(noc_axi_fpd3_rlast),
.IFNOCPSXLCCIAXI3RPOISON(noc_axi_fpd3_rpoison),
.IFNOCPSXLCCIAXI3RRESP(noc_axi_fpd3_rresp),
.IFNOCPSXLCCIAXI3RUSER(noc_axi_fpd3_ruser),
.IFNOCPSXLCCIAXI3RVALID(noc_axi_fpd3_rvalid),
.IFNOCPSXLCCIAXI3WREADY(noc_axi_fpd3_wready),
.PSXLNOCPSXLCCIAXI3CLK(noc_axi_fpd3_clk),

.IFNOCPSXLCCIAXI3ARADDR(noc_axi_fpd3_araddr),
.IFNOCPSXLCCIAXI3ARADDRPAR(noc_axi_fpd3_araddrpar),
.IFNOCPSXLCCIAXI3ARBURST(noc_axi_fpd3_arburst),
.IFNOCPSXLCCIAXI3ARCACHE(noc_axi_fpd3_arcache),
.IFNOCPSXLCCIAXI3ARID(noc_axi_fpd3_arid),
.IFNOCPSXLCCIAXI3ARLEN(noc_axi_fpd3_arlen),
.IFNOCPSXLCCIAXI3ARLOCK(noc_axi_fpd3_arlock),
.IFNOCPSXLCCIAXI3ARPROT(noc_axi_fpd3_arprot),
.IFNOCPSXLCCIAXI3ARQOS(noc_axi_fpd3_arqos),
.IFNOCPSXLCCIAXI3ARREGION(noc_axi_fpd3_arregion),
.IFNOCPSXLCCIAXI3ARSIZE(noc_axi_fpd3_arsize),
.IFNOCPSXLCCIAXI3ARUSER(noc_axi_fpd3_aruser),
.IFNOCPSXLCCIAXI3ARVALID(noc_axi_fpd3_arvalid),
.IFNOCPSXLCCIAXI3AWADDR(noc_axi_fpd3_awaddr),
.IFNOCPSXLCCIAXI3AWADDRPAR(noc_axi_fpd3_awaddrpar),
.IFNOCPSXLCCIAXI3AWBURST(noc_axi_fpd3_awburst),
.IFNOCPSXLCCIAXI3AWCACHE(noc_axi_fpd3_awcache),
.IFNOCPSXLCCIAXI3AWID(noc_axi_fpd3_awid),
.IFNOCPSXLCCIAXI3AWLEN(noc_axi_fpd3_awlen),
.IFNOCPSXLCCIAXI3AWLOCK(noc_axi_fpd3_awlock),
.IFNOCPSXLCCIAXI3AWPROT(noc_axi_fpd3_awprot),
.IFNOCPSXLCCIAXI3AWQOS(noc_axi_fpd3_awqos),
.IFNOCPSXLCCIAXI3AWREGION(noc_axi_fpd3_awregion),
.IFNOCPSXLCCIAXI3AWSIZE(noc_axi_fpd3_awsize),
.IFNOCPSXLCCIAXI3AWUSER(noc_axi_fpd3_awuser),
.IFNOCPSXLCCIAXI3AWVALID(noc_axi_fpd3_awvalid),
.IFNOCPSXLCCIAXI3BREADY(noc_axi_fpd3_bready),
.IFNOCPSXLCCIAXI3RREADY(noc_axi_fpd3_rready),
.IFNOCPSXLCCIAXI3TDEST(noc_axi_fpd3_tdest),
.IFNOCPSXLCCIAXI3WDATA(noc_axi_fpd3_wdata),
.IFNOCPSXLCCIAXI3WDATAPAR(noc_axi_fpd3_wdatapar),
.IFNOCPSXLCCIAXI3WID(noc_axi_fpd3_wid),
.IFNOCPSXLCCIAXI3WLAST(noc_axi_fpd3_wlast),
.IFNOCPSXLCCIAXI3WPOISON(noc_axi_fpd3_wpoison),
.IFNOCPSXLCCIAXI3WSTRB(noc_axi_fpd3_wstrb),
.IFNOCPSXLCCIAXI3WUSER(noc_axi_fpd3_wuser),
.IFNOCPSXLCCIAXI3WVALID(noc_axi_fpd3_wvalid),

.IFAXIPLPORT2MAXIGP2ARADDR(lpd_axi_pl_araddr),
.IFAXIPLPORT2MAXIGP2ARADDRCHK(lpd_axi_pl_araddrchk),
.IFAXIPLPORT2MAXIGP2ARBURST(lpd_axi_pl_arburst),
.IFAXIPLPORT2MAXIGP2ARCACHE(lpd_axi_pl_arcache),
.IFAXIPLPORT2MAXIGP2ARCTLCHK1(lpd_axi_pl_arctlchk0),
.IFAXIPLPORT2MAXIGP2ARCTLCHK2(lpd_axi_pl_arctlchk1),
.IFAXIPLPORT2MAXIGP2ARID(lpd_axi_pl_arid),
.IFAXIPLPORT2MAXIGP2ARIDCHK(lpd_axi_pl_aridchk),
.IFAXIPLPORT2MAXIGP2ARLEN(lpd_axi_pl_arlen),
.IFAXIPLPORT2MAXIGP2ARLENCHK(lpd_axi_pl_arlenchk),
.IFAXIPLPORT2MAXIGP2ARLOCK(lpd_axi_pl_arlock),
.IFAXIPLPORT2MAXIGP2ARPROT(lpd_axi_pl_arprot),
.IFAXIPLPORT2MAXIGP2ARQOS(lpd_axi_pl_arqos),
.IFAXIPLPORT2MAXIGP2ARREGION(lpd_axi_pl_arregion),
.IFAXIPLPORT2MAXIGP2ARSIZE(lpd_axi_pl_arsize),
.IFAXIPLPORT2MAXIGP2ARUSER(lpd_axi_pl_aruser),
.IFAXIPLPORT2MAXIGP2ARUSERCHK(lpd_axi_pl_aruserchk),
.IFAXIPLPORT2MAXIGP2ARVALID(lpd_axi_pl_arvalid),
.IFAXIPLPORT2MAXIGP2ARVALIDCHK(lpd_axi_pl_arvalidchk),
.IFAXIPLPORT2MAXIGP2AWADDR(lpd_axi_pl_awaddr),
.IFAXIPLPORT2MAXIGP2AWADDRCHK(lpd_axi_pl_awaddrchk),
.IFAXIPLPORT2MAXIGP2AWBURST(lpd_axi_pl_awburst),
.IFAXIPLPORT2MAXIGP2AWCACHE(lpd_axi_pl_awcache),
.IFAXIPLPORT2MAXIGP2AWCTLCHK1(lpd_axi_pl_awctlchk0),
.IFAXIPLPORT2MAXIGP2AWCTLCHK2(lpd_axi_pl_awctlchk1),
.IFAXIPLPORT2MAXIGP2AWID(lpd_axi_pl_awid),
.IFAXIPLPORT2MAXIGP2AWIDCHK(lpd_axi_pl_awidchk),
.IFAXIPLPORT2MAXIGP2AWLEN(lpd_axi_pl_awlen),
.IFAXIPLPORT2MAXIGP2AWLENCHK(lpd_axi_pl_awlenchk),
.IFAXIPLPORT2MAXIGP2AWLOCK(lpd_axi_pl_awlock),
.IFAXIPLPORT2MAXIGP2AWPROT(lpd_axi_pl_awprot),
.IFAXIPLPORT2MAXIGP2AWQOS(lpd_axi_pl_awqos),
.IFAXIPLPORT2MAXIGP2AWREGION(lpd_axi_pl_awregion),
.IFAXIPLPORT2MAXIGP2AWSIZE(lpd_axi_pl_awsize),
.IFAXIPLPORT2MAXIGP2AWUSER(lpd_axi_pl_awuser),
.IFAXIPLPORT2MAXIGP2AWUSERCHK(lpd_axi_pl_awuserchk),
.IFAXIPLPORT2MAXIGP2AWVALID(lpd_axi_pl_awvalid),
.IFAXIPLPORT2MAXIGP2AWVALIDCHK(lpd_axi_pl_awvalidchk),
.IFAXIPLPORT2MAXIGP2BREADY(lpd_axi_pl_bready),
.IFAXIPLPORT2MAXIGP2BREADYCHK(lpd_axi_pl_breadychk),
.IFAXIPLPORT2MAXIGP2RREADY(lpd_axi_pl_rready),
.IFAXIPLPORT2MAXIGP2RREADYCHK(lpd_axi_pl_rreadychk),
.IFAXIPLPORT2MAXIGP2WDATA(lpd_axi_pl_wdata),
.IFAXIPLPORT2MAXIGP2WDATACHK(lpd_axi_pl_wdatachk),
.IFAXIPLPORT2MAXIGP2WID(lpd_axi_pl_wid),
.IFAXIPLPORT2MAXIGP2WIDCHK(lpd_axi_pl_widchk),
.IFAXIPLPORT2MAXIGP2WLAST(lpd_axi_pl_wlast),
.IFAXIPLPORT2MAXIGP2WLASTCHK(lpd_axi_pl_wlastchk),
.IFAXIPLPORT2MAXIGP2WSTRB(lpd_axi_pl_wstrb),
.IFAXIPLPORT2MAXIGP2WSTRBCHK(lpd_axi_pl_wstrbchk),
.IFAXIPLPORT2MAXIGP2WUSER(lpd_axi_pl_wuser),
.IFAXIPLPORT2MAXIGP2WUSERCHK(lpd_axi_pl_wuserchk),
.IFAXIPLPORT2MAXIGP2WVALID(lpd_axi_pl_wvalid),
.IFAXIPLPORT2MAXIGP2WVALIDCHK(lpd_axi_pl_wvalidchk),
.IFAXIPLPORT2MAXIGP2ARREADY(lpd_axi_pl_arready),
.IFAXIPLPORT2MAXIGP2ARREADYCHK(lpd_axi_pl_arreadychk),
.IFAXIPLPORT2MAXIGP2AWREADY(lpd_axi_pl_awready),
.IFAXIPLPORT2MAXIGP2AWREADYCHK(lpd_axi_pl_awreadychk),
.IFAXIPLPORT2MAXIGP2BID(lpd_axi_pl_bid),
.IFAXIPLPORT2MAXIGP2BIDCHK(lpd_axi_pl_bidchk),
.IFAXIPLPORT2MAXIGP2BRESP(lpd_axi_pl_bresp),
.IFAXIPLPORT2MAXIGP2BRESPCHK(lpd_axi_pl_brespchk),
.IFAXIPLPORT2MAXIGP2BUSER(lpd_axi_pl_buser),
.IFAXIPLPORT2MAXIGP2BUSERCHK(lpd_axi_pl_buserchk),
.IFAXIPLPORT2MAXIGP2BVALID(lpd_axi_pl_bvalid),
.IFAXIPLPORT2MAXIGP2BVALIDCHK(lpd_axi_pl_bvalidchk),
.IFAXIPLPORT2MAXIGP2RDATA(lpd_axi_pl_rdata),
.IFAXIPLPORT2MAXIGP2RDATACHK(lpd_axi_pl_rdatachk),
.IFAXIPLPORT2MAXIGP2RID(lpd_axi_pl_rid),
.IFAXIPLPORT2MAXIGP2RIDCHK(lpd_axi_pl_ridchk),
.IFAXIPLPORT2MAXIGP2RLAST(lpd_axi_pl_rlast),
.IFAXIPLPORT2MAXIGP2RLASTCHK(lpd_axi_pl_rlastchk),
.IFAXIPLPORT2MAXIGP2RRESP(lpd_axi_pl_rresp),
.IFAXIPLPORT2MAXIGP2RRESPCHK(lpd_axi_pl_rrespchk),
.IFAXIPLPORT2MAXIGP2RUSER(lpd_axi_pl_ruser),
.IFAXIPLPORT2MAXIGP2RUSERCHK(lpd_axi_pl_ruserchk),
.IFAXIPLPORT2MAXIGP2RVALID(lpd_axi_pl_rvalid),
.IFAXIPLPORT2MAXIGP2RVALIDCHK(lpd_axi_pl_rvalidchk),
.IFAXIPLPORT2MAXIGP2WREADY(lpd_axi_pl_wready),
.IFAXIPLPORT2MAXIGP2WREADYCHK(lpd_axi_pl_wreadychk),
.MAXIGP2ACLK(lpd_axi_pl_aclk),

.IFPLAFIFM4AXISAXIGP4ARREADY(pl_axi_lpd_arready),
.IFPLAFIFM4AXISAXIGP4ARREADYCHK(pl_axi_lpd_arreadychk),
.IFPLAFIFM4AXISAXIGP4AWREADY(pl_axi_lpd_awready),
.IFPLAFIFM4AXISAXIGP4AWREADYCHK(pl_axi_lpd_awreadychk),
.IFPLAFIFM4AXISAXIGP4BID(pl_axi_lpd_bid),
.IFPLAFIFM4AXISAXIGP4BIDCHK(pl_axi_lpd_bidchk),
.IFPLAFIFM4AXISAXIGP4BRESP(pl_axi_lpd_bresp),
.IFPLAFIFM4AXISAXIGP4BRESPCHK(pl_axi_lpd_brespchk),
.IFPLAFIFM4AXISAXIGP4BUSER(pl_axi_lpd_buser),
.IFPLAFIFM4AXISAXIGP4BUSERCHK(pl_axi_lpd_buserchk),
.IFPLAFIFM4AXISAXIGP4BVALID(pl_axi_lpd_bvalid),
.IFPLAFIFM4AXISAXIGP4BVALIDCHK(pl_axi_lpd_bvalidchk),
.IFPLAFIFM4AXISAXIGP4RDATA(pl_axi_lpd_rdata),
.IFPLAFIFM4AXISAXIGP4RDATACHK(pl_axi_lpd_rdatachk),
.IFPLAFIFM4AXISAXIGP4RID(pl_axi_lpd_rid),
.IFPLAFIFM4AXISAXIGP4RIDCHK(pl_axi_lpd_ridchk),
.IFPLAFIFM4AXISAXIGP4RLAST(pl_axi_lpd_rlast),
.IFPLAFIFM4AXISAXIGP4RLASTCHK(pl_axi_lpd_rlastchk),
.IFPLAFIFM4AXISAXIGP4RRESP(pl_axi_lpd_rresp),
.IFPLAFIFM4AXISAXIGP4RRESPCHK(pl_axi_lpd_rrespchk),
.IFPLAFIFM4AXISAXIGP4RUSER(pl_axi_lpd_ruser),
.IFPLAFIFM4AXISAXIGP4RUSERCHK(pl_axi_lpd_ruserchk),
.IFPLAFIFM4AXISAXIGP4RVALID(pl_axi_lpd_rvalid),
.IFPLAFIFM4AXISAXIGP4RVALIDCHK(pl_axi_lpd_rvalidchk),
.IFPLAFIFM4AXISAXIGP4WREADY(pl_axi_lpd_wready),
.IFPLAFIFM4AXISAXIGP4WREADYCHK(pl_axi_lpd_wreadychk),
.SAXIGP4RACOUNT(pl_axi_lpd_racount),
.SAXIGP4RACOUNTCHK(pl_axi_lpd_racountchk),
.SAXIGP4RCOUNT(pl_axi_lpd_rcount),
.SAXIGP4RCOUNTCHK(pl_axi_lpd_rcountchk),
.SAXIGP4WACOUNT(pl_axi_lpd_wacount),
.SAXIGP4WACOUNTCHK(pl_axi_lpd_wacountchk),
.SAXIGP4WCOUNT(pl_axi_lpd_wcount),
.SAXIGP4WCOUNTCHK(pl_axi_lpd_wcountchk),
.IFPLAFIFM4AXISAXIGP4ARADDR(pl_axi_lpd_araddr),
.IFPLAFIFM4AXISAXIGP4ARADDRCHK(pl_axi_lpd_araddrchk),
.IFPLAFIFM4AXISAXIGP4ARBURST(pl_axi_lpd_arburst),
.IFPLAFIFM4AXISAXIGP4ARCACHE(pl_axi_lpd_arcache),
.IFPLAFIFM4AXISAXIGP4ARCTLCHK0(pl_axi_lpd_arctlchk0),
.IFPLAFIFM4AXISAXIGP4ARCTLCHK1(pl_axi_lpd_arctlchk1),
.IFPLAFIFM4AXISAXIGP4ARID(pl_axi_lpd_arid),
.IFPLAFIFM4AXISAXIGP4ARIDCHK(pl_axi_lpd_aridchk),
.IFPLAFIFM4AXISAXIGP4ARLEN(pl_axi_lpd_arlen),
.IFPLAFIFM4AXISAXIGP4ARLENCHK(pl_axi_lpd_arlenchk),
.IFPLAFIFM4AXISAXIGP4ARLOCK(pl_axi_lpd_arlock),
.IFPLAFIFM4AXISAXIGP4ARPROT(pl_axi_lpd_arprot),
.IFPLAFIFM4AXISAXIGP4ARQOS(pl_axi_lpd_arqos),
.IFPLAFIFM4AXISAXIGP4ARREGION(pl_axi_lpd_arregion),
.IFPLAFIFM4AXISAXIGP4ARSIZE(pl_axi_lpd_arsize),
.IFPLAFIFM4AXISAXIGP4ARUSER(pl_axi_lpd_aruser),
.IFPLAFIFM4AXISAXIGP4ARUSERCHK(pl_axi_lpd_aruserchk),
.IFPLAFIFM4AXISAXIGP4ARVALID(pl_axi_lpd_arvalid),
.IFPLAFIFM4AXISAXIGP4ARVALIDCHK(pl_axi_lpd_arvalidchk),
.IFPLAFIFM4AXISAXIGP4AWADDR(pl_axi_lpd_awaddr),
.IFPLAFIFM4AXISAXIGP4AWADDRCHK(pl_axi_lpd_awaddrchk),
.IFPLAFIFM4AXISAXIGP4AWBURST(pl_axi_lpd_awburst),
.IFPLAFIFM4AXISAXIGP4AWCACHE(pl_axi_lpd_awcache),
.IFPLAFIFM4AXISAXIGP4AWCTLCHK0(pl_axi_lpd_awctlchk0),
.IFPLAFIFM4AXISAXIGP4AWCTLCHK1(pl_axi_lpd_awctlchk1),
.IFPLAFIFM4AXISAXIGP4AWID(pl_axi_lpd_awid),
.IFPLAFIFM4AXISAXIGP4AWIDCHK(pl_axi_lpd_awidchk),
.IFPLAFIFM4AXISAXIGP4AWLEN(pl_axi_lpd_awlen),
.IFPLAFIFM4AXISAXIGP4AWLENCHK(pl_axi_lpd_awlenchk),
.IFPLAFIFM4AXISAXIGP4AWLOCK(pl_axi_lpd_awlock),
.IFPLAFIFM4AXISAXIGP4AWPROT(pl_axi_lpd_awprot),
.IFPLAFIFM4AXISAXIGP4AWQOS(pl_axi_lpd_awqos),
.IFPLAFIFM4AXISAXIGP4AWREGION(pl_axi_lpd_awregion),
.IFPLAFIFM4AXISAXIGP4AWSIZE(pl_axi_lpd_awsize),
.IFPLAFIFM4AXISAXIGP4AWUSER(pl_axi_lpd_awuser),
.IFPLAFIFM4AXISAXIGP4AWUSERCHK(pl_axi_lpd_awuserchk),
.IFPLAFIFM4AXISAXIGP4AWVALID(pl_axi_lpd_awvalid),
.IFPLAFIFM4AXISAXIGP4AWVALIDCHK(pl_axi_lpd_awvalidchk),
.IFPLAFIFM4AXISAXIGP4BREADY(pl_axi_lpd_bready),
.IFPLAFIFM4AXISAXIGP4BREADYCHK(pl_axi_lpd_breadychk),
.IFPLAFIFM4AXISAXIGP4RREADY(pl_axi_lpd_rready),
.IFPLAFIFM4AXISAXIGP4RREADYCHK(pl_axi_lpd_rreadychk),
.IFPLAFIFM4AXISAXIGP4WDATA(pl_axi_lpd_wdata),
.IFPLAFIFM4AXISAXIGP4WDATACHK(pl_axi_lpd_wdatachk),
.IFPLAFIFM4AXISAXIGP4WID(pl_axi_lpd_wid),
.IFPLAFIFM4AXISAXIGP4WIDCHK(pl_axi_lpd_widchk),
.IFPLAFIFM4AXISAXIGP4WLAST(pl_axi_lpd_wlast),
.IFPLAFIFM4AXISAXIGP4WLASTCHK(pl_axi_lpd_wlastchk),
.IFPLAFIFM4AXISAXIGP4WSTRB(pl_axi_lpd_wstrb),
.IFPLAFIFM4AXISAXIGP4WSTRBCHK(pl_axi_lpd_wstrbchk),
.IFPLAFIFM4AXISAXIGP4WUSER(pl_axi_lpd_wuser),
.IFPLAFIFM4AXISAXIGP4WUSERCHK(pl_axi_lpd_wuserchk),
.IFPLAFIFM4AXISAXIGP4WVALID(pl_axi_lpd_wvalid),
.IFPLAFIFM4AXISAXIGP4WVALIDCHK(pl_axi_lpd_wvalidchk),
.SAXIGP4AWAKEUPCHK(pl_axi_lpd_awakeupchk),
.SAXIGP4RCLK(pl_axi_lpd_rclk_temp),
.SAXIGP4WCLK(pl_axi_lpd_wclk_temp),

.IFAFIFS0PLAXIMAXIGP0ARADDR(fpd_axi_pl_araddr),
.IFAFIFS0PLAXIMAXIGP0ARADDRCHK(fpd_axi_pl_araddrchk),
.IFAFIFS0PLAXIMAXIGP0ARBURST(fpd_axi_pl_arburst),
.IFAFIFS0PLAXIMAXIGP0ARCACHE(fpd_axi_pl_arcache),
.IFAFIFS0PLAXIMAXIGP0ARCTLCHK0(fpd_axi_pl_arctlchk0),
.IFAFIFS0PLAXIMAXIGP0ARCTLCHK1(fpd_axi_pl_arctlchk1),
.IFAFIFS0PLAXIMAXIGP0ARID(fpd_axi_pl_arid),
.IFAFIFS0PLAXIMAXIGP0ARIDCHK(fpd_axi_pl_aridchk),
.IFAFIFS0PLAXIMAXIGP0ARLEN(fpd_axi_pl_arlen),
.IFAFIFS0PLAXIMAXIGP0ARLENCHK(fpd_axi_pl_arlenchk),
.IFAFIFS0PLAXIMAXIGP0ARLOCK(fpd_axi_pl_arlock),
.IFAFIFS0PLAXIMAXIGP0ARPROT(fpd_axi_pl_arprot),
.IFAFIFS0PLAXIMAXIGP0ARQOS(fpd_axi_pl_arqos),
.IFAFIFS0PLAXIMAXIGP0ARREGION(fpd_axi_pl_arregion),
.IFAFIFS0PLAXIMAXIGP0ARSIZE(fpd_axi_pl_arsize),
.IFAFIFS0PLAXIMAXIGP0ARUSER(fpd_axi_pl_aruser),
.IFAFIFS0PLAXIMAXIGP0ARUSERCHK(fpd_axi_pl_aruserchk),
.IFAFIFS0PLAXIMAXIGP0ARVALID(fpd_axi_pl_arvalid),
.IFAFIFS0PLAXIMAXIGP0ARVALIDCHK(fpd_axi_pl_arvalidchk),
.IFAFIFS0PLAXIMAXIGP0AWADDR(fpd_axi_pl_awaddr),
.IFAFIFS0PLAXIMAXIGP0AWADDRCHK(fpd_axi_pl_awaddrchk),
.IFAFIFS0PLAXIMAXIGP0AWBURST(fpd_axi_pl_awburst),
.IFAFIFS0PLAXIMAXIGP0AWCACHE(fpd_axi_pl_awcache),
.IFAFIFS0PLAXIMAXIGP0AWCTLCHK0(fpd_axi_pl_awctlchk0),
.IFAFIFS0PLAXIMAXIGP0AWCTLCHK1(fpd_axi_pl_awctlchk1),
.IFAFIFS0PLAXIMAXIGP0AWID(fpd_axi_pl_awid),
.IFAFIFS0PLAXIMAXIGP0AWIDCHK(fpd_axi_pl_awidchk),
.IFAFIFS0PLAXIMAXIGP0AWLEN(fpd_axi_pl_awlen),
.IFAFIFS0PLAXIMAXIGP0AWLENCHK(fpd_axi_pl_awlenchk),
.IFAFIFS0PLAXIMAXIGP0AWLOCK(fpd_axi_pl_awlock),
.IFAFIFS0PLAXIMAXIGP0AWPROT(fpd_axi_pl_awprot),
.IFAFIFS0PLAXIMAXIGP0AWQOS(fpd_axi_pl_awqos),
.IFAFIFS0PLAXIMAXIGP0AWREGION(fpd_axi_pl_awregion),
.IFAFIFS0PLAXIMAXIGP0AWSIZE(fpd_axi_pl_awsize),
.IFAFIFS0PLAXIMAXIGP0AWUSER(fpd_axi_pl_awuser),
.IFAFIFS0PLAXIMAXIGP0AWUSERCHK(fpd_axi_pl_awuserchk),
.IFAFIFS0PLAXIMAXIGP0AWVALID(fpd_axi_pl_awvalid),
.IFAFIFS0PLAXIMAXIGP0AWVALIDCHK(fpd_axi_pl_awvalidchk),
.IFAFIFS0PLAXIMAXIGP0BREADY(fpd_axi_pl_bready),
.IFAFIFS0PLAXIMAXIGP0BREADYCHK(fpd_axi_pl_breadychk),
.IFAFIFS0PLAXIMAXIGP0RREADY(fpd_axi_pl_rready),
.IFAFIFS0PLAXIMAXIGP0RREADYCHK(fpd_axi_pl_rreadychk),
.IFAFIFS0PLAXIMAXIGP0WDATA(fpd_axi_pl_wdata),
.IFAFIFS0PLAXIMAXIGP0WDATACHK(fpd_axi_pl_wdatachk),
.IFAFIFS0PLAXIMAXIGP0WID(fpd_axi_pl_wid),
.IFAFIFS0PLAXIMAXIGP0WIDCHK(fpd_axi_pl_widchk),
.IFAFIFS0PLAXIMAXIGP0WLAST(fpd_axi_pl_wlast),
.IFAFIFS0PLAXIMAXIGP0WLASTCHK(fpd_axi_pl_wlastchk),
.IFAFIFS0PLAXIMAXIGP0WSTRB(fpd_axi_pl_wstrb),
.IFAFIFS0PLAXIMAXIGP0WSTRBCHK(fpd_axi_pl_wstrbchk),
.IFAFIFS0PLAXIMAXIGP0WUSER(fpd_axi_pl_wuser),
.IFAFIFS0PLAXIMAXIGP0WUSERCHK(fpd_axi_pl_wuserchk),
.IFAFIFS0PLAXIMAXIGP0WVALID(fpd_axi_pl_wvalid),
.IFAFIFS0PLAXIMAXIGP0WVALIDCHK(fpd_axi_pl_wvalidchk),
.IFAFIFS0PLAXIMAXIGP0ARREADY(fpd_axi_pl_arready),
.IFAFIFS0PLAXIMAXIGP0ARREADYCHK(fpd_axi_pl_arreadychk),
.IFAFIFS0PLAXIMAXIGP0AWREADY(fpd_axi_pl_awready),
.IFAFIFS0PLAXIMAXIGP0AWREADYCHK(fpd_axi_pl_awreadychk),
.IFAFIFS0PLAXIMAXIGP0BID(fpd_axi_pl_bid),
.IFAFIFS0PLAXIMAXIGP0BIDCHK(fpd_axi_pl_bidchk),
.IFAFIFS0PLAXIMAXIGP0BRESP(fpd_axi_pl_bresp),
.IFAFIFS0PLAXIMAXIGP0BRESPCHK(fpd_axi_pl_brespchk),
.IFAFIFS0PLAXIMAXIGP0BUSER(fpd_axi_pl_buser),
.IFAFIFS0PLAXIMAXIGP0BUSERCHK(fpd_axi_pl_buserchk),
.IFAFIFS0PLAXIMAXIGP0BVALID(fpd_axi_pl_bvalid),
.IFAFIFS0PLAXIMAXIGP0BVALIDCHK(fpd_axi_pl_bvalidchk),
.IFAFIFS0PLAXIMAXIGP0RDATA(fpd_axi_pl_rdata),
.IFAFIFS0PLAXIMAXIGP0RDATACHK(fpd_axi_pl_rdatachk),
.IFAFIFS0PLAXIMAXIGP0RID(fpd_axi_pl_rid),
.IFAFIFS0PLAXIMAXIGP0RIDCHK(fpd_axi_pl_ridchk),
.IFAFIFS0PLAXIMAXIGP0RLAST(fpd_axi_pl_rlast),
.IFAFIFS0PLAXIMAXIGP0RLASTCHK(fpd_axi_pl_rlastchk),
.IFAFIFS0PLAXIMAXIGP0RRESP(fpd_axi_pl_rresp),
.IFAFIFS0PLAXIMAXIGP0RRESPCHK(fpd_axi_pl_rrespchk),
.IFAFIFS0PLAXIMAXIGP0RUSER(fpd_axi_pl_ruser),
.IFAFIFS0PLAXIMAXIGP0RUSERCHK(fpd_axi_pl_ruserchk),
.IFAFIFS0PLAXIMAXIGP0RVALID(fpd_axi_pl_rvalid),
.IFAFIFS0PLAXIMAXIGP0RVALIDCHK(fpd_axi_pl_rvalidchk),
.IFAFIFS0PLAXIMAXIGP0WREADY(fpd_axi_pl_wready),
.IFAFIFS0PLAXIMAXIGP0WREADYCHK(fpd_axi_pl_wreadychk),
.MAXIGP0ACLK(fpd_axi_pl_aclk),

.SAXIACPARREADY(pl_acp_apu_arready),
.SAXIACPARREADYCHK(pl_acp_apu_arreadychk),
.SAXIACPAWREADY(pl_acp_apu_awready),
.SAXIACPAWREADYCHK(pl_acp_apu_awreadychk),
.SAXIACPBID(pl_acp_apu_bid),
.SAXIACPBIDCHK(pl_acp_apu_bidchk),
.SAXIACPBRESP(pl_acp_apu_bresp),
.SAXIACPBRESPCHK(pl_acp_apu_brespchk),
.SAXIACPBVALID(pl_acp_apu_bvalid),
.SAXIACPBVALIDCHK(pl_acp_apu_bvalidchk),
.SAXIACPRDATA(pl_acp_apu_rdata),
.SAXIACPRDATACHK(pl_acp_apu_rdatachk),
.SAXIACPRID(pl_acp_apu_rid),
.SAXIACPRIDCHK(pl_acp_apu_ridchk),
.SAXIACPRLAST(pl_acp_apu_rlast),
.SAXIACPRLASTCHK(pl_acp_apu_rlastchk),
.SAXIACPRRESP(pl_acp_apu_rresp),
.SAXIACPRRESPCHK(pl_acp_apu_rrespchk),
.SAXIACPRVALID(pl_acp_apu_rvalid),
.SAXIACPRVALIDCHK(pl_acp_apu_rvalidchk),
.SAXIACPWREADY(pl_acp_apu_wready),
.SAXIACPWREADYCHK(pl_acp_apu_wreadychk),
.SAXIACPARADDR(pl_acp_apu_araddr),
.SAXIACPARADDRCHK(pl_acp_apu_araddrchk),
.SAXIACPARCACHE(pl_acp_apu_arcache),
.SAXIACPARCTLCHK0(pl_acp_apu_arctlchk0),
.SAXIACPARCTLCHK1(pl_acp_apu_arctlchk1),
.SAXIACPARCTLCHK2(pl_acp_apu_arctlchk2),
.SAXIACPARDOMAIN(pl_acp_apu_ardomain),
.SAXIACPARID(pl_acp_apu_arid),
.SAXIACPARIDCHK(pl_acp_apu_aridchk),
.SAXIACPARLEN(pl_acp_apu_arlen),
.SAXIACPARLENCHK(pl_acp_apu_arlenchk),
.SAXIACPARPROT(pl_acp_apu_arprot),
.SAXIACPARVALID(pl_acp_apu_arvalid),
.SAXIACPARVALIDCHK(pl_acp_apu_arvalidchk),
.SAXIACPAWADDR(pl_acp_apu_awaddr),
.SAXIACPAWADDRCHK(pl_acp_apu_awaddrchk),
.SAXIACPAWAKEUP(pl_acp_apu_awakeup),
.SAXIACPAWAKEUPCHK(pl_acp_apu_awakeupchk),
.SAXIACPAWCACHE(pl_acp_apu_awcache),
.SAXIACPAWCTLCHK0(pl_acp_apu_awctlchk0),
.SAXIACPAWCTLCHK1(pl_acp_apu_awctlchk1),
.SAXIACPAWCTLCHK2(pl_acp_apu_awctlchk2),
.SAXIACPAWDOMAIN(pl_acp_apu_awdomain),
.SAXIACPAWID(pl_acp_apu_awid),
.SAXIACPAWIDCHK(pl_acp_apu_awidchk),
.SAXIACPAWLEN(pl_acp_apu_awlen),
.SAXIACPAWLENCHK(pl_acp_apu_awlenchk),
.SAXIACPAWPROT(pl_acp_apu_awprot),
.SAXIACPAWSNOOP(pl_acp_apu_awsnoop),
.SAXIACPAWSTASHCHK(pl_acp_apu_awstashchk),
.SAXIACPAWSTASHLPID(pl_acp_apu_awstashlpid),
.SAXIACPAWSTASHLPIDEN(pl_acp_apu_awstashlpiden),
.SAXIACPAWVALID(pl_acp_apu_awvalid),
.SAXIACPAWVALIDCHK(pl_acp_apu_awvalidchk),
.SAXIACPBREADY(pl_acp_apu_bready),
.SAXIACPBREADYCHK(pl_acp_apu_breadychk),
.SAXIACPCLK(pl_acp_apu_aclk),
.SAXIACPRREADY(pl_acp_apu_rready),
.SAXIACPRREADYCHK(pl_acp_apu_rreadychk),
//.SAXIACPWAKEUP(pl_acp_apu_wakeup),
.SAXIACPWDATA(pl_acp_apu_wdata),
.SAXIACPWDATACHK(pl_acp_apu_wdatachk),
.SAXIACPWLAST(pl_acp_apu_wlast),
.SAXIACPWLASTCHK(pl_acp_apu_wlastchk),
.SAXIACPWSTRB(pl_acp_apu_wstrb),
.SAXIACPWSTRBCHK(pl_acp_apu_wstrbchk),
.SAXIACPWVALID(pl_acp_apu_wvalid),
.SAXIACPWVALIDCHK(pl_acp_apu_wvalidchk),
.IFPLAFIFM0ACE5LITESACE5LGP0ARREADY(pl_axi_fpd0_arready_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARREADYCHK(pl_axi_fpd0_arreadychk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWREADY(pl_axi_fpd0_awready_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWREADYCHK(pl_axi_fpd0_awreadychk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0BID(pl_axi_fpd0_bid_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0BIDCHK(pl_axi_fpd0_bidchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0BRESP(pl_axi_fpd0_bresp_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0BRESPCHK(pl_axi_fpd0_brespchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0BVALID(pl_axi_fpd0_bvalid_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0BVALIDCHK(pl_axi_fpd0_bvalidchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0RDATA(pl_axi_fpd0_rdata_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0RDATACHK(pl_axi_fpd0_rdatachk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0RID(pl_axi_fpd0_rid_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0RIDCHK(pl_axi_fpd0_ridchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0RLAST(pl_axi_fpd0_rlast_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0RLASTCHK(pl_axi_fpd0_rlastchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0RRESP(pl_axi_fpd0_rresp_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0RRESPCHK(pl_axi_fpd0_rrespchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0RVALID(pl_axi_fpd0_rvalid_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0RVALIDCHK(pl_axi_fpd0_rvalidchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0WREADY(pl_axi_fpd0_wready_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0WREADYCHK(pl_axi_fpd0_wreadychk_temp),
.SACE5LGP0RACOUNT(pl_axi_fpd0_racount_temp),
.SACE5LGP0RACOUNTCHK(pl_axi_fpd0_racountchk_temp),
.SACE5LGP0RCOUNT(pl_axi_fpd0_rcount_temp),
.SACE5LGP0RCOUNTCHK(pl_axi_fpd0_rcountchk_temp),
.SACE5LGP0WACOUNT(pl_axi_fpd0_wacount_temp),
.SACE5LGP0WACOUNTCHK(pl_axi_fpd0_wacountchk_temp),
.SACE5LGP0WCOUNT(pl_axi_fpd0_wcount_temp),
.SACE5LGP0WCOUNTCHK(pl_axi_fpd0_wcountchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARADDR(pl_axi_fpd0_araddr_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARADDRCHK(pl_axi_fpd0_araddrchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARBURST(pl_axi_fpd0_arburst_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARCACHE(pl_axi_fpd0_arcache_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARCTLCHK0(pl_axi_fpd0_arctlchk0_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARCTLCHK1(pl_axi_fpd0_arctlchk1_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARCTLCHK2(pl_axi_fpd0_arctlchk2_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARDOMAIN(pl_axi_fpd0_ardomain_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARID(pl_axi_fpd0_arid_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARIDCHK(pl_axi_fpd0_aridchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARLEN(pl_axi_fpd0_arlen_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARLENCHK(pl_axi_fpd0_arlenchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARLOCK(pl_axi_fpd0_arlock_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARPROT(pl_axi_fpd0_arprot_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARQOS(pl_axi_fpd0_arqos_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARSIZE(pl_axi_fpd0_arsize_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARSNOOP(pl_axi_fpd0_arsnoop_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARUSER(pl_axi_fpd0_aruser_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARUSERCHK(pl_axi_fpd0_aruserchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARVALID(pl_axi_fpd0_arvalid_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0ARVALIDCHK(pl_axi_fpd0_arvalidchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWADDR(pl_axi_fpd0_awaddr_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWADDRCHK(pl_axi_fpd0_awaddrchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWAKEUP(pl_axi_fpd0_awakeup_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWAKEUPCHK(pl_axi_fpd0_awakeupchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWBURST(pl_axi_fpd0_awburst_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWCACHE(pl_axi_fpd0_awcache_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWCTLCHK0(pl_axi_fpd0_awctlchk0_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWCTLCHK1(pl_axi_fpd0_awctlchk1_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWCTLCHK2(pl_axi_fpd0_awctlchk2_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWDOMAIN(pl_axi_fpd0_awdomain_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWID(pl_axi_fpd0_awid_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWIDCHK(pl_axi_fpd0_awidchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWLEN(pl_axi_fpd0_awlen_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWLENCHK(pl_axi_fpd0_awlenchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWLOCK(pl_axi_fpd0_awlock_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWPROT(pl_axi_fpd0_awprot_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWQOS(pl_axi_fpd0_awqos_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWSIZE(pl_axi_fpd0_awsize_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWSNOOP(pl_axi_fpd0_awsnoop_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWSTASHLPID(pl_axi_fpd0_awstashlpid_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWSTASHLPIDCHK(pl_axi_fpd0_awstashlpidchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWSTASHLPIDEN(pl_axi_fpd0_awstashlpiden_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWSTASHNID(pl_axi_fpd0_awstashnid_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWSTASHNIDCHK(pl_axi_fpd0_awstashnidchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWSTASHNIDEN(pl_axi_fpd0_awstashniden_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWUSER(pl_axi_fpd0_awuser_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWUSERCHK(pl_axi_fpd0_awuserchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWVALID(pl_axi_fpd0_awvalid_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0AWVALIDCHK(pl_axi_fpd0_awvalidchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0BREADY(pl_axi_fpd0_bready_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0BREADYCHK(pl_axi_fpd0_breadychk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0RREADY(pl_axi_fpd0_rready_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0RREADYCHK(pl_axi_fpd0_rreadychk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0WDATA(pl_axi_fpd0_wdata_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0WDATACHK(pl_axi_fpd0_wdatachk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0WLAST(pl_axi_fpd0_wlast_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0WLASTCHK(pl_axi_fpd0_wlastchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0WSTRB(pl_axi_fpd0_wstrb_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0WSTRBCHK(pl_axi_fpd0_wstrbchk_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0WVALID(pl_axi_fpd0_wvalid_temp),
.IFPLAFIFM0ACE5LITESACE5LGP0WVALIDCHK(pl_axi_fpd0_wvalidchk_temp),
.SACE5LGP0RCLK(pl_axi_fpd0_rclk_temp),
.SACE5LGP0WCLK(pl_axi_fpd0_wclk_temp),

.IFPLAFIFM1ACE5LITESACE5LGP1ARREADY(pl_axi_fpd1_arready_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARREADYCHK(pl_axi_fpd1_arreadychk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWREADY(pl_axi_fpd1_awready_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWREADYCHK(pl_axi_fpd1_awreadychk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1BID(pl_axi_fpd1_bid_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1BIDCHK(pl_axi_fpd1_bidchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1BRESP(pl_axi_fpd1_bresp_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1BRESPCHK(pl_axi_fpd1_brespchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1BVALID(pl_axi_fpd1_bvalid_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1BVALIDCHK(pl_axi_fpd1_bvalidchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1RDATA(pl_axi_fpd1_rdata_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1RDATACHK(pl_axi_fpd1_rdatachk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1RID(pl_axi_fpd1_rid_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1RIDCHK(pl_axi_fpd1_ridchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1RLAST(pl_axi_fpd1_rlast_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1RLASTCHK(pl_axi_fpd1_rlastchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1RRESP(pl_axi_fpd1_rresp_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1RRESPCHK(pl_axi_fpd1_rrespchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1RVALID(pl_axi_fpd1_rvalid_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1RVALIDCHK(pl_axi_fpd1_rvalidchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1WREADY(pl_axi_fpd1_wready_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1WREADYCHK(pl_axi_fpd1_wreadychk_temp),
.SACE5LGP1RACOUNT(pl_axi_fpd1_racount_temp),
.SACE5LGP1RACOUNTCHK(pl_axi_fpd1_racountchk_temp),
.SACE5LGP1RCOUNT(pl_axi_fpd1_rcount_temp),
.SACE5LGP1RCOUNTCHK(pl_axi_fpd1_rcountchk_temp),
.SACE5LGP1WACOUNT(pl_axi_fpd1_wacount_temp),
.SACE5LGP1WACOUNTCHK(pl_axi_fpd1_wacountchk_temp),
.SACE5LGP1WCOUNT(pl_axi_fpd1_wcount_temp),
.SACE5LGP1WCOUNTCHK(pl_axi_fpd1_wcountchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARADDR(pl_axi_fpd1_araddr_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARADDRCHK(pl_axi_fpd1_araddrchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARBURST(pl_axi_fpd1_arburst_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARCACHE(pl_axi_fpd1_arcache_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARCTLCHK0(pl_axi_fpd1_arctlchk0_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARCTLCHK1(pl_axi_fpd1_arctlchk1_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARCTLCHK2(pl_axi_fpd1_arctlchk2_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARDOMAIN(pl_axi_fpd1_ardomain_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARID(pl_axi_fpd1_arid_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARIDCHK(pl_axi_fpd1_aridchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARLEN(pl_axi_fpd1_arlen_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARLENCHK(pl_axi_fpd1_arlenchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARLOCK(pl_axi_fpd1_arlock_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARPROT(pl_axi_fpd1_arprot_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARQOS(pl_axi_fpd1_arqos_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARSIZE(pl_axi_fpd1_arsize_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARSNOOP(pl_axi_fpd1_arsnoop_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARUSER(pl_axi_fpd1_aruser_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARUSERCHK(pl_axi_fpd1_aruserchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARVALID(pl_axi_fpd1_arvalid_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1ARVALIDCHK(pl_axi_fpd1_arvalidchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWADDR(pl_axi_fpd1_awaddr_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWADDRCHK(pl_axi_fpd1_awaddrchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWAKEUP(pl_axi_fpd1_awakeup_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWAKEUPCHK(pl_axi_fpd1_awakeupchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWBURST(pl_axi_fpd1_awburst_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWCACHE(pl_axi_fpd1_awcache_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWCTLCHK0(pl_axi_fpd1_awctlchk0_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWCTLCHK1(pl_axi_fpd1_awctlchk1_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWCTLCHK2(pl_axi_fpd1_awctlchk2_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWDOMAIN(pl_axi_fpd1_awdomain_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWID(pl_axi_fpd1_awid_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWIDCHK(pl_axi_fpd1_awidchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWLEN(pl_axi_fpd1_awlen_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWLENCHK(pl_axi_fpd1_awlenchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWLOCK(pl_axi_fpd1_awlock_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWPROT(pl_axi_fpd1_awprot_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWQOS(pl_axi_fpd1_awqos_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWSIZE(pl_axi_fpd1_awsize_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWSNOOP(pl_axi_fpd1_awsnoop_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWSTASHLPID(pl_axi_fpd1_awstashlpid_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWSTASHLPIDCHK(pl_axi_fpd1_awstashlpidchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWSTASHLPIDEN(pl_axi_fpd1_awstashlpiden_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWSTASHNID(pl_axi_fpd1_awstashnid_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWSTASHNIDCHK(pl_axi_fpd1_awstashnidchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWSTASHNIDEN(pl_axi_fpd1_awstashniden_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWUSER(pl_axi_fpd1_awuser_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWUSERCHK(pl_axi_fpd1_awuserchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWVALID(pl_axi_fpd1_awvalid_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1AWVALIDCHK(pl_axi_fpd1_awvalidchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1BREADY(pl_axi_fpd1_bready_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1BREADYCHK(pl_axi_fpd1_breadychk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1RREADY(pl_axi_fpd1_rready_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1RREADYCHK(pl_axi_fpd1_rreadychk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1WDATA(pl_axi_fpd1_wdata_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1WDATACHK(pl_axi_fpd1_wdatachk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1WLAST(pl_axi_fpd1_wlast_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1WLASTCHK(pl_axi_fpd1_wlastchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1WSTRB(pl_axi_fpd1_wstrb_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1WSTRBCHK(pl_axi_fpd1_wstrbchk_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1WVALID(pl_axi_fpd1_wvalid_temp),
.IFPLAFIFM1ACE5LITESACE5LGP1WVALIDCHK(pl_axi_fpd1_wvalidchk_temp),
.SACE5LGP1RCLK(pl_axi_fpd1_rclk_temp),
.PMCPLIRQ(pmc_error_from_pl),
.HSMREFCLK(hsm_ref_clk),

.PMCPLGPI(pmc_pl_gpi),
.PLPMXWWDTCLK(pl_pmc_wwdt_clk),
.OSCRTCCLK(rtc_clk),
.SACE5LGP1WCLK(pl_axi_fpd1_wclk_temp)

,
.IFPLAFIFM2ACE5LITESACE5LGP2ARREADY(pl_axi_fpd2_arready_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARREADYCHK(pl_axi_fpd2_arreadychk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWREADY(pl_axi_fpd2_awready_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWREADYCHK(pl_axi_fpd2_awreadychk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2BID(pl_axi_fpd2_bid_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2BIDCHK(pl_axi_fpd2_bidchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2BRESP(pl_axi_fpd2_bresp_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2BRESPCHK(pl_axi_fpd2_brespchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2BVALID(pl_axi_fpd2_bvalid_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2BVALIDCHK(pl_axi_fpd2_bvalidchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2RDATA(pl_axi_fpd2_rdata_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2RDATACHK(pl_axi_fpd2_rdatachk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2RID(pl_axi_fpd2_rid_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2RIDCHK(pl_axi_fpd2_ridchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2RLAST(pl_axi_fpd2_rlast_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2RLASTCHK(pl_axi_fpd2_rlastchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2RRESP(pl_axi_fpd2_rresp_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2RRESPCHK(pl_axi_fpd2_rrespchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2RVALID(pl_axi_fpd2_rvalid_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2RVALIDCHK(pl_axi_fpd2_rvalidchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2WREADY(pl_axi_fpd2_wready_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2WREADYCHK(pl_axi_fpd2_wreadychk_temp),

.SACE5LGP2RACOUNT(pl_axi_fpd2_racount_temp),
.SACE5LGP2RACOUNTCHK(pl_axi_fpd2_racountchk_temp),
.SACE5LGP2RCOUNT(pl_axi_fpd2_rcount_temp),
.SACE5LGP2RCOUNTCHK(pl_axi_fpd2_rcountchk_temp),
.SACE5LGP2WACOUNT(pl_axi_fpd2_wacount_temp),
.SACE5LGP2WACOUNTCHK(pl_axi_fpd2_wacountchk_temp),
.SACE5LGP2WCOUNT(pl_axi_fpd2_wcount_temp),
.SACE5LGP2WCOUNTCHK(pl_axi_fpd2_wcountchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARADDR(pl_axi_fpd2_araddr_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARADDRCHK(pl_axi_fpd2_araddrchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARBURST(pl_axi_fpd2_arburst_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARCACHE(pl_axi_fpd2_arcache_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARCTLCHK0(pl_axi_fpd2_arctlchk0_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARCTLCHK1(pl_axi_fpd2_arctlchk1_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARCTLCHK2(pl_axi_fpd2_arctlchk2_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARDOMAIN(pl_axi_fpd2_ardomain_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARID(pl_axi_fpd2_arid_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARIDCHK(pl_axi_fpd2_aridchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARLEN(pl_axi_fpd2_arlen_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARLENCHK(pl_axi_fpd2_arlenchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARLOCK(pl_axi_fpd2_arlock_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARPROT(pl_axi_fpd2_arprot_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARQOS(pl_axi_fpd2_arqos_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARSIZE(pl_axi_fpd2_arsize_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARSNOOP(pl_axi_fpd2_arsnoop_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARUSER(pl_axi_fpd2_aruser_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARUSERCHK(pl_axi_fpd2_aruserchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARVALID(pl_axi_fpd2_arvalid_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2ARVALIDCHK(pl_axi_fpd2_arvalidchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWADDR(pl_axi_fpd2_awaddr_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWADDRCHK(pl_axi_fpd2_awaddrchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWAKEUP(pl_axi_fpd2_awakeup_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWAKEUPCHK(pl_axi_fpd2_awakeupchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWBURST(pl_axi_fpd2_awburst_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWCACHE(pl_axi_fpd2_awcache_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWCTLCHK0(pl_axi_fpd2_awctlchk0_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWCTLCHK1(pl_axi_fpd2_awctlchk1_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWCTLCHK2(pl_axi_fpd2_awctlchk2_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWDOMAIN(pl_axi_fpd2_awdomain_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWID(pl_axi_fpd2_awid_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWIDCHK(pl_axi_fpd2_awidchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWLEN(pl_axi_fpd2_awlen_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWLENCHK(pl_axi_fpd2_awlenchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWLOCK(pl_axi_fpd2_awlock_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWPROT(pl_axi_fpd2_awprot_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWQOS(pl_axi_fpd2_awqos_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWSIZE(pl_axi_fpd2_awsize_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWSNOOP(pl_axi_fpd2_awsnoop_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWSTASHLPID(pl_axi_fpd2_awstashlpid_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWSTASHLPIDCHK(pl_axi_fpd2_awstashlpidchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWSTASHLPIDEN(pl_axi_fpd2_awstashlpiden_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWSTASHNID(pl_axi_fpd2_awstashnid_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWSTASHNIDCHK(pl_axi_fpd2_awstashnidchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWSTASHNIDEN(pl_axi_fpd2_awstashniden_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWUSER(pl_axi_fpd2_awuser_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWUSERCHK(pl_axi_fpd2_awuserchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWVALID(pl_axi_fpd2_awvalid_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2AWVALIDCHK(pl_axi_fpd2_awvalidchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2BREADY(pl_axi_fpd2_bready_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2BREADYCHK(pl_axi_fpd2_breadychk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2RREADY(pl_axi_fpd2_rready_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2RREADYCHK(pl_axi_fpd2_rreadychk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2WDATA(pl_axi_fpd2_wdata_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2WDATACHK(pl_axi_fpd2_wdatachk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2WLAST(pl_axi_fpd2_wlast_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2WLASTCHK(pl_axi_fpd2_wlastchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2WSTRB(pl_axi_fpd2_wstrb_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2WSTRBCHK(pl_axi_fpd2_wstrbchk_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2WVALID(pl_axi_fpd2_wvalid_temp),
.IFPLAFIFM2ACE5LITESACE5LGP2WVALIDCHK(pl_axi_fpd2_wvalidchk_temp),
.SACE5LGP2RCLK(pl_axi_fpd2_rclk_temp),
.SACE5LGP2WCLK(pl_axi_fpd2_wclk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARREADY(pl_axi_fpd3_arready_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARREADYCHK(pl_axi_fpd3_arreadychk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWREADY(pl_axi_fpd3_awready_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWREADYCHK(pl_axi_fpd3_awreadychk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3BID(pl_axi_fpd3_bid_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3BIDCHK(pl_axi_fpd3_bidchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3BRESP(pl_axi_fpd3_bresp_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3BRESPCHK(pl_axi_fpd3_brespchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3BVALID(pl_axi_fpd3_bvalid_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3BVALIDCHK(pl_axi_fpd3_bvalidchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3RDATA(pl_axi_fpd3_rdata_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3RDATACHK(pl_axi_fpd3_rdatachk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3RID(pl_axi_fpd3_rid_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3RIDCHK(pl_axi_fpd3_ridchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3RLAST(pl_axi_fpd3_rlast_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3RLASTCHK(pl_axi_fpd3_rlastchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3RRESP(pl_axi_fpd3_rresp_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3RRESPCHK(pl_axi_fpd3_rrespchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3RVALID(pl_axi_fpd3_rvalid_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3RVALIDCHK(pl_axi_fpd3_rvalidchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3WREADY(pl_axi_fpd3_wready_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3WREADYCHK(pl_axi_fpd3_wreadychk_temp),
.SACE5LGP3RACOUNT(pl_axi_fpd3_racount_temp),
.SACE5LGP3RACOUNTCHK(pl_axi_fpd3_racountchk_temp),
.SACE5LGP3RCOUNT(pl_axi_fpd3_rcount_temp),
.SACE5LGP3RCOUNTCHK(pl_axi_fpd3_rcountchk_temp),
.SACE5LGP3WACOUNT(pl_axi_fpd3_wacount_temp),
.SACE5LGP3WACOUNTCHK(pl_axi_fpd3_wacountchk_temp),
.SACE5LGP3WCOUNT(pl_axi_fpd3_wcount_temp),
.SACE5LGP3WCOUNTCHK(pl_axi_fpd3_wcountchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARADDR(pl_axi_fpd3_araddr_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARADDRCHK(pl_axi_fpd3_araddrchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARBURST(pl_axi_fpd3_arburst_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARCACHE(pl_axi_fpd3_arcache_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARCTLCHK0(pl_axi_fpd3_arctlchk0_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARCTLCHK1(pl_axi_fpd3_arctlchk1_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARCTLCHK2(pl_axi_fpd3_arctlchk2_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARDOMAIN(pl_axi_fpd3_ardomain_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARID(pl_axi_fpd3_arid_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARIDCHK(pl_axi_fpd3_aridchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARLEN(pl_axi_fpd3_arlen_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARLENCHK(pl_axi_fpd3_arlenchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARLOCK(pl_axi_fpd3_arlock_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARPROT(pl_axi_fpd3_arprot_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARQOS(pl_axi_fpd3_arqos_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARSIZE(pl_axi_fpd3_arsize_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARSNOOP(pl_axi_fpd3_arsnoop_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARUSER(pl_axi_fpd3_aruser_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARUSERCHK(pl_axi_fpd3_aruserchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARVALID(pl_axi_fpd3_arvalid_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3ARVALIDCHK(pl_axi_fpd3_arvalidchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWADDR(pl_axi_fpd3_awaddr_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWADDRCHK(pl_axi_fpd3_awaddrchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWAKEUP(pl_axi_fpd3_awakeup_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWAKEUPCHK(pl_axi_fpd3_awakeupchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWBURST(pl_axi_fpd3_awburst_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWCACHE(pl_axi_fpd3_awcache_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWCTLCHK0(pl_axi_fpd3_awctlchk0_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWCTLCHK1(pl_axi_fpd3_awctlchk1_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWCTLCHK2(pl_axi_fpd3_awctlchk2_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWDOMAIN(pl_axi_fpd3_awdomain_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWID(pl_axi_fpd3_awid_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWIDCHK(pl_axi_fpd3_awidchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWLEN(pl_axi_fpd3_awlen_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWLENCHK(pl_axi_fpd3_awlenchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWLOCK(pl_axi_fpd3_awlock_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWPROT(pl_axi_fpd3_awprot_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWQOS(pl_axi_fpd3_awqos_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWSIZE(pl_axi_fpd3_awsize_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWSNOOP(pl_axi_fpd3_awsnoop_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWSTASHLPID(pl_axi_fpd3_awstashlpid_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWSTASHLPIDCHK(pl_axi_fpd3_awstashlpidchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWSTASHLPIDEN(pl_axi_fpd3_awstashlpiden_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWSTASHNID(pl_axi_fpd3_awstashnid_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWSTASHNIDCHK(pl_axi_fpd3_awstashnidchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWSTASHNIDEN(pl_axi_fpd3_awstashniden_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWUSER(pl_axi_fpd3_awuser_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWUSERCHK(pl_axi_fpd3_awuserchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWVALID(pl_axi_fpd3_awvalid_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3AWVALIDCHK(pl_axi_fpd3_awvalidchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3BREADY(pl_axi_fpd3_bready_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3BREADYCHK(pl_axi_fpd3_breadychk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3RREADY(pl_axi_fpd3_rready_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3RREADYCHK(pl_axi_fpd3_rreadychk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3WDATA(pl_axi_fpd3_wdata_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3WDATACHK(pl_axi_fpd3_wdatachk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3WLAST(pl_axi_fpd3_wlast_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3WLASTCHK(pl_axi_fpd3_wlastchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3WSTRB(pl_axi_fpd3_wstrb_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3WSTRBCHK(pl_axi_fpd3_wstrbchk_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3WVALID(pl_axi_fpd3_wvalid_temp),
.IFPLAFIFM3ACE5LITESACE5LGP3WVALIDCHK(pl_axi_fpd3_wvalidchk_temp),
.SACE5LGP3RCLK(pl_axi_fpd3_rclk_temp),
.SACE5LGP3WCLK(pl_axi_fpd3_wclk_temp),

.IFPLPSXCHICRSPFLIT(pl_chi_fpd_rxrspflit),
.IFPLPSXCHICRSPFLITCHK(pl_chi_fpd_rxrspflit_chk),
.IFPLPSXCHICRSPFLITPEND(pl_chi_fpd_rxrspflitpend),
.IFPLPSXCHICRSPFLITPENDCHK(pl_chi_fpd_rxrspflitpend_chk),
.IFPLPSXCHICRSPFLITV(pl_chi_fpd_rxrspflitv),
.IFPLPSXCHICRSPFLITVCHK(pl_chi_fpd_rxrspflitv_chk),
.IFPLPSXCHIMLINKACTIVEACK(pl_chi_fpd_txlinkactiveack),
.IFPLPSXCHIMLINKACTIVEACKCHK(pl_chi_fpd_txlinkactiveack_chk),
.IFPLPSXCHIRDATFLIT(pl_chi_fpd_rxdatflit),
.IFPLPSXCHIRDATFLITCHK(pl_chi_fpd_rxdatflit_chk),
.IFPLPSXCHIRDATFLITPEND(pl_chi_fpd_rxdatflitpend),
.IFPLPSXCHIRDATFLITPENDCHK(pl_chi_fpd_rxdatflitpend_chk),
.IFPLPSXCHIRDATFLITV(pl_chi_fpd_rxdatflitv),
.IFPLPSXCHIRDATFLITVCHK(pl_chi_fpd_rxdatflitv_chk),
.IFPLPSXCHIREQLCRDV(pl_chi_fpd_txreqlcrdv),
.IFPLPSXCHIREQLCRDVCHK(pl_chi_fpd_txreqlcrdv_chk),
.IFPLPSXCHISLINKACTIVEREQ(pl_chi_fpd_rxlinkactivereq),
.IFPLPSXCHISLINKACTIVEREQCHK(pl_chi_fpd_rxlinkactivereq_chk),
.IFPLPSXCHISNPFLIT(pl_chi_fpd_rxsnpflit),
.IFPLPSXCHISNPFLITCHK(pl_chi_fpd_rxsnpflit_chk),
.IFPLPSXCHISNPFLITPEND(pl_chi_fpd_rxsnpflitpend),
.IFPLPSXCHISNPFLITPENDCHK(pl_chi_fpd_rxsnpflitpend_chk),
.IFPLPSXCHISNPFLITV(pl_chi_fpd_rxsnpflitv),
.IFPLPSXCHISNPFLITVCHK(pl_chi_fpd_rxsnpflitv_chk),
.IFPLPSXCHISRSPLCRDV(pl_chi_fpd_txrsplcrdv),
.IFPLPSXCHISRSPLCRDVCHK(pl_chi_fpd_txrsplcrdv_chk),
.IFPLPSXCHISSACTIVE(pl_chi_fpd_rxsactive),
.IFPLPSXCHISSACTIVECHK(pl_chi_fpd_rxsactive_chk),
.IFPLPSXCHISYSCOACK(pl_chi_fpd_syscoack),
.IFPLPSXCHISYSCOACKCHK(pl_chi_fpd_syscoack_chk),
.IFPLPSXCHIWDATLCRDV(pl_chi_fpd_txdatlcrdv),
.IFPLPSXCHIWDATLCRDVCHK(pl_chi_fpd_txdatlcrdv_chk),
.IFPLPSXCHICRSPLCRDV(pl_chi_fpd_rxrsplcrdv),
.IFPLPSXCHICRSPLCRDVCHK(pl_chi_fpd_rxrsplcrdv_chk),
.IFPLPSXCHIMLINKACTIVEREQ(pl_chi_fpd_txlinkactivereq),
.IFPLPSXCHIMLINKACTIVEREQCHK(pl_chi_fpd_txlinkactivereq_chk),
.IFPLPSXCHIMSACTIVE(pl_chi_fpd_txsactive),
.IFPLPSXCHIMSACTIVECHK(pl_chi_fpd_txsactive_chk),
.IFPLPSXCHIRDATLCRDV(pl_chi_fpd_rxdatlcrdv),
.IFPLPSXCHIRDATLCRDVCHK(pl_chi_fpd_rxdatlcrdv_chk),
.IFPLPSXCHIREQFLIT(pl_chi_fpd_txreqflit),
.IFPLPSXCHIREQFLITCHK(pl_chi_fpd_txreqflit_chk),
.IFPLPSXCHIREQFLITPEND(pl_chi_fpd_txreqflitpend),
.IFPLPSXCHIREQFLITPENDCHK(pl_chi_fpd_txreqflitpend_chk),
.IFPLPSXCHIREQFLITV(pl_chi_fpd_txreqflitv),
.IFPLPSXCHIREQFLITVCHK(pl_chi_fpd_txreqflitv_chk),
.IFPLPSXCHISLINKACTIVEACK(pl_chi_fpd_rxlinkactiveack),
.IFPLPSXCHISLINKACTIVEACKCHK(pl_chi_fpd_rxlinkactiveack_chk),
.IFPLPSXCHISNPLCRDV(pl_chi_fpd_rxsnplcrdv),
.IFPLPSXCHISNPLCRDVCHK(pl_chi_fpd_rxsnplcrdv_chk),
.IFPLPSXCHISRSPFLIT(pl_chi_fpd_txrspflit),
.IFPLPSXCHISRSPFLITCHK(pl_chi_fpd_txrspflit_chk),
.IFPLPSXCHISRSPFLITPEND(pl_chi_fpd_txrspflitpend),
.IFPLPSXCHISRSPFLITPENDCHK(pl_chi_fpd_txrspflitpend_chk),
.IFPLPSXCHISRSPFLITV(pl_chi_fpd_txrspflitv),
.IFPLPSXCHISRSPFLITVCHK(pl_chi_fpd_txrspflitv_chk),
.IFPLPSXCHISYSCOREQ(pl_chi_fpd_syscoreq),
.IFPLPSXCHISYSCOREQCHK(pl_chi_fpd_syscoreq_chk),
.IFPLPSXCHIWDATFLIT(pl_chi_fpd_txdatflit),
.IFPLPSXCHIWDATFLITCHK(pl_chi_fpd_txdatflit_chk),
.IFPLPSXCHIWDATFLITPEND(pl_chi_fpd_txdatflitpend),
.IFPLPSXCHIWDATFLITPENDCHK(pl_chi_fpd_txdatflitpend_chk),
.IFPLPSXCHIWDATFLITV(pl_chi_fpd_txdatflitv),
.PLPSPLMMIDCT10MODECLK(pl_pspl_mmi_dc_t10mode_clk),
.PLPSPLMMIDCT10MODEI2SCLK( pl_pspl_mmi_dc_t10mode_i2sclk),
.PLPSPLMMIGEMTSUINCCTRL(pl_pspl_mmi_gem_tsu_inc_ctrl_temp),
.IFPLPSXCHIWDATFLITVCHK(pl_chi_fpd_txdatflitv_chk),
.PLPSXCHICLK(pl_chi_fpd_clk)

);



endmodule


