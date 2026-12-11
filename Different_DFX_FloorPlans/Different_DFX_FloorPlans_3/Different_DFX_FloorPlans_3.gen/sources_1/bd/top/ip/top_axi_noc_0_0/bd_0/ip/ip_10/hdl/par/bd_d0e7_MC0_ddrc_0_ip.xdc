#########:
########


set_property IOSTANDARD LVSTL05_10 [get_ports {ch0_lpddr5_dq[*] ch0_lpddr5_ca[*]}]
set_property IOSTANDARD DIFF_LVSTL05_10 [get_ports {ch0_lpddr5_ck_t[*] ch0_lpddr5_ck_c[*] ch0_lpddr5_wck_t[*] ch0_lpddr5_wck_c[*]}]
set_property OUTPUT_IMPEDANCE RDRV_40_40 [get_ports {ch0_lpddr5_dq[*]}]
set_property OUTPUT_IMPEDANCE RDRV_40_40 [get_ports {ch0_lpddr5_ca[*] ch0_lpddr5_ck_t[*] ch0_lpddr5_ck_c[*] ch0_lpddr5_wck_t[*] ch0_lpddr5_wck_c[*]}]
   
set_property CTLE_EQ CTLE_EQ_LEVEL2 [get_ports {ch0_lpddr5_dq[*]}]
set_property ODT RTT_40 [get_ports {ch0_lpddr5_dq[*]}]  
set_property IOSTANDARD LVSTL05_10 [get_ports {ch0_lpddr5_dmi[*]}]
set_property OUTPUT_IMPEDANCE RDRV_40_40 [get_ports {ch0_lpddr5_dmi[*]}]
set_property ODT RTT_40 [get_ports {ch0_lpddr5_dmi[*]}]
   
set_property CTLE_EQ CTLE_EQ_LEVEL2 [get_ports {ch0_lpddr5_dmi[*]}]
set_property IOSTANDARD LVCMOS10 [get_ports {ch0_lpddr5_cs[*]}]
set_property IOSTANDARD DIFF_LVSTL05_10 [get_ports {ch0_lpddr5_rdqs_t[*] ch0_lpddr5_rdqs_c[*]}]
set_property IOSTANDARD LVCMOS10 [get_ports {ch0_lpddr5_reset_n}]
set_property ODT RTT_40 [get_ports {ch0_lpddr5_rdqs_t[*] ch0_lpddr5_rdqs_c[*]}]
set_property CTLE_EQ CTLE_EQ_LEVEL5 [get_ports {ch0_lpddr5_rdqs_t[*] ch0_lpddr5_rdqs_c[*]}]
set_property PULLTYPE PULLDOWN [get_ports ch0_lpddr5_rdqs_t[*]]
set_property SLEW FAST [get_ports {ch0_lpddr5_dq[*] ch0_lpddr5_cs[*] ch0_lpddr5_ca[*] ch0_lpddr5_ck_t[*] ch0_lpddr5_ck_c[*] ch0_lpddr5_wck_t[*] ch0_lpddr5_wck_c[*]}]
set_property SLEW FAST [get_ports {ch0_lpddr5_reset_n}]
set_property SLEW FAST [get_ports {ch0_lpddr5_dmi[*]}]
### 
#####
