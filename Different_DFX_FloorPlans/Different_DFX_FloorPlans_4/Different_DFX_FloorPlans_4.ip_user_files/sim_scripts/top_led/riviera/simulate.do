transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+top_led  -L xil_defaultlib -L xilinx_vip -L xpm -L xbip_utils_v3_0_16 -L c_reg_fd_v12_0_12 -L xbip_dsp48_wrapper_v3_0_7 -L xbip_pipe_v3_0_12 -L c_addsub_v12_0_22 -L c_counter_binary_v12_0_23 -L proc_sys_reset_v5_0_17 -L smartconnect_v1_0 -L axi_infrastructure_v1_1_0 -L axi_register_slice_v2_1_37 -L axi_vip_v1_1_23 -L ps11_vip_v1_0_5 -L mmi_v1_0_6 -L noc2_nmu_sim_v1_0_1 -L noc_mc_ddr5_phy_v1_0_5 -L noc2_nsu_sim_v1_0_2 -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.top_led xil_defaultlib.glbl

do {top_led.udo}

run 1000ns

endsim

quit -force
