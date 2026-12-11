//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
//Date        : Tue Dec  8 21:44:02 2026
//Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target RP1_RM1_inst_1.bd
//Design      : RP1_RM1_inst_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "RP1_RM1_inst_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=RP1_RM1_inst_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG}" *) (* HW_HANDOFF = "RP1_RM1_inst_1.hwdef" *) 
module RP1_RM1_inst_1
   (Q_0,
    S00_INI_0_internoc,
    aclk0_0,
    s_axi_aresetn_0);
  (* X_INTERFACE_INFO = "xilinx.com:signal:data:1.0 DATA.Q_0 DATA" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DATA.Q_0, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency bitwidth format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} DATA_WIDTH 16}" *) output [15:0]Q_0;
  (* X_INTERFACE_INFO = "xilinx.com:interface:inimm:1.0 S00_INI_0 INTERNOC" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_INI_0, ADDR_WIDTH 64, COMPUTED_STRATEGY load, INI_STRATEGY load" *) input [0:0]S00_INI_0_internoc;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ACLK0_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ACLK0_0, ASSOCIATED_RESET s_axi_aresetn_0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input aclk0_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.S_AXI_ARESETN_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.S_AXI_ARESETN_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input s_axi_aresetn_0;

  wire [15:0]Q_0;
  wire [0:0]S00_INI_0_internoc;
  wire aclk0_0;
  wire [1:0]axi_gpio_0_gpio_io_o;
  wire [63:0]axi_noc2_0_M00_AXI_ARADDR;
  wire [1:0]axi_noc2_0_M00_AXI_ARBURST;
  wire [3:0]axi_noc2_0_M00_AXI_ARCACHE;
  wire [1:0]axi_noc2_0_M00_AXI_ARID;
  wire [7:0]axi_noc2_0_M00_AXI_ARLEN;
  wire [0:0]axi_noc2_0_M00_AXI_ARLOCK;
  wire [2:0]axi_noc2_0_M00_AXI_ARPROT;
  wire [3:0]axi_noc2_0_M00_AXI_ARQOS;
  wire axi_noc2_0_M00_AXI_ARREADY;
  wire [2:0]axi_noc2_0_M00_AXI_ARSIZE;
  wire [17:0]axi_noc2_0_M00_AXI_ARUSER;
  wire [0:0]axi_noc2_0_M00_AXI_ARVALID;
  wire [63:0]axi_noc2_0_M00_AXI_AWADDR;
  wire [1:0]axi_noc2_0_M00_AXI_AWBURST;
  wire [3:0]axi_noc2_0_M00_AXI_AWCACHE;
  wire [1:0]axi_noc2_0_M00_AXI_AWID;
  wire [7:0]axi_noc2_0_M00_AXI_AWLEN;
  wire [0:0]axi_noc2_0_M00_AXI_AWLOCK;
  wire [2:0]axi_noc2_0_M00_AXI_AWPROT;
  wire [3:0]axi_noc2_0_M00_AXI_AWQOS;
  wire axi_noc2_0_M00_AXI_AWREADY;
  wire [2:0]axi_noc2_0_M00_AXI_AWSIZE;
  wire [17:0]axi_noc2_0_M00_AXI_AWUSER;
  wire [0:0]axi_noc2_0_M00_AXI_AWVALID;
  wire [1:0]axi_noc2_0_M00_AXI_BID;
  wire [0:0]axi_noc2_0_M00_AXI_BREADY;
  wire [1:0]axi_noc2_0_M00_AXI_BRESP;
  wire axi_noc2_0_M00_AXI_BVALID;
  wire [31:0]axi_noc2_0_M00_AXI_RDATA;
  wire [1:0]axi_noc2_0_M00_AXI_RID;
  wire axi_noc2_0_M00_AXI_RLAST;
  wire [0:0]axi_noc2_0_M00_AXI_RREADY;
  wire [1:0]axi_noc2_0_M00_AXI_RRESP;
  wire axi_noc2_0_M00_AXI_RVALID;
  wire [31:0]axi_noc2_0_M00_AXI_WDATA;
  wire [0:0]axi_noc2_0_M00_AXI_WLAST;
  wire axi_noc2_0_M00_AXI_WREADY;
  wire [3:0]axi_noc2_0_M00_AXI_WSTRB;
  wire [0:0]axi_noc2_0_M00_AXI_WVALID;
  wire [0:0]ilslice_0_Dout;
  wire [0:0]ilslice_1_Dout;
  wire s_axi_aresetn_0;
  wire [8:0]smartconnect_0_M00_AXI_ARADDR;
  wire smartconnect_0_M00_AXI_ARREADY;
  wire smartconnect_0_M00_AXI_ARVALID;
  wire [8:0]smartconnect_0_M00_AXI_AWADDR;
  wire smartconnect_0_M00_AXI_AWREADY;
  wire smartconnect_0_M00_AXI_AWVALID;
  wire smartconnect_0_M00_AXI_BREADY;
  wire [1:0]smartconnect_0_M00_AXI_BRESP;
  wire smartconnect_0_M00_AXI_BVALID;
  wire [31:0]smartconnect_0_M00_AXI_RDATA;
  wire smartconnect_0_M00_AXI_RREADY;
  wire [1:0]smartconnect_0_M00_AXI_RRESP;
  wire smartconnect_0_M00_AXI_RVALID;
  wire [31:0]smartconnect_0_M00_AXI_WDATA;
  wire smartconnect_0_M00_AXI_WREADY;
  wire [3:0]smartconnect_0_M00_AXI_WSTRB;
  wire smartconnect_0_M00_AXI_WVALID;

  RP1_RM1_inst_1_axi_gpio_0_0 axi_gpio_0
       (.gpio_io_o(axi_gpio_0_gpio_io_o),
        .s_axi_aclk(aclk0_0),
        .s_axi_araddr(smartconnect_0_M00_AXI_ARADDR),
        .s_axi_aresetn(s_axi_aresetn_0),
        .s_axi_arready(smartconnect_0_M00_AXI_ARREADY),
        .s_axi_arvalid(smartconnect_0_M00_AXI_ARVALID),
        .s_axi_awaddr(smartconnect_0_M00_AXI_AWADDR),
        .s_axi_awready(smartconnect_0_M00_AXI_AWREADY),
        .s_axi_awvalid(smartconnect_0_M00_AXI_AWVALID),
        .s_axi_bready(smartconnect_0_M00_AXI_BREADY),
        .s_axi_bresp(smartconnect_0_M00_AXI_BRESP),
        .s_axi_bvalid(smartconnect_0_M00_AXI_BVALID),
        .s_axi_rdata(smartconnect_0_M00_AXI_RDATA),
        .s_axi_rready(smartconnect_0_M00_AXI_RREADY),
        .s_axi_rresp(smartconnect_0_M00_AXI_RRESP),
        .s_axi_rvalid(smartconnect_0_M00_AXI_RVALID),
        .s_axi_wdata(smartconnect_0_M00_AXI_WDATA),
        .s_axi_wready(smartconnect_0_M00_AXI_WREADY),
        .s_axi_wstrb(smartconnect_0_M00_AXI_WSTRB),
        .s_axi_wvalid(smartconnect_0_M00_AXI_WVALID));
  RP1_RM1_inst_1_axi_noc2_0_0 axi_noc2_0
       (.M00_AXI_araddr(axi_noc2_0_M00_AXI_ARADDR),
        .M00_AXI_arburst(axi_noc2_0_M00_AXI_ARBURST),
        .M00_AXI_arcache(axi_noc2_0_M00_AXI_ARCACHE),
        .M00_AXI_arid(axi_noc2_0_M00_AXI_ARID),
        .M00_AXI_arlen(axi_noc2_0_M00_AXI_ARLEN),
        .M00_AXI_arlock(axi_noc2_0_M00_AXI_ARLOCK),
        .M00_AXI_arprot(axi_noc2_0_M00_AXI_ARPROT),
        .M00_AXI_arqos(axi_noc2_0_M00_AXI_ARQOS),
        .M00_AXI_arready(axi_noc2_0_M00_AXI_ARREADY),
        .M00_AXI_arsize(axi_noc2_0_M00_AXI_ARSIZE),
        .M00_AXI_aruser(axi_noc2_0_M00_AXI_ARUSER),
        .M00_AXI_arvalid(axi_noc2_0_M00_AXI_ARVALID),
        .M00_AXI_awaddr(axi_noc2_0_M00_AXI_AWADDR),
        .M00_AXI_awburst(axi_noc2_0_M00_AXI_AWBURST),
        .M00_AXI_awcache(axi_noc2_0_M00_AXI_AWCACHE),
        .M00_AXI_awid(axi_noc2_0_M00_AXI_AWID),
        .M00_AXI_awlen(axi_noc2_0_M00_AXI_AWLEN),
        .M00_AXI_awlock(axi_noc2_0_M00_AXI_AWLOCK),
        .M00_AXI_awprot(axi_noc2_0_M00_AXI_AWPROT),
        .M00_AXI_awqos(axi_noc2_0_M00_AXI_AWQOS),
        .M00_AXI_awready(axi_noc2_0_M00_AXI_AWREADY),
        .M00_AXI_awsize(axi_noc2_0_M00_AXI_AWSIZE),
        .M00_AXI_awuser(axi_noc2_0_M00_AXI_AWUSER),
        .M00_AXI_awvalid(axi_noc2_0_M00_AXI_AWVALID),
        .M00_AXI_bid(axi_noc2_0_M00_AXI_BID),
        .M00_AXI_bready(axi_noc2_0_M00_AXI_BREADY),
        .M00_AXI_bresp(axi_noc2_0_M00_AXI_BRESP),
        .M00_AXI_bvalid(axi_noc2_0_M00_AXI_BVALID),
        .M00_AXI_rdata(axi_noc2_0_M00_AXI_RDATA),
        .M00_AXI_rid(axi_noc2_0_M00_AXI_RID),
        .M00_AXI_rlast(axi_noc2_0_M00_AXI_RLAST),
        .M00_AXI_rready(axi_noc2_0_M00_AXI_RREADY),
        .M00_AXI_rresp(axi_noc2_0_M00_AXI_RRESP),
        .M00_AXI_rvalid(axi_noc2_0_M00_AXI_RVALID),
        .M00_AXI_wdata(axi_noc2_0_M00_AXI_WDATA),
        .M00_AXI_wlast(axi_noc2_0_M00_AXI_WLAST),
        .M00_AXI_wready(axi_noc2_0_M00_AXI_WREADY),
        .M00_AXI_wstrb(axi_noc2_0_M00_AXI_WSTRB),
        .M00_AXI_wvalid(axi_noc2_0_M00_AXI_WVALID),
        .S00_INI_internoc(S00_INI_0_internoc),
        .aclk0(aclk0_0));
  RP1_RM1_inst_1_c_counter_binary_0_0 c_counter_binary_0
       (.CE(ilslice_0_Dout),
        .CLK(aclk0_0),
        .Q(Q_0),
        .SCLR(ilslice_1_Dout));
  assign ilslice_0_Dout = axi_gpio_0_gpio_io_o[0:0];
  assign ilslice_1_Dout = axi_gpio_0_gpio_io_o[1:1];
  RP1_RM1_inst_1_smartconnect_0_0 smartconnect_0
       (.M00_AXI_araddr(smartconnect_0_M00_AXI_ARADDR),
        .M00_AXI_arready(smartconnect_0_M00_AXI_ARREADY),
        .M00_AXI_arvalid(smartconnect_0_M00_AXI_ARVALID),
        .M00_AXI_awaddr(smartconnect_0_M00_AXI_AWADDR),
        .M00_AXI_awready(smartconnect_0_M00_AXI_AWREADY),
        .M00_AXI_awvalid(smartconnect_0_M00_AXI_AWVALID),
        .M00_AXI_bready(smartconnect_0_M00_AXI_BREADY),
        .M00_AXI_bresp(smartconnect_0_M00_AXI_BRESP),
        .M00_AXI_bvalid(smartconnect_0_M00_AXI_BVALID),
        .M00_AXI_rdata(smartconnect_0_M00_AXI_RDATA),
        .M00_AXI_rready(smartconnect_0_M00_AXI_RREADY),
        .M00_AXI_rresp(smartconnect_0_M00_AXI_RRESP),
        .M00_AXI_rvalid(smartconnect_0_M00_AXI_RVALID),
        .M00_AXI_wdata(smartconnect_0_M00_AXI_WDATA),
        .M00_AXI_wready(smartconnect_0_M00_AXI_WREADY),
        .M00_AXI_wstrb(smartconnect_0_M00_AXI_WSTRB),
        .M00_AXI_wvalid(smartconnect_0_M00_AXI_WVALID),
        .S00_AXI_araddr(axi_noc2_0_M00_AXI_ARADDR),
        .S00_AXI_arburst(axi_noc2_0_M00_AXI_ARBURST),
        .S00_AXI_arcache(axi_noc2_0_M00_AXI_ARCACHE),
        .S00_AXI_arid(axi_noc2_0_M00_AXI_ARID),
        .S00_AXI_arlen(axi_noc2_0_M00_AXI_ARLEN),
        .S00_AXI_arlock(axi_noc2_0_M00_AXI_ARLOCK),
        .S00_AXI_arprot(axi_noc2_0_M00_AXI_ARPROT),
        .S00_AXI_arqos(axi_noc2_0_M00_AXI_ARQOS),
        .S00_AXI_arready(axi_noc2_0_M00_AXI_ARREADY),
        .S00_AXI_arsize(axi_noc2_0_M00_AXI_ARSIZE),
        .S00_AXI_aruser(axi_noc2_0_M00_AXI_ARUSER),
        .S00_AXI_arvalid(axi_noc2_0_M00_AXI_ARVALID),
        .S00_AXI_awaddr(axi_noc2_0_M00_AXI_AWADDR),
        .S00_AXI_awburst(axi_noc2_0_M00_AXI_AWBURST),
        .S00_AXI_awcache(axi_noc2_0_M00_AXI_AWCACHE),
        .S00_AXI_awid(axi_noc2_0_M00_AXI_AWID),
        .S00_AXI_awlen(axi_noc2_0_M00_AXI_AWLEN),
        .S00_AXI_awlock(axi_noc2_0_M00_AXI_AWLOCK),
        .S00_AXI_awprot(axi_noc2_0_M00_AXI_AWPROT),
        .S00_AXI_awqos(axi_noc2_0_M00_AXI_AWQOS),
        .S00_AXI_awready(axi_noc2_0_M00_AXI_AWREADY),
        .S00_AXI_awsize(axi_noc2_0_M00_AXI_AWSIZE),
        .S00_AXI_awuser(axi_noc2_0_M00_AXI_AWUSER),
        .S00_AXI_awvalid(axi_noc2_0_M00_AXI_AWVALID),
        .S00_AXI_bid(axi_noc2_0_M00_AXI_BID),
        .S00_AXI_bready(axi_noc2_0_M00_AXI_BREADY),
        .S00_AXI_bresp(axi_noc2_0_M00_AXI_BRESP),
        .S00_AXI_bvalid(axi_noc2_0_M00_AXI_BVALID),
        .S00_AXI_rdata(axi_noc2_0_M00_AXI_RDATA),
        .S00_AXI_rid(axi_noc2_0_M00_AXI_RID),
        .S00_AXI_rlast(axi_noc2_0_M00_AXI_RLAST),
        .S00_AXI_rready(axi_noc2_0_M00_AXI_RREADY),
        .S00_AXI_rresp(axi_noc2_0_M00_AXI_RRESP),
        .S00_AXI_rvalid(axi_noc2_0_M00_AXI_RVALID),
        .S00_AXI_wdata(axi_noc2_0_M00_AXI_WDATA),
        .S00_AXI_wlast(axi_noc2_0_M00_AXI_WLAST),
        .S00_AXI_wready(axi_noc2_0_M00_AXI_WREADY),
        .S00_AXI_wstrb(axi_noc2_0_M00_AXI_WSTRB),
        .S00_AXI_wvalid(axi_noc2_0_M00_AXI_WVALID),
        .aclk(aclk0_0),
        .aresetn(s_axi_aresetn_0));
endmodule
