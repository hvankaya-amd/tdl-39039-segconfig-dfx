// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Tue Nov  3 05:25:25 2026
// Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode funcsim -rename_top RP1_RM1_inst_0_c_counter_binary_0_0 -prefix
//               RP1_RM1_inst_0_c_counter_binary_0_0_ RP1_RM1_inst_0_c_counter_binary_0_0_sim_netlist.v
// Design      : RP1_RM1_inst_0_c_counter_binary_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc2ve3858-ssva2112-2MP-e-S
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "RP1_RM1_inst_0_c_counter_binary_0_0,c_counter_binary_v12_0_23,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_counter_binary_v12_0_23,Vivado 2026.1" *) 
(* NotValidForBitStream *)
(* \DesignAttr:segmented_configuration  *) 
module RP1_RM1_inst_0_c_counter_binary_0_0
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

  (* C_AINIT_VAL = "0" *) 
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
  (* c_count_mode = "0" *) 
  (* c_count_to = "1" *) 
  (* c_has_load = "0" *) 
  (* c_has_thresh0 = "0" *) 
  (* c_latency = "1" *) 
  (* c_load_low = "0" *) 
  (* c_restrict_count = "0" *) 
  (* c_thresh0_value = "1" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  RP1_RM1_inst_0_c_counter_binary_0_0_c_counter_binary_v12_0_23 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 2320)
`pragma protect data_block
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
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 9072)
`pragma protect data_block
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
JrqVwjis40J7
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
