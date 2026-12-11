-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
-- Date        : Tue Nov 10 22:34:29 2026
-- Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
-- Command     : write_vhdl -force -mode synth_stub
--               /group/bcapps/hvankaya/TDL-39039/Different_DFX_FloorPlans/Different_DFX_FloorPlans_2/Different_DFX_FloorPlans_2.gen/sources_1/bd/top/bd/RP2_RM1_inst_0/RP2_RM1_inst_0_stub.vhdl
-- Design      : RP2_RM1_inst_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc2ve3858-ssva2112-2MP-e-S
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity RP2_RM1_inst_0 is
  Port ( 
    M00_INI_internoc : out STD_LOGIC_VECTOR ( 0 to 0 );
    aclk0 : in STD_LOGIC;
    core_ext_start : in STD_LOGIC;
    core_ext_stop : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC
  );

  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of RP2_RM1_inst_0 : entity is "RP2_RM1_inst_0,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=RP2_RM1_inst_0,x_ipVersion=1.00.a,x_ipLanguage=VERILOG}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of RP2_RM1_inst_0 : entity is "RP2_RM1_inst_0.hwdef";
end RP2_RM1_inst_0;

architecture stub of RP2_RM1_inst_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "M00_INI_internoc[0:0],aclk0,core_ext_start,core_ext_stop,s_axi_aresetn";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of M00_INI_internoc : signal is "xilinx.com:interface:inimm:1.0 M00_INI INTERNOC";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of M00_INI_internoc : signal is "Master";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of M00_INI_internoc : signal is "XIL_INTERFACENAME M00_INI, ADDR_WIDTH 64, COMPUTED_STRATEGY driver, INI_STRATEGY driver";
  attribute X_INTERFACE_INFO of aclk0 : signal is "xilinx.com:signal:clock:1.0 CLK.ACLK0 CLK";
  attribute X_INTERFACE_PARAMETER of aclk0 : signal is "XIL_INTERFACENAME CLK.ACLK0, ASSOCIATED_RESET s_axi_aresetn, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of s_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 RST.S_AXI_ARESETN RST";
  attribute X_INTERFACE_PARAMETER of s_axi_aresetn : signal is "XIL_INTERFACENAME RST.S_AXI_ARESETN, INSERT_VIP 0, POLARITY ACTIVE_LOW";
begin
end;
