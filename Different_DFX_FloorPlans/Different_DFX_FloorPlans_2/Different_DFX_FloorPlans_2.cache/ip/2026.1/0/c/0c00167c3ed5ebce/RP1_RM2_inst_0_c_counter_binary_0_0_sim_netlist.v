// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Tue Nov  3 05:25:26 2026
// Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ RP1_RM2_inst_0_c_counter_binary_0_0_sim_netlist.v
// Design      : RP1_RM2_inst_0_c_counter_binary_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc2ve3858-ssva2112-2MP-e-S
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "RP1_RM2_inst_0_c_counter_binary_0_0,c_counter_binary_v12_0_23,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_counter_binary_v12_0_23,Vivado 2026.1" *) 
(* NotValidForBitStream *)
(* \DesignAttr:segmented_configuration  *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (CLK,
    CE,
    Q);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk_intf CLK" *) (* x_interface_mode = "slave clk_intf" *) (* x_interface_parameter = "XIL_INTERFACENAME clk_intf, ASSOCIATED_BUSIF q_intf:thresh0_intf:l_intf:load_intf:up_intf:sinit_intf:sset_intf, ASSOCIATED_RESET SCLR, ASSOCIATED_CLKEN CE, FREQ_HZ 333329987, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3838_ps11_0_0_pl0_ref_clk, INSERT_VIP 0" *) input CLK;
  (* x_interface_info = "xilinx.com:signal:clockenable:1.0 ce_intf CE" *) (* x_interface_mode = "slave ce_intf" *) (* x_interface_parameter = "XIL_INTERFACENAME ce_intf, POLARITY ACTIVE_HIGH" *) input CE;
  (* x_interface_info = "xilinx.com:signal:data:1.0 q_intf DATA" *) (* x_interface_mode = "master q_intf" *) (* x_interface_parameter = "XIL_INTERFACENAME q_intf, LAYERED_METADATA xilinx.com:interface:datatypes:1.0 {DATA {datatype {name {attribs {resolve_type immediate dependency {} format string minimum {} maximum {}} value data} bitwidth {attribs {resolve_type generated dependency bitwidth format long minimum {} maximum {}} value 4} bitoffset {attribs {resolve_type immediate dependency {} format long minimum {} maximum {}} value 0} integer {signed {attribs {resolve_type immediate dependency {} format bool minimum {} maximum {}} value false}}}} DATA_WIDTH 4}" *) output [3:0]Q;

  wire CE;
  wire CLK;
  wire [3:0]Q;
  wire NLW_U0_THRESH0_UNCONNECTED;

  (* C_AINIT_VAL = "1010" *) 
  (* C_CE_OVERRIDES_SYNC = "0" *) 
  (* C_FB_LATENCY = "0" *) 
  (* C_HAS_CE = "1" *) 
  (* C_HAS_SCLR = "0" *) 
  (* C_HAS_SINIT = "0" *) 
  (* C_HAS_SSET = "0" *) 
  (* C_IMPLEMENTATION = "0" *) 
  (* C_SCLR_OVERRIDES_SSET = "1" *) 
  (* C_SINIT_VAL = "0" *) 
  (* C_VERBOSITY = "0" *) 
  (* C_WIDTH = "4" *) 
  (* C_XDEVICEFAMILY = "versal" *) 
  (* c_count_by = "1" *) 
  (* c_count_mode = "1" *) 
  (* c_count_to = "1010" *) 
  (* c_has_load = "0" *) 
  (* c_has_thresh0 = "0" *) 
  (* c_latency = "1" *) 
  (* c_load_low = "0" *) 
  (* c_restrict_count = "1" *) 
  (* c_thresh0_value = "1" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_c_counter_binary_v12_0_23 U0
       (.CE(CE),
        .CLK(CLK),
        .L({1'b0,1'b0,1'b0,1'b0}),
        .LOAD(1'b0),
        .Q(Q),
        .SCLR(1'b0),
        .SINIT(1'b0),
        .SSET(1'b0),
        .THRESH0(NLW_U0_THRESH0_UNCONNECTED),
        .UP(1'b1));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2026.1"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
pHHLzYDI04o1qfZsmp+cQQtEllvvfQ68+blJyMWL8b971NX6paahfp2q8TOlksyggEy0XdUpquH0
cQZ10secJ/BMVcM+iC4Xmy3uNk6IVVIZdRjtViqg/RV4lG3lnf4oESGA0pQuwv46XJiMVUUUlN5p
pcmgdEA/0BezopAQSlQ=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
sOMK+TiYMTSPauHKQhrEMtvrR8XMgimw+QahF4FjP/8akEWHreafbfquze8nF3GluOxd8AtHImEQ
tXnNTKMNkFK2Psu96gdRm9Kh62QyMT2HzaDNx0cW1VihweCV0ijpm5aYnJqNccwWR4oHr4Wjf7QZ
w8y7/sBywBkQmErq51K7c5bGCIdzDpKo4PlRIPqdAc3X5ZdPgZoalso8UV7U+209l5pQ4ASmt3Bq
oIfaZhENI/4i/caNLwQMV80snYExHDBW9WPrudpShU3Aox3Vl9RtZGkag6h/QzbQZ/24yhIGZNcY
k5ag9Xa6K/IjFPPB7s9nJxtBLOnan0dZepDUjQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
b7xRY5gCOGhWG+hl3lug4OgxW+K3HXnFe7JngdG80GM9o3ZjwdBE9atNjRzMUNtJWD1OpJUPd55v
EQjUrrTB9w+oIDngM+jhz1jTqf195beswJ5wSYym9HmwJQtxM2tPpIfSwF26Z/9fAfWFkf6unbPi
HJSvz7oOrISkreRjghI=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
lSkcUCjoRpibUTE5JX62dgbVNyK6QeR6G/WiGDP+tkRs7XfdUDezklgrJd2dkDsq2kNGgKHs/Kuf
6LqAwkAJzE3bZuzOBGCTG0rsHsKEoFYE2p66JxE1udlAsSkqf0QQeG5M5dVfETh0nmLGN2T3m2d6
DsGm/Q0phU7ERgd76gnT96vwGul3M4tZwm39yxPd7KclCCHCU0VX3LD0A+JcnHQV8BwB376zmEg7
soxPdoEe2rRtWynd88wEw6l+UZOHogMEB/l0Ly17AVgVDoppf8aZFxyx2K8XY4E1j9R3ZUdvDS6s
YMIu+dpCTGshzWKvMIq5QLcm4QGT/bKf0sGhSw==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
bzxKAzyWxc5+iMlQOvPPBGycbHpKKCrCGBO7GP1OT/LP2chwaSxuQRgfJ9D8S5r76OEdF/UymCq7
zdLxAJnUH2WYCpCXv1NRuPfHHepzYf839h1VdHSHOFK41OvdCTtuMGKS/SPkKYM6MBUpIBCbt2cp
/orvRPNhCMOXNw40AqZo7Je6wQyaEz1EBUkn6c+DZv7eUVAdnLmB8f6V3EzNuUnWyCa7fZ0LBFgU
LrJapGjVI2xN0v4LxdAcYdHQmbMCGQTq6o3kx1ND0zyuNZT4pYQDlI1Uwcmb1Q57o33fboXlfRbt
scexkcRK/l1/d8mqQiyJ/QPMoJjAIF9tXBShQg==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2026.1-2030.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
i1WwpTVIQScOLmq94QqAawkGWmzQ4dKtUqUZpKvIfdrTK2lBgR1azPYGcEf8miQeyMUNMcSH8pNH
dAqb3lK6+R9bDhALwwxY7Mp229iZt09SMUkkY50b/fTsEeB78XSbu2MuCT5Ky8wxCd52HGvVHDEH
qAlEfLYxOwDMDp/vMy0c7sMtMCvZb5lR1cMEbbHfazYXSMQ3VcUDGyh2YfHf4x0Zj1J7C+esCqOb
C0bXI0pVq6Gsl02tUAxyUKZxseNecV/kTkiMAmyA/lcrCcA8tVXiVaYprFcXAALdv/quijSfXcyt
tFuc5F8F1BusNomRZSktB3bw+vTzqm5ylX9gYA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
YtY7Qv50OouNBYqmt+/v5cPgNoJo33+h69/r+cgUm0AnsAinWon/a6R0BJzLWoR8P4ZJcA4jHZbZ
SmtpCxGMUFbiybiCr4N5QDoxLAAgHQ9yRZWGHga9UtysgT/8R2/ZFqxDUlrD5WcHfeoUOzsF60nB
9P4ywtsBu5tQqCNDREYJ/NgoOmDx2fUHqUh8RgK7o9B6bSw6as5OSjG4Cel9GLB9EGOG1EhJepgb
1Qxs0zv3sH1o6oX1AjUnEAfjEwIVFHW8Qd3og41VQhfEsIEui5BfMnBYQGMV/sLJABoL5VqULQvi
2Krc/rR8IVB4A8q+cIEFSEMfa+xd7oY/NtUaOA==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
iV+Z1xcigain1GlQHwsHgR6O/saoAEtRjXGYXjvm68j/qvw4s5K/guDL/UUm0FstCGWlbR1C0fyx
jwHMAgPrOOT0ZZGUjiAN8aQGL/PrhGHl+wRF44VaEb8hIYwdWPuwLaeZtjyTylR41WI2OMURiRXZ
mjFddr9EoxLWC26xn1B3bdc8olgMr0UBXMRJRBit3mhfR7W/B4McFTH3Xq8/ollirktJAfwMql8o
5MHh/8QLMbJG1Qmohbmxxi2xHVZEQlI1I6FSk8rpWWerudNbWfaDqrvCXuc+sg7wMGj3C3RmsZVA
ijtyxwvf2w3kdJmYpl/ud/gVwgrlOWrH9ER9ERDw88lYYlpU0/Lfi+yKWUE8AYSy0QGLygZOMIrQ
Z1TGN2x3T2N16M1oh4Ugu5XaW6VaEs3CU2V+Ysn49UkQPH3d1IGKXk6DFEtpO9DJrTRp1BG2Z8rx
bq2nf39ktl2daSY6dH20LCURs3PBHlMPPdPreX2ptbZ1vgQPjGZ8OKkz

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
HgKdCK9kVSPgFajE/WyuVKxQi9rwmQ543cP4ir8sL08KsAviyOenI2Uz+4Y4TzBmkBFxfs0v9ayd
ReFH+OAFB8RGqQ5Z4Is4w1IvocHxEtjZo9leYGQHxHAvQsc9FtDRlaAdjFmUvu3Pdbkq6IFAqFoJ
lsygcpecxOJyLmmIHLhBcb9Y4wuXT3sLmFH8yMEHp7RMnLRZ75m52g9n4zcRw6qhe6C2WUCR9jEY
fz3cvEBYtA7dV8Ndb18DLktJI+efqosnQTBu9aJzH+0B7SdP2iG0XJtcmOwkhDHYyfXBVLpVlucC
5OfN/DmohzER4DPdjvAK8RSUwRLpEgAEWgPQxw==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
XFEejl1NkVBAqdVvLYncIfXG2r7EB5HEHJwh7XNI1JMag6LgXutvI39qx6ZEHnH7gXiScHNkO4C1
sa1NI+Vcvy81sCmE8IsHxUzUbyBzgSOQ9uzEKOevUT1eth4ui3vpCh6yi7FzpV/SPTdagt9oo1wj
B3dBUYecJz0Z+TE9Q32tAiteCJpgFvYOtJopWnDplxWXjrhhoTO/wBddWufRqC5QlkUH4q4e7mMG
eGUmp8RUn5Vge6DOuQM3g0+wINuTQoJvUCrOfnMioU8YAirYcqQRxwmLUfFZBjzeaDvoMUb9rVBL
0VXDGLB2EAHTK3kvUxPlm8+ebkc3BClUOMA7Iw==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
othQrddsiEEYeVI9HroS9r+N6EaUP12IlxzmvQQjB0EiMoxk0uEPVs1og9Bo/8XUlgOxksWuE5QL
21CciJoduFfzqEKv9GyEIsRk0eLibsxH2uUzUXEhXcpYYNztu5f9gI0adoiy57Bu+kaCTcFmcEeX
2jyoJMouOByD4K2sd6vVTufehPCJCasfWb5ergDc/+qdpuwY3OhmuEbCNoTy3LQFm9rQp7OsvPpS
JWRnhK5ZNP2WryCwKE+yGtca1844psu1bvu9ixDIganSy1PTofrO8EuFNgxjgKqnMYOO6Elr3aQJ
BP8sI+CxIH5lQ36ngqTjKrotHdVGB02yupYDdA==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 2336)
`pragma protect data_block
elm48r4T9miBq62ue062cg/pfiW3ahaEKNZ0R52sXBHelOm8g29c0542gkJ+egCT0rnbPnpUF5ai
aLOrEWWGGM4cnZg7Y9j69Z0kLlL03GBsoCaoEJEvO6U4gVCozzS2tO7QTr3RzC/J7NX8naPVP8hd
ILbdJptrZAh57u6fECy5PrGD+iWore5tk0Gp0p6U2FBkgFVXD5UMAAfF8G6xJnyns0VL/+HT+HIn
YnNkwG4ni7QAQlf+e2bik9vgplWVOtNoiUUudsS1u2/Jyxr1FYMqxMuNZ3SkQ9Mhjze3Z1peOpiD
X704RnG2oQxDIRO/ZaT9d/0BHqu1snpXnB+oG+l5jToIjW4BV3tCu04XDGBlyBnMB+BzU0bKgRvw
qjq6wu7yp35LvpHlKANvqXrzJ+6m5XQrbARtkcjV+BzUFtFVQUDel+9hyVmDpoXQagfgmmsQtIpL
bEOlS/rDB2quHf0Nj3aFKb/uvbMEczQ3y83T29cdGnK4JEq/QRM7L15BoFioze/p1HzC/UyqaSy9
WqQshdQdff7GyHiRCtknDJTn0HoX1KMpI/lRWh4MqRKmg7qGrtJlSNPHI9O36e4SJp2FB5jQiFFO
9FuJ3TNWkT2wQxbYVSO3xoyv4LQcdt7TWwQRm/4twW7Bpv5xgOxwc0dgVVOPATn/yEpnqRTj/M8Q
Ga+dbFy8Z4euiFA2y8Sb78Byr6LU1rVd4MU9cDzrPDXH76SiRSa8fXMYQbJS0Bre4C6qGNEZtb29
W5E5wxrI7eSlRh8MxClmcOZa9l+y7iPMbq56avtWVveKtNDju+KjSodX6DhEHaiL9gbBsvL8g7NQ
vlZJpKrRZbQf0ac1Ske1IVz40x1PgBsSWZDdSYBAXhDGzGO6GyEjKpkA01dbgQPYtX2KMq42iWTj
hysZUCGX99congvgdYgH5PObytXBqmIz6/EOiBO3BaPVVKv0EJOlp+Fzzu4x6Tq6IwBljmr8qmLQ
89nTH9N8sm31o1qmWkh1bTgMfA5JPMqDnw9blRORfAZdu/QASPmQ95YmW+d9BAUlFLxBbI2WFSBF
Rgzt2H0GpavSgFbs5LZSVQqS454fq91qo0IiOxuGMysvX2TRS4ZnPgrtaCzzPjamFAfmoS83fBcj
+JhdKQgYhdOSnlvEbffg42Jg4ndQd4xz0k5hkaa5CpNrsbP++saLWamFCixSqUDhNqyUFZ5pP9jo
fx7JxuPy75vHSth13wocOtRz+RZcgWBcsGOB8inMom2Ytw/slNbUL8g0tF212Z0Ani2Ma4w61mM7
UJ2/CnRBb47Fsapk5/6Y4mVzLv9nPkYUcw1dwm7YdH1TNLd4/dk6H+ghTRzyE+dtQppjBcet+Pd5
aS62m6rpUcTSKIP/dukJTZ00LqABReVPOebuWHGF5+BQwIXT5wgARC9Zs7HLS0JDM0vAHKI1ZTul
fHeVxETAYj7u5Qz409GTNGXi9oCkJJXDSjj31GLDPF5lSIJQngLq1+DzrUZWglfJ38E1j1rFuJyy
qGGBtcAEhRmQcu+8Xe+RnGjISvYVwV+gHL6m0rsWvXDfmYVN8SmHkONuSvSPKW1UBBAGAnhbXSgD
tMsNoUDAvQS9YYmu0e6GyJkJZQkf+YRpZcEIy+qEKkoyM76jZiA/f3uej3hlcegmLIjDtto7xc2b
cFIfT8wbe5m0lfls5/AqigfXDqVS/DYLgT7ST4R99L0jAYMkjGAKhHJAptwb3Jiwl6galGVMXb2x
uR/KcatESAPI0ykyE1Rbvi/93qQpwvvNarjhQH9KI9s5zli2+kXlE05/8OTchsHh631/LTX+1a4R
2CkEtXYHRyulkF4UfQ+Wk+It1oU+6bjLwd5WIF+j8y2ne9L0j/gvI5/8OjyqytM9ujbPbGXRZQh0
qjUZw/1l4tZm4r/SKjWJZ3S31k7I2/cdLJvu45urlrRtnuNxpyXF+x8o1IT3V1APJaIkK6NImyoJ
SOrm/bKdH5368hS8CSOUG8ghMOkinrMPQSfUMKLT4XHQctGhrYUUCSCDoJmfHjHAKIWZf5f85ls3
eROcCd0rm5BrS1q0ITaGhEKUBvwd3mkuNJndUY1beA+0upv6ibzoS6XgU/NtJ3o8Qyct9EoKMHOg
Nip9Gc3u4Hr3vPteXC8QqJ6SiYNhiAuqh1WBeSkIK5ZScU6fImSfIHWmJgXt6IjuCrWztJgBXrH5
X+XZJH9M61uW7jCj3chmvogSGMj3IwRxDGxhSrzLgo7n2wepM5v4i8AMjuASGwgXVcB4zkxanize
9C4LHHCtk6bBww1l4xooUMJ7IezCCHJizWkhkQdEcN2SPtWM/QrBLNqC7/Z4e0qJ7XedlIfXa4BJ
rfdY5S4KseE4gcWAZ2vDPs3fZYXqUSN3UgEYAZCvSAWok1RAplaaBeploqDog8z9hWSN3n9U2I8I
xOPkdbmgn7Wvi6pbUoJKYIpXHacFs4a6EMRDQKPbiI60KrII8Cx/DsmwF3pGCLQD+h9ZlF39ig8Q
whjdOggTXqFtX/WShK/gJdd+UmGKa1vp0SBmq0AHnNRpDRIiV1hlo4YX6z2AMMgnrsxX0md/LG7c
aPwsOCBZP8haEMi5r8uNb0JJVbfUEY1lfDrfUIuZsOT2I+hTyilJc6PP1OqJVxbL4qDt2rt+XzSC
MWsRx6UEowGIb8x7KAkfbeWOlyVjl/RbzT+HJloq82D1xXMSpbHC2yl3aKmOyNBtRL1U0coRTL1x
bWZLoyNdgbpiQvQHiOUmlwy1XwYvHqOCIwDHzM20J9iPI9eOaFOYPOBkkAjerC46Zdjq9pcpuG5C
/iIjo/FYZaRDBB97a2mQRaVNfKaU9/17+6irU5Es1cJTFT3BFYEg61DkDN3yzmFTlVxrzAwiWJLJ
O4irobydYLSetpI4ZrYNYi3BttiFW88ncbcehZ9RI7+St4YiMnhQrZCHSvjstrrM2B+2VPHl+VrB
U4UKfKkOru6enLktsIwtvwvtMhh/ALPvtw0/jYAEZeMU6+1klvihXBTXgkYgXA+nw+nJR1Ss0vgQ
AbyIzFcwCjbE5/Sjs4eofvRNfIDtMoATQzHt+HJ3HMw3iqFHTqlDhTHTxL0X2T6wXqXTfxparXs=
`pragma protect end_protected
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2026.1"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
bdUomWq3UOqhpKdAHe5aGc6wszrwRMeuAWYUcoKXTW0Fre5R8p1Cz2j/ac91tZpVCQNI2rWf2VJ1
bgMBj2701BdiyX1vGEy7ci9dq56DcRxAatQ7E1f92yaJutzsbg53KSQAfVUUBwqLHtbIp6qMlyaF
a6AR5gTH92LOV4/vaew=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
G52agbFF4PiSh46PwvJLBb8iPBmVNoXrdPcVOH8mFHjjR3dJDE/STornSzLa2qLqUGVU7KqjFlp/
oh6y26ZJLXT/DdYFszhZvRHkdtGIFVosOY9ERzJDJelUx5eTxt71jnqfrRsMO0h4SYnoFDIqvRVH
9QcyK/3UXR0lmLq1NBTbpIckXCDgZsf1tlgz6V5mUmrLA3o52sRgcbK8fi8wO01vyW9sl5KfJo19
BeuZDpBpowbMW1qSZRhZm5AxVNQFtso/miCyN6kEWaJCnsUNZ4d36HI5JqJN71Jbz+nzFUQkmfTt
t51JrPF0iyq4BvuktpdR1KOwbyohQqgBiPTJ4A==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
GKZSIIZNC3rFgBUmWQPHVTPlPOzuOLusAnWIcg7S3kWmVCoil9gNtdOi9U1KpMp+yKOchF/9rIC7
e2qrCOBRkFtAPKOIWr8ZQKMYj4vGweQED7yMsrI0w7oty+eI6INUmmtFhhO7f1hdxgIXQoa9hpNl
73lqiDFcEIrs5+l7fAw=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
VYtjPiel+/1/f+kovA8FCptJn9fGbKKVk2P+hUASNJDZpmWy4IYicPdqcIQ+aMrGz/u7dKf2734a
KcYkLpnojzc1r1grDgK+NO+Vzi5QfEUcfTN4YAZpaXOsAuHtfVKpQjHjF4K6SF2XP2BMlqRH0KKy
ONEV0cjJQC50Kpoh0KvNWjEQTRqWloFhHdTckcsAC8FHqZfNmHywnf4H8FkR2zQczrQnrMMNpg2/
bJWgCSCh2vxWO18BlFWhjxGenUEEfnMNIr7EVQajOB2a0hFepMa8gHPI2TDzrD+kgQN3PEITukd/
6DjT+2ArzbVLqqPVwEQwkigIEk1ZYyReQC0xRA==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
KOuwtnGKBLBRl91z7kFeYl0uuR1PINopIih7LawE2I7CeJjDzOC5WFzfhZu25iq/RWbLcWQDw74n
wOrTaQX2scIVPQw5EXxeSQSn9rPba4fMkLrGlh/i5ke6RJosB6wGVA09vkCgOLPrgPiscBigsiFe
FBmJlWXZlm8x/SxCdsIGA+tDR7OZuDhlrtcGemqkqakeWJo+Xjvd92heaNLy59Hgpoq/yCuwDCxx
j9AxMnZNYGx6uJz1HtcxKzdHIPVFe9Bfa52jbGtbu1MItuljAmOe2nkXUEAH7TJG2DfTJoANMHEr
QNEMV5RsOR7ehYBZoZZCugYsV8Sdo7a1nPQhfw==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2026.1-2030.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
BY02Kkv4xmAJpO45A7E7G8e7Pbkdkyt0xuVzca2WIoCRK6PTDgM7L1Fw7kANFUwEi2F+c6+tt3nf
rMSqUxkUhTnHRlBtyLqaPPYU8bjWyE9LT2pCJdVqFoHdhv40adJo4i8r2rGrL2lYxaRYhJTkZjtv
7oYlygVIkUVOcRwFdWEOrfECvUeGHDZJeqeCgp5UVqFKyjCj8GX3TGrUWi7EdwM1miaGppQ/7B3W
6kNWkHayUhzsGM5Ve1DUjm1BCJNILHcahNZx1M6jj6jKOX6+BUxIlqosU+ptSRQwy/VpBAL2VBgS
nKGHi7FAC2Uw3Xf34kJKx/LcZm39wy/mNAwzKA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
m1vNxE0sRG542gpbaCaEJe4uGBcLo+HDDTC1tfJHbP3uF1IEHG5j8qnvI8xqJW7+xd5qefR42n/L
xkByLNnhOGds/23zfXJZPzjjhfioO/9B09s9wSQl24Hha7RvkoD5v0OVLRWLf6786wAr+oYkZY+H
rDQFaPPf0KYGVqVdl67QasXZgB0djol0vrRulpXOt6DktYAmmD6kw4I08JIAMqQ1LAR3SmIM722G
2CLU/4ksTrc+m6B55V7eOYbb9ET9KD4uQrKUtM6jBjSfg5SVmnU/HotnLz/ow713SamMXMh4jdAn
W3RLUni5MOUHgejIzeqkI4WEq4+6IdBqxI5z2g==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
swp7eOOXZZrGsmHiwHTOB/HpCkhSAMQ1NYQscFtvRo0PJLRJY80lFlujEgrvc4VsDu5b2eMgBGqC
OMskrm6ATzfb2LxCFeu3+9DQ9WpVSaSu2hrHWyoHQ2ChH00bGSqt93s/erjRCKwXlOFpDpVwkc/N
/hQo31YFPBNT7tjBcK9eS6v2PDaF2SvlUk3f4qs+IwMNC6qdK97AHBErw5ikFE21vJXLJ12NUf8z
RH0oXedTRCd0EVLrIWJxGAPT4y6wF5X/rR6NY/sY2ZtvQN5TIrrXNgIt1WAqz7A4c/kv/TxsJ291
cwRICV9ZMeZ3YiRS7coOFfcQE7D+kWpCgaJgKiLeeU1+0XjHVA0/e0WjkagZ7k2b30cDgdCRW1h6
g+jILeNBaLkv6OXsIrQDzn+ufZKEzwg3xRZjynTt538Iq4azGSR7GPnlboihp+l32xki/Gmioob4
K3haoG6m7Et4EhW5J1aAlUotYkfBUGevGjuEMKXGsDfHOV+pGedXmUG+

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
dr/Ihr4hr6fZPiLZaRqhdNK0XEifQTs/ZIjDQQsNTcXa3xzf9hbKmFY15oPlnzxcea08k3eVnDNm
oGksJ74U7lX8GezWLhv5HYt5bh6tgNoFzL+gN9WARPU4ucDFUmxSIgvTkOS4M70V2p/BPJvifvCy
gIU5qVhxRnfbeJdIfK6j63g6VPPsmdMRLxAQzXTaao2cU6jbvRc4I2AbhdokaxRXRMaJOaglFM2k
5TMGyNhCu1o7RUS7ikhU7FppmPdWe23XzuZOtDjhKtsCkw7BCx2g7rcO7jefWyvqI2RPMs5WOSpf
JPutizWmOn68E1D3mfVuunbZvUtEpWDbjWLAog==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
EbW9UIShr6Ab/FFbGbzlKDLlUk2Ovwe9AM5OiMPgcstaCDexi8Bm45iYDF36H3uY5EsGBunhgHpF
klTayNbH84qIkLz43m/3EiNZ68G3BJM3sG+VlOZJBbPDPkS1n2ilRTFx+4/wBh1bMOtlJNsn6fms
/AQZLncAX7BCCrd4pFnPZos5m785fdAxI9qfqAhatbCNczxXrWFR3Z0iURVvqNURg3u24EbycsKI
Tlra+6XIDuYJISgSFRLMLGjD2KdRYsVxDiAY0PvHX0sJ3bqBGm23qiXstf5V1XnEzDD6+qAVKzFH
Qx0fl2mOND8NsY41h5mG06F8lCGMJd+MLJba2w==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
dYTXtHzBPpsrnT5zWIu7K8jXTHd4QJCg9fe762jWuUQ0AI8cFvR/3eWwxPRfMrUtEAScHubDrOMm
+r3PYvUHqPGYvjwcegWN8h4OjpE/nnv90R1F0iptA/OelETq27x8eHqUQ769R9cJTx99HOKcctWE
7cWcPMy0vDii1kEg3w7PXRwbD8QnOBj9iHZguTqQ+QZ4lQPkiw351R/4wufmWbcoo6Dy+oG6e9gV
2VqxnJbYd9Br6O3JkUXAgs6qiDva+nJuNw2HSEWDxEFZirxkso5MkP+FB0iOJbJRV/AqMIVMoox4
TbsRL5LtTNH5xViabNPmNzEUVKZIFo6kPxeK/g==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 10128)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
