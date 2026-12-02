.include "TSMC_180nm.txt"

.param SUPPLY = 1.8
.param LAM = 0.09u
.param LCH = {2*LAM}
.param WN = 0.36u
.param WP = {2.5*WN}

.global VDD

VVDD VDD 0 {SUPPLY}

.param TCLK = 2n
.param MODE = 0
VCLK clk 0 PULSE({SUPPLY} 0 {TCLK/2} 25p 25p {TCLK/2-50p} {TCLK})
VC0 C0 0 PULSE(0 {SUPPLY} {2*TCLK} 50p 50p {2*TCLK-50p} {4*TCLK})
VA0 A0 0 DC {SUPPLY}
VA1 A1 0 DC {SUPPLY}
VA2 A2 0 DC {SUPPLY}
VA3 A3 0 DC {SUPPLY}
VA4 A4 0 DC {SUPPLY}
VA5 A5 0 DC {SUPPLY}
VA6 A6 0 DC {SUPPLY}
VA7 A7 0 DC {SUPPLY}
VB0 B0 0 DC 0
VB1 B1 0 DC 0
VB2 B2 0 DC 0
VB3 B3 0 DC 0
VB4 B4 0 DC 0
VB5 B5 0 DC 0
VB6 B6 0 DC 0
VB7 B7 0 DC 0
VSIMD SIMD_MODE 0 DC {MODE*SUPPLY}

.subckt INV_LOAD IN OUT VDD GND
MP_LOAD OUT IN VDD VDD CMOSP W=1.8u L=0.18u
MN_LOAD OUT IN GND GND CMOSN W=0.9u L=0.18u
.ends INV_LOAD
M1000 cgate_01/a_16_n49# C4_0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=126.1p ps=681.5u
M1001 gnd cgate_01/a_16_n49# cin_1 Gnd CMOSN W=0.36u L=0.18u ad=68.05p pd=465.1u as=0.2997p ps=2.34u
M1002 cgate_01/a_34_0# SIMD_MODE vdd vdd CMOSP W=1.8u L=0.18u ad=1.296p pd=5.04u as=0p ps=0u
M1003 cin_1 cgate_01/a_16_n49# cgate_01/a_34_0# vdd CMOSP W=1.8u L=0.18u ad=1.134p pd=4.86u as=0p ps=0u
M1004 cin_1 SIMD_MODE gnd Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1005 cgate_01/a_16_n49# C4_0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1006 adder_top_00/phi adder_top_00/phi_3 vdd vdd CMOSP W=2.7u L=0.18u ad=3.159p pd=13.14u as=0p ps=0u
M1007 adder_top_00/phi adder_top_00/phi_3 gnd Gnd CMOSN W=1.08u L=0.18u ad=1.264p pd=6.66u as=0p ps=0u
M1008 gnd adder_top_00/phi_3 adder_top_00/phi Gnd CMOSN W=1.08u L=0.18u ad=0p pd=0u as=0p ps=0u
M1009 adder_top_00/phi adder_top_00/phi_3 gnd Gnd CMOSN W=1.08u L=0.18u ad=0p pd=0u as=0p ps=0u
M1010 vdd adder_top_00/phi_3 adder_top_00/phi vdd CMOSP W=2.7u L=0.18u ad=0p pd=0u as=0p ps=0u
M1011 adder_top_00/phi adder_top_00/phi_3 vdd vdd CMOSP W=2.7u L=0.18u ad=0p pd=0u as=0p ps=0u
M1012 adder_top_00/carry_c2_71/n1_2_00/a_16_n42# adder_top_00/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1013 adder_top_00/carry_c2_71/n1_2_00/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1014 adder_top_00/carry_c2_71/n1_2_00/out adder_top_00/p1 adder_top_00/carry_c2_71/n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1015 adder_top_00/carry_c2_71/n1_2_02/a_16_n42# adder_top_00/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1016 adder_top_00/carry_c2_71/n1_2_02/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1017 adder_top_00/carry_c2_71/n1_2_02/out adder_top_00/c0_dff adder_top_00/carry_c2_71/n1_2_02/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1018 adder_top_00/carry_c2_71/n1_3_01/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1019 adder_top_00/carry_c2_71/n1_3_01/a_25_n53# adder_top_00/p0 adder_top_00/carry_c2_71/n1_3_01/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1020 adder_top_00/carry_c2_71/n1_3_01/a_16_n53# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1021 adder_top_00/carry_c2_71/n1_3_01/out adder_top_00/p1 adder_top_00/carry_c2_71/n1_3_01/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1022 adder_top_00/carry_c2_71/p2_2_10/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1023 adder_top_00/carry_c2_71/p2_2_10/a_24_0# adder_top_00/carry_c2_71/n1_2_00/out adder_top_00/carry_c2_71/p2_2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1024 adder_top_00/carry_c2_71/p2_2_10/out adder_top_00/g0bar adder_top_00/carry_c2_71/p2_2_10/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1025 adder_top_00/carry_c2_71/p2_2_10/out adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1026 adder_top_00/carry_c2_71/p2_2_11/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1027 adder_top_00/carry_c2_71/p2_2_11/a_24_0# adder_top_00/carry_c2_71/n1_3_01/out adder_top_00/carry_c2_71/p2_2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1028 adder_top_00/carry_c2_71/p2_2_11/out adder_top_00/carry_c2_71/n1_2_02/out adder_top_00/carry_c2_71/p2_2_11/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1029 adder_top_00/carry_c2_71/p2_2_11/out adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1030 adder_top_00/c2bar adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1031 adder_top_00/c2bar adder_top_00/g1 adder_top_00/carry_c2_71/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=1.037p pd=5.76u as=1.102p ps=5.94u
M1032 adder_top_00/carry_c2_71/n3_3_20/a_16_n71# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1033 adder_top_00/carry_c2_71/n3_3_20/a_16_n71# adder_top_00/carry_c2_71/p2_2_10/out adder_top_00/c2bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1034 adder_top_00/c2bar adder_top_00/carry_c2_71/p2_2_11/out adder_top_00/carry_c2_71/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1035 adder_top_00/phi_2 adder_top_00/phi_1 vdd vdd CMOSP W=1.8u L=0.18u ad=0.972p pd=4.68u as=0p ps=0u
M1036 adder_top_00/phi_2 adder_top_00/phi_1 gnd Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1037 adder_top_00/dff_100/a_16_0# adder_top_00/s0_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1038 S0 adder_top_00/dff_100/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1039 adder_top_00/dff_100/a_16_n67# adder_top_00/phibar adder_top_00/dff_100/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1040 gnd adder_top_00/phibar adder_top_00/dff_100/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1041 adder_top_00/dff_100/a_66_0# adder_top_00/phibar adder_top_00/dff_100/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1042 S0 adder_top_00/dff_100/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1043 adder_top_00/dff_100/a_45_n69# adder_top_00/dff_100/a_16_n67# adder_top_00/dff_100/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1044 adder_top_00/dff_100/a_66_n69# adder_top_00/dff_100/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1045 vdd adder_top_00/phibar adder_top_00/dff_100/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1046 adder_top_00/dff_100/a_16_n67# adder_top_00/s0_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1047 adder_top_00/dff_100/a_66_0# adder_top_00/dff_100/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1048 adder_top_00/dff_101/a_16_0# adder_top_00/s1_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1049 S1 adder_top_00/dff_101/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1050 adder_top_00/dff_101/a_16_n67# adder_top_00/phibar adder_top_00/dff_101/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1051 gnd adder_top_00/phibar adder_top_00/dff_101/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1052 adder_top_00/dff_101/a_66_0# adder_top_00/phibar adder_top_00/dff_101/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1053 S1 adder_top_00/dff_101/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1054 adder_top_00/dff_101/a_45_n69# adder_top_00/dff_101/a_16_n67# adder_top_00/dff_101/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1055 adder_top_00/dff_101/a_66_n69# adder_top_00/dff_101/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1056 vdd adder_top_00/phibar adder_top_00/dff_101/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1057 adder_top_00/dff_101/a_16_n67# adder_top_00/s1_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1058 adder_top_00/dff_101/a_66_0# adder_top_00/dff_101/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1059 adder_top_00/dff_102/a_16_0# adder_top_00/s2_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1060 S2 adder_top_00/dff_102/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1061 adder_top_00/dff_102/a_16_n67# adder_top_00/phibar adder_top_00/dff_102/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1062 gnd adder_top_00/phibar adder_top_00/dff_102/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1063 adder_top_00/dff_102/a_66_0# adder_top_00/phibar adder_top_00/dff_102/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1064 S2 adder_top_00/dff_102/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1065 adder_top_00/dff_102/a_45_n69# adder_top_00/dff_102/a_16_n67# adder_top_00/dff_102/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1066 adder_top_00/dff_102/a_66_n69# adder_top_00/dff_102/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1067 vdd adder_top_00/phibar adder_top_00/dff_102/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1068 adder_top_00/dff_102/a_16_n67# adder_top_00/s2_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1069 adder_top_00/dff_102/a_66_0# adder_top_00/dff_102/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1070 adder_top_00/phibar_2 adder_top_00/phibar_1 vdd vdd CMOSP W=1.44u L=0.18u ad=0.9072p pd=4.14u as=0p ps=0u
M1071 vdd adder_top_00/phibar_1 adder_top_00/phibar_2 vdd CMOSP W=1.44u L=0.18u ad=0p pd=0u as=0p ps=0u
M1072 adder_top_00/phibar_2 adder_top_00/phibar_1 gnd Gnd CMOSN W=0.63u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1073 gnd adder_top_00/phibar_1 adder_top_00/phibar_2 Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1074 adder_top_00/dff_104/a_16_0# adder_top_00/c4_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1075 C4_0 adder_top_00/dff_104/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1076 adder_top_00/dff_104/a_16_n67# adder_top_00/phibar adder_top_00/dff_104/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1077 gnd adder_top_00/phibar adder_top_00/dff_104/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1078 adder_top_00/dff_104/a_66_0# adder_top_00/phibar adder_top_00/dff_104/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1079 C4_0 adder_top_00/dff_104/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1080 adder_top_00/dff_104/a_45_n69# adder_top_00/dff_104/a_16_n67# adder_top_00/dff_104/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1081 adder_top_00/dff_104/a_66_n69# adder_top_00/dff_104/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1082 vdd adder_top_00/phibar adder_top_00/dff_104/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1083 adder_top_00/dff_104/a_16_n67# adder_top_00/c4_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1084 adder_top_00/dff_104/a_66_0# adder_top_00/dff_104/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1085 adder_top_00/dff_103/a_16_0# adder_top_00/s3_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1086 S3 adder_top_00/dff_103/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1087 adder_top_00/dff_103/a_16_n67# adder_top_00/phibar adder_top_00/dff_103/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1088 gnd adder_top_00/phibar adder_top_00/dff_103/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1089 adder_top_00/dff_103/a_66_0# adder_top_00/phibar adder_top_00/dff_103/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1090 S3 adder_top_00/dff_103/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1091 adder_top_00/dff_103/a_45_n69# adder_top_00/dff_103/a_16_n67# adder_top_00/dff_103/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1092 adder_top_00/dff_103/a_66_n69# adder_top_00/dff_103/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1093 vdd adder_top_00/phibar adder_top_00/dff_103/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1094 adder_top_00/dff_103/a_16_n67# adder_top_00/s3_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1095 adder_top_00/dff_103/a_66_0# adder_top_00/dff_103/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1096 gnd adder_top_00/phibar_2 adder_top_00/phibar Gnd CMOSN W=1.08u L=0.18u ad=0p pd=0u as=1.296p ps=6.66u
M1097 adder_top_00/phibar adder_top_00/phibar_2 vdd vdd CMOSP W=2.52u L=0.18u ad=3.175p pd=12.6u as=0p ps=0u
M1098 vdd adder_top_00/phibar_2 adder_top_00/phibar vdd CMOSP W=2.52u L=0.18u ad=0p pd=0u as=0p ps=0u
M1099 adder_top_00/phibar adder_top_00/phibar_2 gnd Gnd CMOSN W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1100 gnd adder_top_00/phibar_2 adder_top_00/phibar Gnd CMOSN W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1101 adder_top_00/phibar adder_top_00/phibar_2 gnd Gnd CMOSN W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1102 adder_top_00/phibar adder_top_00/phibar_2 vdd vdd CMOSP W=2.52u L=0.18u ad=0p pd=0u as=0p ps=0u
M1103 vdd adder_top_00/phibar_2 adder_top_00/phibar vdd CMOSP W=2.52u L=0.18u ad=0p pd=0u as=0p ps=0u
M1104 adder_top_00/c1 adder_top_00/c1bar vdd vdd CMOSP W=1.8u L=0.18u ad=1.417p pd=7.56u as=0p ps=0u
M1105 adder_top_00/c1 adder_top_00/c1bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.5508p pd=4.14u as=0p ps=0u
M1106 adder_top_00/c2 adder_top_00/c2bar vdd vdd CMOSP W=1.8u L=0.18u ad=1.417p pd=7.56u as=0p ps=0u
M1107 adder_top_00/c2 adder_top_00/c2bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.5508p pd=4.14u as=0p ps=0u
M1108 adder_top_00/c3 adder_top_00/c3bar vdd vdd CMOSP W=1.8u L=0.18u ad=1.417p pd=7.56u as=0p ps=0u
M1109 adder_top_00/c3 adder_top_00/c3bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.5508p pd=4.14u as=0p ps=0u
M1110 adder_top_00/c4_in adder_top_00/c4bar vdd vdd CMOSP W=1.8u L=0.18u ad=0.972p pd=4.68u as=0p ps=0u
M1111 adder_top_00/c4_in adder_top_00/c4bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1112 adder_top_00/carry_c3_72/n1_2_00/a_16_n42# adder_top_00/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1113 adder_top_00/carry_c3_72/n1_2_00/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1114 adder_top_00/carry_c3_72/n1_2_00/out adder_top_00/p2 adder_top_00/carry_c3_72/n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1115 adder_top_00/c3bar adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1116 adder_top_00/c3bar adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/carry_c3_72/n3_4_20/a_16_n80# Gnd CMOSN W=0.72u L=0.18u ad=1.166p pd=6.12u as=1.555p ps=8.64u
M1117 adder_top_00/c3bar adder_top_00/g2 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1118 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1119 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# adder_top_00/carry_c3_72/p2_2_12/out adder_top_00/c3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1120 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# adder_top_00/carry_c3_72/p2_2_10/out adder_top_00/c3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1121 adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1122 adder_top_00/carry_c3_72/n1_3_01/a_25_n53# adder_top_00/p2 adder_top_00/carry_c3_72/n1_3_01/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1123 adder_top_00/carry_c3_72/n1_3_01/a_16_n53# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1124 adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/p1 adder_top_00/carry_c3_72/n1_3_01/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1125 adder_top_00/carry_c3_72/n1_3_02/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1126 adder_top_00/carry_c3_72/n1_3_02/a_25_n53# adder_top_00/c0_dff adder_top_00/carry_c3_72/n1_3_02/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1127 adder_top_00/carry_c3_72/n1_3_02/a_16_n53# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1128 adder_top_00/carry_c3_72/n1_3_02/out adder_top_00/p0 adder_top_00/carry_c3_72/n1_3_02/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1129 adder_top_00/carry_c3_72/p2_2_10/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1130 adder_top_00/carry_c3_72/p2_2_10/a_24_0# adder_top_00/carry_c3_72/n1_2_00/out adder_top_00/carry_c3_72/p2_2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1131 adder_top_00/carry_c3_72/p2_2_10/out adder_top_00/g1bar adder_top_00/carry_c3_72/p2_2_10/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1132 adder_top_00/carry_c3_72/p2_2_10/out adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1133 adder_top_00/carry_c3_72/p2_2_11/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1134 adder_top_00/carry_c3_72/p2_2_11/a_24_0# adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/carry_c3_72/p2_2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1135 adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/g0bar adder_top_00/carry_c3_72/p2_2_11/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1136 adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1137 adder_top_00/carry_c3_72/p2_2_12/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1138 adder_top_00/carry_c3_72/p2_2_12/a_24_0# adder_top_00/carry_c3_72/n1_3_02/out adder_top_00/carry_c3_72/p2_2_12/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1139 adder_top_00/carry_c3_72/p2_2_12/out adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/carry_c3_72/p2_2_12/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1140 adder_top_00/carry_c3_72/p2_2_12/out adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1141 adder_top_00/g0 adder_top_00/g0bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1142 adder_top_00/g0 adder_top_00/g0bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1143 adder_top_00/g2 adder_top_00/g2bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1144 adder_top_00/g2 adder_top_00/g2bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1145 adder_top_00/g1 adder_top_00/g1bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1146 adder_top_00/g1 adder_top_00/g1bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1147 adder_top_00/g3 adder_top_00/g3bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1148 adder_top_00/g3 adder_top_00/g3bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1149 adder_top_00/dff_40/a_16_0# A0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1150 adder_top_00/a0_dff adder_top_00/dff_40/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1151 adder_top_00/dff_40/a_16_n67# adder_top_00/phibar adder_top_00/dff_40/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1152 gnd adder_top_00/phibar adder_top_00/dff_40/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1153 adder_top_00/dff_40/a_66_0# adder_top_00/phibar adder_top_00/dff_40/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1154 adder_top_00/a0_dff adder_top_00/dff_40/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1155 adder_top_00/dff_40/a_45_n69# adder_top_00/dff_40/a_16_n67# adder_top_00/dff_40/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1156 adder_top_00/dff_40/a_66_n69# adder_top_00/dff_40/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1157 vdd adder_top_00/phibar adder_top_00/dff_40/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1158 adder_top_00/dff_40/a_16_n67# A0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1159 adder_top_00/dff_40/a_66_0# adder_top_00/dff_40/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1160 adder_top_00/s0_in adder_top_00/xor_90/a_21_n18# adder_top_00/c0_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0.5994p ps=4.32u
M1161 adder_top_00/s0_in adder_top_00/c0_dff adder_top_00/p0 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1162 adder_top_00/xor_90/a_21_n18# adder_top_00/p0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1163 adder_top_00/c0_dff adder_top_00/p0 adder_top_00/s0_in vdd CMOSP W=0.99u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1164 adder_top_00/xor_90/a_21_n18# adder_top_00/p0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1165 adder_top_00/s0_in adder_top_00/c0_dff adder_top_00/xor_90/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1166 adder_top_00/dff_41/a_16_0# B0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1167 adder_top_00/b0_dff adder_top_00/dff_41/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1168 adder_top_00/dff_41/a_16_n67# adder_top_00/phibar adder_top_00/dff_41/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1169 gnd adder_top_00/phibar adder_top_00/dff_41/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1170 adder_top_00/dff_41/a_66_0# adder_top_00/phibar adder_top_00/dff_41/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1171 adder_top_00/b0_dff adder_top_00/dff_41/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1172 adder_top_00/dff_41/a_45_n69# adder_top_00/dff_41/a_16_n67# adder_top_00/dff_41/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1173 adder_top_00/dff_41/a_66_n69# adder_top_00/dff_41/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1174 vdd adder_top_00/phibar adder_top_00/dff_41/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1175 adder_top_00/dff_41/a_16_n67# B0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1176 adder_top_00/dff_41/a_66_0# adder_top_00/dff_41/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1177 adder_top_00/s1_in adder_top_00/xor_91/a_21_n18# adder_top_00/c1 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1178 adder_top_00/s1_in adder_top_00/c1 adder_top_00/p1 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1179 adder_top_00/xor_91/a_21_n18# adder_top_00/p1 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1180 adder_top_00/c1 adder_top_00/p1 adder_top_00/s1_in vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1181 adder_top_00/xor_91/a_21_n18# adder_top_00/p1 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1182 adder_top_00/s1_in adder_top_00/c1 adder_top_00/xor_91/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1183 adder_top_00/g0bar adder_top_00/a0_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1184 vdd adder_top_00/b0_dff adder_top_00/g0bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1185 gnd adder_top_00/b0_dff adder_top_00/nand2_50/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1186 adder_top_00/nand2_50/a_16_n44# adder_top_00/a0_dff adder_top_00/g0bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1187 adder_top_00/dff_42/a_16_0# A1 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1188 adder_top_00/a1_dff adder_top_00/dff_42/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1189 adder_top_00/dff_42/a_16_n67# adder_top_00/phibar adder_top_00/dff_42/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1190 gnd adder_top_00/phibar adder_top_00/dff_42/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1191 adder_top_00/dff_42/a_66_0# adder_top_00/phibar adder_top_00/dff_42/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1192 adder_top_00/a1_dff adder_top_00/dff_42/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1193 adder_top_00/dff_42/a_45_n69# adder_top_00/dff_42/a_16_n67# adder_top_00/dff_42/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1194 adder_top_00/dff_42/a_66_n69# adder_top_00/dff_42/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1195 vdd adder_top_00/phibar adder_top_00/dff_42/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1196 adder_top_00/dff_42/a_16_n67# A1 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1197 adder_top_00/dff_42/a_66_0# adder_top_00/dff_42/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1198 adder_top_00/s2_in adder_top_00/xor_92/a_21_n18# adder_top_00/c2 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1199 adder_top_00/s2_in adder_top_00/c2 adder_top_00/p2 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1200 adder_top_00/xor_92/a_21_n18# adder_top_00/p2 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1201 adder_top_00/c2 adder_top_00/p2 adder_top_00/s2_in vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1202 adder_top_00/xor_92/a_21_n18# adder_top_00/p2 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1203 adder_top_00/s2_in adder_top_00/c2 adder_top_00/xor_92/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1204 adder_top_00/g1bar adder_top_00/a1_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1205 vdd adder_top_00/b1_dff adder_top_00/g1bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1206 gnd adder_top_00/b1_dff adder_top_00/nand2_52/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1207 adder_top_00/nand2_52/a_16_n44# adder_top_00/a1_dff adder_top_00/g1bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1208 adder_top_00/phi_1 clk vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1209 adder_top_00/phi_1 clk gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1210 adder_top_00/dff_43/a_16_0# B1 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1211 adder_top_00/b1_dff adder_top_00/dff_43/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1212 adder_top_00/dff_43/a_16_n67# adder_top_00/phibar adder_top_00/dff_43/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1213 gnd adder_top_00/phibar adder_top_00/dff_43/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1214 adder_top_00/dff_43/a_66_0# adder_top_00/phibar adder_top_00/dff_43/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1215 adder_top_00/b1_dff adder_top_00/dff_43/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1216 adder_top_00/dff_43/a_45_n69# adder_top_00/dff_43/a_16_n67# adder_top_00/dff_43/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1217 adder_top_00/dff_43/a_66_n69# adder_top_00/dff_43/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1218 vdd adder_top_00/phibar adder_top_00/dff_43/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1219 adder_top_00/dff_43/a_16_n67# B1 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1220 adder_top_00/dff_43/a_66_0# adder_top_00/dff_43/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1221 adder_top_00/s3_in adder_top_00/xor_93/a_21_n18# adder_top_00/c3 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1222 adder_top_00/s3_in adder_top_00/c3 adder_top_00/p3 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1223 adder_top_00/xor_93/a_21_n18# adder_top_00/p3 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1224 adder_top_00/c3 adder_top_00/p3 adder_top_00/s3_in vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1225 adder_top_00/xor_93/a_21_n18# adder_top_00/p3 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1226 adder_top_00/s3_in adder_top_00/c3 adder_top_00/xor_93/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1227 adder_top_00/phibar_1 clk vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1228 adder_top_00/phibar_1 clk gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1229 adder_top_00/dff_44/a_16_0# A2 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1230 adder_top_00/a2_dff adder_top_00/dff_44/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1231 adder_top_00/dff_44/a_16_n67# adder_top_00/phibar adder_top_00/dff_44/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1232 gnd adder_top_00/phibar adder_top_00/dff_44/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1233 adder_top_00/dff_44/a_66_0# adder_top_00/phibar adder_top_00/dff_44/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1234 adder_top_00/a2_dff adder_top_00/dff_44/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1235 adder_top_00/dff_44/a_45_n69# adder_top_00/dff_44/a_16_n67# adder_top_00/dff_44/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1236 adder_top_00/dff_44/a_66_n69# adder_top_00/dff_44/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1237 vdd adder_top_00/phibar adder_top_00/dff_44/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1238 adder_top_00/dff_44/a_16_n67# A2 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1239 adder_top_00/dff_44/a_66_0# adder_top_00/dff_44/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1240 adder_top_00/dff_45/a_16_0# B2 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1241 adder_top_00/b2_dff adder_top_00/dff_45/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1242 adder_top_00/dff_45/a_16_n67# adder_top_00/phibar adder_top_00/dff_45/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1243 gnd adder_top_00/phibar adder_top_00/dff_45/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1244 adder_top_00/dff_45/a_66_0# adder_top_00/phibar adder_top_00/dff_45/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1245 adder_top_00/b2_dff adder_top_00/dff_45/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1246 adder_top_00/dff_45/a_45_n69# adder_top_00/dff_45/a_16_n67# adder_top_00/dff_45/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1247 adder_top_00/dff_45/a_66_n69# adder_top_00/dff_45/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1248 vdd adder_top_00/phibar adder_top_00/dff_45/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1249 adder_top_00/dff_45/a_16_n67# B2 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1250 adder_top_00/dff_45/a_66_0# adder_top_00/dff_45/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1251 adder_top_00/g2bar adder_top_00/a2_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1252 vdd adder_top_00/b2_dff adder_top_00/g2bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1253 gnd adder_top_00/b2_dff adder_top_00/nand2_54/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1254 adder_top_00/nand2_54/a_16_n44# adder_top_00/a2_dff adder_top_00/g2bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1255 adder_top_00/carry_c1_70/p2_1_10/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1256 adder_top_00/carry_c1_70/p2_1_10/out adder_top_00/carry_c1_70/n1_3_00/out adder_top_00/carry_c1_70/p2_1_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1257 adder_top_00/carry_c1_70/p2_1_10/out adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2673p pd=2.16u as=0p ps=0u
M1258 adder_top_00/carry_c1_70/n1_3_00/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1259 adder_top_00/carry_c1_70/n1_3_00/a_25_n53# adder_top_00/c0_dff adder_top_00/carry_c1_70/n1_3_00/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1260 adder_top_00/carry_c1_70/n1_3_00/a_16_n53# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1261 adder_top_00/carry_c1_70/n1_3_00/out adder_top_00/p0 adder_top_00/carry_c1_70/n1_3_00/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1262 adder_top_00/c1bar adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1263 adder_top_00/c1bar adder_top_00/carry_c1_70/p2_1_10/out adder_top_00/carry_c1_70/n3_2_20/a_16_n62# Gnd CMOSN W=0.72u L=0.18u ad=0.5832p pd=3.06u as=0.972p ps=5.58u
M1264 adder_top_00/carry_c1_70/n3_2_20/a_16_n62# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1265 adder_top_00/carry_c1_70/n3_2_20/a_16_n62# adder_top_00/g0 adder_top_00/c1bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1266 adder_top_00/dff_46/a_16_0# A3 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1267 adder_top_00/a3_dff adder_top_00/dff_46/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1268 adder_top_00/dff_46/a_16_n67# adder_top_00/phibar adder_top_00/dff_46/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1269 gnd adder_top_00/phibar adder_top_00/dff_46/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1270 adder_top_00/dff_46/a_66_0# adder_top_00/phibar adder_top_00/dff_46/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1271 adder_top_00/a3_dff adder_top_00/dff_46/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1272 adder_top_00/dff_46/a_45_n69# adder_top_00/dff_46/a_16_n67# adder_top_00/dff_46/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1273 adder_top_00/dff_46/a_66_n69# adder_top_00/dff_46/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1274 vdd adder_top_00/phibar adder_top_00/dff_46/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1275 adder_top_00/dff_46/a_16_n67# A3 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1276 adder_top_00/dff_46/a_66_0# adder_top_00/dff_46/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1277 adder_top_00/p0 adder_top_00/xor_51/a_21_n18# adder_top_00/b0_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1278 adder_top_00/p0 adder_top_00/b0_dff adder_top_00/a0_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1279 adder_top_00/xor_51/a_21_n18# adder_top_00/a0_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1280 adder_top_00/b0_dff adder_top_00/a0_dff adder_top_00/p0 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1281 adder_top_00/xor_51/a_21_n18# adder_top_00/a0_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1282 adder_top_00/p0 adder_top_00/b0_dff adder_top_00/xor_51/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1283 adder_top_00/phi_3 adder_top_00/phi_2 vdd vdd CMOSP W=1.89u L=0.18u ad=1.191p pd=5.04u as=0p ps=0u
M1284 adder_top_00/phi_3 adder_top_00/phi_2 gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5022p pd=2.88u as=0p ps=0u
M1285 vdd adder_top_00/phi_2 adder_top_00/phi_3 vdd CMOSP W=1.89u L=0.18u ad=0p pd=0u as=0p ps=0u
M1286 gnd adder_top_00/phi_2 adder_top_00/phi_3 Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1287 adder_top_00/dff_47/a_16_0# B3 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1288 adder_top_00/b3_dff adder_top_00/dff_47/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1289 adder_top_00/dff_47/a_16_n67# adder_top_00/phibar adder_top_00/dff_47/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1290 gnd adder_top_00/phibar adder_top_00/dff_47/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1291 adder_top_00/dff_47/a_66_0# adder_top_00/phibar adder_top_00/dff_47/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1292 adder_top_00/b3_dff adder_top_00/dff_47/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1293 adder_top_00/dff_47/a_45_n69# adder_top_00/dff_47/a_16_n67# adder_top_00/dff_47/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1294 adder_top_00/dff_47/a_66_n69# adder_top_00/dff_47/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1295 vdd adder_top_00/phibar adder_top_00/dff_47/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1296 adder_top_00/dff_47/a_16_n67# B3 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1297 adder_top_00/dff_47/a_66_0# adder_top_00/dff_47/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1298 adder_top_00/p1 adder_top_00/xor_53/a_21_n18# adder_top_00/b1_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1299 adder_top_00/p1 adder_top_00/b1_dff adder_top_00/a1_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1300 adder_top_00/xor_53/a_21_n18# adder_top_00/a1_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1301 adder_top_00/b1_dff adder_top_00/a1_dff adder_top_00/p1 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1302 adder_top_00/xor_53/a_21_n18# adder_top_00/a1_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1303 adder_top_00/p1 adder_top_00/b1_dff adder_top_00/xor_53/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1304 adder_top_00/g3bar adder_top_00/a3_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1305 vdd adder_top_00/b3_dff adder_top_00/g3bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1306 gnd adder_top_00/b3_dff adder_top_00/nand2_56/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1307 adder_top_00/nand2_56/a_16_n44# adder_top_00/a3_dff adder_top_00/g3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1308 adder_top_00/dff_48/a_16_0# C0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1309 adder_top_00/c0_dff adder_top_00/dff_48/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0p pd=0u as=0p ps=0u
M1310 adder_top_00/dff_48/a_16_n67# adder_top_00/phibar adder_top_00/dff_48/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1311 gnd adder_top_00/phibar adder_top_00/dff_48/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1312 adder_top_00/dff_48/a_66_0# adder_top_00/phibar adder_top_00/dff_48/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1313 adder_top_00/c0_dff adder_top_00/dff_48/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0p pd=0u as=0p ps=0u
M1314 adder_top_00/dff_48/a_45_n69# adder_top_00/dff_48/a_16_n67# adder_top_00/dff_48/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1315 adder_top_00/dff_48/a_66_n69# adder_top_00/dff_48/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1316 vdd adder_top_00/phibar adder_top_00/dff_48/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1317 adder_top_00/dff_48/a_16_n67# C0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1318 adder_top_00/dff_48/a_66_0# adder_top_00/dff_48/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1319 adder_top_00/p2 adder_top_00/xor_55/a_21_n18# adder_top_00/b2_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1320 adder_top_00/p2 adder_top_00/b2_dff adder_top_00/a2_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1321 adder_top_00/xor_55/a_21_n18# adder_top_00/a2_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1322 adder_top_00/b2_dff adder_top_00/a2_dff adder_top_00/p2 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1323 adder_top_00/xor_55/a_21_n18# adder_top_00/a2_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1324 adder_top_00/p2 adder_top_00/b2_dff adder_top_00/xor_55/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1325 adder_top_00/carry_c4_73/n1_2_00/a_16_n42# adder_top_00/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1326 adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1327 adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/p3 adder_top_00/carry_c4_73/n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1328 adder_top_00/carry_c4_73/n1_3_02/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1329 adder_top_00/carry_c4_73/n1_3_02/a_25_n53# adder_top_00/p3 adder_top_00/carry_c4_73/n1_3_02/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1330 adder_top_00/carry_c4_73/n1_3_02/a_16_n53# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1331 adder_top_00/carry_c4_73/n1_3_02/out adder_top_00/p2 adder_top_00/carry_c4_73/n1_3_02/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1332 adder_top_00/carry_c4_73/n1_3_03/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1333 adder_top_00/carry_c4_73/n1_3_03/a_25_n53# adder_top_00/c0_dff adder_top_00/carry_c4_73/n1_3_03/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1334 adder_top_00/carry_c4_73/n1_3_03/a_16_n53# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1335 adder_top_00/carry_c4_73/n1_3_03/out adder_top_00/p0 adder_top_00/carry_c4_73/n1_3_03/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1336 adder_top_00/c4bar adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1337 adder_top_00/c4bar adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=1.037p pd=5.76u as=1.102p ps=5.94u
M1338 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1339 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# adder_top_00/carry_c4_73/n3_3_20/in_2 adder_top_00/c4bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1340 adder_top_00/c4bar adder_top_00/g3 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1341 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1342 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/p1 adder_top_00/carry_c4_73/n1_4_01/a_32_n64# Gnd CMOSN W=0.9u L=0.18u ad=0.567p pd=3.06u as=0.486p ps=2.88u
M1343 adder_top_00/carry_c4_73/n1_4_01/a_32_n64# adder_top_00/p2 adder_top_00/carry_c4_73/n1_4_01/a_25_n64# Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1344 adder_top_00/carry_c4_73/n1_4_01/a_25_n64# adder_top_00/p3 adder_top_00/carry_c4_73/n1_4_01/a_16_n64# Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0.567p ps=3.06u
M1345 adder_top_00/carry_c4_73/n1_4_01/a_16_n64# adder_top_00/phi gnd Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1346 adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=1.053p pd=5.94u as=0p ps=0u
M1347 adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/carry_c4_73/p2_2x2_10/a_34_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1348 adder_top_00/carry_c4_73/p2_2x2_10/a_50_0# adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1349 adder_top_00/carry_c4_73/p2_2x2_10/a_34_0# adder_top_00/g2bar adder_top_00/carry_c4_73/n3_3_20/in_1 vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.972p ps=5.76u
M1350 adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/g0bar adder_top_00/carry_c4_73/p2_2x2_10/a_50_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1351 adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1352 adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=1.053p pd=5.94u as=0p ps=0u
M1353 adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# adder_top_00/carry_c4_73/n1_3_02/out adder_top_00/carry_c4_73/p2_2x2_11/a_34_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1354 adder_top_00/carry_c4_73/p2_2x2_11/a_50_0# adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1355 adder_top_00/carry_c4_73/p2_2x2_11/a_34_0# adder_top_00/g1bar adder_top_00/carry_c4_73/n3_3_20/in_2 vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.972p ps=5.76u
M1356 adder_top_00/carry_c4_73/n3_3_20/in_2 adder_top_00/carry_c4_73/n1_3_03/out adder_top_00/carry_c4_73/p2_2x2_11/a_50_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1357 adder_top_00/carry_c4_73/n3_3_20/in_2 adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1358 adder_top_00/p3 adder_top_00/xor_57/a_21_n18# adder_top_00/b3_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1359 adder_top_00/p3 adder_top_00/b3_dff adder_top_00/a3_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1360 adder_top_00/xor_57/a_21_n18# adder_top_00/a3_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1361 adder_top_00/b3_dff adder_top_00/a3_dff adder_top_00/p3 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1362 adder_top_00/xor_57/a_21_n18# adder_top_00/a3_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1363 adder_top_00/p3 adder_top_00/b3_dff adder_top_00/xor_57/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1364 adder_top_02/phi adder_top_02/phi_3 vdd vdd CMOSP W=2.7u L=0.18u ad=3.159p pd=13.14u as=0p ps=0u
M1365 adder_top_02/phi adder_top_02/phi_3 gnd Gnd CMOSN W=1.08u L=0.18u ad=1.264p pd=6.66u as=0p ps=0u
M1366 gnd adder_top_02/phi_3 adder_top_02/phi Gnd CMOSN W=1.08u L=0.18u ad=0p pd=0u as=0p ps=0u
M1367 adder_top_02/phi adder_top_02/phi_3 gnd Gnd CMOSN W=1.08u L=0.18u ad=0p pd=0u as=0p ps=0u
M1368 vdd adder_top_02/phi_3 adder_top_02/phi vdd CMOSP W=2.7u L=0.18u ad=0p pd=0u as=0p ps=0u
M1369 adder_top_02/phi adder_top_02/phi_3 vdd vdd CMOSP W=2.7u L=0.18u ad=0p pd=0u as=0p ps=0u
M1370 adder_top_02/carry_c2_71/n1_2_00/a_16_n42# adder_top_02/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1371 adder_top_02/carry_c2_71/n1_2_00/out adder_top_02/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1372 adder_top_02/carry_c2_71/n1_2_00/out adder_top_02/p1 adder_top_02/carry_c2_71/n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1373 adder_top_02/carry_c2_71/n1_2_02/a_16_n42# adder_top_02/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1374 adder_top_02/carry_c2_71/n1_2_02/out adder_top_02/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1375 adder_top_02/carry_c2_71/n1_2_02/out adder_top_02/c0_dff adder_top_02/carry_c2_71/n1_2_02/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1376 adder_top_02/carry_c2_71/n1_3_01/out adder_top_02/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1377 adder_top_02/carry_c2_71/n1_3_01/a_25_n53# adder_top_02/p0 adder_top_02/carry_c2_71/n1_3_01/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1378 adder_top_02/carry_c2_71/n1_3_01/a_16_n53# adder_top_02/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1379 adder_top_02/carry_c2_71/n1_3_01/out adder_top_02/p1 adder_top_02/carry_c2_71/n1_3_01/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1380 adder_top_02/carry_c2_71/p2_2_10/a_16_0# adder_top_02/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1381 adder_top_02/carry_c2_71/p2_2_10/a_24_0# adder_top_02/carry_c2_71/n1_2_00/out adder_top_02/carry_c2_71/p2_2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1382 adder_top_02/carry_c2_71/p2_2_10/out adder_top_02/g0bar adder_top_02/carry_c2_71/p2_2_10/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1383 adder_top_02/carry_c2_71/p2_2_10/out adder_top_02/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1384 adder_top_02/carry_c2_71/p2_2_11/a_16_0# adder_top_02/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1385 adder_top_02/carry_c2_71/p2_2_11/a_24_0# adder_top_02/carry_c2_71/n1_3_01/out adder_top_02/carry_c2_71/p2_2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1386 adder_top_02/carry_c2_71/p2_2_11/out adder_top_02/carry_c2_71/n1_2_02/out adder_top_02/carry_c2_71/p2_2_11/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1387 adder_top_02/carry_c2_71/p2_2_11/out adder_top_02/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1388 adder_top_02/c2bar adder_top_02/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1389 adder_top_02/c2bar adder_top_02/g1 adder_top_02/carry_c2_71/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=1.037p pd=5.76u as=1.102p ps=5.94u
M1390 adder_top_02/carry_c2_71/n3_3_20/a_16_n71# adder_top_02/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1391 adder_top_02/carry_c2_71/n3_3_20/a_16_n71# adder_top_02/carry_c2_71/p2_2_10/out adder_top_02/c2bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1392 adder_top_02/c2bar adder_top_02/carry_c2_71/p2_2_11/out adder_top_02/carry_c2_71/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1393 adder_top_02/phi_2 adder_top_02/phi_1 vdd vdd CMOSP W=1.8u L=0.18u ad=0.972p pd=4.68u as=0p ps=0u
M1394 adder_top_02/phi_2 adder_top_02/phi_1 gnd Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1395 adder_top_02/dff_100/a_16_0# adder_top_02/s0_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1396 S4 adder_top_02/dff_100/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1397 adder_top_02/dff_100/a_16_n67# adder_top_02/phibar adder_top_02/dff_100/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1398 gnd adder_top_02/phibar adder_top_02/dff_100/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1399 adder_top_02/dff_100/a_66_0# adder_top_02/phibar adder_top_02/dff_100/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1400 S4 adder_top_02/dff_100/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1401 adder_top_02/dff_100/a_45_n69# adder_top_02/dff_100/a_16_n67# adder_top_02/dff_100/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1402 adder_top_02/dff_100/a_66_n69# adder_top_02/dff_100/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1403 vdd adder_top_02/phibar adder_top_02/dff_100/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1404 adder_top_02/dff_100/a_16_n67# adder_top_02/s0_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1405 adder_top_02/dff_100/a_66_0# adder_top_02/dff_100/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1406 adder_top_02/dff_101/a_16_0# adder_top_02/s1_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1407 S5 adder_top_02/dff_101/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1408 adder_top_02/dff_101/a_16_n67# adder_top_02/phibar adder_top_02/dff_101/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1409 gnd adder_top_02/phibar adder_top_02/dff_101/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1410 adder_top_02/dff_101/a_66_0# adder_top_02/phibar adder_top_02/dff_101/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1411 S5 adder_top_02/dff_101/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1412 adder_top_02/dff_101/a_45_n69# adder_top_02/dff_101/a_16_n67# adder_top_02/dff_101/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1413 adder_top_02/dff_101/a_66_n69# adder_top_02/dff_101/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1414 vdd adder_top_02/phibar adder_top_02/dff_101/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1415 adder_top_02/dff_101/a_16_n67# adder_top_02/s1_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1416 adder_top_02/dff_101/a_66_0# adder_top_02/dff_101/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1417 adder_top_02/dff_102/a_16_0# adder_top_02/s2_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1418 S6 adder_top_02/dff_102/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1419 adder_top_02/dff_102/a_16_n67# adder_top_02/phibar adder_top_02/dff_102/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1420 gnd adder_top_02/phibar adder_top_02/dff_102/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1421 adder_top_02/dff_102/a_66_0# adder_top_02/phibar adder_top_02/dff_102/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1422 S6 adder_top_02/dff_102/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1423 adder_top_02/dff_102/a_45_n69# adder_top_02/dff_102/a_16_n67# adder_top_02/dff_102/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1424 adder_top_02/dff_102/a_66_n69# adder_top_02/dff_102/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1425 vdd adder_top_02/phibar adder_top_02/dff_102/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1426 adder_top_02/dff_102/a_16_n67# adder_top_02/s2_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1427 adder_top_02/dff_102/a_66_0# adder_top_02/dff_102/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1428 adder_top_02/phibar_2 adder_top_02/phibar_1 vdd vdd CMOSP W=1.44u L=0.18u ad=0.9072p pd=4.14u as=0p ps=0u
M1429 vdd adder_top_02/phibar_1 adder_top_02/phibar_2 vdd CMOSP W=1.44u L=0.18u ad=0p pd=0u as=0p ps=0u
M1430 adder_top_02/phibar_2 adder_top_02/phibar_1 gnd Gnd CMOSN W=0.63u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1431 gnd adder_top_02/phibar_1 adder_top_02/phibar_2 Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1432 adder_top_02/dff_104/a_16_0# adder_top_02/c4_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1433 C8 adder_top_02/dff_104/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1434 adder_top_02/dff_104/a_16_n67# adder_top_02/phibar adder_top_02/dff_104/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1435 gnd adder_top_02/phibar adder_top_02/dff_104/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1436 adder_top_02/dff_104/a_66_0# adder_top_02/phibar adder_top_02/dff_104/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1437 C8 adder_top_02/dff_104/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1438 adder_top_02/dff_104/a_45_n69# adder_top_02/dff_104/a_16_n67# adder_top_02/dff_104/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1439 adder_top_02/dff_104/a_66_n69# adder_top_02/dff_104/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1440 vdd adder_top_02/phibar adder_top_02/dff_104/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1441 adder_top_02/dff_104/a_16_n67# adder_top_02/c4_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1442 adder_top_02/dff_104/a_66_0# adder_top_02/dff_104/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1443 adder_top_02/dff_103/a_16_0# adder_top_02/s3_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1444 S7 adder_top_02/dff_103/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1445 adder_top_02/dff_103/a_16_n67# adder_top_02/phibar adder_top_02/dff_103/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1446 gnd adder_top_02/phibar adder_top_02/dff_103/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1447 adder_top_02/dff_103/a_66_0# adder_top_02/phibar adder_top_02/dff_103/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1448 S7 adder_top_02/dff_103/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1449 adder_top_02/dff_103/a_45_n69# adder_top_02/dff_103/a_16_n67# adder_top_02/dff_103/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1450 adder_top_02/dff_103/a_66_n69# adder_top_02/dff_103/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1451 vdd adder_top_02/phibar adder_top_02/dff_103/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1452 adder_top_02/dff_103/a_16_n67# adder_top_02/s3_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1453 adder_top_02/dff_103/a_66_0# adder_top_02/dff_103/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1454 gnd adder_top_02/phibar_2 adder_top_02/phibar Gnd CMOSN W=1.08u L=0.18u ad=0p pd=0u as=1.296p ps=6.66u
M1455 adder_top_02/phibar adder_top_02/phibar_2 vdd vdd CMOSP W=2.52u L=0.18u ad=3.175p pd=12.6u as=0p ps=0u
M1456 vdd adder_top_02/phibar_2 adder_top_02/phibar vdd CMOSP W=2.52u L=0.18u ad=0p pd=0u as=0p ps=0u
M1457 adder_top_02/phibar adder_top_02/phibar_2 gnd Gnd CMOSN W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1458 gnd adder_top_02/phibar_2 adder_top_02/phibar Gnd CMOSN W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1459 adder_top_02/phibar adder_top_02/phibar_2 gnd Gnd CMOSN W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1460 adder_top_02/phibar adder_top_02/phibar_2 vdd vdd CMOSP W=2.52u L=0.18u ad=0p pd=0u as=0p ps=0u
M1461 vdd adder_top_02/phibar_2 adder_top_02/phibar vdd CMOSP W=2.52u L=0.18u ad=0p pd=0u as=0p ps=0u
M1462 adder_top_02/c1 adder_top_02/c1bar vdd vdd CMOSP W=1.8u L=0.18u ad=1.417p pd=7.56u as=0p ps=0u
M1463 adder_top_02/c1 adder_top_02/c1bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.5508p pd=4.14u as=0p ps=0u
M1464 adder_top_02/c2 adder_top_02/c2bar vdd vdd CMOSP W=1.8u L=0.18u ad=1.417p pd=7.56u as=0p ps=0u
M1465 adder_top_02/c2 adder_top_02/c2bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.5508p pd=4.14u as=0p ps=0u
M1466 adder_top_02/c3 adder_top_02/c3bar vdd vdd CMOSP W=1.8u L=0.18u ad=1.417p pd=7.56u as=0p ps=0u
M1467 adder_top_02/c3 adder_top_02/c3bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.5508p pd=4.14u as=0p ps=0u
M1468 adder_top_02/c4_in adder_top_02/c4bar vdd vdd CMOSP W=1.8u L=0.18u ad=0.972p pd=4.68u as=0p ps=0u
M1469 adder_top_02/c4_in adder_top_02/c4bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1470 adder_top_02/carry_c3_72/n1_2_00/a_16_n42# adder_top_02/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1471 adder_top_02/carry_c3_72/n1_2_00/out adder_top_02/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1472 adder_top_02/carry_c3_72/n1_2_00/out adder_top_02/p2 adder_top_02/carry_c3_72/n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1473 adder_top_02/c3bar adder_top_02/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1474 adder_top_02/c3bar adder_top_02/carry_c3_72/p2_2_11/out adder_top_02/carry_c3_72/n3_4_20/a_16_n80# Gnd CMOSN W=0.72u L=0.18u ad=1.166p pd=6.12u as=1.555p ps=8.64u
M1475 adder_top_02/c3bar adder_top_02/g2 adder_top_02/carry_c3_72/n3_4_20/a_16_n80# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1476 adder_top_02/carry_c3_72/n3_4_20/a_16_n80# adder_top_02/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1477 adder_top_02/carry_c3_72/n3_4_20/a_16_n80# adder_top_02/carry_c3_72/p2_2_12/out adder_top_02/c3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1478 adder_top_02/carry_c3_72/n3_4_20/a_16_n80# adder_top_02/carry_c3_72/p2_2_10/out adder_top_02/c3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1479 adder_top_02/carry_c3_72/n1_3_01/out adder_top_02/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1480 adder_top_02/carry_c3_72/n1_3_01/a_25_n53# adder_top_02/p2 adder_top_02/carry_c3_72/n1_3_01/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1481 adder_top_02/carry_c3_72/n1_3_01/a_16_n53# adder_top_02/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1482 adder_top_02/carry_c3_72/n1_3_01/out adder_top_02/p1 adder_top_02/carry_c3_72/n1_3_01/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1483 adder_top_02/carry_c3_72/n1_3_02/out adder_top_02/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1484 adder_top_02/carry_c3_72/n1_3_02/a_25_n53# adder_top_02/c0_dff adder_top_02/carry_c3_72/n1_3_02/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1485 adder_top_02/carry_c3_72/n1_3_02/a_16_n53# adder_top_02/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1486 adder_top_02/carry_c3_72/n1_3_02/out adder_top_02/p0 adder_top_02/carry_c3_72/n1_3_02/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1487 adder_top_02/carry_c3_72/p2_2_10/a_16_0# adder_top_02/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1488 adder_top_02/carry_c3_72/p2_2_10/a_24_0# adder_top_02/carry_c3_72/n1_2_00/out adder_top_02/carry_c3_72/p2_2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1489 adder_top_02/carry_c3_72/p2_2_10/out adder_top_02/g1bar adder_top_02/carry_c3_72/p2_2_10/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1490 adder_top_02/carry_c3_72/p2_2_10/out adder_top_02/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1491 adder_top_02/carry_c3_72/p2_2_11/a_16_0# adder_top_02/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1492 adder_top_02/carry_c3_72/p2_2_11/a_24_0# adder_top_02/carry_c3_72/n1_3_01/out adder_top_02/carry_c3_72/p2_2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1493 adder_top_02/carry_c3_72/p2_2_11/out adder_top_02/g0bar adder_top_02/carry_c3_72/p2_2_11/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1494 adder_top_02/carry_c3_72/p2_2_11/out adder_top_02/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1495 adder_top_02/carry_c3_72/p2_2_12/a_16_0# adder_top_02/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1496 adder_top_02/carry_c3_72/p2_2_12/a_24_0# adder_top_02/carry_c3_72/n1_3_02/out adder_top_02/carry_c3_72/p2_2_12/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1497 adder_top_02/carry_c3_72/p2_2_12/out adder_top_02/carry_c3_72/n1_3_01/out adder_top_02/carry_c3_72/p2_2_12/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1498 adder_top_02/carry_c3_72/p2_2_12/out adder_top_02/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1499 adder_top_02/g0 adder_top_02/g0bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1500 adder_top_02/g0 adder_top_02/g0bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1501 adder_top_02/g2 adder_top_02/g2bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1502 adder_top_02/g2 adder_top_02/g2bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1503 adder_top_02/g1 adder_top_02/g1bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1504 adder_top_02/g1 adder_top_02/g1bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1505 adder_top_02/g3 adder_top_02/g3bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1506 adder_top_02/g3 adder_top_02/g3bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1507 adder_top_02/dff_40/a_16_0# A4 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1508 adder_top_02/a0_dff adder_top_02/dff_40/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1509 adder_top_02/dff_40/a_16_n67# adder_top_02/phibar adder_top_02/dff_40/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1510 gnd adder_top_02/phibar adder_top_02/dff_40/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1511 adder_top_02/dff_40/a_66_0# adder_top_02/phibar adder_top_02/dff_40/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1512 adder_top_02/a0_dff adder_top_02/dff_40/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1513 adder_top_02/dff_40/a_45_n69# adder_top_02/dff_40/a_16_n67# adder_top_02/dff_40/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1514 adder_top_02/dff_40/a_66_n69# adder_top_02/dff_40/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1515 vdd adder_top_02/phibar adder_top_02/dff_40/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1516 adder_top_02/dff_40/a_16_n67# A4 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1517 adder_top_02/dff_40/a_66_0# adder_top_02/dff_40/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1518 adder_top_02/s0_in adder_top_02/xor_90/a_21_n18# adder_top_02/c0_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0.5994p ps=4.32u
M1519 adder_top_02/s0_in adder_top_02/c0_dff adder_top_02/p0 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1520 adder_top_02/xor_90/a_21_n18# adder_top_02/p0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1521 adder_top_02/c0_dff adder_top_02/p0 adder_top_02/s0_in vdd CMOSP W=0.99u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1522 adder_top_02/xor_90/a_21_n18# adder_top_02/p0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1523 adder_top_02/s0_in adder_top_02/c0_dff adder_top_02/xor_90/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1524 adder_top_02/dff_41/a_16_0# B4 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1525 adder_top_02/b0_dff adder_top_02/dff_41/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1526 adder_top_02/dff_41/a_16_n67# adder_top_02/phibar adder_top_02/dff_41/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1527 gnd adder_top_02/phibar adder_top_02/dff_41/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1528 adder_top_02/dff_41/a_66_0# adder_top_02/phibar adder_top_02/dff_41/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1529 adder_top_02/b0_dff adder_top_02/dff_41/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1530 adder_top_02/dff_41/a_45_n69# adder_top_02/dff_41/a_16_n67# adder_top_02/dff_41/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1531 adder_top_02/dff_41/a_66_n69# adder_top_02/dff_41/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1532 vdd adder_top_02/phibar adder_top_02/dff_41/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1533 adder_top_02/dff_41/a_16_n67# B4 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1534 adder_top_02/dff_41/a_66_0# adder_top_02/dff_41/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1535 adder_top_02/s1_in adder_top_02/xor_91/a_21_n18# adder_top_02/c1 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1536 adder_top_02/s1_in adder_top_02/c1 adder_top_02/p1 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1537 adder_top_02/xor_91/a_21_n18# adder_top_02/p1 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1538 adder_top_02/c1 adder_top_02/p1 adder_top_02/s1_in vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1539 adder_top_02/xor_91/a_21_n18# adder_top_02/p1 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1540 adder_top_02/s1_in adder_top_02/c1 adder_top_02/xor_91/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1541 adder_top_02/g0bar adder_top_02/a0_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1542 vdd adder_top_02/b0_dff adder_top_02/g0bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1543 gnd adder_top_02/b0_dff adder_top_02/nand2_50/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1544 adder_top_02/nand2_50/a_16_n44# adder_top_02/a0_dff adder_top_02/g0bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1545 adder_top_02/dff_42/a_16_0# A5 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1546 adder_top_02/a1_dff adder_top_02/dff_42/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1547 adder_top_02/dff_42/a_16_n67# adder_top_02/phibar adder_top_02/dff_42/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1548 gnd adder_top_02/phibar adder_top_02/dff_42/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1549 adder_top_02/dff_42/a_66_0# adder_top_02/phibar adder_top_02/dff_42/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1550 adder_top_02/a1_dff adder_top_02/dff_42/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1551 adder_top_02/dff_42/a_45_n69# adder_top_02/dff_42/a_16_n67# adder_top_02/dff_42/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1552 adder_top_02/dff_42/a_66_n69# adder_top_02/dff_42/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1553 vdd adder_top_02/phibar adder_top_02/dff_42/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1554 adder_top_02/dff_42/a_16_n67# A5 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1555 adder_top_02/dff_42/a_66_0# adder_top_02/dff_42/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1556 adder_top_02/s2_in adder_top_02/xor_92/a_21_n18# adder_top_02/c2 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1557 adder_top_02/s2_in adder_top_02/c2 adder_top_02/p2 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1558 adder_top_02/xor_92/a_21_n18# adder_top_02/p2 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1559 adder_top_02/c2 adder_top_02/p2 adder_top_02/s2_in vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1560 adder_top_02/xor_92/a_21_n18# adder_top_02/p2 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1561 adder_top_02/s2_in adder_top_02/c2 adder_top_02/xor_92/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1562 adder_top_02/g1bar adder_top_02/a1_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1563 vdd adder_top_02/b1_dff adder_top_02/g1bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1564 gnd adder_top_02/b1_dff adder_top_02/nand2_52/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1565 adder_top_02/nand2_52/a_16_n44# adder_top_02/a1_dff adder_top_02/g1bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1566 adder_top_02/phi_1 clk vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1567 adder_top_02/phi_1 clk gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1568 adder_top_02/dff_43/a_16_0# B5 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1569 adder_top_02/b1_dff adder_top_02/dff_43/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1570 adder_top_02/dff_43/a_16_n67# adder_top_02/phibar adder_top_02/dff_43/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1571 gnd adder_top_02/phibar adder_top_02/dff_43/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1572 adder_top_02/dff_43/a_66_0# adder_top_02/phibar adder_top_02/dff_43/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1573 adder_top_02/b1_dff adder_top_02/dff_43/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1574 adder_top_02/dff_43/a_45_n69# adder_top_02/dff_43/a_16_n67# adder_top_02/dff_43/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1575 adder_top_02/dff_43/a_66_n69# adder_top_02/dff_43/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1576 vdd adder_top_02/phibar adder_top_02/dff_43/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1577 adder_top_02/dff_43/a_16_n67# B5 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1578 adder_top_02/dff_43/a_66_0# adder_top_02/dff_43/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1579 adder_top_02/s3_in adder_top_02/xor_93/a_21_n18# adder_top_02/c3 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1580 adder_top_02/s3_in adder_top_02/c3 adder_top_02/p3 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1581 adder_top_02/xor_93/a_21_n18# adder_top_02/p3 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1582 adder_top_02/c3 adder_top_02/p3 adder_top_02/s3_in vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1583 adder_top_02/xor_93/a_21_n18# adder_top_02/p3 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1584 adder_top_02/s3_in adder_top_02/c3 adder_top_02/xor_93/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1585 adder_top_02/phibar_1 clk vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1586 adder_top_02/phibar_1 clk gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1587 adder_top_02/dff_44/a_16_0# A6 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1588 adder_top_02/a2_dff adder_top_02/dff_44/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1589 adder_top_02/dff_44/a_16_n67# adder_top_02/phibar adder_top_02/dff_44/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1590 gnd adder_top_02/phibar adder_top_02/dff_44/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1591 adder_top_02/dff_44/a_66_0# adder_top_02/phibar adder_top_02/dff_44/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1592 adder_top_02/a2_dff adder_top_02/dff_44/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1593 adder_top_02/dff_44/a_45_n69# adder_top_02/dff_44/a_16_n67# adder_top_02/dff_44/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1594 adder_top_02/dff_44/a_66_n69# adder_top_02/dff_44/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1595 vdd adder_top_02/phibar adder_top_02/dff_44/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1596 adder_top_02/dff_44/a_16_n67# A6 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1597 adder_top_02/dff_44/a_66_0# adder_top_02/dff_44/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1598 adder_top_02/dff_45/a_16_0# B6 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1599 adder_top_02/b2_dff adder_top_02/dff_45/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1600 adder_top_02/dff_45/a_16_n67# adder_top_02/phibar adder_top_02/dff_45/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1601 gnd adder_top_02/phibar adder_top_02/dff_45/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1602 adder_top_02/dff_45/a_66_0# adder_top_02/phibar adder_top_02/dff_45/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1603 adder_top_02/b2_dff adder_top_02/dff_45/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1604 adder_top_02/dff_45/a_45_n69# adder_top_02/dff_45/a_16_n67# adder_top_02/dff_45/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1605 adder_top_02/dff_45/a_66_n69# adder_top_02/dff_45/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1606 vdd adder_top_02/phibar adder_top_02/dff_45/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1607 adder_top_02/dff_45/a_16_n67# B6 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1608 adder_top_02/dff_45/a_66_0# adder_top_02/dff_45/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1609 adder_top_02/g2bar adder_top_02/a2_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1610 vdd adder_top_02/b2_dff adder_top_02/g2bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1611 gnd adder_top_02/b2_dff adder_top_02/nand2_54/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1612 adder_top_02/nand2_54/a_16_n44# adder_top_02/a2_dff adder_top_02/g2bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1613 adder_top_02/carry_c1_70/p2_1_10/a_16_0# adder_top_02/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1614 adder_top_02/carry_c1_70/p2_1_10/out adder_top_02/carry_c1_70/n1_3_00/out adder_top_02/carry_c1_70/p2_1_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1615 adder_top_02/carry_c1_70/p2_1_10/out adder_top_02/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2673p pd=2.16u as=0p ps=0u
M1616 adder_top_02/carry_c1_70/n1_3_00/out adder_top_02/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1617 adder_top_02/carry_c1_70/n1_3_00/a_25_n53# adder_top_02/c0_dff adder_top_02/carry_c1_70/n1_3_00/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1618 adder_top_02/carry_c1_70/n1_3_00/a_16_n53# adder_top_02/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1619 adder_top_02/carry_c1_70/n1_3_00/out adder_top_02/p0 adder_top_02/carry_c1_70/n1_3_00/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1620 adder_top_02/c1bar adder_top_02/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1621 adder_top_02/c1bar adder_top_02/carry_c1_70/p2_1_10/out adder_top_02/carry_c1_70/n3_2_20/a_16_n62# Gnd CMOSN W=0.72u L=0.18u ad=0.5832p pd=3.06u as=0.972p ps=5.58u
M1622 adder_top_02/carry_c1_70/n3_2_20/a_16_n62# adder_top_02/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1623 adder_top_02/carry_c1_70/n3_2_20/a_16_n62# adder_top_02/g0 adder_top_02/c1bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1624 adder_top_02/dff_46/a_16_0# A7 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1625 adder_top_02/a3_dff adder_top_02/dff_46/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1626 adder_top_02/dff_46/a_16_n67# adder_top_02/phibar adder_top_02/dff_46/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1627 gnd adder_top_02/phibar adder_top_02/dff_46/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1628 adder_top_02/dff_46/a_66_0# adder_top_02/phibar adder_top_02/dff_46/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1629 adder_top_02/a3_dff adder_top_02/dff_46/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1630 adder_top_02/dff_46/a_45_n69# adder_top_02/dff_46/a_16_n67# adder_top_02/dff_46/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1631 adder_top_02/dff_46/a_66_n69# adder_top_02/dff_46/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1632 vdd adder_top_02/phibar adder_top_02/dff_46/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1633 adder_top_02/dff_46/a_16_n67# A7 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1634 adder_top_02/dff_46/a_66_0# adder_top_02/dff_46/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1635 adder_top_02/p0 adder_top_02/xor_51/a_21_n18# adder_top_02/b0_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1636 adder_top_02/p0 adder_top_02/b0_dff adder_top_02/a0_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1637 adder_top_02/xor_51/a_21_n18# adder_top_02/a0_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1638 adder_top_02/b0_dff adder_top_02/a0_dff adder_top_02/p0 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1639 adder_top_02/xor_51/a_21_n18# adder_top_02/a0_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1640 adder_top_02/p0 adder_top_02/b0_dff adder_top_02/xor_51/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1641 adder_top_02/phi_3 adder_top_02/phi_2 vdd vdd CMOSP W=1.89u L=0.18u ad=1.191p pd=5.04u as=0p ps=0u
M1642 adder_top_02/phi_3 adder_top_02/phi_2 gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5022p pd=2.88u as=0p ps=0u
M1643 vdd adder_top_02/phi_2 adder_top_02/phi_3 vdd CMOSP W=1.89u L=0.18u ad=0p pd=0u as=0p ps=0u
M1644 gnd adder_top_02/phi_2 adder_top_02/phi_3 Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1645 adder_top_02/dff_47/a_16_0# B7 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1646 adder_top_02/b3_dff adder_top_02/dff_47/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1647 adder_top_02/dff_47/a_16_n67# adder_top_02/phibar adder_top_02/dff_47/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1648 gnd adder_top_02/phibar adder_top_02/dff_47/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1649 adder_top_02/dff_47/a_66_0# adder_top_02/phibar adder_top_02/dff_47/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1650 adder_top_02/b3_dff adder_top_02/dff_47/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1651 adder_top_02/dff_47/a_45_n69# adder_top_02/dff_47/a_16_n67# adder_top_02/dff_47/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1652 adder_top_02/dff_47/a_66_n69# adder_top_02/dff_47/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1653 vdd adder_top_02/phibar adder_top_02/dff_47/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1654 adder_top_02/dff_47/a_16_n67# B7 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1655 adder_top_02/dff_47/a_66_0# adder_top_02/dff_47/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1656 adder_top_02/p1 adder_top_02/xor_53/a_21_n18# adder_top_02/b1_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1657 adder_top_02/p1 adder_top_02/b1_dff adder_top_02/a1_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1658 adder_top_02/xor_53/a_21_n18# adder_top_02/a1_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1659 adder_top_02/b1_dff adder_top_02/a1_dff adder_top_02/p1 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1660 adder_top_02/xor_53/a_21_n18# adder_top_02/a1_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1661 adder_top_02/p1 adder_top_02/b1_dff adder_top_02/xor_53/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1662 adder_top_02/g3bar adder_top_02/a3_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1663 vdd adder_top_02/b3_dff adder_top_02/g3bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1664 gnd adder_top_02/b3_dff adder_top_02/nand2_56/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1665 adder_top_02/nand2_56/a_16_n44# adder_top_02/a3_dff adder_top_02/g3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1666 adder_top_02/dff_48/a_16_0# cin_1 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1667 adder_top_02/c0_dff adder_top_02/dff_48/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0p pd=0u as=0p ps=0u
M1668 adder_top_02/dff_48/a_16_n67# adder_top_02/phibar adder_top_02/dff_48/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1669 gnd adder_top_02/phibar adder_top_02/dff_48/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1670 adder_top_02/dff_48/a_66_0# adder_top_02/phibar adder_top_02/dff_48/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1671 adder_top_02/c0_dff adder_top_02/dff_48/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0p pd=0u as=0p ps=0u
M1672 adder_top_02/dff_48/a_45_n69# adder_top_02/dff_48/a_16_n67# adder_top_02/dff_48/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1673 adder_top_02/dff_48/a_66_n69# adder_top_02/dff_48/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1674 vdd adder_top_02/phibar adder_top_02/dff_48/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1675 adder_top_02/dff_48/a_16_n67# cin_1 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1676 adder_top_02/dff_48/a_66_0# adder_top_02/dff_48/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1677 adder_top_02/p2 adder_top_02/xor_55/a_21_n18# adder_top_02/b2_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1678 adder_top_02/p2 adder_top_02/b2_dff adder_top_02/a2_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1679 adder_top_02/xor_55/a_21_n18# adder_top_02/a2_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1680 adder_top_02/b2_dff adder_top_02/a2_dff adder_top_02/p2 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1681 adder_top_02/xor_55/a_21_n18# adder_top_02/a2_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1682 adder_top_02/p2 adder_top_02/b2_dff adder_top_02/xor_55/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1683 adder_top_02/carry_c4_73/n1_2_00/a_16_n42# adder_top_02/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1684 adder_top_02/carry_c4_73/n1_2_00/out adder_top_02/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1685 adder_top_02/carry_c4_73/n1_2_00/out adder_top_02/p3 adder_top_02/carry_c4_73/n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1686 adder_top_02/carry_c4_73/n1_3_02/out adder_top_02/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1687 adder_top_02/carry_c4_73/n1_3_02/a_25_n53# adder_top_02/p3 adder_top_02/carry_c4_73/n1_3_02/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1688 adder_top_02/carry_c4_73/n1_3_02/a_16_n53# adder_top_02/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1689 adder_top_02/carry_c4_73/n1_3_02/out adder_top_02/p2 adder_top_02/carry_c4_73/n1_3_02/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1690 adder_top_02/carry_c4_73/n1_3_03/out adder_top_02/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1691 adder_top_02/carry_c4_73/n1_3_03/a_25_n53# adder_top_02/c0_dff adder_top_02/carry_c4_73/n1_3_03/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1692 adder_top_02/carry_c4_73/n1_3_03/a_16_n53# adder_top_02/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1693 adder_top_02/carry_c4_73/n1_3_03/out adder_top_02/p0 adder_top_02/carry_c4_73/n1_3_03/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1694 adder_top_02/c4bar adder_top_02/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1695 adder_top_02/c4bar adder_top_02/carry_c4_73/n3_3_20/in_1 adder_top_02/carry_c4_73/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=1.037p pd=5.76u as=1.102p ps=5.94u
M1696 adder_top_02/carry_c4_73/n3_3_20/a_16_n71# adder_top_02/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1697 adder_top_02/carry_c4_73/n3_3_20/a_16_n71# adder_top_02/carry_c4_73/n3_3_20/in_2 adder_top_02/c4bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1698 adder_top_02/c4bar adder_top_02/g3 adder_top_02/carry_c4_73/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1699 adder_top_02/carry_c4_73/n1_4_01/out adder_top_02/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1700 adder_top_02/carry_c4_73/n1_4_01/out adder_top_02/p1 adder_top_02/carry_c4_73/n1_4_01/a_32_n64# Gnd CMOSN W=0.9u L=0.18u ad=0.567p pd=3.06u as=0.486p ps=2.88u
M1701 adder_top_02/carry_c4_73/n1_4_01/a_32_n64# adder_top_02/p2 adder_top_02/carry_c4_73/n1_4_01/a_25_n64# Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1702 adder_top_02/carry_c4_73/n1_4_01/a_25_n64# adder_top_02/p3 adder_top_02/carry_c4_73/n1_4_01/a_16_n64# Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0.567p ps=3.06u
M1703 adder_top_02/carry_c4_73/n1_4_01/a_16_n64# adder_top_02/phi gnd Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1704 adder_top_02/carry_c4_73/p2_2x2_10/a_16_0# adder_top_02/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=1.053p pd=5.94u as=0p ps=0u
M1705 adder_top_02/carry_c4_73/p2_2x2_10/a_16_0# adder_top_02/carry_c4_73/n1_2_00/out adder_top_02/carry_c4_73/p2_2x2_10/a_34_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1706 adder_top_02/carry_c4_73/p2_2x2_10/a_50_0# adder_top_02/carry_c4_73/n1_4_01/out adder_top_02/carry_c4_73/p2_2x2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1707 adder_top_02/carry_c4_73/p2_2x2_10/a_34_0# adder_top_02/g2bar adder_top_02/carry_c4_73/n3_3_20/in_1 vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.972p ps=5.76u
M1708 adder_top_02/carry_c4_73/n3_3_20/in_1 adder_top_02/g0bar adder_top_02/carry_c4_73/p2_2x2_10/a_50_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1709 adder_top_02/carry_c4_73/n3_3_20/in_1 adder_top_02/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1710 adder_top_02/carry_c4_73/p2_2x2_11/a_16_0# adder_top_02/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=1.053p pd=5.94u as=0p ps=0u
M1711 adder_top_02/carry_c4_73/p2_2x2_11/a_16_0# adder_top_02/carry_c4_73/n1_3_02/out adder_top_02/carry_c4_73/p2_2x2_11/a_34_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1712 adder_top_02/carry_c4_73/p2_2x2_11/a_50_0# adder_top_02/carry_c4_73/n1_4_01/out adder_top_02/carry_c4_73/p2_2x2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1713 adder_top_02/carry_c4_73/p2_2x2_11/a_34_0# adder_top_02/g1bar adder_top_02/carry_c4_73/n3_3_20/in_2 vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.972p ps=5.76u
M1714 adder_top_02/carry_c4_73/n3_3_20/in_2 adder_top_02/carry_c4_73/n1_3_03/out adder_top_02/carry_c4_73/p2_2x2_11/a_50_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1715 adder_top_02/carry_c4_73/n3_3_20/in_2 adder_top_02/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1716 adder_top_02/p3 adder_top_02/xor_57/a_21_n18# adder_top_02/b3_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1717 adder_top_02/p3 adder_top_02/b3_dff adder_top_02/a3_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1718 adder_top_02/xor_57/a_21_n18# adder_top_02/a3_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1719 adder_top_02/b3_dff adder_top_02/a3_dff adder_top_02/p3 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1720 adder_top_02/xor_57/a_21_n18# adder_top_02/a3_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1721 adder_top_02/p3 adder_top_02/b3_dff adder_top_02/xor_57/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
C0 A1 vdd 0.65fF
C1 adder_top_00/dff_44/a_66_0# vdd 0.19fF
C2 adder_top_00/p0 adder_top_00/g0bar 2.73fF
C3 gnd B7 0.11fF
C4 adder_top_00/dff_102/a_66_0# adder_top_00/phibar 0.20fF
C5 adder_top_02/g1 adder_top_02/carry_c2_71/n3_3_20/a_16_n71# 0.21fF
C6 adder_top_02/b1_dff adder_top_02/a1_dff 3.25fF
C7 gnd adder_top_00/carry_c2_71/n3_3_20/a_16_n71# 0.08fF
C8 adder_top_00/p2 adder_top_00/g0bar 1.20fF
C9 adder_top_00/g0 adder_top_00/carry_c1_70/n3_2_20/a_16_n62# 0.11fF
C10 adder_top_00/c0_dff adder_top_00/g1 0.11fF
C11 vdd S2 0.10fF
C12 adder_top_00/phibar A3 1.09fF
C13 adder_top_02/phibar adder_top_02/dff_103/a_66_0# 0.20fF
C14 adder_top_00/dff_46/a_37_n69# adder_top_00/dff_46/a_16_n67# 0.15fF
C15 B3 clk 0.11fF
C16 adder_top_02/g2 adder_top_02/carry_c3_72/p2_2_12/out 0.20fF
C17 vdd adder_top_02/carry_c4_73/p2_2x2_10/a_16_0# 0.20fF
C18 adder_top_02/s3_in vdd 0.26fF
C19 adder_top_02/carry_c3_72/n1_3_01/out gnd 0.14fF
C20 vdd adder_top_00/carry_c4_73/n3_3_20/in_2 0.17fF
C21 vdd adder_top_00/dff_46/a_16_n67# 0.10fF
C22 adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# 0.09fF
C23 adder_top_00/p0 adder_top_00/c2 0.11fF
C24 adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/phibar 0.20fF
C25 adder_top_02/c3 adder_top_02/p2 0.11fF
C26 B1 clk 0.11fF
C27 adder_top_02/dff_102/a_16_n67# gnd 0.06fF
C28 adder_top_00/c0_dff adder_top_00/carry_c3_72/n1_3_02/out 0.12fF
C29 adder_top_00/carry_c2_71/n1_3_01/out adder_top_00/p0 0.12fF
C30 adder_top_02/g1bar adder_top_02/carry_c4_73/n1_4_01/out 0.22fF
C31 adder_top_00/dff_104/a_16_n67# adder_top_00/dff_104/a_37_n69# 0.15fF
C32 adder_top_02/phi_3 adder_top_02/phi_2 0.16fF
C33 adder_top_00/p2 adder_top_00/c2 1.47fF
C34 adder_top_00/dff_103/a_16_n67# adder_top_00/dff_103/a_37_n69# 0.15fF
C35 adder_top_02/b1_dff gnd 0.21fF
C36 adder_top_00/dff_48/a_16_n67# adder_top_00/dff_48/a_37_n69# 0.15fF
C37 gnd adder_top_02/carry_c3_72/n3_4_20/a_16_n80# 0.11fF
C38 adder_top_00/p1 gnd 5.12fF
C39 gnd adder_top_00/carry_c3_72/p2_2_12/out 0.12fF
C40 adder_top_02/phibar adder_top_02/dff_40/a_66_0# 0.20fF
C41 adder_top_00/b1_dff adder_top_00/g1bar 0.41fF
C42 gnd adder_top_00/carry_c4_73/n1_4_01/out 0.11fF
C43 S3 gnd 0.01fF
C44 adder_top_00/carry_c2_71/p2_2_11/out adder_top_00/g1 0.09fF
C45 adder_top_02/p0 adder_top_02/g3 0.11fF
C46 adder_top_02/phibar adder_top_02/dff_45/a_37_n69# 0.30fF
C47 adder_top_02/a2_dff adder_top_02/b2_dff 2.51fF
C48 adder_top_00/s1_in gnd 0.11fF
C49 adder_top_00/dff_46/a_37_n69# vdd 0.19fF
C50 adder_top_02/dff_101/a_16_n67# vdd 0.10fF
C51 cgate_01/a_16_n49# gnd 0.18fF
C52 adder_top_02/a0_dff adder_top_02/g0bar 0.15fF
C53 adder_top_02/g1bar adder_top_02/p3 0.52fF
C54 adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# adder_top_00/carry_c4_73/n3_3_20/in_2 0.48fF
C55 adder_top_02/dff_100/a_37_n69# adder_top_02/dff_100/a_16_n67# 0.15fF
C56 adder_top_00/b1_dff adder_top_00/c0_dff 0.11fF
C57 adder_top_00/p3 vdd 3.55fF
C58 adder_top_02/g1 adder_top_02/c0_dff 0.11fF
C59 adder_top_02/c2bar vdd 0.32fF
C60 adder_top_02/c3 gnd 0.06fF
C61 adder_top_02/g1bar adder_top_02/phibar 1.82fF
C62 adder_top_02/dff_44/a_66_0# gnd 0.01fF
C63 adder_top_02/c2 adder_top_02/c1 0.29fF
C64 adder_top_00/carry_c1_70/n1_3_00/out adder_top_00/c0_dff 0.12fF
C65 vdd adder_top_02/dff_103/a_66_0# 0.19fF
C66 adder_top_02/c1 adder_top_02/c1bar 0.07fF
C67 adder_top_00/phi adder_top_00/carry_c1_70/p2_1_10/out 0.26fF
C68 adder_top_00/g0 adder_top_00/g0bar 0.07fF
C69 adder_top_00/g0bar adder_top_00/g2bar 2.72fF
C70 adder_top_02/phi adder_top_02/p0 3.04fF
C71 adder_top_00/b2_dff adder_top_00/c0_dff 0.22fF
C72 adder_top_02/g0bar adder_top_02/g2bar 2.72fF
C73 adder_top_02/dff_42/a_66_0# adder_top_02/phibar 0.20fF
C74 adder_top_00/xor_51/a_21_n18# adder_top_00/p0 0.48fF
C75 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# adder_top_00/g2 0.21fF
C76 adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# vdd 0.20fF
C77 adder_top_00/phi gnd 5.09fF
C78 adder_top_02/c4_in adder_top_02/p3 0.11fF
C79 adder_top_02/phibar adder_top_02/dff_46/a_16_n67# 0.38fF
C80 gnd A7 0.11fF
C81 adder_top_00/dff_102/a_16_n67# adder_top_00/dff_102/a_37_n69# 0.15fF
C82 adder_top_00/p1 adder_top_00/phibar 1.95fF
C83 vdd adder_top_02/dff_40/a_66_0# 0.19fF
C84 adder_top_02/carry_c2_71/n1_2_00/out adder_top_02/p1 0.10fF
C85 adder_top_00/phibar adder_top_00/carry_c4_73/n1_4_01/out 0.40fF
C86 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/g3 0.11fF
C87 adder_top_02/c4_in adder_top_02/phibar 0.96fF
C88 adder_top_00/carry_c3_72/n1_3_01/out gnd 0.14fF
C89 adder_top_00/dff_102/a_16_n67# gnd 0.06fF
C90 A6 adder_top_02/phibar 1.34fF
C91 adder_top_00/carry_c4_73/n1_3_02/out adder_top_00/carry_c4_73/n3_3_20/in_2 0.09fF
C92 adder_top_02/a0_dff adder_top_02/b0_dff 3.22fF
C93 adder_top_00/phibar adder_top_00/s1_in 0.86fF
C94 vdd adder_top_02/dff_45/a_37_n69# 0.19fF
C95 adder_top_00/g1 adder_top_00/g0bar 0.22fF
C96 adder_top_00/dff_47/a_66_0# vdd 0.19fF
C97 adder_top_00/carry_c2_71/n1_2_02/out adder_top_00/g1 0.11fF
C98 adder_top_02/xor_92/a_21_n18# gnd 0.09fF
C99 adder_top_02/dff_100/a_37_n69# adder_top_02/phibar 0.30fF
C100 adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/g2bar 0.15fF
C101 adder_top_02/g0bar adder_top_02/g0 0.07fF
C102 adder_top_02/carry_c3_72/n3_4_20/a_16_n80# adder_top_02/carry_c3_72/p2_2_11/out 0.22fF
C103 gnd adder_top_02/carry_c2_71/n3_3_20/a_16_n71# 0.08fF
C104 adder_top_00/dff_43/a_66_0# vdd 0.19fF
C105 gnd adder_top_02/carry_c4_73/n1_3_02/out 0.03fF
C106 adder_top_00/dff_44/a_16_n67# adder_top_00/dff_44/a_37_n69# 0.15fF
C107 adder_top_02/g2 adder_top_02/p2 0.22fF
C108 adder_top_02/phi adder_top_02/p1 1.24fF
C109 adder_top_00/dff_43/a_16_n67# adder_top_00/dff_43/a_37_n69# 0.15fF
C110 adder_top_00/p1 adder_top_00/xor_53/a_21_n18# 0.48fF
C111 adder_top_02/carry_c1_70/n1_3_00/out adder_top_02/c0_dff 0.12fF
C112 A3 clk 0.11fF
C113 adder_top_02/g1bar vdd 1.18fF
C114 adder_top_02/a2_dff adder_top_02/g2bar 0.15fF
C115 adder_top_00/g1bar gnd 3.50fF
C116 clk cin_1 0.11fF
C117 vdd adder_top_00/dff_40/a_37_n69# 0.19fF
C118 adder_top_02/p2 adder_top_02/c0_dff 0.32fF
C119 adder_top_00/carry_c4_73/n1_3_02/out vdd 0.28fF
C120 vdd adder_top_00/carry_c3_72/p2_2_11/out 0.10fF
C121 adder_top_02/s2_in adder_top_02/phibar 0.86fF
C122 adder_top_00/p3 adder_top_00/carry_c4_73/n1_3_02/out 0.12fF
C123 adder_top_00/xor_55/a_21_n18# adder_top_00/b2_dff 0.01fF
C124 A5 cin_1 0.11fF
C125 adder_top_02/a1_dff adder_top_02/c0_dff 0.11fF
C126 adder_top_00/phi adder_top_00/phibar 9.21fF
C127 adder_top_02/dff_44/a_16_n67# gnd 0.06fF
C128 adder_top_02/dff_42/a_66_0# vdd 0.19fF
C129 adder_top_00/phi A0 0.07fF
C130 adder_top_00/phi adder_top_00/g3 0.42fF
C131 gnd adder_top_00/c0_dff 0.88fF
C132 adder_top_00/c1 adder_top_00/c1bar 0.07fF
C133 adder_top_02/carry_c3_72/p2_2_10/out adder_top_02/carry_c3_72/n3_4_20/a_16_n80# 0.11fF
C134 vdd adder_top_02/dff_46/a_16_n67# 0.10fF
C135 adder_top_00/phibar adder_top_00/dff_47/a_37_n69# 0.30fF
C136 adder_top_02/c1 adder_top_02/p0 0.11fF
C137 adder_top_02/carry_c4_73/n1_3_03/out adder_top_02/carry_c4_73/n1_3_02/out 0.11fF
C138 vdd adder_top_02/xor_90/a_21_n18# 0.02fF
C139 adder_top_02/dff_43/a_16_n67# adder_top_02/phibar 0.38fF
C140 adder_top_02/g2 gnd 1.36fF
C141 adder_top_02/carry_c3_72/p2_2_12/out adder_top_02/phi 0.29fF
C142 adder_top_00/phibar adder_top_00/carry_c3_72/n1_3_01/out 1.65fF
C143 adder_top_02/carry_c4_73/n3_3_20/in_2 adder_top_02/carry_c4_73/n1_3_02/out 0.09fF
C144 adder_top_00/dff_102/a_16_n67# adder_top_00/phibar 0.38fF
C145 adder_top_02/phibar adder_top_02/dff_48/a_66_0# 0.20fF
C146 adder_top_02/c4_in vdd 0.57fF
C147 adder_top_00/carry_c2_71/n1_2_00/out vdd 0.22fF
C148 A6 vdd 0.76fF
C149 adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# 0.21fF
C150 adder_top_02/carry_c2_71/p2_2_10/out adder_top_02/carry_c2_71/n3_3_20/a_16_n71# 0.11fF
C151 gnd adder_top_00/c4_in 0.06fF
C152 adder_top_00/phibar_1 vdd 0.44fF
C153 adder_top_00/carry_c1_70/n3_2_20/a_16_n62# adder_top_00/carry_c1_70/p2_1_10/out 0.21fF
C154 adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# adder_top_00/carry_c4_73/n1_3_02/out 0.09fF
C155 gnd adder_top_02/c0_dff 0.88fF
C156 adder_top_02/carry_c2_71/n1_2_02/out adder_top_02/c0_dff 0.10fF
C157 B4 gnd 0.11fF
C158 adder_top_02/dff_100/a_37_n69# vdd 0.19fF
C159 adder_top_00/carry_c1_70/n3_2_20/a_16_n62# gnd 0.08fF
C160 adder_top_02/dff_44/a_37_n69# adder_top_02/phibar 0.30fF
C161 vdd adder_top_00/c3bar 0.32fF
C162 gnd adder_top_00/carry_c2_71/p2_2_11/out 0.12fF
C163 adder_top_00/c3 gnd 0.06fF
C164 adder_top_02/xor_91/a_21_n18# adder_top_02/s1_in 0.48fF
C165 adder_top_00/phibar adder_top_00/dff_104/a_37_n69# 0.30fF
C166 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/carry_c4_73/n1_3_03/out 1.42fF
C167 adder_top_00/carry_c4_73/n3_3_20/in_2 adder_top_00/c4bar 0.11fF
C168 adder_top_00/dff_103/a_66_0# gnd 0.01fF
C169 adder_top_02/c2 vdd 1.41fF
C170 adder_top_00/dff_48/a_37_n69# adder_top_00/phibar 0.30fF
C171 adder_top_02/phi adder_top_02/g1 4.72fF
C172 adder_top_00/phibar adder_top_00/g1bar 1.82fF
C173 adder_top_02/p0 adder_top_02/p3 0.11fF
C174 adder_top_00/g1bar adder_top_00/g3 2.86fF
C175 vdd adder_top_02/c1bar 0.21fF
C176 vdd adder_top_02/phi_2 0.33fF
C177 adder_top_00/b3_dff adder_top_00/c0_dff 0.47fF
C178 adder_top_00/a1_dff adder_top_00/g1bar 0.15fF
C179 adder_top_00/dff_42/a_16_n67# adder_top_00/dff_42/a_37_n69# 0.15fF
C180 gnd adder_top_00/carry_c3_72/n1_2_00/out 0.15fF
C181 adder_top_02/c2bar adder_top_02/c2 0.07fF
C182 adder_top_02/c1 adder_top_02/p1 1.64fF
C183 adder_top_00/dff_41/a_16_n67# adder_top_00/dff_41/a_37_n69# 0.15fF
C184 adder_top_00/a3_dff adder_top_00/g3bar 0.15fF
C185 adder_top_02/carry_c3_72/n1_3_02/out gnd 0.03fF
C186 adder_top_02/s2_in vdd 0.26fF
C187 adder_top_02/phibar adder_top_02/p0 0.54fF
C188 adder_top_00/phibar adder_top_00/c0_dff 9.05fF
C189 adder_top_02/dff_41/a_16_n67# adder_top_02/phibar 0.38fF
C190 adder_top_00/g3 adder_top_00/c0_dff 0.11fF
C191 adder_top_00/xor_55/a_21_n18# gnd 0.09fF
C192 adder_top_02/carry_c4_73/n1_3_03/out adder_top_02/c0_dff 0.12fF
C193 adder_top_02/g0bar adder_top_02/b0_dff 0.41fF
C194 adder_top_00/carry_c3_72/p2_2_12/out adder_top_00/carry_c3_72/n3_4_20/a_16_n80# 0.22fF
C195 adder_top_00/a1_dff adder_top_00/c0_dff 0.11fF
C196 adder_top_00/dff_103/a_16_n67# gnd 0.06fF
C197 vdd adder_top_00/c4bar 0.52fF
C198 adder_top_02/dff_43/a_16_n67# vdd 0.10fF
C199 vdd adder_top_02/dff_48/a_66_0# 0.19fF
C200 adder_top_02/xor_53/a_21_n18# adder_top_02/p1 0.48fF
C201 adder_top_00/phibar adder_top_00/c4_in 0.96fF
C202 adder_top_02/p2 adder_top_02/g3 0.32fF
C203 gnd adder_top_02/carry_c4_73/n1_2_00/out 0.15fF
C204 adder_top_00/dff_44/a_37_n69# adder_top_00/phibar 0.30fF
C205 vdd adder_top_00/xor_90/a_21_n18# 0.02fF
C206 adder_top_02/p1 adder_top_02/p3 0.31fF
C207 adder_top_02/phibar_1 vdd 0.44fF
C208 adder_top_02/dff_45/a_66_0# gnd 0.01fF
C209 adder_top_02/dff_44/a_37_n69# vdd 0.19fF
C210 gnd adder_top_00/dff_100/a_16_n67# 0.06fF
C211 adder_top_02/g2 adder_top_02/carry_c3_72/p2_2_11/out 0.09fF
C212 vdd adder_top_00/p0 2.48fF
C213 vdd S4 0.10fF
C214 adder_top_00/c3 adder_top_00/phibar 0.11fF
C215 adder_top_00/dff_103/a_66_0# adder_top_00/phibar 0.20fF
C216 adder_top_02/phibar adder_top_02/p1 1.95fF
C217 adder_top_00/p3 adder_top_00/p0 0.11fF
C218 adder_top_00/c0_dff adder_top_00/s0_in 0.35fF
C219 gnd adder_top_00/g0bar 3.81fF
C220 adder_top_00/carry_c2_71/p2_2_10/out adder_top_00/carry_c2_71/n3_3_20/a_16_n71# 0.11fF
C221 adder_top_00/carry_c2_71/n1_2_02/out gnd 0.04fF
C222 adder_top_02/b2_dff adder_top_02/c0_dff 0.22fF
C223 adder_top_02/carry_c3_72/n1_3_01/out adder_top_02/g0bar 0.78fF
C224 B2 gnd 0.22fF
C225 adder_top_00/p2 vdd 2.48fF
C226 adder_top_00/phibar adder_top_00/carry_c3_72/n1_2_00/out 0.24fF
C227 adder_top_00/p1 adder_top_00/g2 0.11fF
C228 adder_top_00/p3 adder_top_00/p2 3.20fF
C229 adder_top_00/carry_c3_72/p2_2_12/out adder_top_00/g2 0.20fF
C230 gnd adder_top_00/c2bar 0.17fF
C231 adder_top_00/p1 adder_top_00/c1 1.64fF
C232 adder_top_00/dff_43/a_16_n67# gnd 0.06fF
C233 cin_1 B7 4.03fF
C234 adder_top_00/a2_dff vdd 1.90fF
C235 gnd adder_top_02/g3 1.46fF
C236 adder_top_02/g3bar adder_top_02/g3 0.07fF
C237 adder_top_02/p2 adder_top_02/phi 1.33fF
C238 vdd adder_top_02/c3bar 0.32fF
C239 adder_top_00/dff_42/a_37_n69# adder_top_00/phibar 0.30fF
C240 adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/c3bar 0.11fF
C241 adder_top_02/dff_47/a_66_0# gnd 0.01fF
C242 vdd adder_top_02/p0 2.48fF
C243 adder_top_02/dff_46/a_66_0# gnd 0.01fF
C244 adder_top_00/s1_in adder_top_00/c1 0.35fF
C245 adder_top_00/phibar adder_top_00/dff_41/a_37_n69# 0.30fF
C246 adder_top_02/dff_41/a_16_n67# vdd 0.10fF
C247 adder_top_00/b0_dff adder_top_00/g0bar 0.41fF
C248 adder_top_02/c1 adder_top_02/s1_in 0.35fF
C249 gnd adder_top_00/c2 0.16fF
C250 adder_top_02/g2 adder_top_02/carry_c3_72/p2_2_10/out 0.66fF
C251 adder_top_00/phibar adder_top_00/dff_103/a_16_n67# 0.38fF
C252 vdd S1 0.10fF
C253 adder_top_00/g1bar adder_top_00/carry_c4_73/n1_3_03/out 0.11fF
C254 adder_top_00/carry_c2_71/n1_3_01/out gnd 0.03fF
C255 adder_top_00/xor_57/a_21_n18# vdd 0.02fF
C256 vdd adder_top_00/dff_104/a_66_0# 0.19fF
C257 adder_top_00/phibar_2 gnd 0.12fF
C258 adder_top_00/carry_c4_73/n3_3_20/in_1 gnd 0.12fF
C259 gnd adder_top_00/dff_41/a_66_0# 0.01fF
C260 adder_top_02/carry_c2_71/n1_2_00/out gnd 0.15fF
C261 adder_top_00/xor_57/a_21_n18# adder_top_00/p3 0.48fF
C262 adder_top_02/carry_c4_73/n3_3_20/in_1 adder_top_02/carry_c4_73/n1_2_00/out 0.09fF
C263 adder_top_02/p2 adder_top_02/xor_55/a_21_n18# 0.48fF
C264 gnd adder_top_02/xor_91/a_21_n18# 0.09fF
C265 adder_top_00/c0_dff adder_top_00/carry_c4_73/n1_3_03/out 0.12fF
C266 adder_top_02/c3 adder_top_02/xor_93/a_21_n18# 0.01fF
C267 adder_top_02/g1 adder_top_02/carry_c2_71/p2_2_11/out 0.09fF
C268 gnd adder_top_00/xor_92/a_21_n18# 0.09fF
C269 vdd adder_top_00/carry_c3_72/p2_2_10/out 0.10fF
C270 adder_top_00/phibar adder_top_00/dff_100/a_16_n67# 0.38fF
C271 gnd adder_top_00/dff_48/a_66_0# 0.01fF
C272 adder_top_02/carry_c4_73/p2_2x2_11/a_16_0# adder_top_02/carry_c4_73/n3_3_20/in_2 0.48fF
C273 B5 gnd 0.11fF
C274 adder_top_02/phi adder_top_02/carry_c2_71/n1_2_02/out 0.11fF
C275 adder_top_02/phi gnd 5.09fF
C276 adder_top_00/phi adder_top_00/g2 0.52fF
C277 adder_top_00/phibar adder_top_00/g0bar 5.92fF
C278 adder_top_02/carry_c4_73/n3_3_20/in_2 adder_top_02/g3 0.99fF
C279 vdd adder_top_02/p1 2.59fF
C280 adder_top_00/carry_c2_71/n1_2_02/out adder_top_00/phibar 0.83fF
C281 adder_top_00/dff_103/a_37_n69# vdd 0.19fF
C282 vdd C8 0.10fF
C283 gnd S5 0.01fF
C284 B2 adder_top_00/phibar 1.11fF
C285 adder_top_02/phibar adder_top_02/g1 0.11fF
C286 A1 B0 4.43fF
C287 adder_top_00/c2 adder_top_00/s2_in 0.35fF
C288 adder_top_00/a0_dff gnd 0.23fF
C289 cgate_01/a_16_n49# cin_1 0.09fF
C290 gnd adder_top_02/dff_48/a_16_n67# 0.06fF
C291 adder_top_02/dff_47/a_16_n67# adder_top_02/dff_47/a_37_n69# 0.15fF
C292 adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/carry_c4_73/n1_4_01/out 1.42fF
C293 adder_top_00/xor_91/a_21_n18# vdd 0.02fF
C294 SIMD_MODE vdd 0.17fF
C295 adder_top_02/g2 adder_top_02/g2bar 0.18fF
C296 adder_top_00/dff_43/a_16_n67# adder_top_00/phibar 0.38fF
C297 gnd S7 0.01fF
C298 adder_top_02/carry_c4_73/n3_3_20/in_1 adder_top_02/g3 0.20fF
C299 adder_top_02/phibar adder_top_02/s1_in 0.86fF
C300 adder_top_00/g0 vdd 0.11fF
C301 adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/g2 0.11fF
C302 gnd adder_top_02/xor_55/a_21_n18# 0.09fF
C303 adder_top_02/phibar B6 1.11fF
C304 vdd adder_top_00/g2bar 1.10fF
C305 adder_top_00/phi adder_top_00/carry_c2_71/p2_2_10/out 0.09fF
C306 adder_top_00/a3_dff gnd 0.10fF
C307 adder_top_02/phi_3 gnd 0.04fF
C308 gnd adder_top_00/s3_in 0.11fF
C309 adder_top_00/p3 adder_top_00/g2bar 0.64fF
C310 C4_0 vdd 33.28fF
C311 gnd adder_top_00/xor_51/a_21_n18# 0.09fF
C312 adder_top_02/g2bar adder_top_02/c0_dff 0.11fF
C313 adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# adder_top_00/carry_c4_73/n3_3_20/in_1 0.48fF
C314 adder_top_00/a0_dff adder_top_00/b0_dff 3.22fF
C315 adder_top_00/carry_c2_71/n1_3_01/out adder_top_00/phibar 0.13fF
C316 adder_top_00/phibar_2 adder_top_00/phibar 0.34fF
C317 adder_top_00/phibar adder_top_00/dff_41/a_66_0# 0.20fF
C318 adder_top_02/s2_in adder_top_02/c2 0.35fF
C319 adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/g3 0.20fF
C320 adder_top_00/xor_92/a_21_n18# adder_top_00/s2_in 0.48fF
C321 adder_top_02/g1bar adder_top_02/p0 0.22fF
C322 adder_top_00/carry_c4_73/n3_3_20/in_2 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# 0.11fF
C323 adder_top_02/carry_c3_72/p2_2_12/out vdd 0.10fF
C324 adder_top_02/phi adder_top_02/carry_c4_73/n3_3_20/in_2 0.31fF
C325 adder_top_00/g1bar adder_top_00/g2 0.22fF
C326 vdd adder_top_00/g1 0.49fF
C327 adder_top_02/phi adder_top_02/carry_c2_71/p2_2_10/out 0.09fF
C328 adder_top_00/dff_43/a_37_n69# vdd 0.19fF
C329 adder_top_00/xor_51/a_21_n18# adder_top_00/b0_dff 0.01fF
C330 gnd adder_top_02/dff_47/a_16_n67# 0.06fF
C331 vdd adder_top_00/dff_101/a_66_0# 0.19fF
C332 A7 cin_1 0.11fF
C333 adder_top_00/phibar adder_top_00/dff_48/a_66_0# 0.20fF
C334 adder_top_02/xor_51/a_21_n18# vdd 0.02fF
C335 adder_top_00/dff_47/a_16_n67# vdd 0.10fF
C336 adder_top_00/g3bar vdd 0.29fF
C337 A5 B4 4.43fF
C338 gnd adder_top_02/xor_57/a_21_n18# 0.09fF
C339 adder_top_02/phi adder_top_02/carry_c4_73/n3_3_20/in_1 0.10fF
C340 adder_top_02/phibar adder_top_02/carry_c3_72/n1_2_00/out 0.24fF
C341 adder_top_00/p3 adder_top_00/g3bar 0.13fF
C342 vdd adder_top_00/carry_c3_72/n1_3_02/out 0.32fF
C343 adder_top_00/c0_dff adder_top_00/g2 0.22fF
C344 adder_top_00/phi_3 vdd 0.42fF
C345 adder_top_02/s0_in adder_top_02/c0_dff 0.35fF
C346 adder_top_02/dff_104/a_37_n69# adder_top_02/phibar 0.30fF
C347 adder_top_02/dff_100/a_16_n67# gnd 0.06fF
C348 adder_top_00/c1 adder_top_00/c0_dff 0.11fF
C349 vdd B0 0.65fF
C350 adder_top_00/a3_dff adder_top_00/b3_dff 2.18fF
C351 adder_top_02/p2 adder_top_02/p3 3.20fF
C352 A4 gnd 8.30fF
C353 adder_top_02/g1 vdd 0.49fF
C354 gnd adder_top_02/c1 0.16fF
C355 adder_top_02/phibar adder_top_02/carry_c1_70/n1_3_00/out 0.69fF
C356 adder_top_02/dff_41/a_66_0# adder_top_02/phibar 0.20fF
C357 adder_top_02/carry_c1_70/p2_1_10/out adder_top_02/phi 0.26fF
C358 adder_top_02/dff_100/a_66_0# gnd 0.01fF
C359 adder_top_02/g1bar adder_top_02/p1 1.08fF
C360 vdd adder_top_02/s1_in 0.26fF
C361 adder_top_00/dff_46/a_66_0# vdd 0.19fF
C362 adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/carry_c3_72/p2_2_10/out 1.20fF
C363 vdd B6 0.76fF
C364 adder_top_02/g2bar adder_top_02/carry_c4_73/n1_2_00/out 0.94fF
C365 adder_top_02/phibar adder_top_02/dff_47/a_37_n69# 0.30fF
C366 adder_top_02/phi adder_top_02/carry_c3_72/p2_2_11/out 0.09fF
C367 adder_top_00/phibar adder_top_00/s3_in 0.96fF
C368 adder_top_02/p2 adder_top_02/phibar 0.54fF
C369 gnd adder_top_02/carry_c4_73/n1_4_01/out 0.11fF
C370 adder_top_02/g2 adder_top_02/g0bar 2.76fF
C371 vdd C0 0.78fF
C372 vdd adder_top_00/dff_104/a_16_n67# 0.10fF
C373 adder_top_00/dff_48/a_16_n67# vdd 0.10fF
C374 adder_top_00/phi_1 gnd 0.22fF
C375 adder_top_00/b1_dff vdd 1.58fF
C376 adder_top_02/a1_dff adder_top_02/phibar 0.11fF
C377 adder_top_02/b2_dff adder_top_02/xor_55/a_21_n18# 0.01fF
C378 adder_top_02/c2 adder_top_02/p0 0.11fF
C379 adder_top_02/dff_48/a_37_n69# adder_top_02/dff_48/a_16_n67# 0.15fF
C380 adder_top_02/g0bar adder_top_02/c0_dff 0.43fF
C381 adder_top_02/xor_53/a_21_n18# gnd 0.09fF
C382 adder_top_00/carry_c1_70/n3_2_20/a_16_n62# adder_top_00/c1bar 0.60fF
C383 gnd adder_top_02/carry_c2_71/p2_2_11/out 0.12fF
C384 adder_top_02/g3bar adder_top_02/p3 0.13fF
C385 gnd adder_top_02/p3 0.43fF
C386 adder_top_02/g3bar adder_top_02/a3_dff 0.15fF
C387 gnd adder_top_02/a3_dff 0.10fF
C388 adder_top_02/dff_104/a_16_n67# adder_top_02/phibar 0.38fF
C389 adder_top_02/b3_dff adder_top_02/c0_dff 0.47fF
C390 vdd adder_top_00/carry_c1_70/n1_3_00/out 0.23fF
C391 adder_top_02/phi adder_top_02/carry_c3_72/p2_2_10/out 0.09fF
C392 S0 gnd 0.01fF
C393 adder_top_00/carry_c2_71/p2_2_10/out adder_top_00/carry_c2_71/p2_2_11/out 1.12fF
C394 vdd adder_top_00/b2_dff 1.58fF
C395 adder_top_02/g2bar adder_top_02/g3 0.22fF
C396 adder_top_00/c3bar adder_top_00/carry_c3_72/p2_2_10/out 0.11fF
C397 adder_top_02/carry_c4_73/n1_4_01/out adder_top_02/carry_c4_73/n1_3_03/out 1.42fF
C398 adder_top_02/phibar adder_top_02/dff_101/a_66_0# 0.20fF
C399 B2 clk 0.11fF
C400 adder_top_02/dff_104/a_66_0# gnd 0.01fF
C401 adder_top_00/xor_93/a_21_n18# gnd 0.09fF
C402 adder_top_02/phibar gnd 3.60fF
C403 adder_top_02/phibar adder_top_02/carry_c2_71/n1_2_02/out 0.83fF
C404 vdd adder_top_02/carry_c3_72/n1_2_00/out 0.22fF
C405 adder_top_00/phibar adder_top_00/dff_101/a_37_n69# 0.30fF
C406 adder_top_00/p1 adder_top_00/phi 1.24fF
C407 A1 gnd 0.22fF
C408 adder_top_00/phi adder_top_00/carry_c3_72/p2_2_12/out 0.29fF
C409 adder_top_00/dff_44/a_66_0# gnd 0.01fF
C410 adder_top_02/carry_c4_73/n1_4_01/out adder_top_02/carry_c4_73/n3_3_20/in_2 0.09fF
C411 adder_top_02/dff_104/a_37_n69# vdd 0.19fF
C412 adder_top_00/phi adder_top_00/carry_c4_73/n1_4_01/out 0.11fF
C413 adder_top_00/dff_44/a_16_n67# vdd 0.10fF
C414 B4 cin_1 0.11fF
C415 vdd adder_top_02/carry_c1_70/n1_3_00/out 0.23fF
C416 adder_top_00/p2 adder_top_00/p0 0.22fF
C417 adder_top_02/c2 adder_top_02/p1 0.11fF
C418 adder_top_02/dff_41/a_66_0# vdd 0.19fF
C419 adder_top_00/dff_100/a_37_n69# adder_top_00/dff_100/a_16_n67# 0.15fF
C420 adder_top_02/carry_c4_73/n3_3_20/in_1 adder_top_02/carry_c4_73/n1_4_01/out 0.09fF
C421 vdd adder_top_02/dff_47/a_37_n69# 0.19fF
C422 gnd S2 0.01fF
C423 adder_top_02/g1bar adder_top_02/g1 0.07fF
C424 adder_top_02/p2 vdd 2.48fF
C425 gnd adder_top_02/carry_c4_73/n3_3_20/a_16_n71# 0.08fF
C426 adder_top_02/a2_dff adder_top_02/c0_dff 0.22fF
C427 adder_top_02/s3_in gnd 0.11fF
C428 gnd adder_top_00/dff_46/a_16_n67# 0.06fF
C429 gnd adder_top_00/carry_c4_73/n3_3_20/in_2 0.12fF
C430 adder_top_02/g0bar adder_top_02/carry_c4_73/n1_2_00/out 0.11fF
C431 adder_top_02/dff_102/a_66_0# adder_top_02/phibar 0.20fF
C432 adder_top_02/a1_dff vdd 1.90fF
C433 adder_top_02/carry_c2_71/p2_2_10/out adder_top_02/carry_c2_71/p2_2_11/out 1.12fF
C434 adder_top_02/phibar adder_top_02/carry_c4_73/n1_3_03/out 1.27fF
C435 adder_top_02/phi adder_top_02/g2bar 0.22fF
C436 adder_top_00/g2 adder_top_00/g0bar 2.76fF
C437 adder_top_02/dff_104/a_16_n67# vdd 0.10fF
C438 adder_top_00/p1 adder_top_00/g1bar 1.08fF
C439 adder_top_00/dff_42/a_16_n67# vdd 0.10fF
C440 vdd adder_top_00/dff_41/a_16_n67# 0.10fF
C441 adder_top_00/g1bar adder_top_00/carry_c4_73/n1_4_01/out 0.22fF
C442 adder_top_02/c4bar adder_top_02/g3 0.11fF
C443 adder_top_00/carry_c1_70/p2_1_10/out vdd 0.10fF
C444 vdd adder_top_00/dff_102/a_37_n69# 0.19fF
C445 adder_top_02/dff_101/a_16_n67# gnd 0.06fF
C446 adder_top_02/g2 adder_top_02/carry_c3_72/n1_3_01/out 0.11fF
C447 adder_top_00/phibar adder_top_00/dff_45/a_37_n69# 0.30fF
C448 vdd adder_top_02/dff_101/a_66_0# 0.19fF
C449 vdd adder_top_02/g3bar 0.29fF
C450 adder_top_02/carry_c2_71/n1_2_02/out vdd 0.28fF
C451 A1 adder_top_00/phibar 1.70fF
C452 gnd vdd 44.45fF
C453 adder_top_00/dff_44/a_66_0# adder_top_00/phibar 0.20fF
C454 adder_top_00/p1 adder_top_00/c0_dff 1.13fF
C455 adder_top_02/carry_c4_73/n3_3_20/a_16_n71# adder_top_02/carry_c4_73/n3_3_20/in_2 0.11fF
C456 adder_top_00/c1 adder_top_00/c2 0.29fF
C457 adder_top_00/p3 gnd 0.43fF
C458 adder_top_00/carry_c2_71/p2_2_11/out adder_top_00/carry_c2_71/n3_3_20/a_16_n71# 0.22fF
C459 adder_top_02/phi adder_top_02/g0 0.53fF
C460 adder_top_00/phi adder_top_00/carry_c3_72/n1_3_01/out 0.11fF
C461 adder_top_02/c2bar gnd 0.17fF
C462 adder_top_00/carry_c2_71/p2_2_10/out adder_top_00/c2bar 0.11fF
C463 adder_top_02/g2 adder_top_02/carry_c3_72/n3_4_20/a_16_n80# 0.21fF
C464 adder_top_02/g1bar adder_top_02/carry_c3_72/n1_2_00/out 0.65fF
C465 adder_top_02/carry_c4_73/n3_3_20/in_1 adder_top_02/carry_c4_73/n3_3_20/a_16_n71# 0.21fF
C466 adder_top_02/phibar adder_top_02/dff_46/a_37_n69# 0.30fF
C467 adder_top_02/phibar adder_top_02/dff_40/a_16_n67# 0.38fF
C468 adder_top_02/carry_c4_73/p2_2x2_10/a_16_0# adder_top_02/carry_c4_73/n3_3_20/in_1 0.48fF
C469 adder_top_02/dff_42/a_16_n67# adder_top_02/dff_42/a_37_n69# 0.15fF
C470 gnd adder_top_02/dff_103/a_66_0# 0.01fF
C471 adder_top_02/carry_c2_71/n1_2_00/out adder_top_02/g0bar 0.56fF
C472 adder_top_00/p0 adder_top_00/g2bar 0.11fF
C473 B2 A3 4.71fF
C474 vdd adder_top_00/b0_dff 1.47fF
C475 adder_top_00/phibar adder_top_00/dff_46/a_16_n67# 0.38fF
C476 adder_top_02/b1_dff adder_top_02/c0_dff 0.11fF
C477 adder_top_02/dff_48/a_37_n69# adder_top_02/phibar 0.30fF
C478 adder_top_00/carry_c4_73/n3_3_20/in_2 adder_top_00/g3 0.99fF
C479 adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/g0bar 0.11fF
C480 adder_top_00/dff_45/a_66_0# vdd 0.19fF
C481 adder_top_02/dff_102/a_66_0# vdd 0.19fF
C482 adder_top_02/p1 adder_top_02/p0 6.88fF
C483 adder_top_00/p2 adder_top_00/g2bar 1.98fF
C484 adder_top_00/phi adder_top_00/g1bar 0.43fF
C485 vdd adder_top_02/carry_c4_73/n1_3_03/out 0.28fF
C486 adder_top_02/g1bar adder_top_02/p2 1.32fF
C487 A2 vdd 0.65fF
C488 adder_top_02/carry_c3_72/n1_3_01/out adder_top_02/carry_c3_72/n1_3_02/out 0.86fF
C489 vdd adder_top_00/s2_in 0.26fF
C490 vdd adder_top_02/carry_c4_73/n3_3_20/in_2 0.17fF
C491 adder_top_02/g1bar adder_top_02/a1_dff 0.15fF
C492 adder_top_02/phi adder_top_02/g0bar 0.97fF
C493 adder_top_00/b3_dff vdd 1.58fF
C494 adder_top_00/a2_dff adder_top_00/g2bar 0.15fF
C495 gnd adder_top_02/dff_40/a_66_0# 0.01fF
C496 vdd adder_top_02/carry_c2_71/p2_2_10/out 0.10fF
C497 adder_top_00/p0 adder_top_00/g1 0.22fF
C498 adder_top_00/p3 adder_top_00/b3_dff 0.35fF
C499 adder_top_02/phibar adder_top_02/dff_40/a_37_n69# 0.30fF
C500 vdd S6 0.10fF
C501 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# adder_top_00/c4bar 0.75fF
C502 adder_top_00/phi adder_top_00/c0_dff 1.49fF
C503 adder_top_00/phibar adder_top_00/dff_46/a_37_n69# 0.30fF
C504 adder_top_02/phibar adder_top_02/dff_101/a_37_n69# 0.30fF
C505 adder_top_02/c2bar adder_top_02/carry_c2_71/p2_2_10/out 0.11fF
C506 adder_top_00/dff_47/a_66_0# gnd 0.01fF
C507 adder_top_00/phi_1 adder_top_00/phi_2 0.07fF
C508 adder_top_02/c3 adder_top_02/c0_dff 0.11fF
C509 adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# vdd 0.20fF
C510 vdd adder_top_02/carry_c4_73/n3_3_20/in_1 0.17fF
C511 adder_top_00/phibar vdd 12.49fF
C512 A4 clk 0.11fF
C513 vdd A0 0.11fF
C514 vdd adder_top_00/g3 0.60fF
C515 adder_top_02/g2bar adder_top_02/carry_c4_73/n1_4_01/out 0.11fF
C516 adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/carry_c4_73/n3_3_20/in_1 0.09fF
C517 adder_top_00/a1_dff vdd 1.90fF
C518 adder_top_00/p3 adder_top_00/phibar 0.22fF
C519 adder_top_00/p3 adder_top_00/g3 0.32fF
C520 adder_top_00/dff_43/a_66_0# gnd 0.01fF
C521 adder_top_02/carry_c3_72/p2_2_12/out adder_top_02/c3bar 0.22fF
C522 adder_top_02/p2 adder_top_02/c4_in 0.42fF
C523 vdd adder_top_02/b2_dff 1.58fF
C524 adder_top_02/g1bar gnd 3.50fF
C525 adder_top_00/dff_100/a_66_0# vdd 0.19fF
C526 B5 cin_1 0.11fF
C527 adder_top_02/carry_c1_70/p2_1_10/out vdd 0.10fF
C528 adder_top_02/dff_46/a_37_n69# vdd 0.19fF
C529 vdd adder_top_02/dff_40/a_16_n67# 0.10fF
C530 adder_top_02/g2bar adder_top_02/p3 0.64fF
C531 vdd adder_top_02/carry_c3_72/p2_2_11/out 0.10fF
C532 clk adder_top_00/phi_1 0.07fF
C533 adder_top_02/dff_42/a_16_n67# adder_top_02/phibar 0.38fF
C534 adder_top_00/carry_c2_71/n3_3_20/a_16_n71# adder_top_00/c2bar 0.75fF
C535 adder_top_02/xor_51/a_21_n18# adder_top_02/p0 0.48fF
C536 adder_top_00/carry_c4_73/n1_3_02/out gnd 0.03fF
C537 adder_top_00/phi adder_top_00/carry_c2_71/p2_2_11/out 0.09fF
C538 gnd adder_top_00/carry_c3_72/p2_2_11/out 0.12fF
C539 adder_top_00/xor_53/a_21_n18# vdd 0.02fF
C540 adder_top_02/dff_48/a_37_n69# vdd 0.19fF
C541 adder_top_02/dff_42/a_66_0# gnd 0.01fF
C542 adder_top_02/p2 adder_top_02/c2 1.47fF
C543 adder_top_00/g1bar adder_top_00/c0_dff 2.06fF
C544 adder_top_02/phibar adder_top_02/g2bar 2.61fF
C545 gnd adder_top_02/dff_46/a_16_n67# 0.06fF
C546 vdd adder_top_00/s0_in 0.15fF
C547 adder_top_02/g1 adder_top_02/p0 0.22fF
C548 adder_top_00/p1 adder_top_00/g0bar 1.85fF
C549 SIMD_MODE C4_0 0.20fF
C550 gnd adder_top_02/xor_90/a_21_n18# 0.09fF
C551 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/g0bar 1.25fF
C552 adder_top_02/g1bar adder_top_02/carry_c4_73/n1_3_03/out 0.11fF
C553 adder_top_02/dff_101/a_16_n67# adder_top_02/dff_101/a_37_n69# 0.15fF
C554 adder_top_02/c4_in gnd 0.06fF
C555 adder_top_00/carry_c4_73/n3_3_20/in_2 adder_top_00/carry_c4_73/n1_3_03/out 0.09fF
C556 adder_top_00/carry_c2_71/n1_2_00/out gnd 0.15fF
C557 A6 gnd 0.11fF
C558 adder_top_02/b3_dff adder_top_02/xor_57/a_21_n18# 0.01fF
C559 vdd adder_top_02/dff_40/a_37_n69# 0.19fF
C560 adder_top_02/dff_103/a_16_n67# adder_top_02/dff_103/a_37_n69# 0.15fF
C561 vdd adder_top_02/carry_c3_72/p2_2_10/out 0.10fF
C562 adder_top_00/phibar adder_top_00/dff_47/a_66_0# 0.20fF
C563 A1 clk 0.11fF
C564 adder_top_02/phibar adder_top_02/carry_c2_71/n1_3_01/out 0.13fF
C565 adder_top_00/phibar_1 gnd 0.12fF
C566 vdd adder_top_02/dff_101/a_37_n69# 0.19fF
C567 adder_top_00/dff_40/a_66_0# vdd 0.19fF
C568 adder_top_02/g1bar adder_top_02/carry_c4_73/n3_3_20/in_2 0.15fF
C569 adder_top_00/dff_101/a_16_n67# adder_top_00/dff_101/a_37_n69# 0.15fF
C570 adder_top_02/phi_1 vdd 0.22fF
C571 adder_top_02/carry_c4_73/p2_2x2_10/a_16_0# adder_top_02/g2bar 0.09fF
C572 A5 adder_top_02/phibar 1.70fF
C573 adder_top_00/phibar adder_top_00/dff_43/a_66_0# 0.20fF
C574 adder_top_02/a0_dff vdd 1.79fF
C575 adder_top_00/p1 adder_top_00/c2 0.11fF
C576 gnd adder_top_00/c3bar 0.15fF
C577 adder_top_02/phibar adder_top_02/g0 2.56fF
C578 adder_top_02/g0bar adder_top_02/carry_c4_73/n1_4_01/out 1.25fF
C579 adder_top_00/p2 adder_top_00/b2_dff 0.35fF
C580 adder_top_02/c2 gnd 0.16fF
C581 adder_top_02/phibar adder_top_02/s0_in 0.86fF
C582 adder_top_02/dff_43/a_66_0# adder_top_02/phibar 0.20fF
C583 adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/carry_c4_73/n1_4_01/out 0.09fF
C584 gnd adder_top_02/c1bar 0.14fF
C585 adder_top_00/phibar adder_top_00/dff_40/a_37_n69# 0.30fF
C586 adder_top_02/g1 adder_top_02/p1 0.22fF
C587 gnd adder_top_02/phi_2 0.16fF
C588 adder_top_00/dff_45/a_16_n67# adder_top_00/dff_45/a_37_n69# 0.15fF
C589 adder_top_00/g1bar adder_top_00/carry_c3_72/n1_2_00/out 0.65fF
C590 adder_top_02/carry_c3_72/n1_3_01/out adder_top_02/phi 0.11fF
C591 adder_top_00/phibar adder_top_00/carry_c4_73/n1_3_02/out 0.09fF
C592 adder_top_02/dff_42/a_16_n67# vdd 0.10fF
C593 vdd adder_top_00/carry_c4_73/n1_3_03/out 0.28fF
C594 adder_top_00/a2_dff adder_top_00/b2_dff 2.51fF
C595 adder_top_02/dff_103/a_16_n67# adder_top_02/phibar 0.38fF
C596 B3 vdd 0.65fF
C597 vdd adder_top_00/phi_2 0.33fF
C598 adder_top_00/c3 adder_top_00/c0_dff 0.11fF
C599 A4 cin_1 0.11fF
C600 adder_top_00/phi adder_top_00/g0bar 0.97fF
C601 adder_top_02/g2 adder_top_02/c0_dff 0.22fF
C602 adder_top_02/s2_in gnd 0.11fF
C603 adder_top_00/phi adder_top_00/carry_c2_71/n1_2_02/out 0.11fF
C604 adder_top_02/g0bar adder_top_02/p3 0.22fF
C605 adder_top_02/c1bar adder_top_02/carry_c1_70/n3_2_20/a_16_n62# 0.60fF
C606 adder_top_02/phibar_2 adder_top_02/phibar 0.34fF
C607 vdd adder_top_02/g2bar 1.10fF
C608 B1 vdd 0.65fF
C609 adder_top_02/b3_dff adder_top_02/p3 0.35fF
C610 adder_top_02/b3_dff adder_top_02/a3_dff 2.18fF
C611 gnd adder_top_00/c4bar 0.06fF
C612 adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/g0bar 0.78fF
C613 adder_top_00/c3 adder_top_00/c4_in 0.29fF
C614 adder_top_02/dff_43/a_16_n67# gnd 0.06fF
C615 adder_top_02/phibar adder_top_02/g0bar 5.92fF
C616 adder_top_00/carry_c2_71/n1_2_00/out adder_top_00/phibar 0.24fF
C617 gnd adder_top_02/dff_48/a_66_0# 0.01fF
C618 clk vdd 1.17fF
C619 adder_top_02/p2 adder_top_02/p0 0.22fF
C620 adder_top_02/dff_102/a_37_n69# adder_top_02/dff_102/a_16_n67# 0.15fF
C621 vdd adder_top_02/carry_c2_71/n1_3_01/out 0.33fF
C622 gnd adder_top_00/xor_90/a_21_n18# 0.09fF
C623 adder_top_02/dff_46/a_37_n69# adder_top_02/dff_46/a_16_n67# 0.15fF
C624 adder_top_02/phibar_1 gnd 0.12fF
C625 adder_top_02/carry_c4_73/n3_3_20/a_16_n71# adder_top_02/c4bar 0.75fF
C626 adder_top_00/phi adder_top_00/carry_c4_73/n3_3_20/in_1 0.10fF
C627 A5 vdd 0.76fF
C628 gnd adder_top_00/p0 0.87fF
C629 gnd S4 0.01fF
C630 adder_top_02/phibar adder_top_02/dff_45/a_16_n67# 0.38fF
C631 vdd adder_top_02/g0 0.11fF
C632 adder_top_02/carry_c3_72/n1_3_02/out adder_top_02/c0_dff 0.12fF
C633 adder_top_02/carry_c4_73/p2_2x2_11/a_16_0# adder_top_02/carry_c4_73/n1_3_02/out 0.09fF
C634 adder_top_00/g1bar adder_top_00/g0bar 2.98fF
C635 vdd adder_top_02/s0_in 0.15fF
C636 adder_top_02/xor_93/a_21_n18# adder_top_02/s3_in 0.48fF
C637 adder_top_02/dff_43/a_66_0# vdd 0.19fF
C638 vdd adder_top_00/dff_40/a_16_n67# 0.10fF
C639 adder_top_00/p2 gnd 0.76fF
C640 adder_top_02/phibar cin_1 0.85fF
C641 adder_top_00/b2_dff adder_top_00/g2bar 0.41fF
C642 vdd adder_top_00/dff_45/a_16_n67# 0.10fF
C643 adder_top_00/dff_100/a_37_n69# vdd 0.19fF
C644 adder_top_02/dff_103/a_16_n67# vdd 0.10fF
C645 adder_top_00/dff_42/a_66_0# vdd 0.19fF
C646 adder_top_00/a2_dff gnd 0.23fF
C647 gnd adder_top_02/c3bar 0.15fF
C648 adder_top_00/c0_dff adder_top_00/g0bar 0.43fF
C649 adder_top_00/p0 adder_top_00/b0_dff 0.35fF
C650 adder_top_00/carry_c2_71/n1_2_02/out adder_top_00/c0_dff 0.10fF
C651 gnd adder_top_02/p0 0.87fF
C652 adder_top_02/p2 adder_top_02/p1 3.44fF
C653 vdd adder_top_02/c4bar 0.52fF
C654 adder_top_02/dff_41/a_16_n67# gnd 0.06fF
C655 adder_top_02/phibar_2 vdd 0.63fF
C656 vdd adder_top_00/g2 0.54fF
C657 gnd S1 0.01fF
C658 vdd adder_top_00/c1 1.41fF
C659 gnd adder_top_00/dff_104/a_66_0# 0.01fF
C660 adder_top_00/xor_57/a_21_n18# gnd 0.09fF
C661 adder_top_00/g3 adder_top_00/c4bar 0.11fF
C662 adder_top_00/carry_c4_73/n1_3_02/out adder_top_00/carry_c4_73/n1_3_03/out 0.11fF
C663 vdd adder_top_02/g0bar 1.38fF
C664 adder_top_02/xor_93/a_21_n18# vdd 0.02fF
C665 vdd adder_top_00/c1bar 0.21fF
C666 adder_top_02/g1bar adder_top_02/g2bar 0.11fF
C667 adder_top_00/c0_dff adder_top_00/c2 0.11fF
C668 vdd adder_top_00/dff_101/a_16_n67# 0.10fF
C669 adder_top_00/carry_c2_71/p2_2_10/out vdd 0.10fF
C670 adder_top_02/g2 adder_top_02/g3 0.47fF
C671 adder_top_02/b3_dff vdd 1.58fF
C672 adder_top_02/phibar B7 0.86fF
C673 gnd adder_top_00/carry_c3_72/p2_2_10/out 0.12fF
C674 adder_top_00/phibar adder_top_00/p0 0.54fF
C675 adder_top_02/dff_41/a_37_n69# adder_top_02/phibar 0.30fF
C676 adder_top_00/g3 adder_top_00/p0 0.11fF
C677 adder_top_00/dff_102/a_66_0# vdd 0.19fF
C678 vdd adder_top_02/dff_45/a_16_n67# 0.10fF
C679 gnd adder_top_02/p1 5.12fF
C680 adder_top_00/carry_c2_71/p2_2_11/out adder_top_00/c2bar 0.11fF
C681 adder_top_02/c0_dff adder_top_02/g3 0.11fF
C682 adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/carry_c3_72/n3_4_20/a_16_n80# 0.22fF
C683 adder_top_02/xor_53/a_21_n18# adder_top_02/b1_dff 0.01fF
C684 gnd C8 0.01fF
C685 adder_top_00/p2 adder_top_00/phibar 0.54fF
C686 adder_top_02/phi_1 adder_top_02/phi_2 0.07fF
C687 adder_top_00/p2 adder_top_00/g3 0.32fF
C688 adder_top_00/xor_91/a_21_n18# gnd 0.09fF
C689 A3 vdd 0.65fF
C690 adder_top_00/g0 adder_top_00/carry_c1_70/p2_1_10/out 0.66fF
C691 SIMD_MODE gnd 0.11fF
C692 adder_top_02/carry_c3_72/n1_3_01/out adder_top_02/phibar 1.65fF
C693 vdd cin_1 2.29fF
C694 adder_top_00/xor_57/a_21_n18# adder_top_00/b3_dff 0.01fF
C695 adder_top_00/g0 gnd 1.31fF
C696 adder_top_02/phibar adder_top_02/dff_102/a_16_n67# 0.38fF
C697 gnd adder_top_00/g2bar 0.46fF
C698 adder_top_00/c3 adder_top_00/c2 0.29fF
C699 adder_top_00/carry_c4_73/n1_2_00/out vdd 0.17fF
C700 adder_top_00/xor_90/a_21_n18# adder_top_00/s0_in 0.48fF
C701 adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/p3 0.10fF
C702 adder_top_00/dff_40/a_37_n69# adder_top_00/dff_40/a_16_n67# 0.15fF
C703 C4_0 gnd 0.81fF
C704 adder_top_02/a2_dff vdd 1.90fF
C705 adder_top_02/b1_dff adder_top_02/phibar 0.11fF
C706 adder_top_02/g2 adder_top_02/phi 0.52fF
C707 adder_top_00/phibar adder_top_00/dff_104/a_66_0# 0.20fF
C708 vdd adder_top_02/b0_dff 1.47fF
C709 adder_top_00/phibar_1 clk 0.07fF
C710 adder_top_02/carry_c3_72/p2_2_12/out gnd 0.12fF
C711 adder_top_02/c3 adder_top_02/p3 1.31fF
C712 adder_top_02/c3bar adder_top_02/carry_c3_72/p2_2_11/out 0.11fF
C713 adder_top_00/a3_dff adder_top_00/c0_dff 0.22fF
C714 adder_top_02/phi adder_top_02/c0_dff 1.49fF
C715 B4 adder_top_02/phi 0.35fF
C716 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# adder_top_00/c3bar 1.26fF
C717 gnd adder_top_00/g1 0.74fF
C718 adder_top_02/xor_90/a_21_n18# adder_top_02/s0_in 0.48fF
C719 gnd adder_top_00/dff_101/a_66_0# 0.01fF
C720 adder_top_02/g1bar adder_top_02/g0bar 2.98fF
C721 gnd adder_top_02/xor_51/a_21_n18# 0.09fF
C722 adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/g2 0.09fF
C723 vdd B7 0.76fF
C724 adder_top_02/dff_45/a_16_n67# adder_top_02/dff_45/a_37_n69# 0.15fF
C725 adder_top_00/dff_47/a_16_n67# gnd 0.06fF
C726 adder_top_00/g3bar gnd 0.03fF
C727 adder_top_02/c3 adder_top_02/phibar 0.11fF
C728 adder_top_02/dff_41/a_37_n69# vdd 0.19fF
C729 gnd adder_top_00/carry_c3_72/n1_3_02/out 0.03fF
C730 adder_top_00/phibar adder_top_00/dff_103/a_37_n69# 0.30fF
C731 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/carry_c4_73/n3_3_20/in_2 0.09fF
C732 adder_top_00/phi_3 gnd 0.04fF
C733 adder_top_02/dff_44/a_66_0# adder_top_02/phibar 0.20fF
C734 gnd B0 0.22fF
C735 adder_top_02/carry_c2_71/n1_2_02/out adder_top_02/g1 0.11fF
C736 adder_top_02/g1 gnd 0.74fF
C737 gnd adder_top_00/carry_c4_73/n3_3_20/a_16_n71# 0.08fF
C738 adder_top_02/carry_c3_72/p2_2_10/out adder_top_02/c3bar 0.11fF
C739 adder_top_02/carry_c3_72/n1_3_01/out vdd 0.50fF
C740 adder_top_02/c4_in adder_top_02/c4bar 0.07fF
C741 adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# adder_top_00/g2bar 0.09fF
C742 adder_top_00/g0 adder_top_00/phibar 2.56fF
C743 adder_top_02/carry_c4_73/n1_4_01/out adder_top_02/carry_c4_73/n1_3_02/out 1.39fF
C744 adder_top_02/c1bar adder_top_02/g0 0.11fF
C745 adder_top_00/phibar adder_top_00/g2bar 2.61fF
C746 gnd adder_top_02/s1_in 0.11fF
C747 adder_top_00/g3 adder_top_00/g2bar 0.22fF
C748 adder_top_00/c3 adder_top_00/s3_in 0.35fF
C749 adder_top_00/dff_46/a_66_0# gnd 0.01fF
C750 gnd B6 0.11fF
C751 adder_top_02/dff_102/a_16_n67# vdd 0.10fF
C752 adder_top_02/phibar A7 1.09fF
C753 adder_top_02/c3 adder_top_02/s3_in 0.35fF
C754 adder_top_02/p2 adder_top_02/carry_c3_72/n1_2_00/out 0.10fF
C755 gnd C0 0.11fF
C756 gnd adder_top_00/dff_104/a_16_n67# 0.06fF
C757 adder_top_02/b1_dff vdd 1.58fF
C758 adder_top_00/carry_c2_71/n1_3_01/out adder_top_00/carry_c2_71/n1_2_02/out 0.87fF
C759 adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/g0bar 0.09fF
C760 adder_top_00/dff_48/a_16_n67# gnd 0.06fF
C761 adder_top_00/b1_dff gnd 0.21fF
C762 adder_top_00/p1 vdd 2.59fF
C763 vdd adder_top_00/carry_c3_72/p2_2_12/out 0.10fF
C764 adder_top_02/carry_c2_71/n3_3_20/a_16_n71# adder_top_02/carry_c2_71/p2_2_11/out 0.22fF
C765 adder_top_00/c2bar adder_top_00/c2 0.07fF
C766 vdd adder_top_00/carry_c4_73/n1_4_01/out 0.34fF
C767 adder_top_02/carry_c4_73/n1_3_02/out adder_top_02/p3 0.12fF
C768 adder_top_00/p1 adder_top_00/p3 0.31fF
C769 S3 vdd 0.10fF
C770 adder_top_02/phibar_1 clk 0.07fF
C771 adder_top_00/p3 adder_top_00/carry_c4_73/n1_4_01/out 0.12fF
C772 adder_top_00/b3_dff adder_top_00/g3bar 0.41fF
C773 adder_top_00/s1_in vdd 0.26fF
C774 cgate_01/a_16_n49# vdd 0.17fF
C775 adder_top_00/phibar adder_top_00/g1 0.11fF
C776 adder_top_00/dff_43/a_37_n69# adder_top_00/phibar 0.30fF
C777 adder_top_00/phi adder_top_00/carry_c4_73/n3_3_20/in_2 0.31fF
C778 adder_top_00/phibar adder_top_00/dff_101/a_66_0# 0.20fF
C779 gnd adder_top_00/carry_c1_70/n1_3_00/out 0.03fF
C780 adder_top_02/phibar adder_top_02/carry_c4_73/n1_3_02/out 0.09fF
C781 adder_top_02/dff_104/a_37_n69# adder_top_02/dff_104/a_16_n67# 0.15fF
C782 adder_top_00/phibar adder_top_00/dff_47/a_16_n67# 0.38fF
C783 adder_top_00/g3bar adder_top_00/g3 0.07fF
C784 adder_top_02/c1 adder_top_02/c0_dff 0.11fF
C785 adder_top_02/c3 vdd 1.41fF
C786 adder_top_02/g1 adder_top_02/carry_c2_71/p2_2_10/out 0.66fF
C787 gnd adder_top_00/b2_dff 0.23fF
C788 adder_top_00/phibar adder_top_00/carry_c3_72/n1_3_02/out 0.13fF
C789 adder_top_02/g2bar adder_top_02/p0 0.11fF
C790 adder_top_02/carry_c3_72/p2_2_12/out adder_top_02/carry_c3_72/p2_2_11/out 1.23fF
C791 gnd adder_top_02/carry_c3_72/n1_2_00/out 0.15fF
C792 adder_top_00/a0_dff adder_top_00/g0bar 0.15fF
C793 A6 cin_1 0.11fF
C794 adder_top_00/phibar B0 2.11fF
C795 adder_top_02/dff_44/a_66_0# vdd 0.19fF
C796 adder_top_00/g3 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# 0.22fF
C797 adder_top_00/dff_44/a_16_n67# gnd 0.06fF
C798 adder_top_00/c2 adder_top_00/xor_92/a_21_n18# 0.01fF
C799 adder_top_02/phi adder_top_02/g3 0.42fF
C800 gnd adder_top_02/carry_c1_70/n1_3_00/out 0.03fF
C801 adder_top_02/dff_41/a_66_0# gnd 0.01fF
C802 adder_top_02/dff_44/a_16_n67# adder_top_02/phibar 0.38fF
C803 adder_top_00/phibar adder_top_00/dff_46/a_66_0# 0.20fF
C804 adder_top_02/carry_c2_71/n1_3_01/out adder_top_02/p0 0.12fF
C805 adder_top_00/phi vdd 5.14fF
C806 adder_top_02/p2 gnd 0.76fF
C807 adder_top_02/phibar_1 adder_top_02/phibar_2 0.16fF
C808 adder_top_00/phibar C0 0.85fF
C809 adder_top_00/phi adder_top_00/p3 1.55fF
C810 adder_top_00/phibar adder_top_00/dff_104/a_16_n67# 0.38fF
C811 A7 vdd 0.76fF
C812 adder_top_00/dff_47/a_37_n69# vdd 0.19fF
C813 adder_top_00/dff_48/a_16_n67# adder_top_00/phibar 0.38fF
C814 adder_top_00/phibar adder_top_00/b1_dff 0.11fF
C815 adder_top_02/c0_dff adder_top_02/p3 0.11fF
C816 adder_top_02/g2 adder_top_02/phibar 0.32fF
C817 adder_top_00/g1bar adder_top_00/carry_c4_73/n3_3_20/in_2 0.15fF
C818 adder_top_02/c0_dff adder_top_02/a3_dff 0.22fF
C819 adder_top_02/carry_c3_72/p2_2_12/out adder_top_02/carry_c3_72/p2_2_10/out 0.20fF
C820 adder_top_00/a1_dff adder_top_00/b1_dff 3.25fF
C821 adder_top_02/dff_43/a_37_n69# adder_top_02/phibar 0.30fF
C822 adder_top_02/a1_dff gnd 0.23fF
C823 adder_top_00/p0 adder_top_00/g2 0.11fF
C824 adder_top_00/carry_c3_72/n1_3_01/out vdd 0.50fF
C825 adder_top_00/dff_102/a_16_n67# vdd 0.10fF
C826 adder_top_00/c1 adder_top_00/p0 0.11fF
C827 adder_top_02/b1_dff adder_top_02/g1bar 0.41fF
C828 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# adder_top_00/carry_c3_72/p2_2_10/out 0.11fF
C829 adder_top_02/xor_92/a_21_n18# vdd 0.02fF
C830 adder_top_00/p2 adder_top_00/g2 0.22fF
C831 adder_top_02/phibar adder_top_02/c0_dff 9.05fF
C832 B4 adder_top_02/phibar 2.11fF
C833 adder_top_00/phibar adder_top_00/carry_c1_70/n1_3_00/out 0.69fF
C834 adder_top_00/dff_42/a_16_n67# gnd 0.06fF
C835 adder_top_02/dff_104/a_16_n67# gnd 0.06fF
C836 gnd adder_top_00/dff_41/a_16_n67# 0.06fF
C837 vdd adder_top_02/carry_c4_73/n1_3_02/out 0.28fF
C838 adder_top_00/c3 adder_top_00/xor_93/a_21_n18# 0.01fF
C839 adder_top_00/carry_c1_70/p2_1_10/out gnd 0.09fF
C840 adder_top_02/c2bar adder_top_02/carry_c2_71/n3_3_20/a_16_n71# 0.75fF
C841 adder_top_00/carry_c4_73/n1_3_02/out adder_top_00/carry_c4_73/n1_4_01/out 1.39fF
C842 adder_top_00/xor_53/a_21_n18# adder_top_00/b1_dff 0.01fF
C843 adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/carry_c3_72/p2_2_12/out 1.23fF
C844 vdd adder_top_00/dff_104/a_37_n69# 0.19fF
C845 gnd adder_top_02/dff_101/a_66_0# 0.01fF
C846 SIMD_MODE clk 0.11fF
C847 adder_top_02/carry_c4_73/n1_4_01/out adder_top_02/carry_c4_73/n1_2_00/out 1.42fF
C848 adder_top_00/dff_48/a_37_n69# vdd 0.19fF
C849 gnd adder_top_02/g3bar 0.03fF
C850 adder_top_02/carry_c2_71/n1_2_02/out gnd 0.04fF
C851 adder_top_00/g1bar vdd 1.18fF
C852 adder_top_00/p3 adder_top_00/g1bar 0.52fF
C853 adder_top_00/dff_44/a_16_n67# adder_top_00/phibar 0.38fF
C854 adder_top_02/g0bar adder_top_02/p0 2.73fF
C855 adder_top_02/phibar adder_top_02/carry_c3_72/n1_3_02/out 0.13fF
C856 adder_top_02/phi_3 adder_top_02/phi 0.25fF
C857 adder_top_02/dff_44/a_16_n67# vdd 0.10fF
C858 gnd adder_top_02/carry_c1_70/n3_2_20/a_16_n62# 0.08fF
C859 vdd adder_top_00/c0_dff 4.01fF
C860 adder_top_00/carry_c2_71/n1_2_00/out adder_top_00/p1 0.10fF
C861 adder_top_02/p3 adder_top_02/carry_c4_73/n1_2_00/out 0.10fF
C862 adder_top_00/p3 adder_top_00/c0_dff 0.11fF
C863 gnd adder_top_00/b0_dff 0.23fF
C864 adder_top_00/phi_3 adder_top_00/phi_2 0.16fF
C865 adder_top_00/g2 adder_top_00/carry_c3_72/p2_2_10/out 0.66fF
C866 adder_top_02/g2 vdd 0.54fF
C867 adder_top_00/dff_45/a_66_0# gnd 0.01fF
C868 adder_top_02/dff_102/a_66_0# gnd 0.01fF
C869 adder_top_02/dff_43/a_37_n69# vdd 0.19fF
C870 adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# adder_top_00/g1bar 0.09fF
C871 gnd adder_top_02/carry_c4_73/n1_3_03/out 0.03fF
C872 adder_top_02/p2 adder_top_02/b2_dff 0.35fF
C873 A2 gnd 0.22fF
C874 adder_top_00/carry_c3_72/p2_2_12/out adder_top_00/c3bar 0.22fF
C875 adder_top_02/carry_c4_73/n1_4_01/out adder_top_02/g3 0.11fF
C876 adder_top_02/phibar adder_top_02/carry_c4_73/n1_2_00/out 0.20fF
C877 vdd adder_top_00/c4_in 0.57fF
C878 adder_top_02/dff_45/a_66_0# adder_top_02/phibar 0.20fF
C879 gnd adder_top_00/s2_in 0.11fF
C880 adder_top_00/p3 adder_top_00/c4_in 0.11fF
C881 adder_top_00/dff_44/a_37_n69# vdd 0.19fF
C882 gnd adder_top_02/carry_c4_73/n3_3_20/in_2 0.12fF
C883 adder_top_00/phi adder_top_00/carry_c3_72/p2_2_11/out 0.09fF
C884 adder_top_00/dff_42/a_16_n67# adder_top_00/phibar 0.38fF
C885 vdd adder_top_02/c0_dff 4.01fF
C886 adder_top_00/b3_dff gnd 0.12fF
C887 adder_top_02/c3 adder_top_02/c4_in 0.29fF
C888 B4 vdd 0.76fF
C889 adder_top_00/xor_91/a_21_n18# adder_top_00/c1 0.01fF
C890 adder_top_00/phibar adder_top_00/dff_41/a_16_n67# 0.38fF
C891 adder_top_02/c1 adder_top_02/xor_91/a_21_n18# 0.01fF
C892 gnd adder_top_02/carry_c2_71/p2_2_10/out 0.12fF
C893 adder_top_02/g0bar adder_top_02/p1 1.85fF
C894 B3 C0 4.85fF
C895 adder_top_00/phibar adder_top_00/dff_102/a_37_n69# 0.30fF
C896 vdd adder_top_00/carry_c2_71/p2_2_11/out 0.10fF
C897 gnd S6 0.01fF
C898 adder_top_00/g2 adder_top_00/g2bar 0.18fF
C899 adder_top_00/c3 vdd 1.41fF
C900 clk B0 0.11fF
C901 gnd adder_top_02/carry_c4_73/n3_3_20/in_1 0.12fF
C902 adder_top_00/dff_103/a_66_0# vdd 0.19fF
C903 adder_top_02/g3 adder_top_02/p3 0.32fF
C904 adder_top_00/p3 adder_top_00/c3 1.31fF
C905 adder_top_00/phibar gnd 3.60fF
C906 adder_top_02/phi A4 0.07fF
C907 gnd A0 8.41fF
C908 gnd adder_top_00/g3 1.46fF
C909 adder_top_02/carry_c4_73/p2_2x2_10/a_16_0# adder_top_02/carry_c4_73/n1_2_00/out 0.09fF
C910 adder_top_00/a1_dff gnd 0.23fF
C911 vdd adder_top_00/carry_c3_72/n1_2_00/out 0.22fF
C912 adder_top_02/b0_dff adder_top_02/p0 0.35fF
C913 adder_top_02/g1bar adder_top_02/carry_c4_73/n1_3_02/out 0.86fF
C914 adder_top_00/g0 adder_top_00/c1bar 0.11fF
C915 adder_top_02/c3 adder_top_02/c2 0.29fF
C916 adder_top_02/carry_c3_72/n1_3_02/out vdd 0.32fF
C917 adder_top_02/phibar adder_top_02/g3 0.11fF
C918 gnd adder_top_02/b2_dff 0.23fF
C919 adder_top_00/dff_100/a_66_0# gnd 0.01fF
C920 clk C0 0.11fF
C921 adder_top_02/phi adder_top_02/carry_c4_73/n1_4_01/out 0.11fF
C922 adder_top_02/dff_47/a_66_0# adder_top_02/phibar 0.20fF
C923 adder_top_02/carry_c4_73/n1_3_03/out adder_top_02/carry_c4_73/n3_3_20/in_2 0.09fF
C924 adder_top_02/phibar adder_top_02/dff_46/a_66_0# 0.20fF
C925 adder_top_02/carry_c1_70/p2_1_10/out gnd 0.09fF
C926 adder_top_00/xor_55/a_21_n18# vdd 0.02fF
C927 adder_top_00/dff_42/a_37_n69# vdd 0.19fF
C928 gnd adder_top_02/dff_40/a_16_n67# 0.06fF
C929 vdd adder_top_00/dff_41/a_37_n69# 0.19fF
C930 gnd adder_top_02/carry_c3_72/p2_2_11/out 0.12fF
C931 adder_top_00/carry_c4_73/n1_3_02/out adder_top_00/g1bar 0.86fF
C932 adder_top_00/dff_103/a_16_n67# vdd 0.10fF
C933 adder_top_00/xor_53/a_21_n18# gnd 0.09fF
C934 adder_top_00/dff_45/a_66_0# adder_top_00/phibar 0.20fF
C935 adder_top_02/phibar adder_top_02/carry_c2_71/n1_2_00/out 0.24fF
C936 adder_top_02/dff_41/a_16_n67# adder_top_02/dff_41/a_37_n69# 0.15fF
C937 adder_top_02/carry_c1_70/p2_1_10/out adder_top_02/carry_c1_70/n3_2_20/a_16_n62# 0.21fF
C938 A2 adder_top_00/phibar 1.34fF
C939 adder_top_00/p1 adder_top_00/p0 6.88fF
C940 adder_top_02/phi adder_top_02/carry_c2_71/p2_2_11/out 0.09fF
C941 adder_top_02/carry_c4_73/n3_3_20/a_16_n71# adder_top_02/g3 0.22fF
C942 vdd adder_top_02/carry_c4_73/n1_2_00/out 0.17fF
C943 adder_top_02/phi adder_top_02/p3 1.55fF
C944 gnd adder_top_00/s0_in 0.11fF
C945 adder_top_02/carry_c4_73/n3_3_20/in_1 adder_top_02/carry_c4_73/n3_3_20/in_2 1.03fF
C946 adder_top_00/phibar adder_top_00/s2_in 0.86fF
C947 adder_top_02/dff_45/a_66_0# vdd 0.19fF
C948 adder_top_00/carry_c2_71/p2_2_10/out adder_top_00/g1 0.66fF
C949 adder_top_02/g1bar adder_top_02/g2 0.22fF
C950 adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/g2bar 0.94fF
C951 adder_top_00/p1 adder_top_00/p2 3.44fF
C952 vdd adder_top_00/dff_100/a_16_n67# 0.10fF
C953 B5 adder_top_02/phibar 1.36fF
C954 adder_top_02/phibar adder_top_02/phi 9.21fF
C955 gnd adder_top_02/carry_c3_72/p2_2_10/out 0.12fF
C956 adder_top_02/g1 adder_top_02/g0bar 0.22fF
C957 adder_top_02/xor_92/a_21_n18# adder_top_02/c2 0.01fF
C958 adder_top_00/dff_40/a_66_0# gnd 0.01fF
C959 adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/carry_c4_73/n3_3_20/in_2 1.03fF
C960 vdd adder_top_00/g0bar 1.38fF
C961 adder_top_02/c3bar adder_top_02/carry_c3_72/n3_4_20/a_16_n80# 1.26fF
C962 adder_top_00/carry_c2_71/n1_2_02/out vdd 0.28fF
C963 adder_top_02/g1bar adder_top_02/c0_dff 2.06fF
C964 adder_top_00/phibar adder_top_00/g3 0.11fF
C965 adder_top_00/phibar A0 1.75fF
C966 adder_top_02/p2 adder_top_02/g2bar 1.98fF
C967 adder_top_02/phi_1 gnd 0.22fF
C968 adder_top_02/phibar adder_top_02/dff_48/a_16_n67# 0.38fF
C969 adder_top_00/phibar adder_top_00/a1_dff 0.11fF
C970 adder_top_00/p3 adder_top_00/g0bar 0.22fF
C971 B2 vdd 0.65fF
C972 adder_top_02/a0_dff gnd 0.23fF
C973 vdd adder_top_02/carry_c4_73/p2_2x2_11/a_16_0# 0.20fF
C974 vdd adder_top_00/c2bar 0.32fF
C975 adder_top_00/dff_43/a_16_n67# vdd 0.10fF
C976 adder_top_02/xor_92/a_21_n18# adder_top_02/s2_in 0.48fF
C977 adder_top_00/dff_100/a_66_0# adder_top_00/phibar 0.20fF
C978 vdd adder_top_02/g3 0.60fF
C979 adder_top_02/dff_47/a_66_0# vdd 0.19fF
C980 adder_top_00/xor_93/a_21_n18# adder_top_00/s3_in 0.48fF
C981 adder_top_02/dff_46/a_66_0# vdd 0.19fF
C982 adder_top_02/dff_102/a_37_n69# adder_top_02/phibar 0.30fF
C983 vdd adder_top_00/c2 1.41fF
C984 adder_top_02/dff_42/a_16_n67# gnd 0.06fF
C985 gnd adder_top_00/carry_c4_73/n1_3_03/out 0.03fF
C986 adder_top_00/phi adder_top_00/p0 3.04fF
C987 adder_top_02/c3 adder_top_02/c3bar 0.07fF
C988 adder_top_00/carry_c2_71/n1_3_01/out vdd 0.33fF
C989 adder_top_00/phibar_2 vdd 0.63fF
C990 B3 gnd 0.22fF
C991 vdd adder_top_00/dff_41/a_66_0# 0.19fF
C992 gnd adder_top_00/phi_2 0.16fF
C993 adder_top_02/xor_90/a_21_n18# adder_top_02/c0_dff 0.01fF
C994 adder_top_00/carry_c4_73/n3_3_20/in_1 vdd 0.17fF
C995 adder_top_02/carry_c2_71/n1_2_00/out vdd 0.22fF
C996 adder_top_00/carry_c3_72/p2_2_12/out adder_top_00/carry_c3_72/p2_2_10/out 0.20fF
C997 adder_top_02/xor_57/a_21_n18# adder_top_02/p3 0.48fF
C998 adder_top_02/xor_51/a_21_n18# adder_top_02/b0_dff 0.01fF
C999 adder_top_00/phi adder_top_00/p2 1.33fF
C1000 adder_top_00/phibar adder_top_00/s0_in 0.86fF
C1001 gnd adder_top_02/g2bar 0.46fF
C1002 B1 gnd 0.22fF
C1003 adder_top_02/b1_dff adder_top_02/p1 0.35fF
C1004 vdd adder_top_02/xor_91/a_21_n18# 0.02fF
C1005 cin_1 B6 0.11fF
C1006 adder_top_02/phibar adder_top_02/dff_47/a_16_n67# 0.38fF
C1007 vdd adder_top_00/dff_48/a_66_0# 0.19fF
C1008 vdd adder_top_00/xor_92/a_21_n18# 0.02fF
C1009 gnd adder_top_00/carry_c3_72/n3_4_20/a_16_n80# 0.11fF
C1010 B5 vdd 0.76fF
C1011 adder_top_00/p2 adder_top_00/carry_c3_72/n1_3_01/out 0.12fF
C1012 clk gnd 0.32fF
C1013 adder_top_02/phi vdd 5.14fF
C1014 adder_top_00/phibar adder_top_00/dff_40/a_66_0# 0.20fF
C1015 adder_top_00/carry_c2_71/n3_3_20/a_16_n71# adder_top_00/g1 0.21fF
C1016 adder_top_02/dff_42/a_37_n69# adder_top_02/phibar 0.30fF
C1017 adder_top_00/xor_91/a_21_n18# adder_top_00/s1_in 0.48fF
C1018 adder_top_02/carry_c2_71/n1_2_02/out adder_top_02/carry_c2_71/n1_3_01/out 0.87fF
C1019 gnd adder_top_02/carry_c2_71/n1_3_01/out 0.03fF
C1020 adder_top_02/c2 adder_top_02/c0_dff 0.11fF
C1021 adder_top_02/dff_100/a_16_n67# adder_top_02/phibar 0.38fF
C1022 vdd S5 0.10fF
C1023 adder_top_00/c3 adder_top_00/c3bar 0.07fF
C1024 SIMD_MODE cgate_01/a_16_n49# 0.37fF
C1025 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/g2bar 0.11fF
C1026 adder_top_00/a0_dff vdd 1.79fF
C1027 adder_top_02/phibar A4 1.75fF
C1028 adder_top_02/carry_c4_73/n1_4_01/out adder_top_02/p3 0.12fF
C1029 vdd adder_top_02/dff_48/a_16_n67# 0.10fF
C1030 A5 gnd 0.11fF
C1031 adder_top_00/g1bar adder_top_00/p0 0.22fF
C1032 gnd adder_top_02/g0 1.31fF
C1033 vdd S7 0.10fF
C1034 adder_top_02/dff_100/a_66_0# adder_top_02/phibar 0.20fF
C1035 adder_top_02/p2 adder_top_02/g0bar 1.20fF
C1036 adder_top_02/dff_40/a_37_n69# adder_top_02/dff_40/a_16_n67# 0.15fF
C1037 vdd adder_top_02/xor_55/a_21_n18# 0.02fF
C1038 A2 B1 4.57fF
C1039 adder_top_00/xor_90/a_21_n18# adder_top_00/c0_dff 0.01fF
C1040 adder_top_02/carry_c3_72/p2_2_10/out adder_top_02/carry_c3_72/p2_2_11/out 1.20fF
C1041 gnd adder_top_02/s0_in 0.11fF
C1042 adder_top_00/a3_dff vdd 1.90fF
C1043 adder_top_02/dff_43/a_66_0# gnd 0.01fF
C1044 adder_top_02/carry_c3_72/p2_2_12/out adder_top_02/carry_c3_72/n3_4_20/a_16_n80# 0.22fF
C1045 adder_top_02/phi_3 vdd 0.42fF
C1046 gnd adder_top_00/dff_40/a_16_n67# 0.06fF
C1047 adder_top_02/phibar adder_top_02/carry_c4_73/n1_4_01/out 0.40fF
C1048 adder_top_00/p2 adder_top_00/g1bar 1.32fF
C1049 vdd adder_top_00/s3_in 0.26fF
C1050 adder_top_02/dff_44/a_16_n67# adder_top_02/dff_44/a_37_n69# 0.15fF
C1051 adder_top_02/dff_43/a_16_n67# adder_top_02/dff_43/a_37_n69# 0.15fF
C1052 vdd adder_top_00/xor_51/a_21_n18# 0.02fF
C1053 adder_top_00/phi adder_top_00/carry_c3_72/p2_2_10/out 0.09fF
C1054 adder_top_00/c4bar adder_top_00/c4_in 0.07fF
C1055 adder_top_02/g1bar adder_top_02/carry_c4_73/p2_2x2_11/a_16_0# 0.09fF
C1056 adder_top_02/phibar adder_top_02/dff_103/a_37_n69# 0.30fF
C1057 adder_top_02/dff_102/a_37_n69# vdd 0.19fF
C1058 adder_top_00/phibar adder_top_00/carry_c4_73/n1_3_03/out 1.27fF
C1059 gnd adder_top_00/dff_45/a_16_n67# 0.06fF
C1060 adder_top_00/p1 adder_top_00/g1 0.22fF
C1061 adder_top_02/g0 adder_top_02/carry_c1_70/n3_2_20/a_16_n62# 0.11fF
C1062 adder_top_00/phibar B3 0.86fF
C1063 adder_top_00/dff_42/a_66_0# gnd 0.01fF
C1064 adder_top_00/c0_dff adder_top_00/p0 12.01fF
C1065 adder_top_02/dff_103/a_16_n67# gnd 0.06fF
C1066 A2 clk 0.11fF
C1067 adder_top_02/g1bar adder_top_02/g3 2.86fF
C1068 adder_top_02/carry_c4_73/n3_3_20/in_1 adder_top_02/g2bar 0.15fF
C1069 gnd adder_top_02/c4bar 0.06fF
C1070 adder_top_00/p2 adder_top_00/c0_dff 0.32fF
C1071 adder_top_00/phibar B1 1.36fF
C1072 adder_top_02/phibar_2 gnd 0.12fF
C1073 gnd adder_top_00/g2 1.36fF
C1074 adder_top_02/phibar adder_top_02/p3 0.22fF
C1075 gnd adder_top_00/c1 0.16fF
C1076 vdd adder_top_02/dff_47/a_16_n67# 0.10fF
C1077 adder_top_00/phi adder_top_00/g0 0.53fF
C1078 adder_top_00/phi adder_top_00/g2bar 0.22fF
C1079 adder_top_00/carry_c2_71/n1_2_00/out adder_top_00/g0bar 0.56fF
C1080 gnd adder_top_02/g0bar 3.81fF
C1081 adder_top_00/a2_dff adder_top_00/c0_dff 0.22fF
C1082 vdd adder_top_02/xor_57/a_21_n18# 0.02fF
C1083 adder_top_02/xor_93/a_21_n18# gnd 0.09fF
C1084 adder_top_02/g2bar adder_top_02/b2_dff 0.41fF
C1085 gnd adder_top_00/c1bar 0.14fF
C1086 adder_top_02/dff_104/a_66_0# adder_top_02/phibar 0.20fF
C1087 adder_top_00/p2 adder_top_00/c4_in 0.42fF
C1088 gnd adder_top_00/dff_101/a_16_n67# 0.06fF
C1089 adder_top_02/dff_42/a_37_n69# vdd 0.19fF
C1090 adder_top_02/dff_100/a_16_n67# vdd 0.10fF
C1091 vdd adder_top_00/dff_101/a_37_n69# 0.19fF
C1092 adder_top_00/carry_c2_71/p2_2_10/out gnd 0.12fF
C1093 adder_top_02/b3_dff adder_top_02/g3bar 0.41fF
C1094 adder_top_02/b3_dff gnd 0.12fF
C1095 adder_top_02/g2 adder_top_02/p0 0.11fF
C1096 A4 vdd 0.22fF
C1097 adder_top_02/c1 vdd 1.41fF
C1098 adder_top_02/g1bar adder_top_02/phi 0.43fF
C1099 adder_top_00/dff_102/a_66_0# gnd 0.01fF
C1100 gnd adder_top_02/dff_45/a_16_n67# 0.06fF
C1101 adder_top_02/dff_100/a_66_0# vdd 0.19fF
C1102 adder_top_00/p1 adder_top_00/b1_dff 0.35fF
C1103 adder_top_00/p2 adder_top_00/c3 0.11fF
C1104 adder_top_00/phi adder_top_00/g1 4.72fF
C1105 adder_top_00/phibar adder_top_00/dff_40/a_16_n67# 0.38fF
C1106 adder_top_02/c4bar adder_top_02/carry_c4_73/n3_3_20/in_2 0.11fF
C1107 adder_top_02/c0_dff adder_top_02/p0 12.01fF
C1108 A3 gnd 0.22fF
C1109 vdd adder_top_02/carry_c4_73/n1_4_01/out 0.34fF
C1110 adder_top_00/phibar adder_top_00/dff_45/a_16_n67# 0.38fF
C1111 adder_top_00/p2 adder_top_00/carry_c3_72/n1_2_00/out 0.10fF
C1112 adder_top_00/phibar_2 adder_top_00/phibar_1 0.16fF
C1113 adder_top_00/dff_100/a_37_n69# adder_top_00/phibar 0.30fF
C1114 vdd adder_top_02/dff_103/a_37_n69# 0.19fF
C1115 adder_top_02/s3_in adder_top_02/phibar 0.96fF
C1116 gnd cin_1 19.88fF
C1117 adder_top_00/dff_42/a_66_0# adder_top_00/phibar 0.20fF
C1118 adder_top_02/carry_c1_70/p2_1_10/out adder_top_02/g0 0.66fF
C1119 adder_top_00/phi_1 vdd 0.22fF
C1120 adder_top_00/dff_47/a_16_n67# adder_top_00/dff_47/a_37_n69# 0.15fF
C1121 adder_top_00/phi adder_top_00/phi_3 0.25fF
C1122 adder_top_00/g1bar adder_top_00/g2bar 0.11fF
C1123 adder_top_00/carry_c4_73/n1_2_00/out gnd 0.15fF
C1124 adder_top_00/phi B0 0.35fF
C1125 adder_top_02/xor_53/a_21_n18# vdd 0.02fF
C1126 adder_top_02/a2_dff gnd 0.23fF
C1127 adder_top_00/p2 adder_top_00/xor_55/a_21_n18# 0.48fF
C1128 adder_top_00/phibar adder_top_00/g2 0.32fF
C1129 adder_top_00/g3 adder_top_00/g2 0.47fF
C1130 vdd adder_top_02/carry_c2_71/p2_2_11/out 0.10fF
C1131 vdd adder_top_02/a3_dff 1.90fF
C1132 vdd adder_top_02/p3 3.55fF
C1133 B5 A6 4.57fF
C1134 adder_top_02/g2 adder_top_02/p1 0.11fF
C1135 gnd adder_top_02/b0_dff 0.23fF
C1136 adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/carry_c3_72/n1_3_02/out 0.86fF
C1137 adder_top_02/g0bar adder_top_02/carry_c4_73/n3_3_20/in_1 0.09fF
C1138 adder_top_02/p2 adder_top_02/carry_c3_72/n1_3_01/out 0.12fF
C1139 adder_top_02/c2bar adder_top_02/carry_c2_71/p2_2_11/out 0.11fF
C1140 adder_top_00/c0_dff adder_top_00/g2bar 0.11fF
C1141 adder_top_02/dff_101/a_16_n67# adder_top_02/phibar 0.38fF
C1142 S0 vdd 0.10fF
C1143 adder_top_02/phi_1 clk 0.07fF
C1144 A7 B6 4.71fF
C1145 adder_top_00/phibar adder_top_00/dff_101/a_16_n67# 0.38fF
C1146 adder_top_02/dff_104/a_66_0# vdd 0.19fF
C1147 vdd adder_top_00/dff_45/a_37_n69# 0.19fF
C1148 adder_top_02/phibar vdd 12.49fF
C1149 adder_top_00/xor_93/a_21_n18# vdd 0.02fF
C1150 adder_top_00/g1bar adder_top_00/g1 0.07fF
C1151 adder_top_02/p1 adder_top_02/c0_dff 1.13fF
C1152 adder_top_02/xor_57/a_21_n18# Gnd 0.74fF
C1153 adder_top_02/carry_c4_73/p2_2x2_11/a_16_0# Gnd 0.12fF
C1154 adder_top_02/carry_c4_73/n1_3_03/out Gnd 1.50fF
C1155 adder_top_02/carry_c4_73/n3_3_20/in_1 Gnd 1.82fF
C1156 adder_top_02/carry_c4_73/p2_2x2_10/a_16_0# Gnd 0.12fF
C1157 adder_top_02/g2bar Gnd 1.62fF
C1158 adder_top_02/carry_c4_73/n1_4_01/out Gnd 2.20fF
C1159 adder_top_02/carry_c4_73/n3_3_20/a_16_n71# Gnd 0.83fF
C1160 adder_top_02/g3 Gnd 1.43fF
C1161 adder_top_02/c4bar Gnd 1.51fF
C1162 adder_top_02/carry_c4_73/n1_3_02/out Gnd 0.90fF
C1163 adder_top_02/p3 Gnd 2.29fF
C1164 adder_top_02/carry_c4_73/n1_2_00/out Gnd 1.30fF
C1165 adder_top_02/xor_55/a_21_n18# Gnd 0.74fF
C1166 adder_top_02/dff_48/a_37_n69# Gnd 1.11fF
C1167 adder_top_02/dff_48/a_16_n67# Gnd 1.07fF
C1168 cin_1 Gnd 41.70fF
C1169 adder_top_02/dff_48/a_66_0# Gnd 1.11fF
C1170 adder_top_02/g3bar Gnd 1.03fF
C1171 adder_top_02/xor_53/a_21_n18# Gnd 0.74fF
C1172 adder_top_02/dff_47/a_37_n69# Gnd 1.11fF
C1173 adder_top_02/dff_47/a_16_n67# Gnd 1.07fF
C1174 B7 Gnd 4.01fF
C1175 adder_top_02/dff_47/a_66_0# Gnd 1.11fF
C1176 adder_top_02/phi_3 Gnd 0.70fF
C1177 adder_top_02/xor_51/a_21_n18# Gnd 0.74fF
C1178 adder_top_02/a3_dff Gnd 1.37fF
C1179 adder_top_02/dff_46/a_37_n69# Gnd 1.11fF
C1180 adder_top_02/dff_46/a_16_n67# Gnd 1.07fF
C1181 A7 Gnd 0.42fF
C1182 adder_top_02/dff_46/a_66_0# Gnd 1.11fF
C1183 adder_top_02/carry_c1_70/n3_2_20/a_16_n62# Gnd 0.77fF
C1184 adder_top_02/g0 Gnd 1.12fF
C1185 adder_top_02/c1bar Gnd 0.77fF
C1186 adder_top_02/p0 Gnd 2.72fF
C1187 adder_top_02/c0_dff Gnd 3.45fF
C1188 adder_top_02/carry_c1_70/n1_3_00/out Gnd 0.81fF
C1189 adder_top_02/carry_c1_70/p2_1_10/out Gnd 1.11fF
C1190 adder_top_02/b2_dff Gnd 1.68fF
C1191 adder_top_02/dff_45/a_37_n69# Gnd 1.11fF
C1192 adder_top_02/dff_45/a_16_n67# Gnd 1.07fF
C1193 B6 Gnd 4.01fF
C1194 adder_top_02/dff_45/a_66_0# Gnd 1.11fF
C1195 adder_top_02/a2_dff Gnd 1.37fF
C1196 adder_top_02/dff_44/a_37_n69# Gnd 1.11fF
C1197 adder_top_02/dff_44/a_16_n67# Gnd 1.07fF
C1198 A6 Gnd 1.46fF
C1199 adder_top_02/dff_44/a_66_0# Gnd 1.11fF
C1200 adder_top_02/phibar_1 Gnd 0.44fF
C1201 adder_top_02/s3_in Gnd 1.14fF
C1202 adder_top_02/xor_93/a_21_n18# Gnd 0.74fF
C1203 adder_top_02/dff_43/a_37_n69# Gnd 1.11fF
C1204 adder_top_02/dff_43/a_16_n67# Gnd 1.07fF
C1205 B5 Gnd 8.12fF
C1206 adder_top_02/dff_43/a_66_0# Gnd 1.11fF
C1207 adder_top_02/phi_1 Gnd 0.60fF
C1208 adder_top_02/s2_in Gnd 1.09fF
C1209 adder_top_02/xor_92/a_21_n18# Gnd 0.74fF
C1210 adder_top_02/dff_42/a_37_n69# Gnd 1.11fF
C1211 adder_top_02/dff_42/a_16_n67# Gnd 1.07fF
C1212 A5 Gnd 0.42fF
C1213 adder_top_02/dff_42/a_66_0# Gnd 1.11fF
C1214 adder_top_02/g0bar Gnd 3.01fF
C1215 adder_top_02/s1_in Gnd 1.03fF
C1216 adder_top_02/xor_91/a_21_n18# Gnd 0.74fF
C1217 adder_top_02/dff_41/a_37_n69# Gnd 1.11fF
C1218 adder_top_02/dff_41/a_16_n67# Gnd 1.07fF
C1219 B4 Gnd 6.52fF
C1220 adder_top_02/dff_41/a_66_0# Gnd 1.11fF
C1221 adder_top_02/s0_in Gnd 1.01fF
C1222 adder_top_02/xor_90/a_21_n18# Gnd 0.74fF
C1223 adder_top_02/a0_dff Gnd 1.55fF
C1224 adder_top_02/dff_40/a_37_n69# Gnd 1.11fF
C1225 adder_top_02/dff_40/a_16_n67# Gnd 1.07fF
C1226 A4 Gnd 1.81fF
C1227 adder_top_02/dff_40/a_66_0# Gnd 1.11fF
C1228 adder_top_02/carry_c3_72/p2_2_11/out Gnd 1.34fF
C1229 adder_top_02/carry_c3_72/n1_3_01/out Gnd 2.14fF
C1230 adder_top_02/carry_c3_72/p2_2_10/out Gnd 2.08fF
C1231 adder_top_02/carry_c3_72/n1_2_00/out Gnd 1.13fF
C1232 adder_top_02/carry_c3_72/n1_3_02/out Gnd 0.96fF
C1233 adder_top_02/carry_c3_72/n3_4_20/a_16_n80# Gnd 1.57fF
C1234 adder_top_02/carry_c3_72/p2_2_12/out Gnd 2.22fF
C1235 adder_top_02/g2 Gnd 1.48fF
C1236 adder_top_02/c3bar Gnd 1.96fF
C1237 adder_top_02/p2 Gnd 3.59fF
C1238 adder_top_02/c1 Gnd 1.30fF
C1239 S7 Gnd 0.94fF
C1240 adder_top_02/dff_103/a_37_n69# Gnd 1.11fF
C1241 adder_top_02/dff_103/a_16_n67# Gnd 1.07fF
C1242 adder_top_02/dff_103/a_66_0# Gnd 1.11fF
C1243 C8 Gnd 0.94fF
C1244 adder_top_02/dff_104/a_37_n69# Gnd 1.11fF
C1245 adder_top_02/dff_104/a_16_n67# Gnd 1.07fF
C1246 adder_top_02/dff_104/a_66_0# Gnd 1.11fF
C1247 adder_top_02/phibar_2 Gnd 0.55fF
C1248 S6 Gnd 0.94fF
C1249 adder_top_02/dff_102/a_37_n69# Gnd 1.11fF
C1250 adder_top_02/dff_102/a_16_n67# Gnd 1.07fF
C1251 adder_top_02/dff_102/a_66_0# Gnd 1.11fF
C1252 S5 Gnd 0.94fF
C1253 adder_top_02/dff_101/a_37_n69# Gnd 1.11fF
C1254 adder_top_02/dff_101/a_16_n67# Gnd 1.07fF
C1255 adder_top_02/dff_101/a_66_0# Gnd 1.11fF
C1256 S4 Gnd 0.94fF
C1257 adder_top_02/dff_100/a_37_n69# Gnd 1.11fF
C1258 adder_top_02/dff_100/a_16_n67# Gnd 1.07fF
C1259 adder_top_02/dff_100/a_66_0# Gnd 1.11fF
C1260 adder_top_02/phi_2 Gnd 0.69fF
C1261 adder_top_02/carry_c2_71/n3_3_20/a_16_n71# Gnd 0.83fF
C1262 adder_top_02/carry_c2_71/p2_2_11/out Gnd 1.06fF
C1263 adder_top_02/c2bar Gnd 1.51fF
C1264 adder_top_02/carry_c2_71/n1_2_02/out Gnd 0.50fF
C1265 adder_top_02/carry_c2_71/p2_2_10/out Gnd 2.01fF
C1266 adder_top_02/carry_c2_71/n1_3_01/out Gnd 0.95fF
C1267 adder_top_02/p1 Gnd 3.33fF
C1268 adder_top_02/carry_c2_71/n1_2_00/out Gnd 0.98fF
C1269 adder_top_00/xor_57/a_21_n18# Gnd 0.74fF
C1270 adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# Gnd 0.12fF
C1271 adder_top_00/carry_c4_73/n1_3_03/out Gnd 1.50fF
C1272 adder_top_00/carry_c4_73/n3_3_20/in_1 Gnd 1.82fF
C1273 adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# Gnd 0.12fF
C1274 adder_top_00/g2bar Gnd 1.62fF
C1275 adder_top_00/carry_c4_73/n1_4_01/out Gnd 2.20fF
C1276 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# Gnd 0.83fF
C1277 adder_top_00/g3 Gnd 1.43fF
C1278 adder_top_00/c4bar Gnd 1.51fF
C1279 adder_top_00/carry_c4_73/n1_3_02/out Gnd 0.90fF
C1280 adder_top_00/p3 Gnd 2.29fF
C1281 adder_top_00/carry_c4_73/n1_2_00/out Gnd 1.30fF
C1282 adder_top_00/xor_55/a_21_n18# Gnd 0.74fF
C1283 adder_top_00/dff_48/a_37_n69# Gnd 1.11fF
C1284 adder_top_00/dff_48/a_16_n67# Gnd 1.07fF
C1285 C0 Gnd 1.46fF
C1286 adder_top_00/dff_48/a_66_0# Gnd 1.11fF
C1287 adder_top_00/g3bar Gnd 1.03fF
C1288 adder_top_00/xor_53/a_21_n18# Gnd 0.74fF
C1289 adder_top_00/dff_47/a_37_n69# Gnd 1.11fF
C1290 adder_top_00/dff_47/a_16_n67# Gnd 1.07fF
C1291 B3 Gnd 4.01fF
C1292 adder_top_00/dff_47/a_66_0# Gnd 1.11fF
C1293 adder_top_00/phi_3 Gnd 0.70fF
C1294 adder_top_00/xor_51/a_21_n18# Gnd 0.74fF
C1295 adder_top_00/a3_dff Gnd 1.37fF
C1296 adder_top_00/dff_46/a_37_n69# Gnd 1.11fF
C1297 adder_top_00/dff_46/a_16_n67# Gnd 1.07fF
C1298 A3 Gnd 0.42fF
C1299 adder_top_00/dff_46/a_66_0# Gnd 1.11fF
C1300 adder_top_00/carry_c1_70/n3_2_20/a_16_n62# Gnd 0.77fF
C1301 adder_top_00/g0 Gnd 1.12fF
C1302 adder_top_00/c1bar Gnd 0.77fF
C1303 adder_top_00/p0 Gnd 2.72fF
C1304 adder_top_00/c0_dff Gnd 3.45fF
C1305 adder_top_00/carry_c1_70/n1_3_00/out Gnd 0.81fF
C1306 adder_top_00/carry_c1_70/p2_1_10/out Gnd 1.11fF
C1307 adder_top_00/b2_dff Gnd 1.68fF
C1308 adder_top_00/dff_45/a_37_n69# Gnd 1.11fF
C1309 adder_top_00/dff_45/a_16_n67# Gnd 1.07fF
C1310 B2 Gnd 4.01fF
C1311 adder_top_00/dff_45/a_66_0# Gnd 1.11fF
C1312 adder_top_00/a2_dff Gnd 1.37fF
C1313 adder_top_00/dff_44/a_37_n69# Gnd 1.11fF
C1314 adder_top_00/dff_44/a_16_n67# Gnd 1.07fF
C1315 A2 Gnd 0.42fF
C1316 adder_top_00/dff_44/a_66_0# Gnd 1.11fF
C1317 adder_top_00/phibar_1 Gnd 0.44fF
C1318 adder_top_00/s3_in Gnd 1.14fF
C1319 adder_top_00/xor_93/a_21_n18# Gnd 0.74fF
C1320 adder_top_00/dff_43/a_37_n69# Gnd 1.11fF
C1321 adder_top_00/dff_43/a_16_n67# Gnd 1.07fF
C1322 B1 Gnd 8.12fF
C1323 adder_top_00/dff_43/a_66_0# Gnd 1.11fF
C1324 gnd Gnd 381.61fF
C1325 adder_top_00/phi_1 Gnd 0.60fF
C1326 clk Gnd 2.08fF
C1327 vdd Gnd 870.12fF
C1328 adder_top_00/s2_in Gnd 1.09fF
C1329 adder_top_00/xor_92/a_21_n18# Gnd 0.74fF
C1330 adder_top_00/dff_42/a_37_n69# Gnd 1.11fF
C1331 adder_top_00/dff_42/a_16_n67# Gnd 1.07fF
C1332 A1 Gnd 0.42fF
C1333 adder_top_00/dff_42/a_66_0# Gnd 1.11fF
C1334 adder_top_00/g0bar Gnd 3.01fF
C1335 adder_top_00/s1_in Gnd 1.03fF
C1336 adder_top_00/xor_91/a_21_n18# Gnd 0.74fF
C1337 adder_top_00/dff_41/a_37_n69# Gnd 1.11fF
C1338 adder_top_00/dff_41/a_16_n67# Gnd 1.07fF
C1339 B0 Gnd 6.52fF
C1340 adder_top_00/dff_41/a_66_0# Gnd 1.11fF
C1341 adder_top_00/s0_in Gnd 1.01fF
C1342 adder_top_00/xor_90/a_21_n18# Gnd 0.74fF
C1343 adder_top_00/a0_dff Gnd 1.55fF
C1344 adder_top_00/dff_40/a_37_n69# Gnd 1.11fF
C1345 adder_top_00/dff_40/a_16_n67# Gnd 1.07fF
C1346 A0 Gnd 0.77fF
C1347 adder_top_00/dff_40/a_66_0# Gnd 1.11fF
C1348 adder_top_00/carry_c3_72/p2_2_11/out Gnd 1.34fF
C1349 adder_top_00/carry_c3_72/n1_3_01/out Gnd 2.14fF
C1350 adder_top_00/carry_c3_72/p2_2_10/out Gnd 2.08fF
C1351 adder_top_00/carry_c3_72/n1_2_00/out Gnd 1.13fF
C1352 adder_top_00/carry_c3_72/n1_3_02/out Gnd 0.96fF
C1353 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# Gnd 1.57fF
C1354 adder_top_00/carry_c3_72/p2_2_12/out Gnd 2.22fF
C1355 adder_top_00/g2 Gnd 1.48fF
C1356 adder_top_00/c3bar Gnd 1.96fF
C1357 adder_top_00/p2 Gnd 3.59fF
C1358 adder_top_00/c1 Gnd 1.30fF
C1359 S3 Gnd 0.73fF
C1360 adder_top_00/dff_103/a_37_n69# Gnd 1.11fF
C1361 adder_top_00/dff_103/a_16_n67# Gnd 1.07fF
C1362 adder_top_00/dff_103/a_66_0# Gnd 1.11fF
C1363 C4_0 Gnd 18.26fF
C1364 adder_top_00/dff_104/a_37_n69# Gnd 1.11fF
C1365 adder_top_00/dff_104/a_16_n67# Gnd 1.07fF
C1366 adder_top_00/dff_104/a_66_0# Gnd 1.11fF
C1367 adder_top_00/phibar_2 Gnd 0.55fF
C1368 S2 Gnd 0.94fF
C1369 adder_top_00/dff_102/a_37_n69# Gnd 1.11fF
C1370 adder_top_00/dff_102/a_16_n67# Gnd 1.07fF
C1371 adder_top_00/dff_102/a_66_0# Gnd 1.11fF
C1372 S1 Gnd 0.94fF
C1373 adder_top_00/dff_101/a_37_n69# Gnd 1.11fF
C1374 adder_top_00/dff_101/a_16_n67# Gnd 1.07fF
C1375 adder_top_00/dff_101/a_66_0# Gnd 1.11fF
C1376 S0 Gnd 0.94fF
C1377 adder_top_00/dff_100/a_37_n69# Gnd 1.11fF
C1378 adder_top_00/dff_100/a_16_n67# Gnd 1.07fF
C1379 adder_top_00/dff_100/a_66_0# Gnd 1.11fF
C1380 adder_top_00/phi_2 Gnd 0.69fF
C1381 adder_top_00/carry_c2_71/n3_3_20/a_16_n71# Gnd 0.83fF
C1382 adder_top_00/carry_c2_71/p2_2_11/out Gnd 1.06fF
C1383 adder_top_00/c2bar Gnd 1.51fF
C1384 adder_top_00/carry_c2_71/n1_2_02/out Gnd 0.50fF
C1385 adder_top_00/carry_c2_71/p2_2_10/out Gnd 2.01fF
C1386 adder_top_00/carry_c2_71/n1_3_01/out Gnd 0.95fF
C1387 adder_top_00/p1 Gnd 3.33fF
C1388 adder_top_00/carry_c2_71/n1_2_00/out Gnd 0.98fF
C1389 cgate_01/a_16_n49# Gnd 0.79fF
C1390 SIMD_MODE Gnd 1.45fF

XL0 S0 S0_load VDD 0 INV_LOAD
XL1 S1 S1_load VDD 0 INV_LOAD
XL2 S2 S2_load VDD 0 INV_LOAD
XL3 S3 S3_load VDD 0 INV_LOAD
XL4 S4 S4_load VDD 0 INV_LOAD
XL5 S5 S5_load VDD 0 INV_LOAD
XL6 S6 S6_load VDD 0 INV_LOAD
XL7 S7 S7_load VDD 0 INV_LOAD
XL8 C8 C8_load VDD 0 INV_LOAD

.tran 5p 24n

.control
run
meas tran tl0 trig v(adder_top_00/phibar) val=0.9 td=4.4n rise=1 targ v(adder_top_00/c0_dff) val=0.9 td=4.4n rise=1
meas tran te0 trig v(adder_top_00/phi) val=0.9 td=5.8n rise=1 targ v(adder_top_00/c4_in) val=0.9 td=5.8n rise=1
meas tran tb trig v(adder_top_00/phibar) val=0.9 td=6.4n rise=1 targ v(cin_1) val=0.9 td=6.4n rise=1
meas tran tl1 trig v(adder_top_02/phibar) val=0.9 td=8.4n rise=1 targ v(adder_top_02/c0_dff) val=0.9 td=8.4n rise=1
meas tran te1 trig v(adder_top_02/phi) val=0.9 td=9.8n rise=1 targ v(adder_top_02/s3_in) val=0.9 td=9.8n fall=1
meas tran s7 find v(S7) at=12.5n
let tpd8 = tl0 + te0 + tb + tl1 + te1
set s_tpd8 = $&tpd8
set s_s7 = $&s7
alterparam MODE = 1
reset
run
meas tran tl0 trig v(adder_top_00/phibar) val=0.9 td=4.4n rise=1 targ v(adder_top_00/c0_dff) val=0.9 td=4.4n rise=1
meas tran te0 trig v(adder_top_00/phi) val=0.9 td=5.8n rise=1 targ v(adder_top_00/c4_in) val=0.9 td=5.8n rise=1
meas tran ts3 trig v(adder_top_00/phi) val=0.9 td=5.8n rise=1 targ v(adder_top_00/s3_in) val=0.9 td=5.8n fall=1
meas tran s7 find v(S7) at=12.5n
let te = te0
if ts3 > te
  let te = ts3
end
let tpd4 = tl0 + te
set s_tpd4 = $&tpd4
set s_s7m1 = $&s7
alterparam MODE = 0
alterparam TCLK = 1.22n
reset
run
meas tran iavg avg i(VVDD) from=4.88n to=17.08n
let p = -1.8*iavg
set p_m0 = $&p
alterparam MODE = 1
alterparam TCLK = 1.22n
reset
run
meas tran iavg avg i(VVDD) from=4.88n to=17.08n
let p = -1.8*iavg
set p_m1 = $&p
alterparam TCLK = 2n
alterparam MODE = 0
reset
run
echo
echo "tpd Cin0 -> S7, 8-bit mode      : $s_tpd8 s   (S7 after = $s_s7 V)"
echo "tpd Cin0 -> S3/C4, dual 4-bit   : $s_tpd4 s   (S7 after = $s_s7m1 V)"
echo "Pavg at 820 MHz, SIMD_MODE = 0  : $p_m0 W"
echo "Pavg at 820 MHz, SIMD_MODE = 1  : $p_m1 W"
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q2-PartII-SIMD8-Post"
plot v(C0) v(adder_top_00/c4_in)+2 v(cin_1)+4 v(adder_top_02/s3_in)+6 v(S7)+8 v(C8)+10 xlimit 3n 13n
.endc
.end
