// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Tue Nov  3 05:25:25 2026
// Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ RP1_RM1_inst_0_c_counter_binary_0_0_sim_netlist.v
// Design      : RP1_RM1_inst_0_c_counter_binary_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc2ve3858-ssva2112-2MP-e-S
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "RP1_RM1_inst_0_c_counter_binary_0_0,c_counter_binary_v12_0_23,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "c_counter_binary_v12_0_23,Vivado 2026.1" *) 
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 9136)
`pragma protect data_block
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
7IatojOOWeSn1716u8u7lw==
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
