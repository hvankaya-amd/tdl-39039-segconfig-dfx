-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
-- Date        : Mon Nov 23 02:19:13 2026
-- Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ top_sim_trig_0_0_stub.vhdl
-- Design      : top_sim_trig_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc2ve3858-ssva2112-2MP-e-S
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    pclk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    trig_00 : out STD_LOGIC;
    all_done_00 : in STD_LOGIC;
    m_ready_0 : in STD_LOGIC;
    m_addr_strobe_0 : out STD_LOGIC;
    m_read_data_0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m_write_strobe_0 : out STD_LOGIC;
    m_read_strobe_0 : out STD_LOGIC;
    m_address_0 : out STD_LOGIC_VECTOR ( 29 downto 0 );
    m_write_data_0 : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );

  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "top_sim_trig_0_0,sim_trig_v1_0_18_16,{component_name=top_sim_trig_0_0,x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=ip,x_ipName=sim_trig,x_ipVersion=1.0}";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "pclk,rst_n,trig_00,all_done_00,m_ready_0,m_addr_strobe_0,m_read_data_0[31:0],m_write_strobe_0,m_read_strobe_0,m_address_0[29:0],m_write_data_0[31:0]";
begin
end;
