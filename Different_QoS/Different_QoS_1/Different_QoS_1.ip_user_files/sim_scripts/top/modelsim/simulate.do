onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc"  -L xil_defaultlib -L xilinx_vip -L xpm -L smartconnect_v1_0 -L proc_sys_reset_v5_0_17 -L axi_infrastructure_v1_1_0 -L axi_register_slice_v2_1_37 -L axi_vip_v1_1_23 -L ps11_vip_v1_0_5 -L mmi_v1_0_6 -L noc2_nmu_sim_v1_0_1 -L noc_mc_ddr5_phy_v1_0_5 -L axis_dbg_stub_v1_0_1 -L xlconstant_v1_1_11 -L axis_dbg_sync_v1_0_1 -L axis_ila_intf_v1_0_3 -L axis_cap_ctrl_v1_0_2 -L axis_mu_v1_0_2 -L axis_itct_v1_0_2 -L axis_ila_pp_v1_0_2 -L axis_mem_v1_0_4 -L axis_vio_v1_0_16 -L axis_infrastructure_v1_1_1 -L axi4stream_vip_v1_1_22 -L perf_axi_tg_v1_0_20 -L axi_apb_bridge_v3_0_22 -L sim_trig_v1_0_18 -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -lib xil_defaultlib xil_defaultlib.top xil_defaultlib.glbl

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {top.udo}

run 1000ns

quit -force
