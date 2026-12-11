-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
-- Date        : Tue Nov  3 05:24:40 2026
-- Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ RP2_RM2_inst_0_axi_noc2_0_0_sim_netlist.vhdl
-- Design      : RP2_RM2_inst_0_axi_noc2_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc2ve3858-ssva2112-2MP-e-S
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC
  );
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST16 : string;
  attribute REG_ADDR_DST16 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST17 : string;
  attribute REG_ADDR_DST17 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST18 : string;
  attribute REG_ADDR_DST18 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST19 : string;
  attribute REG_ADDR_DST19 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST20 : string;
  attribute REG_ADDR_DST20 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST21 : string;
  attribute REG_ADDR_DST21 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST22 : string;
  attribute REG_ADDR_DST22 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST23 : string;
  attribute REG_ADDR_DST23 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST24 : string;
  attribute REG_ADDR_DST24 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST25 : string;
  attribute REG_ADDR_DST25 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST26 : string;
  attribute REG_ADDR_DST26 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST27 : string;
  attribute REG_ADDR_DST27 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST28 : string;
  attribute REG_ADDR_DST28 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST29 : string;
  attribute REG_ADDR_DST29 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST30 : string;
  attribute REG_ADDR_DST30 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST31 : string;
  attribute REG_ADDR_DST31 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "18'b000000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR16 : string;
  attribute REG_ADDR_MADDR16 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR17 : string;
  attribute REG_ADDR_MADDR17 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR18 : string;
  attribute REG_ADDR_MADDR18 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR19 : string;
  attribute REG_ADDR_MADDR19 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR20 : string;
  attribute REG_ADDR_MADDR20 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR21 : string;
  attribute REG_ADDR_MADDR21 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR22 : string;
  attribute REG_ADDR_MADDR22 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR23 : string;
  attribute REG_ADDR_MADDR23 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR24 : string;
  attribute REG_ADDR_MADDR24 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR25 : string;
  attribute REG_ADDR_MADDR25 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR26 : string;
  attribute REG_ADDR_MADDR26 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR27 : string;
  attribute REG_ADDR_MADDR27 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR28 : string;
  attribute REG_ADDR_MADDR28 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR29 : string;
  attribute REG_ADDR_MADDR29 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR30 : string;
  attribute REG_ADDR_MADDR30 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR31 : string;
  attribute REG_ADDR_MADDR31 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK16 : string;
  attribute REG_ADDR_MASK16 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK17 : string;
  attribute REG_ADDR_MASK17 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK18 : string;
  attribute REG_ADDR_MASK18 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK19 : string;
  attribute REG_ADDR_MASK19 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK20 : string;
  attribute REG_ADDR_MASK20 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK21 : string;
  attribute REG_ADDR_MASK21 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK22 : string;
  attribute REG_ADDR_MASK22 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK23 : string;
  attribute REG_ADDR_MASK23 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK24 : string;
  attribute REG_ADDR_MASK24 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK25 : string;
  attribute REG_ADDR_MASK25 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK26 : string;
  attribute REG_ADDR_MASK26 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK27 : string;
  attribute REG_ADDR_MASK27 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK28 : string;
  attribute REG_ADDR_MASK28 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK29 : string;
  attribute REG_ADDR_MASK29 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK30 : string;
  attribute REG_ADDR_MASK30 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK31 : string;
  attribute REG_ADDR_MASK31 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR16 : string;
  attribute REG_ADDR_RPADDR16 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR17 : string;
  attribute REG_ADDR_RPADDR17 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR18 : string;
  attribute REG_ADDR_RPADDR18 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR19 : string;
  attribute REG_ADDR_RPADDR19 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR20 : string;
  attribute REG_ADDR_RPADDR20 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR21 : string;
  attribute REG_ADDR_RPADDR21 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR22 : string;
  attribute REG_ADDR_RPADDR22 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR23 : string;
  attribute REG_ADDR_RPADDR23 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR24 : string;
  attribute REG_ADDR_RPADDR24 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR25 : string;
  attribute REG_ADDR_RPADDR25 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR26 : string;
  attribute REG_ADDR_RPADDR26 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR27 : string;
  attribute REG_ADDR_RPADDR27 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR28 : string;
  attribute REG_ADDR_RPADDR28 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR29 : string;
  attribute REG_ADDR_RPADDR29 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR30 : string;
  attribute REG_ADDR_RPADDR30 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR31 : string;
  attribute REG_ADDR_RPADDR31 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_FPD_AFI_FS_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_FS_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_FPD_AFI_FS_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_FS_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_FPD_GIC : string;
  attribute REG_ADR_MAP_FPD_GIC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_HNIC : string;
  attribute REG_ADR_MAP_HNIC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_OCM : string;
  attribute REG_ADR_MAP_OCM of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_ADR_MAP_XSPI : string;
  attribute REG_ADR_MAP_XSPI of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_AFWS_EN : string;
  attribute REG_AFWS_EN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_AFWS_INTR_EN : string;
  attribute REG_AFWS_INTR_EN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_AFWS_TIMEOUT_ERR_EN : string;
  attribute REG_AFWS_TIMEOUT_ERR_EN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "4'b0000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "4'b1010";
  attribute REG_DDR_ADR_MAP0_0 : string;
  attribute REG_DDR_ADR_MAP0_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP0_1 : string;
  attribute REG_DDR_ADR_MAP0_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "6'b000001";
  attribute REG_DDR_ADR_MAP1_0 : string;
  attribute REG_DDR_ADR_MAP1_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP1_1 : string;
  attribute REG_DDR_ADR_MAP1_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "6'b000001";
  attribute REG_DDR_ADR_MAP2_0 : string;
  attribute REG_DDR_ADR_MAP2_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP2_1 : string;
  attribute REG_DDR_ADR_MAP2_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "6'b000001";
  attribute REG_DDR_ADR_MAP3_0 : string;
  attribute REG_DDR_ADR_MAP3_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP3_1 : string;
  attribute REG_DDR_ADR_MAP3_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "6'b000001";
  attribute REG_DDR_ADR_MAP4_0 : string;
  attribute REG_DDR_ADR_MAP4_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP4_1 : string;
  attribute REG_DDR_ADR_MAP4_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "6'b000001";
  attribute REG_DDR_ADR_MAP5_0 : string;
  attribute REG_DDR_ADR_MAP5_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP5_1 : string;
  attribute REG_DDR_ADR_MAP5_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "6'b000001";
  attribute REG_DDR_ADR_MAP6_0 : string;
  attribute REG_DDR_ADR_MAP6_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP6_1 : string;
  attribute REG_DDR_ADR_MAP6_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "6'b000001";
  attribute REG_DDR_ADR_MAP7_0 : string;
  attribute REG_DDR_ADR_MAP7_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP7_1 : string;
  attribute REG_DDR_ADR_MAP7_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "6'b000001";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DDR_DST_MAP10 : string;
  attribute REG_DDR_DST_MAP10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DDR_DST_MAP11 : string;
  attribute REG_DDR_DST_MAP11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DDR_DST_MAP12 : string;
  attribute REG_DDR_DST_MAP12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DDR_DST_MAP13 : string;
  attribute REG_DDR_DST_MAP13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DDR_DST_MAP14 : string;
  attribute REG_DDR_DST_MAP14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DDR_DST_MAP15 : string;
  attribute REG_DDR_DST_MAP15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DDR_DST_MAP8 : string;
  attribute REG_DDR_DST_MAP8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DDR_DST_MAP9 : string;
  attribute REG_DDR_DST_MAP9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_NMU_BYPASS_EN : string;
  attribute REG_NMU_BYPASS_EN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "10'b0000000101";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "14'b00000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "8'b00010000";
  attribute REG_RESP_SRC_ID_MASK : string;
  attribute REG_RESP_SRC_ID_MASK of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "4'b0001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "4'b0001";
  attribute REG_USER_DST0 : string;
  attribute REG_USER_DST0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_DST1 : string;
  attribute REG_USER_DST1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_DST10 : string;
  attribute REG_USER_DST10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_DST11 : string;
  attribute REG_USER_DST11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_DST12 : string;
  attribute REG_USER_DST12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_DST13 : string;
  attribute REG_USER_DST13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_DST14 : string;
  attribute REG_USER_DST14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_DST15 : string;
  attribute REG_USER_DST15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_DST2 : string;
  attribute REG_USER_DST2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_DST3 : string;
  attribute REG_USER_DST3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_DST4 : string;
  attribute REG_USER_DST4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_DST5 : string;
  attribute REG_USER_DST5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_DST6 : string;
  attribute REG_USER_DST6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_DST7 : string;
  attribute REG_USER_DST7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_DST8 : string;
  attribute REG_USER_DST8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_DST9 : string;
  attribute REG_USER_DST9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "15'b000000000000000";
  attribute REG_USER_REMAP_CTRL : string;
  attribute REG_USER_REMAP_CTRL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "12'b011010001000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "10'b0000000101";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "14'b00000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top : entity is "8'b00010000";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top is
  signal NLW_NOC2_NMU512_INST_IF_NOC_AXI_RPOISON_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC2_NMU512_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC2_NMU512_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC2_NMU512_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC2_NMU512_INST_NMU_FIREWALL_RD_ERR_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC2_NMU512_INST_NMU_FIREWALL_WR_ERR_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC2_NMU512_INST_IF_NOC_AXI_ARID_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal NLW_NOC2_NMU512_INST_IF_NOC_AXI_AWID_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal NLW_NOC2_NMU512_INST_IF_NOC_AXI_AWUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 8 );
  signal NLW_NOC2_NMU512_INST_IF_NOC_AXI_BID_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal NLW_NOC2_NMU512_INST_IF_NOC_AXI_BUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC2_NMU512_INST_IF_NOC_AXI_RDATA_UNCONNECTED : STD_LOGIC_VECTOR ( 511 downto 32 );
  signal NLW_NOC2_NMU512_INST_IF_NOC_AXI_RDATA_PAR_UNCONNECTED : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal NLW_NOC2_NMU512_INST_IF_NOC_AXI_RID_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal NLW_NOC2_NMU512_INST_IF_NOC_AXI_RUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC2_NMU512_INST_IF_NOC_AXI_TDEST_UNCONNECTED : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal NLW_NOC2_NMU512_INST_IF_NOC_AXI_WDATA_UNCONNECTED : STD_LOGIC_VECTOR ( 511 downto 32 );
  signal NLW_NOC2_NMU512_INST_IF_NOC_AXI_WSTRB_UNCONNECTED : STD_LOGIC_VECTOR ( 63 downto 4 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of NOC2_NMU512_INST : label is "PRIMITIVE";
  attribute DONT_TOUCH : boolean;
  attribute DONT_TOUCH of NOC2_NMU512_INST : label is std.standard.true;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
begin
NOC2_NMU512_INST: unisim.vcomponents.NOC2_NMU512
    generic map(
      REG_ADDR_DST0 => B"00" & X"0000",
      REG_ADDR_DST1 => B"00" & X"0000",
      REG_ADDR_DST10 => B"00" & X"0000",
      REG_ADDR_DST11 => B"00" & X"0000",
      REG_ADDR_DST12 => B"00" & X"0000",
      REG_ADDR_DST13 => B"00" & X"0000",
      REG_ADDR_DST14 => B"00" & X"0000",
      REG_ADDR_DST15 => B"00" & X"0000",
      REG_ADDR_DST16 => B"00" & X"0000",
      REG_ADDR_DST17 => B"00" & X"0000",
      REG_ADDR_DST18 => B"00" & X"0000",
      REG_ADDR_DST19 => B"00" & X"0000",
      REG_ADDR_DST2 => B"00" & X"0000",
      REG_ADDR_DST20 => B"00" & X"0000",
      REG_ADDR_DST21 => B"00" & X"0000",
      REG_ADDR_DST22 => B"00" & X"0000",
      REG_ADDR_DST23 => B"00" & X"0000",
      REG_ADDR_DST24 => B"00" & X"0000",
      REG_ADDR_DST25 => B"00" & X"0000",
      REG_ADDR_DST26 => B"00" & X"0000",
      REG_ADDR_DST27 => B"00" & X"0000",
      REG_ADDR_DST28 => B"00" & X"0000",
      REG_ADDR_DST29 => B"00" & X"0000",
      REG_ADDR_DST3 => B"00" & X"0000",
      REG_ADDR_DST30 => B"00" & X"0000",
      REG_ADDR_DST31 => B"00" & X"0000",
      REG_ADDR_DST4 => B"00" & X"0000",
      REG_ADDR_DST5 => B"00" & X"0000",
      REG_ADDR_DST6 => B"00" & X"0000",
      REG_ADDR_DST7 => B"00" & X"0000",
      REG_ADDR_DST8 => B"00" & X"0000",
      REG_ADDR_DST9 => B"00" & X"0000",
      REG_ADDR_ENABLE => X"00000000",
      REG_ADDR_MADDR0 => X"00000000",
      REG_ADDR_MADDR1 => X"00000000",
      REG_ADDR_MADDR10 => X"00000000",
      REG_ADDR_MADDR11 => X"00000000",
      REG_ADDR_MADDR12 => X"00000000",
      REG_ADDR_MADDR13 => X"00000000",
      REG_ADDR_MADDR14 => X"00000000",
      REG_ADDR_MADDR15 => X"00000000",
      REG_ADDR_MADDR16 => X"00000000",
      REG_ADDR_MADDR17 => X"00000000",
      REG_ADDR_MADDR18 => X"00000000",
      REG_ADDR_MADDR19 => X"00000000",
      REG_ADDR_MADDR2 => X"00000000",
      REG_ADDR_MADDR20 => X"00000000",
      REG_ADDR_MADDR21 => X"00000000",
      REG_ADDR_MADDR22 => X"00000000",
      REG_ADDR_MADDR23 => X"00000000",
      REG_ADDR_MADDR24 => X"00000000",
      REG_ADDR_MADDR25 => X"00000000",
      REG_ADDR_MADDR26 => X"00000000",
      REG_ADDR_MADDR27 => X"00000000",
      REG_ADDR_MADDR28 => X"00000000",
      REG_ADDR_MADDR29 => X"00000000",
      REG_ADDR_MADDR3 => X"00000000",
      REG_ADDR_MADDR30 => X"00000000",
      REG_ADDR_MADDR31 => X"00000000",
      REG_ADDR_MADDR4 => X"00000000",
      REG_ADDR_MADDR5 => X"00000000",
      REG_ADDR_MADDR6 => X"00000000",
      REG_ADDR_MADDR7 => X"00000000",
      REG_ADDR_MADDR8 => X"00000000",
      REG_ADDR_MADDR9 => X"00000000",
      REG_ADDR_MASK0 => X"00000000",
      REG_ADDR_MASK1 => X"00000000",
      REG_ADDR_MASK10 => X"00000000",
      REG_ADDR_MASK11 => X"00000000",
      REG_ADDR_MASK12 => X"00000000",
      REG_ADDR_MASK13 => X"00000000",
      REG_ADDR_MASK14 => X"00000000",
      REG_ADDR_MASK15 => X"00000000",
      REG_ADDR_MASK16 => X"00000000",
      REG_ADDR_MASK17 => X"00000000",
      REG_ADDR_MASK18 => X"00000000",
      REG_ADDR_MASK19 => X"00000000",
      REG_ADDR_MASK2 => X"00000000",
      REG_ADDR_MASK20 => X"00000000",
      REG_ADDR_MASK21 => X"00000000",
      REG_ADDR_MASK22 => X"00000000",
      REG_ADDR_MASK23 => X"00000000",
      REG_ADDR_MASK24 => X"00000000",
      REG_ADDR_MASK25 => X"00000000",
      REG_ADDR_MASK26 => X"00000000",
      REG_ADDR_MASK27 => X"00000000",
      REG_ADDR_MASK28 => X"00000000",
      REG_ADDR_MASK29 => X"00000000",
      REG_ADDR_MASK3 => X"00000000",
      REG_ADDR_MASK30 => X"00000000",
      REG_ADDR_MASK31 => X"00000000",
      REG_ADDR_MASK4 => X"00000000",
      REG_ADDR_MASK5 => X"00000000",
      REG_ADDR_MASK6 => X"00000000",
      REG_ADDR_MASK7 => X"00000000",
      REG_ADDR_MASK8 => X"00000000",
      REG_ADDR_MASK9 => X"00000000",
      REG_ADDR_REMAP => X"00000000",
      REG_ADDR_RPADDR0 => X"00000000",
      REG_ADDR_RPADDR1 => X"00000000",
      REG_ADDR_RPADDR10 => X"00000000",
      REG_ADDR_RPADDR11 => X"00000000",
      REG_ADDR_RPADDR12 => X"00000000",
      REG_ADDR_RPADDR13 => X"00000000",
      REG_ADDR_RPADDR14 => X"00000000",
      REG_ADDR_RPADDR15 => X"00000000",
      REG_ADDR_RPADDR16 => X"00000000",
      REG_ADDR_RPADDR17 => X"00000000",
      REG_ADDR_RPADDR18 => X"00000000",
      REG_ADDR_RPADDR19 => X"00000000",
      REG_ADDR_RPADDR2 => X"00000000",
      REG_ADDR_RPADDR20 => X"00000000",
      REG_ADDR_RPADDR21 => X"00000000",
      REG_ADDR_RPADDR22 => X"00000000",
      REG_ADDR_RPADDR23 => X"00000000",
      REG_ADDR_RPADDR24 => X"00000000",
      REG_ADDR_RPADDR25 => X"00000000",
      REG_ADDR_RPADDR26 => X"00000000",
      REG_ADDR_RPADDR27 => X"00000000",
      REG_ADDR_RPADDR28 => X"00000000",
      REG_ADDR_RPADDR29 => X"00000000",
      REG_ADDR_RPADDR3 => X"00000000",
      REG_ADDR_RPADDR30 => X"00000000",
      REG_ADDR_RPADDR31 => X"00000000",
      REG_ADDR_RPADDR4 => X"00000000",
      REG_ADDR_RPADDR5 => X"00000000",
      REG_ADDR_RPADDR6 => X"00000000",
      REG_ADDR_RPADDR7 => X"00000000",
      REG_ADDR_RPADDR8 => X"00000000",
      REG_ADDR_RPADDR9 => X"00000000",
      REG_ADR_MAP_CPM => B"000" & X"000",
      REG_ADR_MAP_FPD_AFI_FS_0 => B"000" & X"000",
      REG_ADR_MAP_FPD_AFI_FS_1 => B"000" & X"000",
      REG_ADR_MAP_FPD_GIC => B"000" & X"000",
      REG_ADR_MAP_HNIC => B"000" & X"000",
      REG_ADR_MAP_LPD_AFI_FS => B"000" & X"000",
      REG_ADR_MAP_ME_ARRAY_0 => B"000" & X"000",
      REG_ADR_MAP_ME_ARRAY_1 => B"000" & X"000",
      REG_ADR_MAP_ME_ARRAY_2 => B"000" & X"000",
      REG_ADR_MAP_ME_ARRAY_3 => B"000" & X"000",
      REG_ADR_MAP_OCM => B"000" & X"000",
      REG_ADR_MAP_PCIE => B"000" & X"000",
      REG_ADR_MAP_PMC => B"000" & X"000",
      REG_ADR_MAP_PMC_ALIAS_0 => B"000" & X"000",
      REG_ADR_MAP_PMC_ALIAS_1 => B"000" & X"000",
      REG_ADR_MAP_PMC_ALIAS_2 => B"000" & X"000",
      REG_ADR_MAP_PMC_ALIAS_3 => B"000" & X"000",
      REG_ADR_MAP_XPDS => B"000" & X"000",
      REG_ADR_MAP_XSPI => B"000" & X"000",
      REG_AFWS_EN => '0',
      REG_AFWS_INTR_EN => '0',
      REG_AFWS_TIMEOUT_ERR_EN => X"0",
      REG_AXI_NON_MOD_DISABLE => '0',
      REG_AXI_PAR_CHK => B"00",
      REG_CHOPSIZE => X"A",
      REG_DDR_ADR_MAP0_0 => X"00000000",
      REG_DDR_ADR_MAP0_1 => B"00" & X"1",
      REG_DDR_ADR_MAP1_0 => X"00000000",
      REG_DDR_ADR_MAP1_1 => B"00" & X"1",
      REG_DDR_ADR_MAP2_0 => X"00000000",
      REG_DDR_ADR_MAP2_1 => B"00" & X"1",
      REG_DDR_ADR_MAP3_0 => X"00000000",
      REG_DDR_ADR_MAP3_1 => B"00" & X"1",
      REG_DDR_ADR_MAP4_0 => X"00000000",
      REG_DDR_ADR_MAP4_1 => B"00" & X"1",
      REG_DDR_ADR_MAP5_0 => X"00000000",
      REG_DDR_ADR_MAP5_1 => B"00" & X"1",
      REG_DDR_ADR_MAP6_0 => X"00000000",
      REG_DDR_ADR_MAP6_1 => B"00" & X"1",
      REG_DDR_ADR_MAP7_0 => X"00000000",
      REG_DDR_ADR_MAP7_1 => B"00" & X"1",
      REG_DDR_DST_MAP0 => X"000",
      REG_DDR_DST_MAP1 => X"000",
      REG_DDR_DST_MAP10 => X"000",
      REG_DDR_DST_MAP11 => X"000",
      REG_DDR_DST_MAP12 => X"000",
      REG_DDR_DST_MAP13 => X"000",
      REG_DDR_DST_MAP14 => X"000",
      REG_DDR_DST_MAP15 => X"000",
      REG_DDR_DST_MAP2 => X"000",
      REG_DDR_DST_MAP3 => X"000",
      REG_DDR_DST_MAP4 => X"000",
      REG_DDR_DST_MAP5 => X"000",
      REG_DDR_DST_MAP6 => X"000",
      REG_DDR_DST_MAP7 => X"000",
      REG_DDR_DST_MAP8 => X"000",
      REG_DDR_DST_MAP9 => X"000",
      REG_DWIDTH => B"100",
      REG_ECC_CHK_EN => '1',
      REG_HBM_MAP_T0_CH0 => B"000" & X"000",
      REG_HBM_MAP_T0_CH1 => B"000" & X"000",
      REG_HBM_MAP_T0_CH10 => B"000" & X"000",
      REG_HBM_MAP_T0_CH11 => B"000" & X"000",
      REG_HBM_MAP_T0_CH12 => B"000" & X"000",
      REG_HBM_MAP_T0_CH13 => B"000" & X"000",
      REG_HBM_MAP_T0_CH14 => B"000" & X"000",
      REG_HBM_MAP_T0_CH15 => B"000" & X"000",
      REG_HBM_MAP_T0_CH2 => B"000" & X"000",
      REG_HBM_MAP_T0_CH3 => B"000" & X"000",
      REG_HBM_MAP_T0_CH4 => B"000" & X"000",
      REG_HBM_MAP_T0_CH5 => B"000" & X"000",
      REG_HBM_MAP_T0_CH6 => B"000" & X"000",
      REG_HBM_MAP_T0_CH7 => B"000" & X"000",
      REG_HBM_MAP_T0_CH8 => B"000" & X"000",
      REG_HBM_MAP_T0_CH9 => B"000" & X"000",
      REG_HBM_MAP_T1_CH0 => B"000" & X"000",
      REG_HBM_MAP_T1_CH1 => B"000" & X"000",
      REG_HBM_MAP_T1_CH10 => B"000" & X"000",
      REG_HBM_MAP_T1_CH11 => B"000" & X"000",
      REG_HBM_MAP_T1_CH12 => B"000" & X"000",
      REG_HBM_MAP_T1_CH13 => B"000" & X"000",
      REG_HBM_MAP_T1_CH14 => B"000" & X"000",
      REG_HBM_MAP_T1_CH15 => B"000" & X"000",
      REG_HBM_MAP_T1_CH2 => B"000" & X"000",
      REG_HBM_MAP_T1_CH3 => B"000" & X"000",
      REG_HBM_MAP_T1_CH4 => B"000" & X"000",
      REG_HBM_MAP_T1_CH5 => B"000" & X"000",
      REG_HBM_MAP_T1_CH6 => B"000" & X"000",
      REG_HBM_MAP_T1_CH7 => B"000" & X"000",
      REG_HBM_MAP_T1_CH8 => B"000" & X"000",
      REG_HBM_MAP_T1_CH9 => B"000" & X"000",
      REG_HBM_MAP_T2_CH0 => B"000" & X"000",
      REG_HBM_MAP_T2_CH1 => B"000" & X"000",
      REG_HBM_MAP_T2_CH10 => B"000" & X"000",
      REG_HBM_MAP_T2_CH11 => B"000" & X"000",
      REG_HBM_MAP_T2_CH12 => B"000" & X"000",
      REG_HBM_MAP_T2_CH13 => B"000" & X"000",
      REG_HBM_MAP_T2_CH14 => B"000" & X"000",
      REG_HBM_MAP_T2_CH15 => B"000" & X"000",
      REG_HBM_MAP_T2_CH2 => B"000" & X"000",
      REG_HBM_MAP_T2_CH3 => B"000" & X"000",
      REG_HBM_MAP_T2_CH4 => B"000" & X"000",
      REG_HBM_MAP_T2_CH5 => B"000" & X"000",
      REG_HBM_MAP_T2_CH6 => B"000" & X"000",
      REG_HBM_MAP_T2_CH7 => B"000" & X"000",
      REG_HBM_MAP_T2_CH8 => B"000" & X"000",
      REG_HBM_MAP_T2_CH9 => B"000" & X"000",
      REG_HBM_MAP_T3_CH0 => B"000" & X"000",
      REG_HBM_MAP_T3_CH1 => B"000" & X"000",
      REG_HBM_MAP_T3_CH10 => B"000" & X"000",
      REG_HBM_MAP_T3_CH11 => B"000" & X"000",
      REG_HBM_MAP_T3_CH12 => B"000" & X"000",
      REG_HBM_MAP_T3_CH13 => B"000" & X"000",
      REG_HBM_MAP_T3_CH14 => B"000" & X"000",
      REG_HBM_MAP_T3_CH15 => B"000" & X"000",
      REG_HBM_MAP_T3_CH2 => B"000" & X"000",
      REG_HBM_MAP_T3_CH3 => B"000" & X"000",
      REG_HBM_MAP_T3_CH4 => B"000" & X"000",
      REG_HBM_MAP_T3_CH5 => B"000" & X"000",
      REG_HBM_MAP_T3_CH6 => B"000" & X"000",
      REG_HBM_MAP_T3_CH7 => B"000" & X"000",
      REG_HBM_MAP_T3_CH8 => B"000" & X"000",
      REG_HBM_MAP_T3_CH9 => B"000" & X"000",
      REG_MODE_SELECT => X"0000",
      REG_NMU_BYPASS_EN => '0',
      REG_OUTSTANDING_RD_TXN => B"100" & X"0",
      REG_OUTSTANDING_WR_TXN => B"100" & X"0",
      REG_PRIORITY => B"00",
      REG_RD_AXPROT_SEL => B"00" & X"0",
      REG_RD_RATE_CREDIT_DROP => B"00" & X"05",
      REG_RD_RATE_CREDIT_LIMIT => B"00" & X"100",
      REG_RD_VCA_TOKEN0 => X"10",
      REG_RESP_SRC_ID_MASK => X"000",
      REG_RPOISON_TO_SLVERR => '0',
      REG_RROB_RAM_SETTING => B"0" & X"12",
      REG_SMID_SEL => X"00000",
      REG_SRC => X"000",
      REG_TBASE_AXI_TIMEOUT => X"1",
      REG_TBASE_MODE_RLIMIT_RD => B"010",
      REG_TBASE_MODE_RLIMIT_WR => B"010",
      REG_TBASE_TRK_TIMEOUT => X"1",
      REG_USER_DST0 => B"000" & X"000",
      REG_USER_DST1 => B"000" & X"000",
      REG_USER_DST10 => B"000" & X"000",
      REG_USER_DST11 => B"000" & X"000",
      REG_USER_DST12 => B"000" & X"000",
      REG_USER_DST13 => B"000" & X"000",
      REG_USER_DST14 => B"000" & X"000",
      REG_USER_DST15 => B"000" & X"000",
      REG_USER_DST2 => B"000" & X"000",
      REG_USER_DST3 => B"000" & X"000",
      REG_USER_DST4 => B"000" & X"000",
      REG_USER_DST5 => B"000" & X"000",
      REG_USER_DST6 => B"000" & X"000",
      REG_USER_DST7 => B"000" & X"000",
      REG_USER_DST8 => B"000" & X"000",
      REG_USER_DST9 => B"000" & X"000",
      REG_USER_REMAP_CTRL => '0',
      REG_VC_MAP => X"688",
      REG_WBUF_LAUNCH_SIZE => B"01" & X"0",
      REG_WBUF_RAM_SETTING => B"0" & X"12",
      REG_WR_AXPROT_SEL => B"00" & X"0",
      REG_WR_RATE_CREDIT_DROP => B"00" & X"05",
      REG_WR_RATE_CREDIT_LIMIT => B"00" & X"100",
      REG_WR_VCA_TOKEN0 => X"10"
    )
        port map (
      CLK => aclk,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARADDR_PAR(7 downto 0) => B"00000000",
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 1) => NLW_NOC2_NMU512_INST_IF_NOC_AXI_ARID_UNCONNECTED(15 downto 1),
      IF_NOC_AXI_ARID(0) => IF_NOC_AXI_ARID(0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWADDR_PAR(7 downto 0) => B"00000000",
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 1) => NLW_NOC2_NMU512_INST_IF_NOC_AXI_AWID_UNCONNECTED(15 downto 1),
      IF_NOC_AXI_AWID(0) => IF_NOC_AXI_AWID(0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(15 downto 8) => NLW_NOC2_NMU512_INST_IF_NOC_AXI_AWUSER_UNCONNECTED(15 downto 8),
      IF_NOC_AXI_AWUSER(7 downto 0) => IF_NOC_AXI_AWUSER(7 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 1) => NLW_NOC2_NMU512_INST_IF_NOC_AXI_BID_UNCONNECTED(15 downto 1),
      IF_NOC_AXI_BID(0) => IF_NOC_AXI_BID(0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BUSER(15 downto 0) => NLW_NOC2_NMU512_INST_IF_NOC_AXI_BUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(511 downto 32) => NLW_NOC2_NMU512_INST_IF_NOC_AXI_RDATA_UNCONNECTED(511 downto 32),
      IF_NOC_AXI_RDATA(31 downto 0) => IF_NOC_AXI_RDATA(31 downto 0),
      IF_NOC_AXI_RDATA_PAR(63 downto 0) => NLW_NOC2_NMU512_INST_IF_NOC_AXI_RDATA_PAR_UNCONNECTED(63 downto 0),
      IF_NOC_AXI_RID(15 downto 1) => NLW_NOC2_NMU512_INST_IF_NOC_AXI_RID_UNCONNECTED(15 downto 1),
      IF_NOC_AXI_RID(0) => IF_NOC_AXI_RID(0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RPOISON => NLW_NOC2_NMU512_INST_IF_NOC_AXI_RPOISON_UNCONNECTED,
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(15 downto 0) => NLW_NOC2_NMU512_INST_IF_NOC_AXI_RUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_TDEST(9 downto 0) => NLW_NOC2_NMU512_INST_IF_NOC_AXI_TDEST_UNCONNECTED(9 downto 0),
      IF_NOC_AXI_WDATA(511 downto 32) => NLW_NOC2_NMU512_INST_IF_NOC_AXI_WDATA_UNCONNECTED(511 downto 32),
      IF_NOC_AXI_WDATA(31 downto 0) => IF_NOC_AXI_WDATA(31 downto 0),
      IF_NOC_AXI_WDATA_PAR(63 downto 0) => B"0000000000000000000000000000000000000000000000000000000000000000",
      IF_NOC_AXI_WID(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WPOISON => '0',
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(63 downto 4) => NLW_NOC2_NMU512_INST_IF_NOC_AXI_WSTRB_UNCONNECTED(63 downto 4),
      IF_NOC_AXI_WSTRB(3 downto 0) => IF_NOC_AXI_WSTRB(3 downto 0),
      IF_NOC_AXI_WUSER(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN => NLW_NOC2_NMU512_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED,
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT_EN => '1',
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_IN_NOC_VALID_EN => '1',
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN_EN => '1',
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT_EN => NLW_NOC2_NMU512_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID_EN => NLW_NOC2_NMU512_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED,
      NMU => NMU,
      NMU_FIREWALL_RD_ERR => NLW_NOC2_NMU512_INST_NMU_FIREWALL_RD_ERR_UNCONNECTED,
      NMU_FIREWALL_WR_ERR => NLW_NOC2_NMU512_INST_NMU_FIREWALL_WR_ERR_UNCONNECTED,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(3 downto 0) => B"0000",
      NMU_USR_INTERRUPT_IN(3 downto 0) => B"0000",
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(3 downto 0) => B"0000"
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0 is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0 : entity is "noc2_nmu_0,noc_nmu_v1_0_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0 : entity is "noc2_nmu_v1_0_4_0,Vivado 2018.1.0";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0 is
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST16 : string;
  attribute REG_ADDR_DST16 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST17 : string;
  attribute REG_ADDR_DST17 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST18 : string;
  attribute REG_ADDR_DST18 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST19 : string;
  attribute REG_ADDR_DST19 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST20 : string;
  attribute REG_ADDR_DST20 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST21 : string;
  attribute REG_ADDR_DST21 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST22 : string;
  attribute REG_ADDR_DST22 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST23 : string;
  attribute REG_ADDR_DST23 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST24 : string;
  attribute REG_ADDR_DST24 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST25 : string;
  attribute REG_ADDR_DST25 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST26 : string;
  attribute REG_ADDR_DST26 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST27 : string;
  attribute REG_ADDR_DST27 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST28 : string;
  attribute REG_ADDR_DST28 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST29 : string;
  attribute REG_ADDR_DST29 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST30 : string;
  attribute REG_ADDR_DST30 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST31 : string;
  attribute REG_ADDR_DST31 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "18'b000000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR16 : string;
  attribute REG_ADDR_MADDR16 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR17 : string;
  attribute REG_ADDR_MADDR17 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR18 : string;
  attribute REG_ADDR_MADDR18 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR19 : string;
  attribute REG_ADDR_MADDR19 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR20 : string;
  attribute REG_ADDR_MADDR20 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR21 : string;
  attribute REG_ADDR_MADDR21 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR22 : string;
  attribute REG_ADDR_MADDR22 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR23 : string;
  attribute REG_ADDR_MADDR23 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR24 : string;
  attribute REG_ADDR_MADDR24 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR25 : string;
  attribute REG_ADDR_MADDR25 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR26 : string;
  attribute REG_ADDR_MADDR26 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR27 : string;
  attribute REG_ADDR_MADDR27 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR28 : string;
  attribute REG_ADDR_MADDR28 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR29 : string;
  attribute REG_ADDR_MADDR29 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR30 : string;
  attribute REG_ADDR_MADDR30 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR31 : string;
  attribute REG_ADDR_MADDR31 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK16 : string;
  attribute REG_ADDR_MASK16 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK17 : string;
  attribute REG_ADDR_MASK17 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK18 : string;
  attribute REG_ADDR_MASK18 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK19 : string;
  attribute REG_ADDR_MASK19 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK20 : string;
  attribute REG_ADDR_MASK20 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK21 : string;
  attribute REG_ADDR_MASK21 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK22 : string;
  attribute REG_ADDR_MASK22 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK23 : string;
  attribute REG_ADDR_MASK23 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK24 : string;
  attribute REG_ADDR_MASK24 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK25 : string;
  attribute REG_ADDR_MASK25 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK26 : string;
  attribute REG_ADDR_MASK26 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK27 : string;
  attribute REG_ADDR_MASK27 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK28 : string;
  attribute REG_ADDR_MASK28 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK29 : string;
  attribute REG_ADDR_MASK29 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK30 : string;
  attribute REG_ADDR_MASK30 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK31 : string;
  attribute REG_ADDR_MASK31 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR16 : string;
  attribute REG_ADDR_RPADDR16 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR17 : string;
  attribute REG_ADDR_RPADDR17 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR18 : string;
  attribute REG_ADDR_RPADDR18 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR19 : string;
  attribute REG_ADDR_RPADDR19 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR20 : string;
  attribute REG_ADDR_RPADDR20 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR21 : string;
  attribute REG_ADDR_RPADDR21 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR22 : string;
  attribute REG_ADDR_RPADDR22 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR23 : string;
  attribute REG_ADDR_RPADDR23 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR24 : string;
  attribute REG_ADDR_RPADDR24 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR25 : string;
  attribute REG_ADDR_RPADDR25 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR26 : string;
  attribute REG_ADDR_RPADDR26 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR27 : string;
  attribute REG_ADDR_RPADDR27 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR28 : string;
  attribute REG_ADDR_RPADDR28 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR29 : string;
  attribute REG_ADDR_RPADDR29 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR30 : string;
  attribute REG_ADDR_RPADDR30 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR31 : string;
  attribute REG_ADDR_RPADDR31 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_FPD_AFI_FS_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_FS_0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_FPD_AFI_FS_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_FS_1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_FPD_GIC : string;
  attribute REG_ADR_MAP_FPD_GIC of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_HNIC : string;
  attribute REG_ADR_MAP_HNIC of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_OCM : string;
  attribute REG_ADR_MAP_OCM of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_ADR_MAP_XSPI : string;
  attribute REG_ADR_MAP_XSPI of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_AFWS_EN : string;
  attribute REG_AFWS_EN of bd_32f6_S00_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_AFWS_INTR_EN : string;
  attribute REG_AFWS_INTR_EN of bd_32f6_S00_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_AFWS_TIMEOUT_ERR_EN : string;
  attribute REG_AFWS_TIMEOUT_ERR_EN of bd_32f6_S00_AXI_nmu_0_top_INST : label is "4'b0000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of bd_32f6_S00_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of bd_32f6_S00_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of bd_32f6_S00_AXI_nmu_0_top_INST : label is "4'b1010";
  attribute REG_DDR_ADR_MAP0_0 : string;
  attribute REG_DDR_ADR_MAP0_0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP0_1 : string;
  attribute REG_DDR_ADR_MAP0_1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "6'b000001";
  attribute REG_DDR_ADR_MAP1_0 : string;
  attribute REG_DDR_ADR_MAP1_0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP1_1 : string;
  attribute REG_DDR_ADR_MAP1_1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "6'b000001";
  attribute REG_DDR_ADR_MAP2_0 : string;
  attribute REG_DDR_ADR_MAP2_0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP2_1 : string;
  attribute REG_DDR_ADR_MAP2_1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "6'b000001";
  attribute REG_DDR_ADR_MAP3_0 : string;
  attribute REG_DDR_ADR_MAP3_0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP3_1 : string;
  attribute REG_DDR_ADR_MAP3_1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "6'b000001";
  attribute REG_DDR_ADR_MAP4_0 : string;
  attribute REG_DDR_ADR_MAP4_0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP4_1 : string;
  attribute REG_DDR_ADR_MAP4_1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "6'b000001";
  attribute REG_DDR_ADR_MAP5_0 : string;
  attribute REG_DDR_ADR_MAP5_0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP5_1 : string;
  attribute REG_DDR_ADR_MAP5_1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "6'b000001";
  attribute REG_DDR_ADR_MAP6_0 : string;
  attribute REG_DDR_ADR_MAP6_0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP6_1 : string;
  attribute REG_DDR_ADR_MAP6_1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "6'b000001";
  attribute REG_DDR_ADR_MAP7_0 : string;
  attribute REG_DDR_ADR_MAP7_0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_DDR_ADR_MAP7_1 : string;
  attribute REG_DDR_ADR_MAP7_1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "6'b000001";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DDR_DST_MAP10 : string;
  attribute REG_DDR_DST_MAP10 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DDR_DST_MAP11 : string;
  attribute REG_DDR_DST_MAP11 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DDR_DST_MAP12 : string;
  attribute REG_DDR_DST_MAP12 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DDR_DST_MAP13 : string;
  attribute REG_DDR_DST_MAP13 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DDR_DST_MAP14 : string;
  attribute REG_DDR_DST_MAP14 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DDR_DST_MAP15 : string;
  attribute REG_DDR_DST_MAP15 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DDR_DST_MAP8 : string;
  attribute REG_DDR_DST_MAP8 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DDR_DST_MAP9 : string;
  attribute REG_DDR_DST_MAP9 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of bd_32f6_S00_AXI_nmu_0_top_INST : label is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of bd_32f6_S00_AXI_nmu_0_top_INST : label is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of bd_32f6_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_NMU_BYPASS_EN : string;
  attribute REG_NMU_BYPASS_EN of bd_32f6_S00_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of bd_32f6_S00_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of bd_32f6_S00_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of bd_32f6_S00_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of bd_32f6_S00_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of bd_32f6_S00_AXI_nmu_0_top_INST : label is "10'b0000000101";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of bd_32f6_S00_AXI_nmu_0_top_INST : label is "14'b00000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "8'b00010000";
  attribute REG_RESP_SRC_ID_MASK : string;
  attribute REG_RESP_SRC_ID_MASK of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of bd_32f6_S00_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of bd_32f6_S00_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of bd_32f6_S00_AXI_nmu_0_top_INST : label is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of bd_32f6_S00_AXI_nmu_0_top_INST : label is "4'b0001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of bd_32f6_S00_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of bd_32f6_S00_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of bd_32f6_S00_AXI_nmu_0_top_INST : label is "4'b0001";
  attribute REG_USER_DST0 : string;
  attribute REG_USER_DST0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_DST1 : string;
  attribute REG_USER_DST1 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_DST10 : string;
  attribute REG_USER_DST10 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_DST11 : string;
  attribute REG_USER_DST11 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_DST12 : string;
  attribute REG_USER_DST12 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_DST13 : string;
  attribute REG_USER_DST13 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_DST14 : string;
  attribute REG_USER_DST14 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_DST15 : string;
  attribute REG_USER_DST15 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_DST2 : string;
  attribute REG_USER_DST2 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_DST3 : string;
  attribute REG_USER_DST3 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_DST4 : string;
  attribute REG_USER_DST4 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_DST5 : string;
  attribute REG_USER_DST5 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_DST6 : string;
  attribute REG_USER_DST6 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_DST7 : string;
  attribute REG_USER_DST7 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_DST8 : string;
  attribute REG_USER_DST8 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_DST9 : string;
  attribute REG_USER_DST9 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "15'b000000000000000";
  attribute REG_USER_REMAP_CTRL : string;
  attribute REG_USER_REMAP_CTRL of bd_32f6_S00_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of bd_32f6_S00_AXI_nmu_0_top_INST : label is "12'b011010001000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of bd_32f6_S00_AXI_nmu_0_top_INST : label is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of bd_32f6_S00_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of bd_32f6_S00_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of bd_32f6_S00_AXI_nmu_0_top_INST : label is "10'b0000000101";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of bd_32f6_S00_AXI_nmu_0_top_INST : label is "14'b00000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of bd_32f6_S00_AXI_nmu_0_top_INST : label is "8'b00010000";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WVALID";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RDY";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RDY";
  attribute dont_touch : string;
  attribute dont_touch of NMU : signal is "true";
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk aclk";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF SAXI4:SAXI_STREAM, FREQ_HZ 100000000, PHASE 0.000";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WSTRB : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WSTRB";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RETURN";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 SNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 SNPP VALID";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_IN_NOC_VALID : signal is "XIL_INTERFACENAME SNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RETURN";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "XIL_INTERFACENAME MNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 MNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 MNPP VALID";
begin
bd_32f6_S00_AXI_nmu_0_top_INST: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0_top
     port map (
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(0) => IF_NOC_AXI_ARID(0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(0) => IF_NOC_AXI_AWID(0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(7 downto 0) => IF_NOC_AXI_AWUSER(7 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(0) => IF_NOC_AXI_BID(0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(31 downto 0) => IF_NOC_AXI_RDATA(31 downto 0),
      IF_NOC_AXI_RID(0) => IF_NOC_AXI_RID(0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_WDATA(31 downto 0) => IF_NOC_AXI_WDATA(31 downto 0),
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(3 downto 0) => IF_NOC_AXI_WSTRB(3 downto 0),
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      aclk => aclk
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6 is
  port (
    M00_INI_internoc : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S00_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S00_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awuser : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_bid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_rid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    S00_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    aclk0 : in STD_LOGIC
  );
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6 : entity is "RP2_RM2_inst_0_axi_noc2_0_0.hwdef";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6 is
  signal \<const0>\ : STD_LOGIC;
  signal NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED : STD_LOGIC;
  signal NLW_S00_AXI_nmu_NMU_UNCONNECTED : STD_LOGIC;
  signal NLW_S00_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED : STD_LOGIC_VECTOR ( 181 downto 0 );
  signal NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of S00_AXI_nmu : label is "noc2_nmu_0,noc_nmu_v1_0_0,{}";
  attribute DONT_TOUCH : boolean;
  attribute DONT_TOUCH of S00_AXI_nmu : label is std.standard.true;
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of S00_AXI_nmu : label is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of S00_AXI_nmu : label is "noc2_nmu_v1_0_4_0,Vivado 2018.1.0";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk0 : signal is "xilinx.com:signal:clock:1.0 CLK.ACLK0 CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk0 : signal is "XIL_INTERFACENAME CLK.ACLK0, ASSOCIATED_BUSIF S00_AXI, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of M00_INI_internoc : signal is "xilinx.com:interface:inimm:1.0 M00_INI INTERNOC";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of M00_INI_internoc : signal is "Master";
  attribute X_INTERFACE_PARAMETER of M00_INI_internoc : signal is "XIL_INTERFACENAME M00_INI, ADDR_WIDTH 64, COMPUTED_STRATEGY driver, INI_STRATEGY driver, MY_CATEGORY pl, NOC_ID -1, WRITE_BUFFER_SIZE 80";
  attribute X_INTERFACE_INFO of S00_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR";
  attribute X_INTERFACE_MODE of S00_AXI_araddr : signal is "Slave";
  attribute X_INTERFACE_PARAMETER of S00_AXI_araddr : signal is "XIL_INTERFACENAME S00_AXI, ADDR_WIDTH 64, ARUSER_WIDTH 0, AWUSER_WIDTH 8, BUSER_WIDTH 0, CATEGORY pl, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, CONNECTIONS M00_INI {read_bw {500} write_bw {500} }, DATA_WIDTH 32, FREQ_HZ 333329987, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 1, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 1, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY noc, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, R_LATENCY 300, R_MAX_BURST_LENGTH 256, R_RATE_LIMITER 10, R_TRAFFIC_CLASS BEST_EFFORT, SUPPORTS_NARROW_BURST 1, WRITE_BUFFER_SIZE 80, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0, W_MAX_BURST_LENGTH 256, W_RATE_LIMITER 10, W_TRAFFIC_CLASS BEST_EFFORT";
  attribute X_INTERFACE_INFO of S00_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARBURST";
  attribute X_INTERFACE_INFO of S00_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S00_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARID";
  attribute X_INTERFACE_INFO of S00_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARLEN";
  attribute X_INTERFACE_INFO of S00_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S00_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT";
  attribute X_INTERFACE_INFO of S00_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARQOS";
  attribute X_INTERFACE_INFO of S00_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute X_INTERFACE_INFO of S00_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREGION";
  attribute X_INTERFACE_INFO of S00_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S00_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute X_INTERFACE_INFO of S00_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR";
  attribute X_INTERFACE_INFO of S00_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWBURST";
  attribute X_INTERFACE_INFO of S00_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S00_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWID";
  attribute X_INTERFACE_INFO of S00_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWLEN";
  attribute X_INTERFACE_INFO of S00_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S00_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT";
  attribute X_INTERFACE_INFO of S00_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWQOS";
  attribute X_INTERFACE_INFO of S00_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute X_INTERFACE_INFO of S00_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREGION";
  attribute X_INTERFACE_INFO of S00_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S00_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWUSER";
  attribute X_INTERFACE_INFO of S00_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute X_INTERFACE_INFO of S00_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BID";
  attribute X_INTERFACE_INFO of S00_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute X_INTERFACE_INFO of S00_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BRESP";
  attribute X_INTERFACE_INFO of S00_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute X_INTERFACE_INFO of S00_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RDATA";
  attribute X_INTERFACE_INFO of S00_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RID";
  attribute X_INTERFACE_INFO of S00_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RLAST";
  attribute X_INTERFACE_INFO of S00_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute X_INTERFACE_INFO of S00_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RRESP";
  attribute X_INTERFACE_INFO of S00_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RVALID";
  attribute X_INTERFACE_INFO of S00_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WDATA";
  attribute X_INTERFACE_INFO of S00_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WLAST";
  attribute X_INTERFACE_INFO of S00_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WREADY";
  attribute X_INTERFACE_INFO of S00_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB";
  attribute X_INTERFACE_INFO of S00_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WVALID";
begin
  M00_INI_internoc(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
S00_AXI_nmu: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6_S00_AXI_nmu_0
     port map (
      IF_NOC_AXI_ARADDR(63 downto 0) => S00_AXI_araddr(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => S00_AXI_arburst(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => S00_AXI_arcache(3 downto 0),
      IF_NOC_AXI_ARID(0) => S00_AXI_arid(0),
      IF_NOC_AXI_ARLEN(7 downto 0) => S00_AXI_arlen(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => S00_AXI_arlock(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => S00_AXI_arprot(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => S00_AXI_arqos(3 downto 0),
      IF_NOC_AXI_ARREADY => S00_AXI_arready(0),
      IF_NOC_AXI_ARREGION(3 downto 0) => S00_AXI_arregion(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => S00_AXI_arsize(2 downto 0),
      IF_NOC_AXI_ARVALID => S00_AXI_arvalid(0),
      IF_NOC_AXI_AWADDR(63 downto 0) => S00_AXI_awaddr(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => S00_AXI_awburst(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => S00_AXI_awcache(3 downto 0),
      IF_NOC_AXI_AWID(0) => S00_AXI_awid(0),
      IF_NOC_AXI_AWLEN(7 downto 0) => S00_AXI_awlen(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => S00_AXI_awlock(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => S00_AXI_awprot(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => S00_AXI_awqos(3 downto 0),
      IF_NOC_AXI_AWREADY => S00_AXI_awready(0),
      IF_NOC_AXI_AWREGION(3 downto 0) => S00_AXI_awregion(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => S00_AXI_awsize(2 downto 0),
      IF_NOC_AXI_AWUSER(7 downto 0) => S00_AXI_awuser(7 downto 0),
      IF_NOC_AXI_AWVALID => S00_AXI_awvalid(0),
      IF_NOC_AXI_BID(0) => S00_AXI_bid(0),
      IF_NOC_AXI_BREADY => S00_AXI_bready(0),
      IF_NOC_AXI_BRESP(1 downto 0) => S00_AXI_bresp(1 downto 0),
      IF_NOC_AXI_BVALID => S00_AXI_bvalid(0),
      IF_NOC_AXI_RDATA(31 downto 0) => S00_AXI_rdata(31 downto 0),
      IF_NOC_AXI_RID(0) => S00_AXI_rid(0),
      IF_NOC_AXI_RLAST(0) => S00_AXI_rlast(0),
      IF_NOC_AXI_RREADY => S00_AXI_rready(0),
      IF_NOC_AXI_RRESP(1 downto 0) => S00_AXI_rresp(1 downto 0),
      IF_NOC_AXI_RVALID => S00_AXI_rvalid(0),
      IF_NOC_AXI_WDATA(31 downto 0) => S00_AXI_wdata(31 downto 0),
      IF_NOC_AXI_WLAST(0) => S00_AXI_wlast(0),
      IF_NOC_AXI_WREADY => S00_AXI_wready(0),
      IF_NOC_AXI_WSTRB(3 downto 0) => S00_AXI_wstrb(3 downto 0),
      IF_NOC_AXI_WVALID => S00_AXI_wvalid(0),
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => '0',
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => NLW_S00_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => B"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED(7 downto 0),
      NMU => NLW_S00_AXI_nmu_NMU_UNCONNECTED,
      NMU_RD_DEST_MODE => '0',
      NMU_WR_DEST_MODE => '0',
      aclk => aclk0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "RP2_RM2_inst_0_axi_noc2_0_0,bd_32f6,{}";
  attribute \DesignAttr:segmented_configuration\ : boolean;
  attribute \DesignAttr:segmented_configuration\ of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is std.standard.true;
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "bd_32f6,Vivado 2026.1";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of inst : label is "RP2_RM2_inst_0_axi_noc2_0_0.hwdef";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk0 : signal is "xilinx.com:signal:clock:1.0 CLK.aclk0 CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of aclk0 : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk0 : signal is "XIL_INTERFACENAME CLK.aclk0, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, ASSOCIATED_BUSIF S00_AXI, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of M00_INI_internoc : signal is "xilinx.com:interface:inimm:1.0 M00_INI INTERNOC";
  attribute X_INTERFACE_MODE of M00_INI_internoc : signal is "master";
  attribute X_INTERFACE_PARAMETER of M00_INI_internoc : signal is "XIL_INTERFACENAME M00_INI, ADDR_WIDTH 64, INI_STRATEGY driver, COMPUTED_STRATEGY driver, WRITE_BUFFER_SIZE 80, NOC_ID -1, MY_CATEGORY pl";
  attribute X_INTERFACE_INFO of S00_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR";
  attribute X_INTERFACE_INFO of S00_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARBURST";
  attribute X_INTERFACE_INFO of S00_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S00_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARID";
  attribute X_INTERFACE_INFO of S00_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARLEN";
  attribute X_INTERFACE_INFO of S00_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S00_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT";
  attribute X_INTERFACE_INFO of S00_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARQOS";
  attribute X_INTERFACE_INFO of S00_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute X_INTERFACE_INFO of S00_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREGION";
  attribute X_INTERFACE_INFO of S00_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S00_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute X_INTERFACE_INFO of S00_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR";
  attribute X_INTERFACE_MODE of S00_AXI_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of S00_AXI_awaddr : signal is "XIL_INTERFACENAME S00_AXI, DATA_WIDTH 32, PROTOCOL AXI4, FREQ_HZ 333329987, ID_WIDTH 1, ADDR_WIDTH 64, AWUSER_WIDTH 8, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 1, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, R_TRAFFIC_CLASS BEST_EFFORT, W_TRAFFIC_CLASS BEST_EFFORT, R_LATENCY 300, R_RATE_LIMITER 10, W_RATE_LIMITER 10, R_MAX_BURST_LENGTH 256, W_MAX_BURST_LENGTH 256, CONNECTIONS M00_INI {read_bw {500} write_bw {500} }, WRITE_BUFFER_SIZE 80, MY_CATEGORY noc, CATEGORY pl";
  attribute X_INTERFACE_INFO of S00_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWBURST";
  attribute X_INTERFACE_INFO of S00_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S00_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWID";
  attribute X_INTERFACE_INFO of S00_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWLEN";
  attribute X_INTERFACE_INFO of S00_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S00_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT";
  attribute X_INTERFACE_INFO of S00_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWQOS";
  attribute X_INTERFACE_INFO of S00_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute X_INTERFACE_INFO of S00_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREGION";
  attribute X_INTERFACE_INFO of S00_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S00_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWUSER";
  attribute X_INTERFACE_INFO of S00_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute X_INTERFACE_INFO of S00_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BID";
  attribute X_INTERFACE_INFO of S00_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute X_INTERFACE_INFO of S00_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BRESP";
  attribute X_INTERFACE_INFO of S00_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute X_INTERFACE_INFO of S00_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RDATA";
  attribute X_INTERFACE_INFO of S00_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RID";
  attribute X_INTERFACE_INFO of S00_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RLAST";
  attribute X_INTERFACE_INFO of S00_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute X_INTERFACE_INFO of S00_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RRESP";
  attribute X_INTERFACE_INFO of S00_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RVALID";
  attribute X_INTERFACE_INFO of S00_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WDATA";
  attribute X_INTERFACE_INFO of S00_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WLAST";
  attribute X_INTERFACE_INFO of S00_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WREADY";
  attribute X_INTERFACE_INFO of S00_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB";
  attribute X_INTERFACE_INFO of S00_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WVALID";
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_32f6
     port map (
      M00_INI_internoc(0) => M00_INI_internoc(0),
      S00_AXI_araddr(63 downto 0) => S00_AXI_araddr(63 downto 0),
      S00_AXI_arburst(1 downto 0) => S00_AXI_arburst(1 downto 0),
      S00_AXI_arcache(3 downto 0) => S00_AXI_arcache(3 downto 0),
      S00_AXI_arid(0) => S00_AXI_arid(0),
      S00_AXI_arlen(7 downto 0) => S00_AXI_arlen(7 downto 0),
      S00_AXI_arlock(0) => S00_AXI_arlock(0),
      S00_AXI_arprot(2 downto 0) => S00_AXI_arprot(2 downto 0),
      S00_AXI_arqos(3 downto 0) => S00_AXI_arqos(3 downto 0),
      S00_AXI_arready(0) => S00_AXI_arready(0),
      S00_AXI_arregion(3 downto 0) => S00_AXI_arregion(3 downto 0),
      S00_AXI_arsize(2 downto 0) => S00_AXI_arsize(2 downto 0),
      S00_AXI_arvalid(0) => S00_AXI_arvalid(0),
      S00_AXI_awaddr(63 downto 0) => S00_AXI_awaddr(63 downto 0),
      S00_AXI_awburst(1 downto 0) => S00_AXI_awburst(1 downto 0),
      S00_AXI_awcache(3 downto 0) => S00_AXI_awcache(3 downto 0),
      S00_AXI_awid(0) => S00_AXI_awid(0),
      S00_AXI_awlen(7 downto 0) => S00_AXI_awlen(7 downto 0),
      S00_AXI_awlock(0) => S00_AXI_awlock(0),
      S00_AXI_awprot(2 downto 0) => S00_AXI_awprot(2 downto 0),
      S00_AXI_awqos(3 downto 0) => S00_AXI_awqos(3 downto 0),
      S00_AXI_awready(0) => S00_AXI_awready(0),
      S00_AXI_awregion(3 downto 0) => S00_AXI_awregion(3 downto 0),
      S00_AXI_awsize(2 downto 0) => S00_AXI_awsize(2 downto 0),
      S00_AXI_awuser(7 downto 0) => S00_AXI_awuser(7 downto 0),
      S00_AXI_awvalid(0) => S00_AXI_awvalid(0),
      S00_AXI_bid(0) => S00_AXI_bid(0),
      S00_AXI_bready(0) => S00_AXI_bready(0),
      S00_AXI_bresp(1 downto 0) => S00_AXI_bresp(1 downto 0),
      S00_AXI_bvalid(0) => S00_AXI_bvalid(0),
      S00_AXI_rdata(31 downto 0) => S00_AXI_rdata(31 downto 0),
      S00_AXI_rid(0) => S00_AXI_rid(0),
      S00_AXI_rlast(0) => S00_AXI_rlast(0),
      S00_AXI_rready(0) => S00_AXI_rready(0),
      S00_AXI_rresp(1 downto 0) => S00_AXI_rresp(1 downto 0),
      S00_AXI_rvalid(0) => S00_AXI_rvalid(0),
      S00_AXI_wdata(31 downto 0) => S00_AXI_wdata(31 downto 0),
      S00_AXI_wlast(0) => S00_AXI_wlast(0),
      S00_AXI_wready(0) => S00_AXI_wready(0),
      S00_AXI_wstrb(3 downto 0) => S00_AXI_wstrb(3 downto 0),
      S00_AXI_wvalid(0) => S00_AXI_wvalid(0),
      aclk0 => aclk0
    );
end STRUCTURE;
