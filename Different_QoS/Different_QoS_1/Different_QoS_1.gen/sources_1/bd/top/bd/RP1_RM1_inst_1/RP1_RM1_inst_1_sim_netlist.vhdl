-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
-- Date        : Tue Dec  8 21:55:46 2026
-- Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
-- Command     : write_vhdl -force -mode funcsim
--               /group/bcapps/hvankaya/TDL-39039/Different_QoS/Different_QoS_1/Different_QoS_1.gen/sources_1/bd/top/bd/RP1_RM1_inst_1/RP1_RM1_inst_1_sim_netlist.vhdl
-- Design      : RP1_RM1_inst_1
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc2ve3858-ssva2112-2MP-e-S
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity RP1_RM1_inst_1 is
  port (
    Q_0 : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_INI_0_internoc : in STD_LOGIC_VECTOR ( 0 to 0 );
    aclk0_0 : in STD_LOGIC;
    s_axi_aresetn_0 : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of RP1_RM1_inst_1 : entity is true;
  attribute \DesignAttr:segmented_configuration\ : boolean;
  attribute \DesignAttr:segmented_configuration\ of RP1_RM1_inst_1 : entity is std.standard.true;
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of RP1_RM1_inst_1 : entity is "RP1_RM1_inst_1.hwdef";
end RP1_RM1_inst_1;

architecture STRUCTURE of RP1_RM1_inst_1 is
  component RP1_RM1_inst_1_axi_gpio_0_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 8 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 8 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    gpio_io_o : out STD_LOGIC_VECTOR ( 1 downto 0 )
  );
  end component RP1_RM1_inst_1_axi_gpio_0_0;
  component RP1_RM1_inst_1_axi_noc2_0_0 is
  port (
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
  end component RP1_RM1_inst_1_axi_noc2_0_0;
  component RP1_RM1_inst_1_c_counter_binary_0_0 is
  port (
    CLK : in STD_LOGIC;
    CE : in STD_LOGIC;
    SCLR : in STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  end component RP1_RM1_inst_1_c_counter_binary_0_0;
  component RP1_RM1_inst_1_smartconnect_0_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    S00_AXI_awid : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S00_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S00_AXI_awvalid : in STD_LOGIC;
    S00_AXI_awready : out STD_LOGIC;
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_wlast : in STD_LOGIC;
    S00_AXI_wvalid : in STD_LOGIC;
    S00_AXI_wready : out STD_LOGIC;
    S00_AXI_bid : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC;
    S00_AXI_bready : in STD_LOGIC;
    S00_AXI_arid : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S00_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S00_AXI_arvalid : in STD_LOGIC;
    S00_AXI_arready : out STD_LOGIC;
    S00_AXI_rid : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rlast : out STD_LOGIC;
    S00_AXI_rvalid : out STD_LOGIC;
    S00_AXI_rready : in STD_LOGIC;
    M00_AXI_awaddr : out STD_LOGIC_VECTOR ( 8 downto 0 );
    M00_AXI_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_awvalid : out STD_LOGIC;
    M00_AXI_awready : in STD_LOGIC;
    M00_AXI_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    M00_AXI_wvalid : out STD_LOGIC;
    M00_AXI_wready : in STD_LOGIC;
    M00_AXI_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_bvalid : in STD_LOGIC;
    M00_AXI_bready : out STD_LOGIC;
    M00_AXI_araddr : out STD_LOGIC_VECTOR ( 8 downto 0 );
    M00_AXI_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    M00_AXI_arvalid : out STD_LOGIC;
    M00_AXI_arready : in STD_LOGIC;
    M00_AXI_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    M00_AXI_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    M00_AXI_rvalid : in STD_LOGIC;
    M00_AXI_rready : out STD_LOGIC
  );
  end component RP1_RM1_inst_1_smartconnect_0_0;
  signal axi_gpio_0_gpio_io_o : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_noc2_0_M00_AXI_ARADDR : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal axi_noc2_0_M00_AXI_ARBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_noc2_0_M00_AXI_ARCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_noc2_0_M00_AXI_ARID : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_noc2_0_M00_AXI_ARLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal axi_noc2_0_M00_AXI_ARLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_noc2_0_M00_AXI_ARPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_noc2_0_M00_AXI_ARQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_noc2_0_M00_AXI_ARREADY : STD_LOGIC;
  signal axi_noc2_0_M00_AXI_ARSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_noc2_0_M00_AXI_ARUSER : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal axi_noc2_0_M00_AXI_ARVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_noc2_0_M00_AXI_AWADDR : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal axi_noc2_0_M00_AXI_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_noc2_0_M00_AXI_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_noc2_0_M00_AXI_AWID : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_noc2_0_M00_AXI_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal axi_noc2_0_M00_AXI_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_noc2_0_M00_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_noc2_0_M00_AXI_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_noc2_0_M00_AXI_AWREADY : STD_LOGIC;
  signal axi_noc2_0_M00_AXI_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_noc2_0_M00_AXI_AWUSER : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal axi_noc2_0_M00_AXI_AWVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_noc2_0_M00_AXI_BID : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_noc2_0_M00_AXI_BREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_noc2_0_M00_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_noc2_0_M00_AXI_BVALID : STD_LOGIC;
  signal axi_noc2_0_M00_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_noc2_0_M00_AXI_RID : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_noc2_0_M00_AXI_RLAST : STD_LOGIC;
  signal axi_noc2_0_M00_AXI_RREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_noc2_0_M00_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_noc2_0_M00_AXI_RVALID : STD_LOGIC;
  signal axi_noc2_0_M00_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_noc2_0_M00_AXI_WLAST : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_noc2_0_M00_AXI_WREADY : STD_LOGIC;
  signal axi_noc2_0_M00_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_noc2_0_M00_AXI_WVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal smartconnect_0_M00_AXI_ARADDR : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal smartconnect_0_M00_AXI_ARREADY : STD_LOGIC;
  signal smartconnect_0_M00_AXI_ARVALID : STD_LOGIC;
  signal smartconnect_0_M00_AXI_AWADDR : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal smartconnect_0_M00_AXI_AWREADY : STD_LOGIC;
  signal smartconnect_0_M00_AXI_AWVALID : STD_LOGIC;
  signal smartconnect_0_M00_AXI_BREADY : STD_LOGIC;
  signal smartconnect_0_M00_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal smartconnect_0_M00_AXI_BVALID : STD_LOGIC;
  signal smartconnect_0_M00_AXI_RDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal smartconnect_0_M00_AXI_RREADY : STD_LOGIC;
  signal smartconnect_0_M00_AXI_RRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal smartconnect_0_M00_AXI_RVALID : STD_LOGIC;
  signal smartconnect_0_M00_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal smartconnect_0_M00_AXI_WREADY : STD_LOGIC;
  signal smartconnect_0_M00_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal smartconnect_0_M00_AXI_WVALID : STD_LOGIC;
  signal NLW_axi_noc2_0_M00_AXI_arregion_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_axi_noc2_0_M00_AXI_awregion_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_smartconnect_0_M00_AXI_arprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal NLW_smartconnect_0_M00_AXI_awprot_UNCONNECTED : STD_LOGIC_VECTOR ( 2 downto 0 );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of axi_gpio_0 : label is "RP1_RM1_inst_1_axi_gpio_0_0,axi_gpio,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of axi_gpio_0 : label is "yes";
  attribute x_core_info : string;
  attribute x_core_info of axi_gpio_0 : label is "axi_gpio,Vivado 2026.1";
  attribute CHECK_LICENSE_TYPE of axi_noc2_0 : label is "RP1_RM1_inst_1_axi_noc2_0_0,bd_8b3a,{}";
  attribute downgradeipidentifiedwarnings of axi_noc2_0 : label is "yes";
  attribute x_core_info of axi_noc2_0 : label is "bd_8b3a,Vivado 2026.1";
  attribute CHECK_LICENSE_TYPE of c_counter_binary_0 : label is "RP1_RM1_inst_1_c_counter_binary_0_0,c_counter_binary_v12_0_23,{}";
  attribute downgradeipidentifiedwarnings of c_counter_binary_0 : label is "yes";
  attribute x_core_info of c_counter_binary_0 : label is "c_counter_binary_v12_0_23,Vivado 2026.1";
  attribute CHECK_LICENSE_TYPE of smartconnect_0 : label is "RP1_RM1_inst_1_smartconnect_0_0,bd_2fd6,{}";
  attribute downgradeipidentifiedwarnings of smartconnect_0 : label is "yes";
  attribute x_core_info of smartconnect_0 : label is "bd_2fd6,Vivado 2026.1";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk0_0 : signal is "xilinx.com:signal:clock:1.0 CLK.ACLK0_0 CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk0_0 : signal is "XIL_INTERFACENAME CLK.ACLK0_0, ASSOCIATED_RESET s_axi_aresetn_0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of s_axi_aresetn_0 : signal is "xilinx.com:signal:reset:1.0 RST.S_AXI_ARESETN_0 RST";
  attribute X_INTERFACE_PARAMETER of s_axi_aresetn_0 : signal is "XIL_INTERFACENAME RST.S_AXI_ARESETN_0, INSERT_VIP 0, POLARITY ACTIVE_LOW";
  attribute X_INTERFACE_INFO of Q_0 : signal is "xilinx.com:signal:data:1.0 DATA.Q_0 DATA";
  attribute X_INTERFACE_PARAMETER of Q_0 : signal is "XIL_INTERFACENAME DATA.Q_0, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency bitwidth format long minimum {} maximum {}} value 16} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} DATA_WIDTH 16}";
  attribute X_INTERFACE_INFO of S00_INI_0_internoc : signal is "xilinx.com:interface:inimm:1.0 S00_INI_0 INTERNOC";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of S00_INI_0_internoc : signal is "Slave";
  attribute X_INTERFACE_PARAMETER of S00_INI_0_internoc : signal is "XIL_INTERFACENAME S00_INI_0, ADDR_WIDTH 64, COMPUTED_STRATEGY load, INI_STRATEGY load";
begin
axi_gpio_0: component RP1_RM1_inst_1_axi_gpio_0_0
     port map (
      gpio_io_o(1 downto 0) => axi_gpio_0_gpio_io_o(1 downto 0),
      s_axi_aclk => aclk0_0,
      s_axi_araddr(8 downto 0) => smartconnect_0_M00_AXI_ARADDR(8 downto 0),
      s_axi_aresetn => s_axi_aresetn_0,
      s_axi_arready => smartconnect_0_M00_AXI_ARREADY,
      s_axi_arvalid => smartconnect_0_M00_AXI_ARVALID,
      s_axi_awaddr(8 downto 0) => smartconnect_0_M00_AXI_AWADDR(8 downto 0),
      s_axi_awready => smartconnect_0_M00_AXI_AWREADY,
      s_axi_awvalid => smartconnect_0_M00_AXI_AWVALID,
      s_axi_bready => smartconnect_0_M00_AXI_BREADY,
      s_axi_bresp(1 downto 0) => smartconnect_0_M00_AXI_BRESP(1 downto 0),
      s_axi_bvalid => smartconnect_0_M00_AXI_BVALID,
      s_axi_rdata(31 downto 0) => smartconnect_0_M00_AXI_RDATA(31 downto 0),
      s_axi_rready => smartconnect_0_M00_AXI_RREADY,
      s_axi_rresp(1 downto 0) => smartconnect_0_M00_AXI_RRESP(1 downto 0),
      s_axi_rvalid => smartconnect_0_M00_AXI_RVALID,
      s_axi_wdata(31 downto 0) => smartconnect_0_M00_AXI_WDATA(31 downto 0),
      s_axi_wready => smartconnect_0_M00_AXI_WREADY,
      s_axi_wstrb(3 downto 0) => smartconnect_0_M00_AXI_WSTRB(3 downto 0),
      s_axi_wvalid => smartconnect_0_M00_AXI_WVALID
    );
axi_noc2_0: component RP1_RM1_inst_1_axi_noc2_0_0
     port map (
      M00_AXI_araddr(63 downto 0) => axi_noc2_0_M00_AXI_ARADDR(63 downto 0),
      M00_AXI_arburst(1 downto 0) => axi_noc2_0_M00_AXI_ARBURST(1 downto 0),
      M00_AXI_arcache(3 downto 0) => axi_noc2_0_M00_AXI_ARCACHE(3 downto 0),
      M00_AXI_arid(1 downto 0) => axi_noc2_0_M00_AXI_ARID(1 downto 0),
      M00_AXI_arlen(7 downto 0) => axi_noc2_0_M00_AXI_ARLEN(7 downto 0),
      M00_AXI_arlock(0) => axi_noc2_0_M00_AXI_ARLOCK(0),
      M00_AXI_arprot(2 downto 0) => axi_noc2_0_M00_AXI_ARPROT(2 downto 0),
      M00_AXI_arqos(3 downto 0) => axi_noc2_0_M00_AXI_ARQOS(3 downto 0),
      M00_AXI_arready(0) => axi_noc2_0_M00_AXI_ARREADY,
      M00_AXI_arregion(3 downto 0) => NLW_axi_noc2_0_M00_AXI_arregion_UNCONNECTED(3 downto 0),
      M00_AXI_arsize(2 downto 0) => axi_noc2_0_M00_AXI_ARSIZE(2 downto 0),
      M00_AXI_aruser(17 downto 0) => axi_noc2_0_M00_AXI_ARUSER(17 downto 0),
      M00_AXI_arvalid(0) => axi_noc2_0_M00_AXI_ARVALID(0),
      M00_AXI_awaddr(63 downto 0) => axi_noc2_0_M00_AXI_AWADDR(63 downto 0),
      M00_AXI_awburst(1 downto 0) => axi_noc2_0_M00_AXI_AWBURST(1 downto 0),
      M00_AXI_awcache(3 downto 0) => axi_noc2_0_M00_AXI_AWCACHE(3 downto 0),
      M00_AXI_awid(1 downto 0) => axi_noc2_0_M00_AXI_AWID(1 downto 0),
      M00_AXI_awlen(7 downto 0) => axi_noc2_0_M00_AXI_AWLEN(7 downto 0),
      M00_AXI_awlock(0) => axi_noc2_0_M00_AXI_AWLOCK(0),
      M00_AXI_awprot(2 downto 0) => axi_noc2_0_M00_AXI_AWPROT(2 downto 0),
      M00_AXI_awqos(3 downto 0) => axi_noc2_0_M00_AXI_AWQOS(3 downto 0),
      M00_AXI_awready(0) => axi_noc2_0_M00_AXI_AWREADY,
      M00_AXI_awregion(3 downto 0) => NLW_axi_noc2_0_M00_AXI_awregion_UNCONNECTED(3 downto 0),
      M00_AXI_awsize(2 downto 0) => axi_noc2_0_M00_AXI_AWSIZE(2 downto 0),
      M00_AXI_awuser(17 downto 0) => axi_noc2_0_M00_AXI_AWUSER(17 downto 0),
      M00_AXI_awvalid(0) => axi_noc2_0_M00_AXI_AWVALID(0),
      M00_AXI_bid(1 downto 0) => axi_noc2_0_M00_AXI_BID(1 downto 0),
      M00_AXI_bready(0) => axi_noc2_0_M00_AXI_BREADY(0),
      M00_AXI_bresp(1 downto 0) => axi_noc2_0_M00_AXI_BRESP(1 downto 0),
      M00_AXI_bvalid(0) => axi_noc2_0_M00_AXI_BVALID,
      M00_AXI_rdata(31 downto 0) => axi_noc2_0_M00_AXI_RDATA(31 downto 0),
      M00_AXI_rid(1 downto 0) => axi_noc2_0_M00_AXI_RID(1 downto 0),
      M00_AXI_rlast(0) => axi_noc2_0_M00_AXI_RLAST,
      M00_AXI_rready(0) => axi_noc2_0_M00_AXI_RREADY(0),
      M00_AXI_rresp(1 downto 0) => axi_noc2_0_M00_AXI_RRESP(1 downto 0),
      M00_AXI_rvalid(0) => axi_noc2_0_M00_AXI_RVALID,
      M00_AXI_wdata(31 downto 0) => axi_noc2_0_M00_AXI_WDATA(31 downto 0),
      M00_AXI_wlast(0) => axi_noc2_0_M00_AXI_WLAST(0),
      M00_AXI_wready(0) => axi_noc2_0_M00_AXI_WREADY,
      M00_AXI_wstrb(3 downto 0) => axi_noc2_0_M00_AXI_WSTRB(3 downto 0),
      M00_AXI_wvalid(0) => axi_noc2_0_M00_AXI_WVALID(0),
      S00_INI_internoc(0) => S00_INI_0_internoc(0),
      aclk0 => aclk0_0
    );
c_counter_binary_0: component RP1_RM1_inst_1_c_counter_binary_0_0
     port map (
      CE => axi_gpio_0_gpio_io_o(0),
      CLK => aclk0_0,
      Q(15 downto 0) => Q_0(15 downto 0),
      SCLR => axi_gpio_0_gpio_io_o(1)
    );
smartconnect_0: component RP1_RM1_inst_1_smartconnect_0_0
     port map (
      M00_AXI_araddr(8 downto 0) => smartconnect_0_M00_AXI_ARADDR(8 downto 0),
      M00_AXI_arprot(2 downto 0) => NLW_smartconnect_0_M00_AXI_arprot_UNCONNECTED(2 downto 0),
      M00_AXI_arready => smartconnect_0_M00_AXI_ARREADY,
      M00_AXI_arvalid => smartconnect_0_M00_AXI_ARVALID,
      M00_AXI_awaddr(8 downto 0) => smartconnect_0_M00_AXI_AWADDR(8 downto 0),
      M00_AXI_awprot(2 downto 0) => NLW_smartconnect_0_M00_AXI_awprot_UNCONNECTED(2 downto 0),
      M00_AXI_awready => smartconnect_0_M00_AXI_AWREADY,
      M00_AXI_awvalid => smartconnect_0_M00_AXI_AWVALID,
      M00_AXI_bready => smartconnect_0_M00_AXI_BREADY,
      M00_AXI_bresp(1 downto 0) => smartconnect_0_M00_AXI_BRESP(1 downto 0),
      M00_AXI_bvalid => smartconnect_0_M00_AXI_BVALID,
      M00_AXI_rdata(31 downto 0) => smartconnect_0_M00_AXI_RDATA(31 downto 0),
      M00_AXI_rready => smartconnect_0_M00_AXI_RREADY,
      M00_AXI_rresp(1 downto 0) => smartconnect_0_M00_AXI_RRESP(1 downto 0),
      M00_AXI_rvalid => smartconnect_0_M00_AXI_RVALID,
      M00_AXI_wdata(31 downto 0) => smartconnect_0_M00_AXI_WDATA(31 downto 0),
      M00_AXI_wready => smartconnect_0_M00_AXI_WREADY,
      M00_AXI_wstrb(3 downto 0) => smartconnect_0_M00_AXI_WSTRB(3 downto 0),
      M00_AXI_wvalid => smartconnect_0_M00_AXI_WVALID,
      S00_AXI_araddr(63 downto 0) => axi_noc2_0_M00_AXI_ARADDR(63 downto 0),
      S00_AXI_arburst(1 downto 0) => axi_noc2_0_M00_AXI_ARBURST(1 downto 0),
      S00_AXI_arcache(3 downto 0) => axi_noc2_0_M00_AXI_ARCACHE(3 downto 0),
      S00_AXI_arid(1 downto 0) => axi_noc2_0_M00_AXI_ARID(1 downto 0),
      S00_AXI_arlen(7 downto 0) => axi_noc2_0_M00_AXI_ARLEN(7 downto 0),
      S00_AXI_arlock(0) => axi_noc2_0_M00_AXI_ARLOCK(0),
      S00_AXI_arprot(2 downto 0) => axi_noc2_0_M00_AXI_ARPROT(2 downto 0),
      S00_AXI_arqos(3 downto 0) => axi_noc2_0_M00_AXI_ARQOS(3 downto 0),
      S00_AXI_arready => axi_noc2_0_M00_AXI_ARREADY,
      S00_AXI_arsize(2 downto 0) => axi_noc2_0_M00_AXI_ARSIZE(2 downto 0),
      S00_AXI_aruser(17 downto 0) => axi_noc2_0_M00_AXI_ARUSER(17 downto 0),
      S00_AXI_arvalid => axi_noc2_0_M00_AXI_ARVALID(0),
      S00_AXI_awaddr(63 downto 0) => axi_noc2_0_M00_AXI_AWADDR(63 downto 0),
      S00_AXI_awburst(1 downto 0) => axi_noc2_0_M00_AXI_AWBURST(1 downto 0),
      S00_AXI_awcache(3 downto 0) => axi_noc2_0_M00_AXI_AWCACHE(3 downto 0),
      S00_AXI_awid(1 downto 0) => axi_noc2_0_M00_AXI_AWID(1 downto 0),
      S00_AXI_awlen(7 downto 0) => axi_noc2_0_M00_AXI_AWLEN(7 downto 0),
      S00_AXI_awlock(0) => axi_noc2_0_M00_AXI_AWLOCK(0),
      S00_AXI_awprot(2 downto 0) => axi_noc2_0_M00_AXI_AWPROT(2 downto 0),
      S00_AXI_awqos(3 downto 0) => axi_noc2_0_M00_AXI_AWQOS(3 downto 0),
      S00_AXI_awready => axi_noc2_0_M00_AXI_AWREADY,
      S00_AXI_awsize(2 downto 0) => axi_noc2_0_M00_AXI_AWSIZE(2 downto 0),
      S00_AXI_awuser(17 downto 0) => axi_noc2_0_M00_AXI_AWUSER(17 downto 0),
      S00_AXI_awvalid => axi_noc2_0_M00_AXI_AWVALID(0),
      S00_AXI_bid(1 downto 0) => axi_noc2_0_M00_AXI_BID(1 downto 0),
      S00_AXI_bready => axi_noc2_0_M00_AXI_BREADY(0),
      S00_AXI_bresp(1 downto 0) => axi_noc2_0_M00_AXI_BRESP(1 downto 0),
      S00_AXI_bvalid => axi_noc2_0_M00_AXI_BVALID,
      S00_AXI_rdata(31 downto 0) => axi_noc2_0_M00_AXI_RDATA(31 downto 0),
      S00_AXI_rid(1 downto 0) => axi_noc2_0_M00_AXI_RID(1 downto 0),
      S00_AXI_rlast => axi_noc2_0_M00_AXI_RLAST,
      S00_AXI_rready => axi_noc2_0_M00_AXI_RREADY(0),
      S00_AXI_rresp(1 downto 0) => axi_noc2_0_M00_AXI_RRESP(1 downto 0),
      S00_AXI_rvalid => axi_noc2_0_M00_AXI_RVALID,
      S00_AXI_wdata(31 downto 0) => axi_noc2_0_M00_AXI_WDATA(31 downto 0),
      S00_AXI_wlast => axi_noc2_0_M00_AXI_WLAST(0),
      S00_AXI_wready => axi_noc2_0_M00_AXI_WREADY,
      S00_AXI_wstrb(3 downto 0) => axi_noc2_0_M00_AXI_WSTRB(3 downto 0),
      S00_AXI_wvalid => axi_noc2_0_M00_AXI_WVALID(0),
      aclk => aclk0_0,
      aresetn => s_axi_aresetn_0
    );
end STRUCTURE;
