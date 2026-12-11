// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Tue Nov  3 05:25:26 2026
// Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode funcsim -rename_top RP1_RM2_inst_0_c_counter_binary_0_0 -prefix
//               RP1_RM2_inst_0_c_counter_binary_0_0_ RP1_RM2_inst_0_c_counter_binary_0_0_sim_netlist.v
// Design      : RP1_RM2_inst_0_c_counter_binary_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc2ve3858-ssva2112-2MP-e-S
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "RP1_RM2_inst_0_c_counter_binary_0_0,c_counter_binary_v12_0_23,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_counter_binary_v12_0_23,Vivado 2026.1" *) 
(* NotValidForBitStream *)
(* \DesignAttr:segmented_configuration  *) 
module RP1_RM2_inst_0_c_counter_binary_0_0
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
  RP1_RM2_inst_0_c_counter_binary_0_0_c_counter_binary_v12_0_23 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 10064)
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
