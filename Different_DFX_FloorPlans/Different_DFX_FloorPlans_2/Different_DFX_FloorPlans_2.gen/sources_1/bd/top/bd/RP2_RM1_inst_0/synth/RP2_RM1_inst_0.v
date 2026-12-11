//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
//Date        : Tue Nov 10 22:16:08 2026
//Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target RP2_RM1_inst_0.bd
//Design      : RP2_RM1_inst_0
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "RP2_RM1_inst_0,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=RP2_RM1_inst_0,x_ipVersion=1.00.a,x_ipLanguage=VERILOG}" *) (* HW_HANDOFF = "RP2_RM1_inst_0.hwdef" *) 
module RP2_RM1_inst_0
   (M00_INI_internoc,
    aclk0,
    core_ext_start,
    core_ext_stop,
    s_axi_aresetn);
  (* X_INTERFACE_INFO = "xilinx.com:interface:inimm:1.0 M00_INI INTERNOC" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M00_INI, ADDR_WIDTH 64, COMPUTED_STRATEGY driver, INI_STRATEGY driver" *) output [0:0]M00_INI_internoc;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK0, ASSOCIATED_RESET s_axi_aresetn, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input aclk0;
  input core_ext_start;
  input core_ext_stop;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.S_AXI_ARESETN RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.S_AXI_ARESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input s_axi_aresetn;

  wire [0:0]M00_INI_internoc;
  wire aclk0;
  wire [63:0]axi_traffic_gen_0_M_AXI_AWADDR;
  wire [1:0]axi_traffic_gen_0_M_AXI_AWBURST;
  wire [3:0]axi_traffic_gen_0_M_AXI_AWCACHE;
  wire [0:0]axi_traffic_gen_0_M_AXI_AWID;
  wire [7:0]axi_traffic_gen_0_M_AXI_AWLEN;
  wire [0:0]axi_traffic_gen_0_M_AXI_AWLOCK;
  wire [2:0]axi_traffic_gen_0_M_AXI_AWPROT;
  wire [3:0]axi_traffic_gen_0_M_AXI_AWQOS;
  wire [0:0]axi_traffic_gen_0_M_AXI_AWREADY;
  wire [2:0]axi_traffic_gen_0_M_AXI_AWSIZE;
  wire [7:0]axi_traffic_gen_0_M_AXI_AWUSER;
  wire axi_traffic_gen_0_M_AXI_AWVALID;
  wire [0:0]axi_traffic_gen_0_M_AXI_BID;
  wire axi_traffic_gen_0_M_AXI_BREADY;
  wire [1:0]axi_traffic_gen_0_M_AXI_BRESP;
  wire [0:0]axi_traffic_gen_0_M_AXI_BVALID;
  wire [31:0]axi_traffic_gen_0_M_AXI_WDATA;
  wire axi_traffic_gen_0_M_AXI_WLAST;
  wire [0:0]axi_traffic_gen_0_M_AXI_WREADY;
  wire [3:0]axi_traffic_gen_0_M_AXI_WSTRB;
  wire axi_traffic_gen_0_M_AXI_WVALID;
  wire core_ext_start;
  wire core_ext_stop;
  wire s_axi_aresetn;

  RP2_RM1_inst_0_axi_noc2_0_0 axi_noc2_0
       (.M00_INI_internoc(M00_INI_internoc),
        .S00_AXI_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .S00_AXI_arburst({1'b0,1'b1}),
        .S00_AXI_arcache({1'b0,1'b0,1'b1,1'b1}),
        .S00_AXI_arid(1'b0),
        .S00_AXI_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .S00_AXI_arlock(1'b0),
        .S00_AXI_arprot({1'b0,1'b0,1'b0}),
        .S00_AXI_arqos({1'b0,1'b0,1'b0,1'b0}),
        .S00_AXI_arregion({1'b0,1'b0,1'b0,1'b0}),
        .S00_AXI_arsize({1'b0,1'b1,1'b0}),
        .S00_AXI_arvalid(1'b0),
        .S00_AXI_awaddr(axi_traffic_gen_0_M_AXI_AWADDR),
        .S00_AXI_awburst(axi_traffic_gen_0_M_AXI_AWBURST),
        .S00_AXI_awcache(axi_traffic_gen_0_M_AXI_AWCACHE),
        .S00_AXI_awid(axi_traffic_gen_0_M_AXI_AWID),
        .S00_AXI_awlen(axi_traffic_gen_0_M_AXI_AWLEN),
        .S00_AXI_awlock(axi_traffic_gen_0_M_AXI_AWLOCK),
        .S00_AXI_awprot(axi_traffic_gen_0_M_AXI_AWPROT),
        .S00_AXI_awqos(axi_traffic_gen_0_M_AXI_AWQOS),
        .S00_AXI_awready(axi_traffic_gen_0_M_AXI_AWREADY),
        .S00_AXI_awregion({1'b0,1'b0,1'b0,1'b0}),
        .S00_AXI_awsize(axi_traffic_gen_0_M_AXI_AWSIZE),
        .S00_AXI_awuser(axi_traffic_gen_0_M_AXI_AWUSER),
        .S00_AXI_awvalid(axi_traffic_gen_0_M_AXI_AWVALID),
        .S00_AXI_bid(axi_traffic_gen_0_M_AXI_BID),
        .S00_AXI_bready(axi_traffic_gen_0_M_AXI_BREADY),
        .S00_AXI_bresp(axi_traffic_gen_0_M_AXI_BRESP),
        .S00_AXI_bvalid(axi_traffic_gen_0_M_AXI_BVALID),
        .S00_AXI_rready(1'b0),
        .S00_AXI_wdata(axi_traffic_gen_0_M_AXI_WDATA),
        .S00_AXI_wlast(axi_traffic_gen_0_M_AXI_WLAST),
        .S00_AXI_wready(axi_traffic_gen_0_M_AXI_WREADY),
        .S00_AXI_wstrb(axi_traffic_gen_0_M_AXI_WSTRB),
        .S00_AXI_wvalid(axi_traffic_gen_0_M_AXI_WVALID),
        .aclk0(aclk0));
  RP2_RM1_inst_0_axi_traffic_gen_0_0 axi_traffic_gen_0
       (.core_ext_start(core_ext_start),
        .core_ext_stop(core_ext_stop),
        .m_axi_awaddr(axi_traffic_gen_0_M_AXI_AWADDR),
        .m_axi_awburst(axi_traffic_gen_0_M_AXI_AWBURST),
        .m_axi_awcache(axi_traffic_gen_0_M_AXI_AWCACHE),
        .m_axi_awid(axi_traffic_gen_0_M_AXI_AWID),
        .m_axi_awlen(axi_traffic_gen_0_M_AXI_AWLEN),
        .m_axi_awlock(axi_traffic_gen_0_M_AXI_AWLOCK),
        .m_axi_awprot(axi_traffic_gen_0_M_AXI_AWPROT),
        .m_axi_awqos(axi_traffic_gen_0_M_AXI_AWQOS),
        .m_axi_awready(axi_traffic_gen_0_M_AXI_AWREADY),
        .m_axi_awsize(axi_traffic_gen_0_M_AXI_AWSIZE),
        .m_axi_awuser(axi_traffic_gen_0_M_AXI_AWUSER),
        .m_axi_awvalid(axi_traffic_gen_0_M_AXI_AWVALID),
        .m_axi_bid(axi_traffic_gen_0_M_AXI_BID),
        .m_axi_bready(axi_traffic_gen_0_M_AXI_BREADY),
        .m_axi_bresp(axi_traffic_gen_0_M_AXI_BRESP),
        .m_axi_bvalid(axi_traffic_gen_0_M_AXI_BVALID),
        .m_axi_wdata(axi_traffic_gen_0_M_AXI_WDATA),
        .m_axi_wlast(axi_traffic_gen_0_M_AXI_WLAST),
        .m_axi_wready(axi_traffic_gen_0_M_AXI_WREADY),
        .m_axi_wstrb(axi_traffic_gen_0_M_AXI_WSTRB),
        .m_axi_wvalid(axi_traffic_gen_0_M_AXI_WVALID),
        .s_axi_aclk(aclk0),
        .s_axi_aresetn(s_axi_aresetn));
endmodule
