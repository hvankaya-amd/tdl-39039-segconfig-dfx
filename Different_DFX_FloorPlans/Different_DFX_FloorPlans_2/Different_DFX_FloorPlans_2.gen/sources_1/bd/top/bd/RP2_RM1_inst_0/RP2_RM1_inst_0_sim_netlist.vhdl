-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
-- Date        : Tue Nov 10 22:34:29 2026
-- Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
-- Command     : write_vhdl -force -mode funcsim
--               /group/bcapps/hvankaya/TDL-39039/Different_DFX_FloorPlans/Different_DFX_FloorPlans_2/Different_DFX_FloorPlans_2.gen/sources_1/bd/top/bd/RP2_RM1_inst_0/RP2_RM1_inst_0_sim_netlist.vhdl
-- Design      : RP2_RM1_inst_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc2ve3858-ssva2112-2MP-e-S
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity RP2_RM1_inst_0 is
  port (
    M00_INI_internoc : out STD_LOGIC_VECTOR ( 0 to 0 );
    aclk0 : in STD_LOGIC;
    core_ext_start : in STD_LOGIC;
    core_ext_stop : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of RP2_RM1_inst_0 : entity is true;
  attribute \DesignAttr:segmented_configuration\ : boolean;
  attribute \DesignAttr:segmented_configuration\ of RP2_RM1_inst_0 : entity is std.standard.true;
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of RP2_RM1_inst_0 : entity is "RP2_RM1_inst_0.hwdef";
end RP2_RM1_inst_0;

architecture STRUCTURE of RP2_RM1_inst_0 is
  component RP2_RM1_inst_0_axi_noc2_0_0 is
  port (
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S00_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S00_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_INI_internoc : out STD_LOGIC_VECTOR ( 0 to 0 );
    aclk0 : in STD_LOGIC;
    S00_AXI_arid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awuser : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_bid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rid : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component RP2_RM1_inst_0_axi_noc2_0_0;
  component RP2_RM1_inst_0_axi_traffic_gen_0_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    core_ext_start : in STD_LOGIC;
    core_ext_stop : in STD_LOGIC;
    m_axi_awid : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_awaddr : out STD_LOGIC_VECTOR ( 63 downto 0 );
    m_axi_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_awlock : out STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m_axi_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_awuser : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axi_awvalid : out STD_LOGIC;
    m_axi_awready : in STD_LOGIC;
    m_axi_wlast : out STD_LOGIC;
    m_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m_axi_wvalid : out STD_LOGIC;
    m_axi_wready : in STD_LOGIC;
    m_axi_bid : in STD_LOGIC_VECTOR ( 0 to 0 );
    m_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m_axi_bvalid : in STD_LOGIC;
    m_axi_bready : out STD_LOGIC;
    irq_out : out STD_LOGIC
  );
  end component RP2_RM1_inst_0_axi_traffic_gen_0_0;
  signal axi_traffic_gen_0_M_AXI_AWADDR : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal axi_traffic_gen_0_M_AXI_AWBURST : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_traffic_gen_0_M_AXI_AWCACHE : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_traffic_gen_0_M_AXI_AWID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_traffic_gen_0_M_AXI_AWLEN : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal axi_traffic_gen_0_M_AXI_AWLOCK : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_traffic_gen_0_M_AXI_AWPROT : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_traffic_gen_0_M_AXI_AWQOS : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_traffic_gen_0_M_AXI_AWREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_traffic_gen_0_M_AXI_AWSIZE : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal axi_traffic_gen_0_M_AXI_AWUSER : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal axi_traffic_gen_0_M_AXI_AWVALID : STD_LOGIC;
  signal axi_traffic_gen_0_M_AXI_BID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_traffic_gen_0_M_AXI_BREADY : STD_LOGIC;
  signal axi_traffic_gen_0_M_AXI_BRESP : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal axi_traffic_gen_0_M_AXI_BVALID : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_traffic_gen_0_M_AXI_WDATA : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal axi_traffic_gen_0_M_AXI_WLAST : STD_LOGIC;
  signal axi_traffic_gen_0_M_AXI_WREADY : STD_LOGIC_VECTOR ( 0 to 0 );
  signal axi_traffic_gen_0_M_AXI_WSTRB : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal axi_traffic_gen_0_M_AXI_WVALID : STD_LOGIC;
  signal NLW_axi_noc2_0_S00_AXI_arready_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_axi_noc2_0_S00_AXI_rdata_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal NLW_axi_noc2_0_S00_AXI_rid_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_axi_noc2_0_S00_AXI_rlast_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_axi_noc2_0_S00_AXI_rresp_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_axi_noc2_0_S00_AXI_rvalid_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_axi_traffic_gen_0_irq_out_UNCONNECTED : STD_LOGIC;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of axi_noc2_0 : label is "RP2_RM1_inst_0_axi_noc2_0_0,bd_01c5,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of axi_noc2_0 : label is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of axi_noc2_0 : label is "bd_01c5,Vivado 2026.1";
  attribute CHECK_LICENSE_TYPE of axi_traffic_gen_0 : label is "RP2_RM1_inst_0_axi_traffic_gen_0_0,axi_traffic_gen_v3_0_23_top,{}";
  attribute DowngradeIPIdentifiedWarnings of axi_traffic_gen_0 : label is "yes";
  attribute X_CORE_INFO of axi_traffic_gen_0 : label is "axi_traffic_gen_v3_0_23_top,Vivado 2026.1";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk0 : signal is "xilinx.com:signal:clock:1.0 CLK.ACLK0 CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk0 : signal is "XIL_INTERFACENAME CLK.ACLK0, ASSOCIATED_RESET s_axi_aresetn, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of s_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 RST.S_AXI_ARESETN RST";
  attribute X_INTERFACE_PARAMETER of s_axi_aresetn : signal is "XIL_INTERFACENAME RST.S_AXI_ARESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW";
  attribute X_INTERFACE_INFO of M00_INI_internoc : signal is "xilinx.com:interface:inimm:1.0 M00_INI INTERNOC";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of M00_INI_internoc : signal is "Master";
  attribute X_INTERFACE_PARAMETER of M00_INI_internoc : signal is "XIL_INTERFACENAME M00_INI, ADDR_WIDTH 64, COMPUTED_STRATEGY driver, INI_STRATEGY driver";
begin
axi_noc2_0: component RP2_RM1_inst_0_axi_noc2_0_0
     port map (
      M00_INI_internoc(0) => M00_INI_internoc(0),
      S00_AXI_araddr(63 downto 0) => B"0000000000000000000000000000000000000000000000000000000000000000",
      S00_AXI_arburst(1 downto 0) => B"01",
      S00_AXI_arcache(3 downto 0) => B"0011",
      S00_AXI_arid(0) => '0',
      S00_AXI_arlen(7 downto 0) => B"00000000",
      S00_AXI_arlock(0) => '0',
      S00_AXI_arprot(2 downto 0) => B"000",
      S00_AXI_arqos(3 downto 0) => B"0000",
      S00_AXI_arready(0) => NLW_axi_noc2_0_S00_AXI_arready_UNCONNECTED(0),
      S00_AXI_arregion(3 downto 0) => B"0000",
      S00_AXI_arsize(2 downto 0) => B"010",
      S00_AXI_arvalid(0) => '0',
      S00_AXI_awaddr(63 downto 0) => axi_traffic_gen_0_M_AXI_AWADDR(63 downto 0),
      S00_AXI_awburst(1 downto 0) => axi_traffic_gen_0_M_AXI_AWBURST(1 downto 0),
      S00_AXI_awcache(3 downto 0) => axi_traffic_gen_0_M_AXI_AWCACHE(3 downto 0),
      S00_AXI_awid(0) => axi_traffic_gen_0_M_AXI_AWID(0),
      S00_AXI_awlen(7 downto 0) => axi_traffic_gen_0_M_AXI_AWLEN(7 downto 0),
      S00_AXI_awlock(0) => axi_traffic_gen_0_M_AXI_AWLOCK(0),
      S00_AXI_awprot(2 downto 0) => axi_traffic_gen_0_M_AXI_AWPROT(2 downto 0),
      S00_AXI_awqos(3 downto 0) => axi_traffic_gen_0_M_AXI_AWQOS(3 downto 0),
      S00_AXI_awready(0) => axi_traffic_gen_0_M_AXI_AWREADY(0),
      S00_AXI_awregion(3 downto 0) => B"0000",
      S00_AXI_awsize(2 downto 0) => axi_traffic_gen_0_M_AXI_AWSIZE(2 downto 0),
      S00_AXI_awuser(7 downto 0) => axi_traffic_gen_0_M_AXI_AWUSER(7 downto 0),
      S00_AXI_awvalid(0) => axi_traffic_gen_0_M_AXI_AWVALID,
      S00_AXI_bid(0) => axi_traffic_gen_0_M_AXI_BID(0),
      S00_AXI_bready(0) => axi_traffic_gen_0_M_AXI_BREADY,
      S00_AXI_bresp(1 downto 0) => axi_traffic_gen_0_M_AXI_BRESP(1 downto 0),
      S00_AXI_bvalid(0) => axi_traffic_gen_0_M_AXI_BVALID(0),
      S00_AXI_rdata(31 downto 0) => NLW_axi_noc2_0_S00_AXI_rdata_UNCONNECTED(31 downto 0),
      S00_AXI_rid(0) => NLW_axi_noc2_0_S00_AXI_rid_UNCONNECTED(0),
      S00_AXI_rlast(0) => NLW_axi_noc2_0_S00_AXI_rlast_UNCONNECTED(0),
      S00_AXI_rready(0) => '0',
      S00_AXI_rresp(1 downto 0) => NLW_axi_noc2_0_S00_AXI_rresp_UNCONNECTED(1 downto 0),
      S00_AXI_rvalid(0) => NLW_axi_noc2_0_S00_AXI_rvalid_UNCONNECTED(0),
      S00_AXI_wdata(31 downto 0) => axi_traffic_gen_0_M_AXI_WDATA(31 downto 0),
      S00_AXI_wlast(0) => axi_traffic_gen_0_M_AXI_WLAST,
      S00_AXI_wready(0) => axi_traffic_gen_0_M_AXI_WREADY(0),
      S00_AXI_wstrb(3 downto 0) => axi_traffic_gen_0_M_AXI_WSTRB(3 downto 0),
      S00_AXI_wvalid(0) => axi_traffic_gen_0_M_AXI_WVALID,
      aclk0 => aclk0
    );
axi_traffic_gen_0: component RP2_RM1_inst_0_axi_traffic_gen_0_0
     port map (
      core_ext_start => core_ext_start,
      core_ext_stop => core_ext_stop,
      irq_out => NLW_axi_traffic_gen_0_irq_out_UNCONNECTED,
      m_axi_awaddr(63 downto 0) => axi_traffic_gen_0_M_AXI_AWADDR(63 downto 0),
      m_axi_awburst(1 downto 0) => axi_traffic_gen_0_M_AXI_AWBURST(1 downto 0),
      m_axi_awcache(3 downto 0) => axi_traffic_gen_0_M_AXI_AWCACHE(3 downto 0),
      m_axi_awid(0) => axi_traffic_gen_0_M_AXI_AWID(0),
      m_axi_awlen(7 downto 0) => axi_traffic_gen_0_M_AXI_AWLEN(7 downto 0),
      m_axi_awlock(0) => axi_traffic_gen_0_M_AXI_AWLOCK(0),
      m_axi_awprot(2 downto 0) => axi_traffic_gen_0_M_AXI_AWPROT(2 downto 0),
      m_axi_awqos(3 downto 0) => axi_traffic_gen_0_M_AXI_AWQOS(3 downto 0),
      m_axi_awready => axi_traffic_gen_0_M_AXI_AWREADY(0),
      m_axi_awsize(2 downto 0) => axi_traffic_gen_0_M_AXI_AWSIZE(2 downto 0),
      m_axi_awuser(7 downto 0) => axi_traffic_gen_0_M_AXI_AWUSER(7 downto 0),
      m_axi_awvalid => axi_traffic_gen_0_M_AXI_AWVALID,
      m_axi_bid(0) => axi_traffic_gen_0_M_AXI_BID(0),
      m_axi_bready => axi_traffic_gen_0_M_AXI_BREADY,
      m_axi_bresp(1 downto 0) => axi_traffic_gen_0_M_AXI_BRESP(1 downto 0),
      m_axi_bvalid => axi_traffic_gen_0_M_AXI_BVALID(0),
      m_axi_wdata(31 downto 0) => axi_traffic_gen_0_M_AXI_WDATA(31 downto 0),
      m_axi_wlast => axi_traffic_gen_0_M_AXI_WLAST,
      m_axi_wready => axi_traffic_gen_0_M_AXI_WREADY(0),
      m_axi_wstrb(3 downto 0) => axi_traffic_gen_0_M_AXI_WSTRB(3 downto 0),
      m_axi_wvalid => axi_traffic_gen_0_M_AXI_WVALID,
      s_axi_aclk => aclk0,
      s_axi_aresetn => s_axi_aresetn
    );
end STRUCTURE;
