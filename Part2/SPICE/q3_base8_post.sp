.include "TSMC_180nm.txt"

.param SUPPLY = 1.8
.param LAM = 0.09u
.param LCH = {2*LAM}
.param WN = 0.36u
.param WP = {2.5*WN}

.global VDD

VVDD VDD 0 {SUPPLY}

.param TCLK = 2n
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

.subckt INV_LOAD IN OUT VDD GND
MP_LOAD OUT IN VDD VDD CMOSP W=1.8u L=0.18u
MN_LOAD OUT IN GND GND CMOSN W=0.9u L=0.18u
.ends INV_LOAD
M1000 adder_top_00/phi adder_top_00/phi_3 vdd vdd CMOSP W=2.7u L=0.18u ad=3.159p pd=13.14u as=124.6p ps=673.9u
M1001 adder_top_00/phi adder_top_00/phi_3 gnd Gnd CMOSN W=1.08u L=0.18u ad=1.264p pd=6.66u as=67.31p ps=459u
M1002 gnd adder_top_00/phi_3 adder_top_00/phi Gnd CMOSN W=1.08u L=0.18u ad=0p pd=0u as=0p ps=0u
M1003 adder_top_00/phi adder_top_00/phi_3 gnd Gnd CMOSN W=1.08u L=0.18u ad=0p pd=0u as=0p ps=0u
M1004 vdd adder_top_00/phi_3 adder_top_00/phi vdd CMOSP W=2.7u L=0.18u ad=0p pd=0u as=0p ps=0u
M1005 adder_top_00/phi adder_top_00/phi_3 vdd vdd CMOSP W=2.7u L=0.18u ad=0p pd=0u as=0p ps=0u
M1006 adder_top_00/carry_c2_71/n1_2_00/a_16_n42# adder_top_00/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1007 adder_top_00/carry_c2_71/n1_2_00/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1008 adder_top_00/carry_c2_71/n1_2_00/out adder_top_00/p1 adder_top_00/carry_c2_71/n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1009 adder_top_00/carry_c2_71/n1_2_02/a_16_n42# adder_top_00/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1010 adder_top_00/carry_c2_71/n1_2_02/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1011 adder_top_00/carry_c2_71/n1_2_02/out adder_top_00/c0_dff adder_top_00/carry_c2_71/n1_2_02/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1012 adder_top_00/carry_c2_71/n1_3_01/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1013 adder_top_00/carry_c2_71/n1_3_01/a_25_n53# adder_top_00/p0 adder_top_00/carry_c2_71/n1_3_01/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1014 adder_top_00/carry_c2_71/n1_3_01/a_16_n53# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1015 adder_top_00/carry_c2_71/n1_3_01/out adder_top_00/p1 adder_top_00/carry_c2_71/n1_3_01/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1016 adder_top_00/carry_c2_71/p2_2_10/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1017 adder_top_00/carry_c2_71/p2_2_10/a_24_0# adder_top_00/carry_c2_71/n1_2_00/out adder_top_00/carry_c2_71/p2_2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1018 adder_top_00/carry_c2_71/p2_2_10/out adder_top_00/g0bar adder_top_00/carry_c2_71/p2_2_10/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1019 adder_top_00/carry_c2_71/p2_2_10/out adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1020 adder_top_00/carry_c2_71/p2_2_11/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1021 adder_top_00/carry_c2_71/p2_2_11/a_24_0# adder_top_00/carry_c2_71/n1_3_01/out adder_top_00/carry_c2_71/p2_2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1022 adder_top_00/carry_c2_71/p2_2_11/out adder_top_00/carry_c2_71/n1_2_02/out adder_top_00/carry_c2_71/p2_2_11/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1023 adder_top_00/carry_c2_71/p2_2_11/out adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1024 adder_top_00/c2bar adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1025 adder_top_00/c2bar adder_top_00/g1 adder_top_00/carry_c2_71/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=1.037p pd=5.76u as=1.102p ps=5.94u
M1026 adder_top_00/carry_c2_71/n3_3_20/a_16_n71# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1027 adder_top_00/carry_c2_71/n3_3_20/a_16_n71# adder_top_00/carry_c2_71/p2_2_10/out adder_top_00/c2bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1028 adder_top_00/c2bar adder_top_00/carry_c2_71/p2_2_11/out adder_top_00/carry_c2_71/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1029 adder_top_00/phi_2 adder_top_00/phi_1 vdd vdd CMOSP W=1.8u L=0.18u ad=0.972p pd=4.68u as=0p ps=0u
M1030 adder_top_00/phi_2 adder_top_00/phi_1 gnd Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1031 adder_top_00/dff_100/a_16_0# adder_top_00/s0_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1032 S0 adder_top_00/dff_100/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1033 adder_top_00/dff_100/a_16_n67# adder_top_00/phibar adder_top_00/dff_100/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1034 gnd adder_top_00/phibar adder_top_00/dff_100/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1035 adder_top_00/dff_100/a_66_0# adder_top_00/phibar adder_top_00/dff_100/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1036 S0 adder_top_00/dff_100/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1037 adder_top_00/dff_100/a_45_n69# adder_top_00/dff_100/a_16_n67# adder_top_00/dff_100/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1038 adder_top_00/dff_100/a_66_n69# adder_top_00/dff_100/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1039 vdd adder_top_00/phibar adder_top_00/dff_100/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1040 adder_top_00/dff_100/a_16_n67# adder_top_00/s0_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1041 adder_top_00/dff_100/a_66_0# adder_top_00/dff_100/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1042 adder_top_00/dff_101/a_16_0# adder_top_00/s1_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1043 S1 adder_top_00/dff_101/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1044 adder_top_00/dff_101/a_16_n67# adder_top_00/phibar adder_top_00/dff_101/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1045 gnd adder_top_00/phibar adder_top_00/dff_101/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1046 adder_top_00/dff_101/a_66_0# adder_top_00/phibar adder_top_00/dff_101/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1047 S1 adder_top_00/dff_101/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1048 adder_top_00/dff_101/a_45_n69# adder_top_00/dff_101/a_16_n67# adder_top_00/dff_101/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1049 adder_top_00/dff_101/a_66_n69# adder_top_00/dff_101/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1050 vdd adder_top_00/phibar adder_top_00/dff_101/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1051 adder_top_00/dff_101/a_16_n67# adder_top_00/s1_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1052 adder_top_00/dff_101/a_66_0# adder_top_00/dff_101/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1053 adder_top_00/dff_102/a_16_0# adder_top_00/s2_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1054 S2 adder_top_00/dff_102/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1055 adder_top_00/dff_102/a_16_n67# adder_top_00/phibar adder_top_00/dff_102/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1056 gnd adder_top_00/phibar adder_top_00/dff_102/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1057 adder_top_00/dff_102/a_66_0# adder_top_00/phibar adder_top_00/dff_102/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1058 S2 adder_top_00/dff_102/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1059 adder_top_00/dff_102/a_45_n69# adder_top_00/dff_102/a_16_n67# adder_top_00/dff_102/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1060 adder_top_00/dff_102/a_66_n69# adder_top_00/dff_102/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1061 vdd adder_top_00/phibar adder_top_00/dff_102/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1062 adder_top_00/dff_102/a_16_n67# adder_top_00/s2_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1063 adder_top_00/dff_102/a_66_0# adder_top_00/dff_102/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1064 adder_top_00/phibar_2 adder_top_00/phibar_1 vdd vdd CMOSP W=1.44u L=0.18u ad=0.9072p pd=4.14u as=0p ps=0u
M1065 vdd adder_top_00/phibar_1 adder_top_00/phibar_2 vdd CMOSP W=1.44u L=0.18u ad=0p pd=0u as=0p ps=0u
M1066 adder_top_00/phibar_2 adder_top_00/phibar_1 gnd Gnd CMOSN W=0.63u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1067 gnd adder_top_00/phibar_1 adder_top_00/phibar_2 Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1068 adder_top_00/dff_104/a_16_0# adder_top_00/c4_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1069 C4_0 adder_top_00/dff_104/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1070 adder_top_00/dff_104/a_16_n67# adder_top_00/phibar adder_top_00/dff_104/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1071 gnd adder_top_00/phibar adder_top_00/dff_104/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1072 adder_top_00/dff_104/a_66_0# adder_top_00/phibar adder_top_00/dff_104/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1073 C4_0 adder_top_00/dff_104/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1074 adder_top_00/dff_104/a_45_n69# adder_top_00/dff_104/a_16_n67# adder_top_00/dff_104/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1075 adder_top_00/dff_104/a_66_n69# adder_top_00/dff_104/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1076 vdd adder_top_00/phibar adder_top_00/dff_104/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1077 adder_top_00/dff_104/a_16_n67# adder_top_00/c4_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1078 adder_top_00/dff_104/a_66_0# adder_top_00/dff_104/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1079 adder_top_00/dff_103/a_16_0# adder_top_00/s3_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1080 S3 adder_top_00/dff_103/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1081 adder_top_00/dff_103/a_16_n67# adder_top_00/phibar adder_top_00/dff_103/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1082 gnd adder_top_00/phibar adder_top_00/dff_103/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1083 adder_top_00/dff_103/a_66_0# adder_top_00/phibar adder_top_00/dff_103/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1084 S3 adder_top_00/dff_103/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1085 adder_top_00/dff_103/a_45_n69# adder_top_00/dff_103/a_16_n67# adder_top_00/dff_103/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1086 adder_top_00/dff_103/a_66_n69# adder_top_00/dff_103/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1087 vdd adder_top_00/phibar adder_top_00/dff_103/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1088 adder_top_00/dff_103/a_16_n67# adder_top_00/s3_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1089 adder_top_00/dff_103/a_66_0# adder_top_00/dff_103/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1090 gnd adder_top_00/phibar_2 adder_top_00/phibar Gnd CMOSN W=1.08u L=0.18u ad=0p pd=0u as=1.296p ps=6.66u
M1091 adder_top_00/phibar adder_top_00/phibar_2 vdd vdd CMOSP W=2.52u L=0.18u ad=3.175p pd=12.6u as=0p ps=0u
M1092 vdd adder_top_00/phibar_2 adder_top_00/phibar vdd CMOSP W=2.52u L=0.18u ad=0p pd=0u as=0p ps=0u
M1093 adder_top_00/phibar adder_top_00/phibar_2 gnd Gnd CMOSN W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1094 gnd adder_top_00/phibar_2 adder_top_00/phibar Gnd CMOSN W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1095 adder_top_00/phibar adder_top_00/phibar_2 gnd Gnd CMOSN W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1096 adder_top_00/phibar adder_top_00/phibar_2 vdd vdd CMOSP W=2.52u L=0.18u ad=0p pd=0u as=0p ps=0u
M1097 vdd adder_top_00/phibar_2 adder_top_00/phibar vdd CMOSP W=2.52u L=0.18u ad=0p pd=0u as=0p ps=0u
M1098 adder_top_00/c1 adder_top_00/c1bar vdd vdd CMOSP W=1.8u L=0.18u ad=1.417p pd=7.56u as=0p ps=0u
M1099 adder_top_00/c1 adder_top_00/c1bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.5508p pd=4.14u as=0p ps=0u
M1100 adder_top_00/c2 adder_top_00/c2bar vdd vdd CMOSP W=1.8u L=0.18u ad=1.417p pd=7.56u as=0p ps=0u
M1101 adder_top_00/c2 adder_top_00/c2bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.5508p pd=4.14u as=0p ps=0u
M1102 adder_top_00/c3 adder_top_00/c3bar vdd vdd CMOSP W=1.8u L=0.18u ad=1.417p pd=7.56u as=0p ps=0u
M1103 adder_top_00/c3 adder_top_00/c3bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.5508p pd=4.14u as=0p ps=0u
M1104 adder_top_00/c4_in adder_top_00/c4bar vdd vdd CMOSP W=1.8u L=0.18u ad=0.972p pd=4.68u as=0p ps=0u
M1105 adder_top_00/c4_in adder_top_00/c4bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1106 adder_top_00/carry_c3_72/n1_2_00/a_16_n42# adder_top_00/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1107 adder_top_00/carry_c3_72/n1_2_00/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1108 adder_top_00/carry_c3_72/n1_2_00/out adder_top_00/p2 adder_top_00/carry_c3_72/n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1109 adder_top_00/c3bar adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1110 adder_top_00/c3bar adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/carry_c3_72/n3_4_20/a_16_n80# Gnd CMOSN W=0.72u L=0.18u ad=1.166p pd=6.12u as=1.555p ps=8.64u
M1111 adder_top_00/c3bar adder_top_00/g2 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1112 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1113 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# adder_top_00/carry_c3_72/p2_2_12/out adder_top_00/c3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1114 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# adder_top_00/carry_c3_72/p2_2_10/out adder_top_00/c3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1115 adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1116 adder_top_00/carry_c3_72/n1_3_01/a_25_n53# adder_top_00/p2 adder_top_00/carry_c3_72/n1_3_01/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1117 adder_top_00/carry_c3_72/n1_3_01/a_16_n53# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1118 adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/p1 adder_top_00/carry_c3_72/n1_3_01/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1119 adder_top_00/carry_c3_72/n1_3_02/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1120 adder_top_00/carry_c3_72/n1_3_02/a_25_n53# adder_top_00/c0_dff adder_top_00/carry_c3_72/n1_3_02/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1121 adder_top_00/carry_c3_72/n1_3_02/a_16_n53# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1122 adder_top_00/carry_c3_72/n1_3_02/out adder_top_00/p0 adder_top_00/carry_c3_72/n1_3_02/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1123 adder_top_00/carry_c3_72/p2_2_10/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1124 adder_top_00/carry_c3_72/p2_2_10/a_24_0# adder_top_00/carry_c3_72/n1_2_00/out adder_top_00/carry_c3_72/p2_2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1125 adder_top_00/carry_c3_72/p2_2_10/out adder_top_00/g1bar adder_top_00/carry_c3_72/p2_2_10/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1126 adder_top_00/carry_c3_72/p2_2_10/out adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1127 adder_top_00/carry_c3_72/p2_2_11/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1128 adder_top_00/carry_c3_72/p2_2_11/a_24_0# adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/carry_c3_72/p2_2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1129 adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/g0bar adder_top_00/carry_c3_72/p2_2_11/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1130 adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1131 adder_top_00/carry_c3_72/p2_2_12/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1132 adder_top_00/carry_c3_72/p2_2_12/a_24_0# adder_top_00/carry_c3_72/n1_3_02/out adder_top_00/carry_c3_72/p2_2_12/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1133 adder_top_00/carry_c3_72/p2_2_12/out adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/carry_c3_72/p2_2_12/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1134 adder_top_00/carry_c3_72/p2_2_12/out adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1135 adder_top_00/g0 adder_top_00/g0bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1136 adder_top_00/g0 adder_top_00/g0bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1137 adder_top_00/g2 adder_top_00/g2bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1138 adder_top_00/g2 adder_top_00/g2bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1139 adder_top_00/g1 adder_top_00/g1bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1140 adder_top_00/g1 adder_top_00/g1bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1141 adder_top_00/g3 adder_top_00/g3bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1142 adder_top_00/g3 adder_top_00/g3bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1143 adder_top_00/dff_40/a_16_0# A0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1144 adder_top_00/a0_dff adder_top_00/dff_40/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1145 adder_top_00/dff_40/a_16_n67# adder_top_00/phibar adder_top_00/dff_40/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1146 gnd adder_top_00/phibar adder_top_00/dff_40/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1147 adder_top_00/dff_40/a_66_0# adder_top_00/phibar adder_top_00/dff_40/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1148 adder_top_00/a0_dff adder_top_00/dff_40/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1149 adder_top_00/dff_40/a_45_n69# adder_top_00/dff_40/a_16_n67# adder_top_00/dff_40/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1150 adder_top_00/dff_40/a_66_n69# adder_top_00/dff_40/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1151 vdd adder_top_00/phibar adder_top_00/dff_40/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1152 adder_top_00/dff_40/a_16_n67# A0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1153 adder_top_00/dff_40/a_66_0# adder_top_00/dff_40/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1154 adder_top_00/s0_in adder_top_00/xor_90/a_21_n18# adder_top_00/c0_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0.5994p ps=4.32u
M1155 adder_top_00/s0_in adder_top_00/c0_dff adder_top_00/p0 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1156 adder_top_00/xor_90/a_21_n18# adder_top_00/p0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1157 adder_top_00/c0_dff adder_top_00/p0 adder_top_00/s0_in vdd CMOSP W=0.99u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1158 adder_top_00/xor_90/a_21_n18# adder_top_00/p0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1159 adder_top_00/s0_in adder_top_00/c0_dff adder_top_00/xor_90/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1160 adder_top_00/dff_41/a_16_0# B0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1161 adder_top_00/b0_dff adder_top_00/dff_41/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1162 adder_top_00/dff_41/a_16_n67# adder_top_00/phibar adder_top_00/dff_41/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1163 gnd adder_top_00/phibar adder_top_00/dff_41/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1164 adder_top_00/dff_41/a_66_0# adder_top_00/phibar adder_top_00/dff_41/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1165 adder_top_00/b0_dff adder_top_00/dff_41/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1166 adder_top_00/dff_41/a_45_n69# adder_top_00/dff_41/a_16_n67# adder_top_00/dff_41/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1167 adder_top_00/dff_41/a_66_n69# adder_top_00/dff_41/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1168 vdd adder_top_00/phibar adder_top_00/dff_41/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1169 adder_top_00/dff_41/a_16_n67# B0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1170 adder_top_00/dff_41/a_66_0# adder_top_00/dff_41/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1171 adder_top_00/s1_in adder_top_00/xor_91/a_21_n18# adder_top_00/c1 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1172 adder_top_00/s1_in adder_top_00/c1 adder_top_00/p1 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1173 adder_top_00/xor_91/a_21_n18# adder_top_00/p1 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1174 adder_top_00/c1 adder_top_00/p1 adder_top_00/s1_in vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1175 adder_top_00/xor_91/a_21_n18# adder_top_00/p1 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1176 adder_top_00/s1_in adder_top_00/c1 adder_top_00/xor_91/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1177 adder_top_00/g0bar adder_top_00/a0_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1178 vdd adder_top_00/b0_dff adder_top_00/g0bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1179 gnd adder_top_00/b0_dff adder_top_00/nand2_50/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1180 adder_top_00/nand2_50/a_16_n44# adder_top_00/a0_dff adder_top_00/g0bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1181 adder_top_00/dff_42/a_16_0# A1 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1182 adder_top_00/a1_dff adder_top_00/dff_42/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1183 adder_top_00/dff_42/a_16_n67# adder_top_00/phibar adder_top_00/dff_42/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1184 gnd adder_top_00/phibar adder_top_00/dff_42/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1185 adder_top_00/dff_42/a_66_0# adder_top_00/phibar adder_top_00/dff_42/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1186 adder_top_00/a1_dff adder_top_00/dff_42/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1187 adder_top_00/dff_42/a_45_n69# adder_top_00/dff_42/a_16_n67# adder_top_00/dff_42/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1188 adder_top_00/dff_42/a_66_n69# adder_top_00/dff_42/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1189 vdd adder_top_00/phibar adder_top_00/dff_42/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1190 adder_top_00/dff_42/a_16_n67# A1 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1191 adder_top_00/dff_42/a_66_0# adder_top_00/dff_42/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1192 adder_top_00/s2_in adder_top_00/xor_92/a_21_n18# adder_top_00/c2 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1193 adder_top_00/s2_in adder_top_00/c2 adder_top_00/p2 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1194 adder_top_00/xor_92/a_21_n18# adder_top_00/p2 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1195 adder_top_00/c2 adder_top_00/p2 adder_top_00/s2_in vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1196 adder_top_00/xor_92/a_21_n18# adder_top_00/p2 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1197 adder_top_00/s2_in adder_top_00/c2 adder_top_00/xor_92/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1198 adder_top_00/g1bar adder_top_00/a1_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1199 vdd adder_top_00/b1_dff adder_top_00/g1bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1200 gnd adder_top_00/b1_dff adder_top_00/nand2_52/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1201 adder_top_00/nand2_52/a_16_n44# adder_top_00/a1_dff adder_top_00/g1bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1202 adder_top_00/phi_1 clk vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1203 adder_top_00/phi_1 clk gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1204 adder_top_00/dff_43/a_16_0# B1 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1205 adder_top_00/b1_dff adder_top_00/dff_43/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1206 adder_top_00/dff_43/a_16_n67# adder_top_00/phibar adder_top_00/dff_43/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1207 gnd adder_top_00/phibar adder_top_00/dff_43/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1208 adder_top_00/dff_43/a_66_0# adder_top_00/phibar adder_top_00/dff_43/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1209 adder_top_00/b1_dff adder_top_00/dff_43/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1210 adder_top_00/dff_43/a_45_n69# adder_top_00/dff_43/a_16_n67# adder_top_00/dff_43/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1211 adder_top_00/dff_43/a_66_n69# adder_top_00/dff_43/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1212 vdd adder_top_00/phibar adder_top_00/dff_43/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1213 adder_top_00/dff_43/a_16_n67# B1 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1214 adder_top_00/dff_43/a_66_0# adder_top_00/dff_43/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1215 adder_top_00/s3_in adder_top_00/xor_93/a_21_n18# adder_top_00/c3 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1216 adder_top_00/s3_in adder_top_00/c3 adder_top_00/p3 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1217 adder_top_00/xor_93/a_21_n18# adder_top_00/p3 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1218 adder_top_00/c3 adder_top_00/p3 adder_top_00/s3_in vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1219 adder_top_00/xor_93/a_21_n18# adder_top_00/p3 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1220 adder_top_00/s3_in adder_top_00/c3 adder_top_00/xor_93/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1221 adder_top_00/phibar_1 clk vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1222 adder_top_00/phibar_1 clk gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1223 adder_top_00/dff_44/a_16_0# A2 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1224 adder_top_00/a2_dff adder_top_00/dff_44/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1225 adder_top_00/dff_44/a_16_n67# adder_top_00/phibar adder_top_00/dff_44/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1226 gnd adder_top_00/phibar adder_top_00/dff_44/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1227 adder_top_00/dff_44/a_66_0# adder_top_00/phibar adder_top_00/dff_44/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1228 adder_top_00/a2_dff adder_top_00/dff_44/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1229 adder_top_00/dff_44/a_45_n69# adder_top_00/dff_44/a_16_n67# adder_top_00/dff_44/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1230 adder_top_00/dff_44/a_66_n69# adder_top_00/dff_44/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1231 vdd adder_top_00/phibar adder_top_00/dff_44/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1232 adder_top_00/dff_44/a_16_n67# A2 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1233 adder_top_00/dff_44/a_66_0# adder_top_00/dff_44/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1234 adder_top_00/dff_45/a_16_0# B2 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1235 adder_top_00/b2_dff adder_top_00/dff_45/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1236 adder_top_00/dff_45/a_16_n67# adder_top_00/phibar adder_top_00/dff_45/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1237 gnd adder_top_00/phibar adder_top_00/dff_45/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1238 adder_top_00/dff_45/a_66_0# adder_top_00/phibar adder_top_00/dff_45/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1239 adder_top_00/b2_dff adder_top_00/dff_45/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1240 adder_top_00/dff_45/a_45_n69# adder_top_00/dff_45/a_16_n67# adder_top_00/dff_45/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1241 adder_top_00/dff_45/a_66_n69# adder_top_00/dff_45/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1242 vdd adder_top_00/phibar adder_top_00/dff_45/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1243 adder_top_00/dff_45/a_16_n67# B2 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1244 adder_top_00/dff_45/a_66_0# adder_top_00/dff_45/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1245 adder_top_00/g2bar adder_top_00/a2_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1246 vdd adder_top_00/b2_dff adder_top_00/g2bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1247 gnd adder_top_00/b2_dff adder_top_00/nand2_54/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1248 adder_top_00/nand2_54/a_16_n44# adder_top_00/a2_dff adder_top_00/g2bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1249 adder_top_00/carry_c1_70/p2_1_10/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1250 adder_top_00/carry_c1_70/p2_1_10/out adder_top_00/carry_c1_70/n1_3_00/out adder_top_00/carry_c1_70/p2_1_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1251 adder_top_00/carry_c1_70/p2_1_10/out adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2673p pd=2.16u as=0p ps=0u
M1252 adder_top_00/carry_c1_70/n1_3_00/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1253 adder_top_00/carry_c1_70/n1_3_00/a_25_n53# adder_top_00/c0_dff adder_top_00/carry_c1_70/n1_3_00/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1254 adder_top_00/carry_c1_70/n1_3_00/a_16_n53# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1255 adder_top_00/carry_c1_70/n1_3_00/out adder_top_00/p0 adder_top_00/carry_c1_70/n1_3_00/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1256 adder_top_00/c1bar adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1257 adder_top_00/c1bar adder_top_00/carry_c1_70/p2_1_10/out adder_top_00/carry_c1_70/n3_2_20/a_16_n62# Gnd CMOSN W=0.72u L=0.18u ad=0.5832p pd=3.06u as=0.972p ps=5.58u
M1258 adder_top_00/carry_c1_70/n3_2_20/a_16_n62# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1259 adder_top_00/carry_c1_70/n3_2_20/a_16_n62# adder_top_00/g0 adder_top_00/c1bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1260 adder_top_00/dff_46/a_16_0# A3 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1261 adder_top_00/a3_dff adder_top_00/dff_46/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1262 adder_top_00/dff_46/a_16_n67# adder_top_00/phibar adder_top_00/dff_46/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1263 gnd adder_top_00/phibar adder_top_00/dff_46/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1264 adder_top_00/dff_46/a_66_0# adder_top_00/phibar adder_top_00/dff_46/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1265 adder_top_00/a3_dff adder_top_00/dff_46/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1266 adder_top_00/dff_46/a_45_n69# adder_top_00/dff_46/a_16_n67# adder_top_00/dff_46/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1267 adder_top_00/dff_46/a_66_n69# adder_top_00/dff_46/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1268 vdd adder_top_00/phibar adder_top_00/dff_46/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1269 adder_top_00/dff_46/a_16_n67# A3 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1270 adder_top_00/dff_46/a_66_0# adder_top_00/dff_46/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1271 adder_top_00/p0 adder_top_00/xor_51/a_21_n18# adder_top_00/b0_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1272 adder_top_00/p0 adder_top_00/b0_dff adder_top_00/a0_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1273 adder_top_00/xor_51/a_21_n18# adder_top_00/a0_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1274 adder_top_00/b0_dff adder_top_00/a0_dff adder_top_00/p0 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1275 adder_top_00/xor_51/a_21_n18# adder_top_00/a0_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1276 adder_top_00/p0 adder_top_00/b0_dff adder_top_00/xor_51/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1277 adder_top_00/phi_3 adder_top_00/phi_2 vdd vdd CMOSP W=1.89u L=0.18u ad=1.191p pd=5.04u as=0p ps=0u
M1278 adder_top_00/phi_3 adder_top_00/phi_2 gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5022p pd=2.88u as=0p ps=0u
M1279 vdd adder_top_00/phi_2 adder_top_00/phi_3 vdd CMOSP W=1.89u L=0.18u ad=0p pd=0u as=0p ps=0u
M1280 gnd adder_top_00/phi_2 adder_top_00/phi_3 Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1281 adder_top_00/dff_47/a_16_0# B3 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1282 adder_top_00/b3_dff adder_top_00/dff_47/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1283 adder_top_00/dff_47/a_16_n67# adder_top_00/phibar adder_top_00/dff_47/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1284 gnd adder_top_00/phibar adder_top_00/dff_47/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1285 adder_top_00/dff_47/a_66_0# adder_top_00/phibar adder_top_00/dff_47/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1286 adder_top_00/b3_dff adder_top_00/dff_47/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1287 adder_top_00/dff_47/a_45_n69# adder_top_00/dff_47/a_16_n67# adder_top_00/dff_47/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1288 adder_top_00/dff_47/a_66_n69# adder_top_00/dff_47/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1289 vdd adder_top_00/phibar adder_top_00/dff_47/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1290 adder_top_00/dff_47/a_16_n67# B3 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1291 adder_top_00/dff_47/a_66_0# adder_top_00/dff_47/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1292 adder_top_00/p1 adder_top_00/xor_53/a_21_n18# adder_top_00/b1_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1293 adder_top_00/p1 adder_top_00/b1_dff adder_top_00/a1_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1294 adder_top_00/xor_53/a_21_n18# adder_top_00/a1_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1295 adder_top_00/b1_dff adder_top_00/a1_dff adder_top_00/p1 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1296 adder_top_00/xor_53/a_21_n18# adder_top_00/a1_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1297 adder_top_00/p1 adder_top_00/b1_dff adder_top_00/xor_53/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1298 adder_top_00/g3bar adder_top_00/a3_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1299 vdd adder_top_00/b3_dff adder_top_00/g3bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1300 gnd adder_top_00/b3_dff adder_top_00/nand2_56/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1301 adder_top_00/nand2_56/a_16_n44# adder_top_00/a3_dff adder_top_00/g3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1302 adder_top_00/dff_48/a_16_0# C0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1303 adder_top_00/c0_dff adder_top_00/dff_48/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0p pd=0u as=0p ps=0u
M1304 adder_top_00/dff_48/a_16_n67# adder_top_00/phibar adder_top_00/dff_48/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1305 gnd adder_top_00/phibar adder_top_00/dff_48/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1306 adder_top_00/dff_48/a_66_0# adder_top_00/phibar adder_top_00/dff_48/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1307 adder_top_00/c0_dff adder_top_00/dff_48/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0p pd=0u as=0p ps=0u
M1308 adder_top_00/dff_48/a_45_n69# adder_top_00/dff_48/a_16_n67# adder_top_00/dff_48/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1309 adder_top_00/dff_48/a_66_n69# adder_top_00/dff_48/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1310 vdd adder_top_00/phibar adder_top_00/dff_48/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1311 adder_top_00/dff_48/a_16_n67# C0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1312 adder_top_00/dff_48/a_66_0# adder_top_00/dff_48/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1313 adder_top_00/p2 adder_top_00/xor_55/a_21_n18# adder_top_00/b2_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1314 adder_top_00/p2 adder_top_00/b2_dff adder_top_00/a2_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1315 adder_top_00/xor_55/a_21_n18# adder_top_00/a2_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1316 adder_top_00/b2_dff adder_top_00/a2_dff adder_top_00/p2 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1317 adder_top_00/xor_55/a_21_n18# adder_top_00/a2_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1318 adder_top_00/p2 adder_top_00/b2_dff adder_top_00/xor_55/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1319 adder_top_00/carry_c4_73/n1_2_00/a_16_n42# adder_top_00/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1320 adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1321 adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/p3 adder_top_00/carry_c4_73/n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1322 adder_top_00/carry_c4_73/n1_3_02/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1323 adder_top_00/carry_c4_73/n1_3_02/a_25_n53# adder_top_00/p3 adder_top_00/carry_c4_73/n1_3_02/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1324 adder_top_00/carry_c4_73/n1_3_02/a_16_n53# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1325 adder_top_00/carry_c4_73/n1_3_02/out adder_top_00/p2 adder_top_00/carry_c4_73/n1_3_02/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1326 adder_top_00/carry_c4_73/n1_3_03/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1327 adder_top_00/carry_c4_73/n1_3_03/a_25_n53# adder_top_00/c0_dff adder_top_00/carry_c4_73/n1_3_03/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1328 adder_top_00/carry_c4_73/n1_3_03/a_16_n53# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1329 adder_top_00/carry_c4_73/n1_3_03/out adder_top_00/p0 adder_top_00/carry_c4_73/n1_3_03/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1330 adder_top_00/c4bar adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1331 adder_top_00/c4bar adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=1.037p pd=5.76u as=1.102p ps=5.94u
M1332 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# adder_top_00/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1333 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# adder_top_00/carry_c4_73/n3_3_20/in_2 adder_top_00/c4bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1334 adder_top_00/c4bar adder_top_00/g3 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1335 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1336 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/p1 adder_top_00/carry_c4_73/n1_4_01/a_32_n64# Gnd CMOSN W=0.9u L=0.18u ad=0.567p pd=3.06u as=0.486p ps=2.88u
M1337 adder_top_00/carry_c4_73/n1_4_01/a_32_n64# adder_top_00/p2 adder_top_00/carry_c4_73/n1_4_01/a_25_n64# Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1338 adder_top_00/carry_c4_73/n1_4_01/a_25_n64# adder_top_00/p3 adder_top_00/carry_c4_73/n1_4_01/a_16_n64# Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0.567p ps=3.06u
M1339 adder_top_00/carry_c4_73/n1_4_01/a_16_n64# adder_top_00/phi gnd Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1340 adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=1.053p pd=5.94u as=0p ps=0u
M1341 adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/carry_c4_73/p2_2x2_10/a_34_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1342 adder_top_00/carry_c4_73/p2_2x2_10/a_50_0# adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1343 adder_top_00/carry_c4_73/p2_2x2_10/a_34_0# adder_top_00/g2bar adder_top_00/carry_c4_73/n3_3_20/in_1 vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.972p ps=5.76u
M1344 adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/g0bar adder_top_00/carry_c4_73/p2_2x2_10/a_50_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1345 adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1346 adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# adder_top_00/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=1.053p pd=5.94u as=0p ps=0u
M1347 adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# adder_top_00/carry_c4_73/n1_3_02/out adder_top_00/carry_c4_73/p2_2x2_11/a_34_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1348 adder_top_00/carry_c4_73/p2_2x2_11/a_50_0# adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1349 adder_top_00/carry_c4_73/p2_2x2_11/a_34_0# adder_top_00/g1bar adder_top_00/carry_c4_73/n3_3_20/in_2 vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.972p ps=5.76u
M1350 adder_top_00/carry_c4_73/n3_3_20/in_2 adder_top_00/carry_c4_73/n1_3_03/out adder_top_00/carry_c4_73/p2_2x2_11/a_50_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1351 adder_top_00/carry_c4_73/n3_3_20/in_2 adder_top_00/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1352 adder_top_00/p3 adder_top_00/xor_57/a_21_n18# adder_top_00/b3_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1353 adder_top_00/p3 adder_top_00/b3_dff adder_top_00/a3_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1354 adder_top_00/xor_57/a_21_n18# adder_top_00/a3_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1355 adder_top_00/b3_dff adder_top_00/a3_dff adder_top_00/p3 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1356 adder_top_00/xor_57/a_21_n18# adder_top_00/a3_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1357 adder_top_00/p3 adder_top_00/b3_dff adder_top_00/xor_57/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1358 adder_top_01/phi adder_top_01/phi_3 vdd vdd CMOSP W=2.7u L=0.18u ad=3.159p pd=13.14u as=0p ps=0u
M1359 adder_top_01/phi adder_top_01/phi_3 gnd Gnd CMOSN W=1.08u L=0.18u ad=1.264p pd=6.66u as=0p ps=0u
M1360 gnd adder_top_01/phi_3 adder_top_01/phi Gnd CMOSN W=1.08u L=0.18u ad=0p pd=0u as=0p ps=0u
M1361 adder_top_01/phi adder_top_01/phi_3 gnd Gnd CMOSN W=1.08u L=0.18u ad=0p pd=0u as=0p ps=0u
M1362 vdd adder_top_01/phi_3 adder_top_01/phi vdd CMOSP W=2.7u L=0.18u ad=0p pd=0u as=0p ps=0u
M1363 adder_top_01/phi adder_top_01/phi_3 vdd vdd CMOSP W=2.7u L=0.18u ad=0p pd=0u as=0p ps=0u
M1364 adder_top_01/carry_c2_71/n1_2_00/a_16_n42# adder_top_01/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1365 adder_top_01/carry_c2_71/n1_2_00/out adder_top_01/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1366 adder_top_01/carry_c2_71/n1_2_00/out adder_top_01/p1 adder_top_01/carry_c2_71/n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1367 adder_top_01/carry_c2_71/n1_2_02/a_16_n42# adder_top_01/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1368 adder_top_01/carry_c2_71/n1_2_02/out adder_top_01/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1369 adder_top_01/carry_c2_71/n1_2_02/out adder_top_01/c0_dff adder_top_01/carry_c2_71/n1_2_02/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1370 adder_top_01/carry_c2_71/n1_3_01/out adder_top_01/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1371 adder_top_01/carry_c2_71/n1_3_01/a_25_n53# adder_top_01/p0 adder_top_01/carry_c2_71/n1_3_01/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1372 adder_top_01/carry_c2_71/n1_3_01/a_16_n53# adder_top_01/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1373 adder_top_01/carry_c2_71/n1_3_01/out adder_top_01/p1 adder_top_01/carry_c2_71/n1_3_01/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1374 adder_top_01/carry_c2_71/p2_2_10/a_16_0# adder_top_01/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1375 adder_top_01/carry_c2_71/p2_2_10/a_24_0# adder_top_01/carry_c2_71/n1_2_00/out adder_top_01/carry_c2_71/p2_2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1376 adder_top_01/carry_c2_71/p2_2_10/out adder_top_01/g0bar adder_top_01/carry_c2_71/p2_2_10/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1377 adder_top_01/carry_c2_71/p2_2_10/out adder_top_01/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1378 adder_top_01/carry_c2_71/p2_2_11/a_16_0# adder_top_01/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1379 adder_top_01/carry_c2_71/p2_2_11/a_24_0# adder_top_01/carry_c2_71/n1_3_01/out adder_top_01/carry_c2_71/p2_2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1380 adder_top_01/carry_c2_71/p2_2_11/out adder_top_01/carry_c2_71/n1_2_02/out adder_top_01/carry_c2_71/p2_2_11/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1381 adder_top_01/carry_c2_71/p2_2_11/out adder_top_01/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1382 adder_top_01/c2bar adder_top_01/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1383 adder_top_01/c2bar adder_top_01/g1 adder_top_01/carry_c2_71/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=1.037p pd=5.76u as=1.102p ps=5.94u
M1384 adder_top_01/carry_c2_71/n3_3_20/a_16_n71# adder_top_01/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1385 adder_top_01/carry_c2_71/n3_3_20/a_16_n71# adder_top_01/carry_c2_71/p2_2_10/out adder_top_01/c2bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1386 adder_top_01/c2bar adder_top_01/carry_c2_71/p2_2_11/out adder_top_01/carry_c2_71/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1387 adder_top_01/phi_2 adder_top_01/phi_1 vdd vdd CMOSP W=1.8u L=0.18u ad=0.972p pd=4.68u as=0p ps=0u
M1388 adder_top_01/phi_2 adder_top_01/phi_1 gnd Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1389 adder_top_01/dff_100/a_16_0# adder_top_01/s0_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1390 S4 adder_top_01/dff_100/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1391 adder_top_01/dff_100/a_16_n67# adder_top_01/phibar adder_top_01/dff_100/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1392 gnd adder_top_01/phibar adder_top_01/dff_100/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1393 adder_top_01/dff_100/a_66_0# adder_top_01/phibar adder_top_01/dff_100/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1394 S4 adder_top_01/dff_100/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1395 adder_top_01/dff_100/a_45_n69# adder_top_01/dff_100/a_16_n67# adder_top_01/dff_100/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1396 adder_top_01/dff_100/a_66_n69# adder_top_01/dff_100/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1397 vdd adder_top_01/phibar adder_top_01/dff_100/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1398 adder_top_01/dff_100/a_16_n67# adder_top_01/s0_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1399 adder_top_01/dff_100/a_66_0# adder_top_01/dff_100/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1400 adder_top_01/dff_101/a_16_0# adder_top_01/s1_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1401 S5 adder_top_01/dff_101/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1402 adder_top_01/dff_101/a_16_n67# adder_top_01/phibar adder_top_01/dff_101/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1403 gnd adder_top_01/phibar adder_top_01/dff_101/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1404 adder_top_01/dff_101/a_66_0# adder_top_01/phibar adder_top_01/dff_101/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1405 S5 adder_top_01/dff_101/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1406 adder_top_01/dff_101/a_45_n69# adder_top_01/dff_101/a_16_n67# adder_top_01/dff_101/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1407 adder_top_01/dff_101/a_66_n69# adder_top_01/dff_101/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1408 vdd adder_top_01/phibar adder_top_01/dff_101/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1409 adder_top_01/dff_101/a_16_n67# adder_top_01/s1_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1410 adder_top_01/dff_101/a_66_0# adder_top_01/dff_101/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1411 adder_top_01/dff_102/a_16_0# adder_top_01/s2_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1412 S6 adder_top_01/dff_102/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1413 adder_top_01/dff_102/a_16_n67# adder_top_01/phibar adder_top_01/dff_102/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1414 gnd adder_top_01/phibar adder_top_01/dff_102/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1415 adder_top_01/dff_102/a_66_0# adder_top_01/phibar adder_top_01/dff_102/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1416 S6 adder_top_01/dff_102/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1417 adder_top_01/dff_102/a_45_n69# adder_top_01/dff_102/a_16_n67# adder_top_01/dff_102/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1418 adder_top_01/dff_102/a_66_n69# adder_top_01/dff_102/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1419 vdd adder_top_01/phibar adder_top_01/dff_102/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1420 adder_top_01/dff_102/a_16_n67# adder_top_01/s2_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1421 adder_top_01/dff_102/a_66_0# adder_top_01/dff_102/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1422 adder_top_01/phibar_2 adder_top_01/phibar_1 vdd vdd CMOSP W=1.44u L=0.18u ad=0.9072p pd=4.14u as=0p ps=0u
M1423 vdd adder_top_01/phibar_1 adder_top_01/phibar_2 vdd CMOSP W=1.44u L=0.18u ad=0p pd=0u as=0p ps=0u
M1424 adder_top_01/phibar_2 adder_top_01/phibar_1 gnd Gnd CMOSN W=0.63u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1425 gnd adder_top_01/phibar_1 adder_top_01/phibar_2 Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1426 adder_top_01/dff_104/a_16_0# adder_top_01/c4_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1427 C8 adder_top_01/dff_104/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1428 adder_top_01/dff_104/a_16_n67# adder_top_01/phibar adder_top_01/dff_104/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1429 gnd adder_top_01/phibar adder_top_01/dff_104/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1430 adder_top_01/dff_104/a_66_0# adder_top_01/phibar adder_top_01/dff_104/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1431 C8 adder_top_01/dff_104/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1432 adder_top_01/dff_104/a_45_n69# adder_top_01/dff_104/a_16_n67# adder_top_01/dff_104/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1433 adder_top_01/dff_104/a_66_n69# adder_top_01/dff_104/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1434 vdd adder_top_01/phibar adder_top_01/dff_104/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1435 adder_top_01/dff_104/a_16_n67# adder_top_01/c4_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1436 adder_top_01/dff_104/a_66_0# adder_top_01/dff_104/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1437 adder_top_01/dff_103/a_16_0# adder_top_01/s3_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1438 S7 adder_top_01/dff_103/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1439 adder_top_01/dff_103/a_16_n67# adder_top_01/phibar adder_top_01/dff_103/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1440 gnd adder_top_01/phibar adder_top_01/dff_103/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1441 adder_top_01/dff_103/a_66_0# adder_top_01/phibar adder_top_01/dff_103/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1442 S7 adder_top_01/dff_103/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1443 adder_top_01/dff_103/a_45_n69# adder_top_01/dff_103/a_16_n67# adder_top_01/dff_103/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1444 adder_top_01/dff_103/a_66_n69# adder_top_01/dff_103/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1445 vdd adder_top_01/phibar adder_top_01/dff_103/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1446 adder_top_01/dff_103/a_16_n67# adder_top_01/s3_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1447 adder_top_01/dff_103/a_66_0# adder_top_01/dff_103/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1448 gnd adder_top_01/phibar_2 adder_top_01/phibar Gnd CMOSN W=1.08u L=0.18u ad=0p pd=0u as=1.296p ps=6.66u
M1449 adder_top_01/phibar adder_top_01/phibar_2 vdd vdd CMOSP W=2.52u L=0.18u ad=3.175p pd=12.6u as=0p ps=0u
M1450 vdd adder_top_01/phibar_2 adder_top_01/phibar vdd CMOSP W=2.52u L=0.18u ad=0p pd=0u as=0p ps=0u
M1451 adder_top_01/phibar adder_top_01/phibar_2 gnd Gnd CMOSN W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1452 gnd adder_top_01/phibar_2 adder_top_01/phibar Gnd CMOSN W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1453 adder_top_01/phibar adder_top_01/phibar_2 gnd Gnd CMOSN W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1454 adder_top_01/phibar adder_top_01/phibar_2 vdd vdd CMOSP W=2.52u L=0.18u ad=0p pd=0u as=0p ps=0u
M1455 vdd adder_top_01/phibar_2 adder_top_01/phibar vdd CMOSP W=2.52u L=0.18u ad=0p pd=0u as=0p ps=0u
M1456 adder_top_01/c1 adder_top_01/c1bar vdd vdd CMOSP W=1.8u L=0.18u ad=1.417p pd=7.56u as=0p ps=0u
M1457 adder_top_01/c1 adder_top_01/c1bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.5508p pd=4.14u as=0p ps=0u
M1458 adder_top_01/c2 adder_top_01/c2bar vdd vdd CMOSP W=1.8u L=0.18u ad=1.417p pd=7.56u as=0p ps=0u
M1459 adder_top_01/c2 adder_top_01/c2bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.5508p pd=4.14u as=0p ps=0u
M1460 adder_top_01/c3 adder_top_01/c3bar vdd vdd CMOSP W=1.8u L=0.18u ad=1.417p pd=7.56u as=0p ps=0u
M1461 adder_top_01/c3 adder_top_01/c3bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.5508p pd=4.14u as=0p ps=0u
M1462 adder_top_01/c4_in adder_top_01/c4bar vdd vdd CMOSP W=1.8u L=0.18u ad=0.972p pd=4.68u as=0p ps=0u
M1463 adder_top_01/c4_in adder_top_01/c4bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1464 adder_top_01/carry_c3_72/n1_2_00/a_16_n42# adder_top_01/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1465 adder_top_01/carry_c3_72/n1_2_00/out adder_top_01/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1466 adder_top_01/carry_c3_72/n1_2_00/out adder_top_01/p2 adder_top_01/carry_c3_72/n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1467 adder_top_01/c3bar adder_top_01/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1468 adder_top_01/c3bar adder_top_01/carry_c3_72/p2_2_11/out adder_top_01/carry_c3_72/n3_4_20/a_16_n80# Gnd CMOSN W=0.72u L=0.18u ad=1.166p pd=6.12u as=1.555p ps=8.64u
M1469 adder_top_01/c3bar adder_top_01/g2 adder_top_01/carry_c3_72/n3_4_20/a_16_n80# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1470 adder_top_01/carry_c3_72/n3_4_20/a_16_n80# adder_top_01/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1471 adder_top_01/carry_c3_72/n3_4_20/a_16_n80# adder_top_01/carry_c3_72/p2_2_12/out adder_top_01/c3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1472 adder_top_01/carry_c3_72/n3_4_20/a_16_n80# adder_top_01/carry_c3_72/p2_2_10/out adder_top_01/c3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1473 adder_top_01/carry_c3_72/n1_3_01/out adder_top_01/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1474 adder_top_01/carry_c3_72/n1_3_01/a_25_n53# adder_top_01/p2 adder_top_01/carry_c3_72/n1_3_01/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1475 adder_top_01/carry_c3_72/n1_3_01/a_16_n53# adder_top_01/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1476 adder_top_01/carry_c3_72/n1_3_01/out adder_top_01/p1 adder_top_01/carry_c3_72/n1_3_01/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1477 adder_top_01/carry_c3_72/n1_3_02/out adder_top_01/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1478 adder_top_01/carry_c3_72/n1_3_02/a_25_n53# adder_top_01/c0_dff adder_top_01/carry_c3_72/n1_3_02/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1479 adder_top_01/carry_c3_72/n1_3_02/a_16_n53# adder_top_01/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1480 adder_top_01/carry_c3_72/n1_3_02/out adder_top_01/p0 adder_top_01/carry_c3_72/n1_3_02/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1481 adder_top_01/carry_c3_72/p2_2_10/a_16_0# adder_top_01/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1482 adder_top_01/carry_c3_72/p2_2_10/a_24_0# adder_top_01/carry_c3_72/n1_2_00/out adder_top_01/carry_c3_72/p2_2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1483 adder_top_01/carry_c3_72/p2_2_10/out adder_top_01/g1bar adder_top_01/carry_c3_72/p2_2_10/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1484 adder_top_01/carry_c3_72/p2_2_10/out adder_top_01/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1485 adder_top_01/carry_c3_72/p2_2_11/a_16_0# adder_top_01/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1486 adder_top_01/carry_c3_72/p2_2_11/a_24_0# adder_top_01/carry_c3_72/n1_3_01/out adder_top_01/carry_c3_72/p2_2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1487 adder_top_01/carry_c3_72/p2_2_11/out adder_top_01/g0bar adder_top_01/carry_c3_72/p2_2_11/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1488 adder_top_01/carry_c3_72/p2_2_11/out adder_top_01/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1489 adder_top_01/carry_c3_72/p2_2_12/a_16_0# adder_top_01/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1490 adder_top_01/carry_c3_72/p2_2_12/a_24_0# adder_top_01/carry_c3_72/n1_3_02/out adder_top_01/carry_c3_72/p2_2_12/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1491 adder_top_01/carry_c3_72/p2_2_12/out adder_top_01/carry_c3_72/n1_3_01/out adder_top_01/carry_c3_72/p2_2_12/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1492 adder_top_01/carry_c3_72/p2_2_12/out adder_top_01/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1493 adder_top_01/g0 adder_top_01/g0bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1494 adder_top_01/g0 adder_top_01/g0bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1495 adder_top_01/g2 adder_top_01/g2bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1496 adder_top_01/g2 adder_top_01/g2bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1497 adder_top_01/g1 adder_top_01/g1bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1498 adder_top_01/g1 adder_top_01/g1bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1499 adder_top_01/g3 adder_top_01/g3bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1500 adder_top_01/g3 adder_top_01/g3bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1501 adder_top_01/dff_40/a_16_0# A4 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1502 adder_top_01/a0_dff adder_top_01/dff_40/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1503 adder_top_01/dff_40/a_16_n67# adder_top_01/phibar adder_top_01/dff_40/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1504 gnd adder_top_01/phibar adder_top_01/dff_40/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1505 adder_top_01/dff_40/a_66_0# adder_top_01/phibar adder_top_01/dff_40/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1506 adder_top_01/a0_dff adder_top_01/dff_40/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1507 adder_top_01/dff_40/a_45_n69# adder_top_01/dff_40/a_16_n67# adder_top_01/dff_40/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1508 adder_top_01/dff_40/a_66_n69# adder_top_01/dff_40/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1509 vdd adder_top_01/phibar adder_top_01/dff_40/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1510 adder_top_01/dff_40/a_16_n67# A4 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1511 adder_top_01/dff_40/a_66_0# adder_top_01/dff_40/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1512 adder_top_01/s0_in adder_top_01/xor_90/a_21_n18# adder_top_01/c0_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0.5994p ps=4.32u
M1513 adder_top_01/s0_in adder_top_01/c0_dff adder_top_01/p0 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1514 adder_top_01/xor_90/a_21_n18# adder_top_01/p0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1515 adder_top_01/c0_dff adder_top_01/p0 adder_top_01/s0_in vdd CMOSP W=0.99u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1516 adder_top_01/xor_90/a_21_n18# adder_top_01/p0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1517 adder_top_01/s0_in adder_top_01/c0_dff adder_top_01/xor_90/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1518 adder_top_01/dff_41/a_16_0# B4 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1519 adder_top_01/b0_dff adder_top_01/dff_41/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1520 adder_top_01/dff_41/a_16_n67# adder_top_01/phibar adder_top_01/dff_41/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1521 gnd adder_top_01/phibar adder_top_01/dff_41/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1522 adder_top_01/dff_41/a_66_0# adder_top_01/phibar adder_top_01/dff_41/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1523 adder_top_01/b0_dff adder_top_01/dff_41/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1524 adder_top_01/dff_41/a_45_n69# adder_top_01/dff_41/a_16_n67# adder_top_01/dff_41/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1525 adder_top_01/dff_41/a_66_n69# adder_top_01/dff_41/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1526 vdd adder_top_01/phibar adder_top_01/dff_41/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1527 adder_top_01/dff_41/a_16_n67# B4 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1528 adder_top_01/dff_41/a_66_0# adder_top_01/dff_41/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1529 adder_top_01/s1_in adder_top_01/xor_91/a_21_n18# adder_top_01/c1 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1530 adder_top_01/s1_in adder_top_01/c1 adder_top_01/p1 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1531 adder_top_01/xor_91/a_21_n18# adder_top_01/p1 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1532 adder_top_01/c1 adder_top_01/p1 adder_top_01/s1_in vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1533 adder_top_01/xor_91/a_21_n18# adder_top_01/p1 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1534 adder_top_01/s1_in adder_top_01/c1 adder_top_01/xor_91/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1535 adder_top_01/g0bar adder_top_01/a0_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1536 vdd adder_top_01/b0_dff adder_top_01/g0bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1537 gnd adder_top_01/b0_dff adder_top_01/nand2_50/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1538 adder_top_01/nand2_50/a_16_n44# adder_top_01/a0_dff adder_top_01/g0bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1539 adder_top_01/dff_42/a_16_0# A5 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1540 adder_top_01/a1_dff adder_top_01/dff_42/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1541 adder_top_01/dff_42/a_16_n67# adder_top_01/phibar adder_top_01/dff_42/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1542 gnd adder_top_01/phibar adder_top_01/dff_42/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1543 adder_top_01/dff_42/a_66_0# adder_top_01/phibar adder_top_01/dff_42/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1544 adder_top_01/a1_dff adder_top_01/dff_42/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1545 adder_top_01/dff_42/a_45_n69# adder_top_01/dff_42/a_16_n67# adder_top_01/dff_42/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1546 adder_top_01/dff_42/a_66_n69# adder_top_01/dff_42/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1547 vdd adder_top_01/phibar adder_top_01/dff_42/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1548 adder_top_01/dff_42/a_16_n67# A5 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1549 adder_top_01/dff_42/a_66_0# adder_top_01/dff_42/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1550 adder_top_01/s2_in adder_top_01/xor_92/a_21_n18# adder_top_01/c2 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1551 adder_top_01/s2_in adder_top_01/c2 adder_top_01/p2 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1552 adder_top_01/xor_92/a_21_n18# adder_top_01/p2 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1553 adder_top_01/c2 adder_top_01/p2 adder_top_01/s2_in vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1554 adder_top_01/xor_92/a_21_n18# adder_top_01/p2 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1555 adder_top_01/s2_in adder_top_01/c2 adder_top_01/xor_92/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1556 adder_top_01/g1bar adder_top_01/a1_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1557 vdd adder_top_01/b1_dff adder_top_01/g1bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1558 gnd adder_top_01/b1_dff adder_top_01/nand2_52/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1559 adder_top_01/nand2_52/a_16_n44# adder_top_01/a1_dff adder_top_01/g1bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1560 adder_top_01/phi_1 clk vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1561 adder_top_01/phi_1 clk gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1562 adder_top_01/dff_43/a_16_0# B5 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1563 adder_top_01/b1_dff adder_top_01/dff_43/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1564 adder_top_01/dff_43/a_16_n67# adder_top_01/phibar adder_top_01/dff_43/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1565 gnd adder_top_01/phibar adder_top_01/dff_43/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1566 adder_top_01/dff_43/a_66_0# adder_top_01/phibar adder_top_01/dff_43/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1567 adder_top_01/b1_dff adder_top_01/dff_43/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1568 adder_top_01/dff_43/a_45_n69# adder_top_01/dff_43/a_16_n67# adder_top_01/dff_43/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1569 adder_top_01/dff_43/a_66_n69# adder_top_01/dff_43/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1570 vdd adder_top_01/phibar adder_top_01/dff_43/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1571 adder_top_01/dff_43/a_16_n67# B5 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1572 adder_top_01/dff_43/a_66_0# adder_top_01/dff_43/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1573 adder_top_01/s3_in adder_top_01/xor_93/a_21_n18# adder_top_01/c3 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1574 adder_top_01/s3_in adder_top_01/c3 adder_top_01/p3 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1575 adder_top_01/xor_93/a_21_n18# adder_top_01/p3 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1576 adder_top_01/c3 adder_top_01/p3 adder_top_01/s3_in vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1577 adder_top_01/xor_93/a_21_n18# adder_top_01/p3 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1578 adder_top_01/s3_in adder_top_01/c3 adder_top_01/xor_93/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1579 adder_top_01/phibar_1 clk vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1580 adder_top_01/phibar_1 clk gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1581 adder_top_01/dff_44/a_16_0# A6 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1582 adder_top_01/a2_dff adder_top_01/dff_44/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1583 adder_top_01/dff_44/a_16_n67# adder_top_01/phibar adder_top_01/dff_44/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1584 gnd adder_top_01/phibar adder_top_01/dff_44/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1585 adder_top_01/dff_44/a_66_0# adder_top_01/phibar adder_top_01/dff_44/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1586 adder_top_01/a2_dff adder_top_01/dff_44/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1587 adder_top_01/dff_44/a_45_n69# adder_top_01/dff_44/a_16_n67# adder_top_01/dff_44/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1588 adder_top_01/dff_44/a_66_n69# adder_top_01/dff_44/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1589 vdd adder_top_01/phibar adder_top_01/dff_44/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1590 adder_top_01/dff_44/a_16_n67# A6 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1591 adder_top_01/dff_44/a_66_0# adder_top_01/dff_44/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1592 adder_top_01/dff_45/a_16_0# B6 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1593 adder_top_01/b2_dff adder_top_01/dff_45/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1594 adder_top_01/dff_45/a_16_n67# adder_top_01/phibar adder_top_01/dff_45/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1595 gnd adder_top_01/phibar adder_top_01/dff_45/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1596 adder_top_01/dff_45/a_66_0# adder_top_01/phibar adder_top_01/dff_45/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1597 adder_top_01/b2_dff adder_top_01/dff_45/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1598 adder_top_01/dff_45/a_45_n69# adder_top_01/dff_45/a_16_n67# adder_top_01/dff_45/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1599 adder_top_01/dff_45/a_66_n69# adder_top_01/dff_45/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1600 vdd adder_top_01/phibar adder_top_01/dff_45/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1601 adder_top_01/dff_45/a_16_n67# B6 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1602 adder_top_01/dff_45/a_66_0# adder_top_01/dff_45/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1603 adder_top_01/g2bar adder_top_01/a2_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1604 vdd adder_top_01/b2_dff adder_top_01/g2bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1605 gnd adder_top_01/b2_dff adder_top_01/nand2_54/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1606 adder_top_01/nand2_54/a_16_n44# adder_top_01/a2_dff adder_top_01/g2bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1607 adder_top_01/carry_c1_70/p2_1_10/a_16_0# adder_top_01/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1608 adder_top_01/carry_c1_70/p2_1_10/out adder_top_01/carry_c1_70/n1_3_00/out adder_top_01/carry_c1_70/p2_1_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1609 adder_top_01/carry_c1_70/p2_1_10/out adder_top_01/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2673p pd=2.16u as=0p ps=0u
M1610 adder_top_01/carry_c1_70/n1_3_00/out adder_top_01/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1611 adder_top_01/carry_c1_70/n1_3_00/a_25_n53# adder_top_01/c0_dff adder_top_01/carry_c1_70/n1_3_00/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1612 adder_top_01/carry_c1_70/n1_3_00/a_16_n53# adder_top_01/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1613 adder_top_01/carry_c1_70/n1_3_00/out adder_top_01/p0 adder_top_01/carry_c1_70/n1_3_00/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1614 adder_top_01/c1bar adder_top_01/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1615 adder_top_01/c1bar adder_top_01/carry_c1_70/p2_1_10/out adder_top_01/carry_c1_70/n3_2_20/a_16_n62# Gnd CMOSN W=0.72u L=0.18u ad=0.5832p pd=3.06u as=0.972p ps=5.58u
M1616 adder_top_01/carry_c1_70/n3_2_20/a_16_n62# adder_top_01/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1617 adder_top_01/carry_c1_70/n3_2_20/a_16_n62# adder_top_01/g0 adder_top_01/c1bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1618 adder_top_01/dff_46/a_16_0# A7 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1619 adder_top_01/a3_dff adder_top_01/dff_46/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1620 adder_top_01/dff_46/a_16_n67# adder_top_01/phibar adder_top_01/dff_46/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1621 gnd adder_top_01/phibar adder_top_01/dff_46/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1622 adder_top_01/dff_46/a_66_0# adder_top_01/phibar adder_top_01/dff_46/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1623 adder_top_01/a3_dff adder_top_01/dff_46/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1624 adder_top_01/dff_46/a_45_n69# adder_top_01/dff_46/a_16_n67# adder_top_01/dff_46/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1625 adder_top_01/dff_46/a_66_n69# adder_top_01/dff_46/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1626 vdd adder_top_01/phibar adder_top_01/dff_46/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1627 adder_top_01/dff_46/a_16_n67# A7 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1628 adder_top_01/dff_46/a_66_0# adder_top_01/dff_46/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1629 adder_top_01/p0 adder_top_01/xor_51/a_21_n18# adder_top_01/b0_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1630 adder_top_01/p0 adder_top_01/b0_dff adder_top_01/a0_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1631 adder_top_01/xor_51/a_21_n18# adder_top_01/a0_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1632 adder_top_01/b0_dff adder_top_01/a0_dff adder_top_01/p0 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1633 adder_top_01/xor_51/a_21_n18# adder_top_01/a0_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1634 adder_top_01/p0 adder_top_01/b0_dff adder_top_01/xor_51/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1635 adder_top_01/phi_3 adder_top_01/phi_2 vdd vdd CMOSP W=1.89u L=0.18u ad=1.191p pd=5.04u as=0p ps=0u
M1636 adder_top_01/phi_3 adder_top_01/phi_2 gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5022p pd=2.88u as=0p ps=0u
M1637 vdd adder_top_01/phi_2 adder_top_01/phi_3 vdd CMOSP W=1.89u L=0.18u ad=0p pd=0u as=0p ps=0u
M1638 gnd adder_top_01/phi_2 adder_top_01/phi_3 Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1639 adder_top_01/dff_47/a_16_0# B7 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1640 adder_top_01/b3_dff adder_top_01/dff_47/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1641 adder_top_01/dff_47/a_16_n67# adder_top_01/phibar adder_top_01/dff_47/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1642 gnd adder_top_01/phibar adder_top_01/dff_47/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1643 adder_top_01/dff_47/a_66_0# adder_top_01/phibar adder_top_01/dff_47/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1644 adder_top_01/b3_dff adder_top_01/dff_47/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1645 adder_top_01/dff_47/a_45_n69# adder_top_01/dff_47/a_16_n67# adder_top_01/dff_47/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1646 adder_top_01/dff_47/a_66_n69# adder_top_01/dff_47/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1647 vdd adder_top_01/phibar adder_top_01/dff_47/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1648 adder_top_01/dff_47/a_16_n67# B7 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1649 adder_top_01/dff_47/a_66_0# adder_top_01/dff_47/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1650 adder_top_01/p1 adder_top_01/xor_53/a_21_n18# adder_top_01/b1_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1651 adder_top_01/p1 adder_top_01/b1_dff adder_top_01/a1_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1652 adder_top_01/xor_53/a_21_n18# adder_top_01/a1_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1653 adder_top_01/b1_dff adder_top_01/a1_dff adder_top_01/p1 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1654 adder_top_01/xor_53/a_21_n18# adder_top_01/a1_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1655 adder_top_01/p1 adder_top_01/b1_dff adder_top_01/xor_53/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1656 adder_top_01/g3bar adder_top_01/a3_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1657 vdd adder_top_01/b3_dff adder_top_01/g3bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1658 gnd adder_top_01/b3_dff adder_top_01/nand2_56/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1659 adder_top_01/nand2_56/a_16_n44# adder_top_01/a3_dff adder_top_01/g3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1660 adder_top_01/dff_48/a_16_0# C4_0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1661 adder_top_01/c0_dff adder_top_01/dff_48/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0p pd=0u as=0p ps=0u
M1662 adder_top_01/dff_48/a_16_n67# adder_top_01/phibar adder_top_01/dff_48/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1663 gnd adder_top_01/phibar adder_top_01/dff_48/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1664 adder_top_01/dff_48/a_66_0# adder_top_01/phibar adder_top_01/dff_48/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1665 adder_top_01/c0_dff adder_top_01/dff_48/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0p pd=0u as=0p ps=0u
M1666 adder_top_01/dff_48/a_45_n69# adder_top_01/dff_48/a_16_n67# adder_top_01/dff_48/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1667 adder_top_01/dff_48/a_66_n69# adder_top_01/dff_48/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1668 vdd adder_top_01/phibar adder_top_01/dff_48/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1669 adder_top_01/dff_48/a_16_n67# C4_0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1670 adder_top_01/dff_48/a_66_0# adder_top_01/dff_48/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1671 adder_top_01/p2 adder_top_01/xor_55/a_21_n18# adder_top_01/b2_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1672 adder_top_01/p2 adder_top_01/b2_dff adder_top_01/a2_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1673 adder_top_01/xor_55/a_21_n18# adder_top_01/a2_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1674 adder_top_01/b2_dff adder_top_01/a2_dff adder_top_01/p2 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1675 adder_top_01/xor_55/a_21_n18# adder_top_01/a2_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1676 adder_top_01/p2 adder_top_01/b2_dff adder_top_01/xor_55/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1677 adder_top_01/carry_c4_73/n1_2_00/a_16_n42# adder_top_01/phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1678 adder_top_01/carry_c4_73/n1_2_00/out adder_top_01/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1679 adder_top_01/carry_c4_73/n1_2_00/out adder_top_01/p3 adder_top_01/carry_c4_73/n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1680 adder_top_01/carry_c4_73/n1_3_02/out adder_top_01/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1681 adder_top_01/carry_c4_73/n1_3_02/a_25_n53# adder_top_01/p3 adder_top_01/carry_c4_73/n1_3_02/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1682 adder_top_01/carry_c4_73/n1_3_02/a_16_n53# adder_top_01/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1683 adder_top_01/carry_c4_73/n1_3_02/out adder_top_01/p2 adder_top_01/carry_c4_73/n1_3_02/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1684 adder_top_01/carry_c4_73/n1_3_03/out adder_top_01/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1685 adder_top_01/carry_c4_73/n1_3_03/a_25_n53# adder_top_01/c0_dff adder_top_01/carry_c4_73/n1_3_03/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1686 adder_top_01/carry_c4_73/n1_3_03/a_16_n53# adder_top_01/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1687 adder_top_01/carry_c4_73/n1_3_03/out adder_top_01/p0 adder_top_01/carry_c4_73/n1_3_03/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1688 adder_top_01/c4bar adder_top_01/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1689 adder_top_01/c4bar adder_top_01/carry_c4_73/n3_3_20/in_1 adder_top_01/carry_c4_73/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=1.037p pd=5.76u as=1.102p ps=5.94u
M1690 adder_top_01/carry_c4_73/n3_3_20/a_16_n71# adder_top_01/phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1691 adder_top_01/carry_c4_73/n3_3_20/a_16_n71# adder_top_01/carry_c4_73/n3_3_20/in_2 adder_top_01/c4bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1692 adder_top_01/c4bar adder_top_01/g3 adder_top_01/carry_c4_73/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1693 adder_top_01/carry_c4_73/n1_4_01/out adder_top_01/phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1694 adder_top_01/carry_c4_73/n1_4_01/out adder_top_01/p1 adder_top_01/carry_c4_73/n1_4_01/a_32_n64# Gnd CMOSN W=0.9u L=0.18u ad=0.567p pd=3.06u as=0.486p ps=2.88u
M1695 adder_top_01/carry_c4_73/n1_4_01/a_32_n64# adder_top_01/p2 adder_top_01/carry_c4_73/n1_4_01/a_25_n64# Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1696 adder_top_01/carry_c4_73/n1_4_01/a_25_n64# adder_top_01/p3 adder_top_01/carry_c4_73/n1_4_01/a_16_n64# Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0.567p ps=3.06u
M1697 adder_top_01/carry_c4_73/n1_4_01/a_16_n64# adder_top_01/phi gnd Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1698 adder_top_01/carry_c4_73/p2_2x2_10/a_16_0# adder_top_01/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=1.053p pd=5.94u as=0p ps=0u
M1699 adder_top_01/carry_c4_73/p2_2x2_10/a_16_0# adder_top_01/carry_c4_73/n1_2_00/out adder_top_01/carry_c4_73/p2_2x2_10/a_34_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1700 adder_top_01/carry_c4_73/p2_2x2_10/a_50_0# adder_top_01/carry_c4_73/n1_4_01/out adder_top_01/carry_c4_73/p2_2x2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1701 adder_top_01/carry_c4_73/p2_2x2_10/a_34_0# adder_top_01/g2bar adder_top_01/carry_c4_73/n3_3_20/in_1 vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.972p ps=5.76u
M1702 adder_top_01/carry_c4_73/n3_3_20/in_1 adder_top_01/g0bar adder_top_01/carry_c4_73/p2_2x2_10/a_50_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1703 adder_top_01/carry_c4_73/n3_3_20/in_1 adder_top_01/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1704 adder_top_01/carry_c4_73/p2_2x2_11/a_16_0# adder_top_01/phibar vdd vdd CMOSP W=0.9u L=0.18u ad=1.053p pd=5.94u as=0p ps=0u
M1705 adder_top_01/carry_c4_73/p2_2x2_11/a_16_0# adder_top_01/carry_c4_73/n1_3_02/out adder_top_01/carry_c4_73/p2_2x2_11/a_34_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1706 adder_top_01/carry_c4_73/p2_2x2_11/a_50_0# adder_top_01/carry_c4_73/n1_4_01/out adder_top_01/carry_c4_73/p2_2x2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1707 adder_top_01/carry_c4_73/p2_2x2_11/a_34_0# adder_top_01/g1bar adder_top_01/carry_c4_73/n3_3_20/in_2 vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.972p ps=5.76u
M1708 adder_top_01/carry_c4_73/n3_3_20/in_2 adder_top_01/carry_c4_73/n1_3_03/out adder_top_01/carry_c4_73/p2_2x2_11/a_50_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1709 adder_top_01/carry_c4_73/n3_3_20/in_2 adder_top_01/phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1710 adder_top_01/p3 adder_top_01/xor_57/a_21_n18# adder_top_01/b3_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1711 adder_top_01/p3 adder_top_01/b3_dff adder_top_01/a3_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1712 adder_top_01/xor_57/a_21_n18# adder_top_01/a3_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1713 adder_top_01/b3_dff adder_top_01/a3_dff adder_top_01/p3 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1714 adder_top_01/xor_57/a_21_n18# adder_top_01/a3_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1715 adder_top_01/p3 adder_top_01/b3_dff adder_top_01/xor_57/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
C0 adder_top_01/b1_dff adder_top_01/phibar 0.11fF
C1 adder_top_01/g3 adder_top_01/carry_c4_73/n1_4_01/out 0.11fF
C2 adder_top_01/xor_55/a_21_n18# adder_top_01/b2_dff 0.01fF
C3 adder_top_00/dff_46/a_66_0# vdd 0.19fF
C4 adder_top_01/p2 adder_top_01/xor_55/a_21_n18# 0.48fF
C5 adder_top_01/g2 adder_top_01/phibar 0.32fF
C6 adder_top_01/carry_c3_72/p2_2_12/out gnd 0.12fF
C7 vdd adder_top_00/c1 1.41fF
C8 adder_top_01/phi adder_top_01/g3 0.42fF
C9 adder_top_01/dff_46/a_37_n69# adder_top_01/phibar 0.30fF
C10 vdd S5 0.10fF
C11 adder_top_01/g2bar adder_top_01/g3 0.22fF
C12 vdd adder_top_00/dff_102/a_66_0# 0.19fF
C13 adder_top_00/phibar gnd 3.60fF
C14 adder_top_01/s0_in adder_top_01/phibar 0.86fF
C15 adder_top_00/carry_c3_72/n1_3_01/out gnd 0.14fF
C16 adder_top_00/dff_104/a_66_0# gnd 0.01fF
C17 adder_top_00/carry_c2_71/n3_3_20/a_16_n71# adder_top_00/c2bar 0.75fF
C18 adder_top_01/dff_48/a_66_0# vdd 0.19fF
C19 adder_top_01/c2bar vdd 0.32fF
C20 vdd adder_top_00/carry_c2_71/n1_2_00/out 0.22fF
C21 adder_top_01/dff_101/a_37_n69# adder_top_01/phibar 0.30fF
C22 adder_top_00/carry_c2_71/n1_2_02/out adder_top_00/phibar 0.83fF
C23 adder_top_01/c3bar adder_top_01/c3 0.07fF
C24 vdd adder_top_00/dff_101/a_66_0# 0.19fF
C25 adder_top_01/p0 adder_top_01/c1 0.11fF
C26 adder_top_01/carry_c2_71/n1_2_02/out vdd 0.28fF
C27 adder_top_00/carry_c1_70/n3_2_20/a_16_n62# adder_top_00/c1bar 0.60fF
C28 adder_top_00/carry_c1_70/n1_3_00/out gnd 0.03fF
C29 gnd adder_top_00/carry_c3_72/n1_2_00/out 0.15fF
C30 adder_top_01/phibar A5 1.70fF
C31 adder_top_01/phi_3 adder_top_01/phi_2 0.16fF
C32 adder_top_01/dff_100/a_16_n67# gnd 0.06fF
C33 adder_top_01/phi adder_top_01/c0_dff 1.49fF
C34 adder_top_01/g2bar adder_top_01/c0_dff 0.11fF
C35 adder_top_00/p0 adder_top_00/phibar 0.54fF
C36 adder_top_00/dff_43/a_16_n67# adder_top_00/phibar 0.38fF
C37 A4 vdd 0.22fF
C38 adder_top_00/s0_in gnd 0.11fF
C39 adder_top_01/p1 adder_top_01/g0bar 1.85fF
C40 adder_top_01/p2 adder_top_01/g2 0.22fF
C41 adder_top_00/dff_101/a_37_n69# vdd 0.19fF
C42 adder_top_01/g2 adder_top_01/carry_c3_72/p2_2_10/out 0.66fF
C43 adder_top_01/dff_103/a_66_0# vdd 0.19fF
C44 adder_top_00/g1bar adder_top_00/carry_c4_73/n1_3_02/out 0.86fF
C45 adder_top_00/xor_93/a_21_n18# adder_top_00/s3_in 0.48fF
C46 adder_top_01/phibar adder_top_01/dff_102/a_16_n67# 0.38fF
C47 adder_top_00/dff_45/a_66_0# adder_top_00/phibar 0.20fF
C48 adder_top_00/phi_3 gnd 0.04fF
C49 adder_top_00/carry_c3_72/p2_2_12/out gnd 0.12fF
C50 adder_top_01/p2 adder_top_01/phibar 0.54fF
C51 adder_top_00/dff_102/a_16_n67# adder_top_00/phibar 0.38fF
C52 adder_top_00/carry_c2_71/p2_2_11/out adder_top_00/carry_c2_71/p2_2_10/out 1.12fF
C53 adder_top_00/g2 gnd 1.36fF
C54 adder_top_01/carry_c2_71/n3_3_20/a_16_n71# adder_top_01/carry_c2_71/p2_2_11/out 0.22fF
C55 adder_top_00/b1_dff gnd 0.21fF
C56 adder_top_00/xor_92/a_21_n18# gnd 0.09fF
C57 adder_top_00/dff_46/a_16_n67# adder_top_00/phibar 0.38fF
C58 adder_top_00/dff_41/a_37_n69# adder_top_00/dff_41/a_16_n67# 0.15fF
C59 A7 vdd 0.76fF
C60 adder_top_00/carry_c3_72/p2_2_10/out gnd 0.12fF
C61 A6 gnd 0.11fF
C62 adder_top_01/b3_dff adder_top_01/c0_dff 0.47fF
C63 adder_top_01/carry_c3_72/n1_2_00/out vdd 0.22fF
C64 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/carry_c4_73/n1_3_03/out 1.42fF
C65 adder_top_01/a0_dff vdd 1.79fF
C66 adder_top_00/dff_48/a_16_n67# gnd 0.06fF
C67 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/p3 0.12fF
C68 adder_top_00/c2 adder_top_00/c2bar 0.07fF
C69 adder_top_01/carry_c4_73/n3_3_20/in_2 vdd 0.17fF
C70 adder_top_01/p2 adder_top_01/b2_dff 0.35fF
C71 adder_top_01/dff_102/a_37_n69# adder_top_01/phibar 0.30fF
C72 adder_top_01/p1 gnd 5.12fF
C73 adder_top_01/dff_42/a_37_n69# adder_top_01/phibar 0.30fF
C74 adder_top_00/g2 adder_top_00/p0 0.11fF
C75 adder_top_00/c0_dff adder_top_00/g1bar 2.06fF
C76 adder_top_01/carry_c3_72/n1_3_02/out adder_top_01/carry_c3_72/n1_3_01/out 0.86fF
C77 adder_top_00/xor_90/a_21_n18# adder_top_00/s0_in 0.48fF
C78 adder_top_01/xor_93/a_21_n18# vdd 0.02fF
C79 vdd adder_top_01/g0bar 1.38fF
C80 B0 gnd 0.22fF
C81 adder_top_01/dff_41/a_16_n67# vdd 0.10fF
C82 adder_top_00/dff_103/a_16_n67# vdd 0.10fF
C83 gnd adder_top_00/carry_c4_73/n3_3_20/in_2 0.12fF
C84 adder_top_00/phibar adder_top_00/s2_in 0.86fF
C85 adder_top_01/dff_45/a_16_n67# adder_top_01/dff_45/a_37_n69# 0.15fF
C86 vdd adder_top_01/carry_c1_70/n1_3_00/out 0.23fF
C87 adder_top_00/c3 adder_top_00/phibar 0.11fF
C88 B1 adder_top_00/phibar 1.36fF
C89 adder_top_01/carry_c3_72/p2_2_12/out adder_top_01/g2 0.20fF
C90 adder_top_01/dff_102/a_37_n69# adder_top_01/dff_102/a_16_n67# 0.15fF
C91 adder_top_01/g3bar gnd 0.03fF
C92 vdd adder_top_01/xor_91/a_21_n18# 0.02fF
C93 adder_top_00/p2 adder_top_00/g0bar 1.20fF
C94 adder_top_01/xor_51/a_21_n18# adder_top_01/b0_dff 0.01fF
C95 adder_top_01/carry_c3_72/n1_2_00/out adder_top_01/g1bar 0.65fF
C96 adder_top_01/carry_c4_73/n3_3_20/in_2 adder_top_01/g1bar 0.15fF
C97 adder_top_00/p3 adder_top_00/g0bar 0.22fF
C98 adder_top_00/phibar adder_top_00/dff_100/a_66_0# 0.20fF
C99 adder_top_00/c0_dff adder_top_00/g3 0.11fF
C100 adder_top_01/dff_43/a_66_0# vdd 0.19fF
C101 adder_top_00/phibar adder_top_00/dff_40/a_37_n69# 0.30fF
C102 adder_top_01/carry_c4_73/n3_3_20/in_2 adder_top_01/carry_c4_73/n3_3_20/a_16_n71# 0.11fF
C103 adder_top_00/g1 adder_top_00/carry_c2_71/n3_3_20/a_16_n71# 0.21fF
C104 adder_top_00/c0_dff adder_top_00/a2_dff 0.22fF
C105 S6 gnd 0.01fF
C106 adder_top_01/g1bar adder_top_01/g0bar 2.98fF
C107 adder_top_01/dff_102/a_66_0# vdd 0.19fF
C108 adder_top_00/dff_42/a_37_n69# adder_top_00/phibar 0.30fF
C109 clk adder_top_00/phi_1 0.07fF
C110 adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/phi 0.09fF
C111 vdd gnd 44.18fF
C112 adder_top_01/carry_c4_73/n3_3_20/in_2 adder_top_01/carry_c4_73/n1_3_03/out 0.09fF
C113 adder_top_00/p2 adder_top_00/phi 1.33fF
C114 adder_top_00/carry_c4_73/n3_3_20/in_2 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# 0.11fF
C115 S0 gnd 0.01fF
C116 adder_top_00/carry_c2_71/n1_2_02/out vdd 0.28fF
C117 adder_top_01/g3 adder_top_01/p0 0.11fF
C118 adder_top_01/dff_100/a_16_n67# adder_top_01/phibar 0.38fF
C119 adder_top_00/p3 adder_top_00/phi 1.55fF
C120 adder_top_00/xor_92/a_21_n18# adder_top_00/s2_in 0.48fF
C121 adder_top_01/dff_45/a_66_0# vdd 0.19fF
C122 adder_top_00/g1bar adder_top_00/g3 2.86fF
C123 adder_top_00/dff_43/a_16_n67# vdd 0.10fF
C124 adder_top_00/p0 vdd 2.48fF
C125 adder_top_01/carry_c3_72/p2_2_12/out adder_top_01/carry_c3_72/p2_2_10/out 0.20fF
C126 adder_top_01/carry_c4_73/n1_3_02/out adder_top_01/carry_c4_73/p2_2x2_11/a_16_0# 0.09fF
C127 adder_top_00/xor_57/a_21_n18# gnd 0.09fF
C128 A3 gnd 0.22fF
C129 adder_top_01/b1_dff adder_top_01/p1 0.35fF
C130 adder_top_01/carry_c3_72/p2_2_11/out adder_top_01/carry_c3_72/n3_4_20/a_16_n80# 0.22fF
C131 C0 adder_top_00/phibar 0.85fF
C132 vdd S1 0.10fF
C133 adder_top_01/c0_dff adder_top_01/p0 12.01fF
C134 adder_top_00/c0_dff adder_top_00/b2_dff 0.22fF
C135 adder_top_00/dff_45/a_66_0# vdd 0.19fF
C136 adder_top_00/c4bar adder_top_00/c4_in 0.07fF
C137 adder_top_00/carry_c2_71/p2_2_10/out adder_top_00/c2bar 0.11fF
C138 adder_top_01/p3 adder_top_01/g0bar 0.22fF
C139 adder_top_01/g1bar gnd 3.50fF
C140 adder_top_00/dff_102/a_16_n67# vdd 0.10fF
C141 adder_top_01/g2 adder_top_01/p1 0.11fF
C142 adder_top_01/g0 adder_top_01/g0bar 0.07fF
C143 adder_top_01/carry_c4_73/n3_3_20/a_16_n71# gnd 0.08fF
C144 adder_top_00/p1 adder_top_00/phibar 1.95fF
C145 vdd adder_top_01/dff_103/a_37_n69# 0.19fF
C146 clk adder_top_00/phibar_1 0.07fF
C147 B7 gnd 0.11fF
C148 adder_top_01/xor_92/a_21_n18# gnd 0.09fF
C149 adder_top_01/dff_104/a_16_n67# gnd 0.06fF
C150 adder_top_00/c0_dff adder_top_00/b3_dff 0.47fF
C151 vdd adder_top_00/dff_46/a_16_n67# 0.10fF
C152 C4_0 A4 0.11fF
C153 adder_top_00/xor_90/a_21_n18# vdd 0.02fF
C154 adder_top_01/c2 adder_top_01/p0 0.11fF
C155 A6 adder_top_01/phibar 1.34fF
C156 adder_top_01/phi_1 vdd 0.22fF
C157 adder_top_00/phibar_2 adder_top_00/phibar 0.34fF
C158 adder_top_01/dff_101/a_66_0# gnd 0.01fF
C159 adder_top_01/p1 adder_top_01/phibar 1.95fF
C160 gnd adder_top_01/carry_c4_73/n1_3_03/out 0.03fF
C161 adder_top_01/dff_44/a_16_n67# gnd 0.06fF
C162 adder_top_01/xor_55/a_21_n18# vdd 0.02fF
C163 adder_top_01/carry_c4_73/n3_3_20/in_1 adder_top_01/carry_c4_73/n1_4_01/out 0.09fF
C164 adder_top_00/dff_45/a_16_n67# gnd 0.06fF
C165 adder_top_01/a3_dff gnd 0.10fF
C166 gnd adder_top_01/p3 0.43fF
C167 adder_top_00/carry_c2_71/p2_2_11/out gnd 0.12fF
C168 adder_top_01/g0 gnd 1.31fF
C169 A7 C4_0 0.11fF
C170 adder_top_01/b1_dff vdd 1.58fF
C171 vdd adder_top_00/s2_in 0.26fF
C172 adder_top_01/phi adder_top_01/carry_c4_73/n3_3_20/in_1 0.10fF
C173 adder_top_00/dff_47/a_16_n67# adder_top_00/dff_47/a_37_n69# 0.15fF
C174 adder_top_01/g2bar adder_top_01/carry_c4_73/n3_3_20/in_1 0.15fF
C175 B1 vdd 0.65fF
C176 adder_top_00/c3 vdd 1.41fF
C177 adder_top_01/p2 adder_top_01/p1 3.44fF
C178 adder_top_00/p1 adder_top_00/g2 0.11fF
C179 adder_top_01/xor_53/a_21_n18# gnd 0.09fF
C180 adder_top_01/c4_in gnd 0.06fF
C181 adder_top_00/p1 adder_top_00/b1_dff 0.35fF
C182 adder_top_01/carry_c4_73/n1_3_02/out adder_top_01/carry_c4_73/n1_4_01/out 1.39fF
C183 adder_top_01/g2 vdd 0.54fF
C184 adder_top_01/dff_46/a_37_n69# vdd 0.19fF
C185 adder_top_01/phi adder_top_01/carry_c3_72/n1_3_01/out 0.11fF
C186 vdd adder_top_00/dff_100/a_66_0# 0.19fF
C187 adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/phibar 1.65fF
C188 adder_top_00/dff_104/a_66_0# adder_top_00/phibar 0.20fF
C189 adder_top_01/s0_in vdd 0.15fF
C190 adder_top_00/carry_c4_73/n1_3_03/out adder_top_00/carry_c4_73/n1_3_02/out 0.11fF
C191 vdd adder_top_00/dff_40/a_37_n69# 0.19fF
C192 adder_top_01/dff_101/a_37_n69# vdd 0.19fF
C193 adder_top_01/c1 adder_top_01/xor_91/a_21_n18# 0.01fF
C194 adder_top_00/carry_c4_73/n1_3_02/out adder_top_00/p3 0.12fF
C195 adder_top_00/dff_47/a_66_0# gnd 0.01fF
C196 adder_top_01/phibar adder_top_01/dff_43/a_37_n69# 0.30fF
C197 adder_top_00/carry_c1_70/n1_3_00/out adder_top_00/phibar 0.69fF
C198 adder_top_00/phibar adder_top_00/carry_c3_72/n1_2_00/out 0.24fF
C199 vdd adder_top_01/phibar 12.49fF
C200 adder_top_00/a2_dff adder_top_00/b2_dff 2.51fF
C201 adder_top_01/phi_2 gnd 0.16fF
C202 vdd adder_top_00/dff_42/a_37_n69# 0.19fF
C203 vdd A5 0.76fF
C204 adder_top_00/s0_in adder_top_00/phibar 0.86fF
C205 adder_top_01/dff_47/a_37_n69# adder_top_01/dff_47/a_16_n67# 0.15fF
C206 adder_top_01/g1bar adder_top_01/b1_dff 0.41fF
C207 adder_top_00/g0bar adder_top_00/b0_dff 0.41fF
C208 adder_top_00/dff_103/a_37_n69# adder_top_00/dff_103/a_16_n67# 0.15fF
C209 adder_top_00/carry_c4_73/n1_2_00/out gnd 0.15fF
C210 gnd adder_top_01/dff_41/a_66_0# 0.01fF
C211 adder_top_01/g1bar adder_top_01/g2 0.22fF
C212 adder_top_01/b2_dff vdd 1.58fF
C213 adder_top_00/p2 adder_top_00/c0_dff 0.32fF
C214 gnd adder_top_01/c1 0.16fF
C215 vdd adder_top_01/dff_102/a_16_n67# 0.10fF
C216 adder_top_00/carry_c4_73/n1_3_03/out adder_top_00/c0_dff 0.12fF
C217 adder_top_00/g1 adder_top_00/carry_c2_71/p2_2_10/out 0.66fF
C218 adder_top_00/g2bar gnd 0.46fF
C219 adder_top_01/p2 vdd 2.48fF
C220 adder_top_00/c0_dff adder_top_00/p3 0.11fF
C221 vdd adder_top_01/carry_c1_70/p2_1_10/out 0.10fF
C222 vdd adder_top_01/carry_c3_72/p2_2_10/out 0.10fF
C223 adder_top_01/carry_c2_71/p2_2_11/out vdd 0.10fF
C224 adder_top_00/b1_dff adder_top_00/phibar 0.11fF
C225 adder_top_00/g2 adder_top_00/phibar 0.32fF
C226 adder_top_01/dff_48/a_16_n67# gnd 0.06fF
C227 C0 vdd 0.78fF
C228 adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/g2 0.11fF
C229 C4_0 gnd 19.73fF
C230 adder_top_01/g1bar adder_top_01/phibar 1.82fF
C231 adder_top_00/g3bar vdd 0.29fF
C232 vdd adder_top_01/carry_c4_73/p2_2x2_10/a_16_0# 0.20fF
C233 adder_top_01/p0 adder_top_01/carry_c2_71/n1_3_01/out 0.12fF
C234 adder_top_00/xor_91/a_21_n18# vdd 0.02fF
C235 B7 adder_top_01/phibar 0.86fF
C236 adder_top_00/dff_48/a_16_n67# adder_top_00/phibar 0.38fF
C237 adder_top_01/dff_104/a_16_n67# adder_top_01/phibar 0.38fF
C238 adder_top_00/g2bar adder_top_00/p0 0.11fF
C239 adder_top_00/p1 vdd 2.59fF
C240 adder_top_01/dff_102/a_37_n69# vdd 0.19fF
C241 adder_top_00/xor_51/a_21_n18# adder_top_00/b0_dff 0.01fF
C242 adder_top_01/carry_c2_71/n1_2_00/out adder_top_01/g0bar 0.56fF
C243 adder_top_00/c0_dff adder_top_00/a3_dff 0.22fF
C244 adder_top_01/dff_42/a_37_n69# vdd 0.19fF
C245 adder_top_00/carry_c1_70/p2_1_10/out gnd 0.09fF
C246 adder_top_01/phi_2 adder_top_01/phi_1 0.07fF
C247 adder_top_00/p2 adder_top_00/g1bar 1.32fF
C248 adder_top_01/phibar adder_top_01/carry_c4_73/n1_3_03/out 1.27fF
C249 adder_top_01/dff_44/a_16_n67# adder_top_01/phibar 0.38fF
C250 adder_top_01/dff_101/a_66_0# adder_top_01/phibar 0.20fF
C251 adder_top_01/carry_c2_71/n1_2_02/out adder_top_01/c0_dff 0.10fF
C252 adder_top_00/carry_c4_73/n1_3_03/out adder_top_00/g1bar 0.11fF
C253 B0 adder_top_00/phibar 2.11fF
C254 adder_top_00/phibar_2 vdd 0.63fF
C255 adder_top_01/xor_53/a_21_n18# adder_top_01/b1_dff 0.01fF
C256 gnd adder_top_00/c4bar 0.06fF
C257 adder_top_00/g1bar adder_top_00/p3 0.52fF
C258 adder_top_01/p2 adder_top_01/g1bar 1.32fF
C259 adder_top_01/c2bar adder_top_01/c2 0.07fF
C260 adder_top_01/phibar_1 vdd 0.44fF
C261 adder_top_00/g2 adder_top_00/carry_c3_72/p2_2_12/out 0.20fF
C262 adder_top_00/carry_c3_72/n1_3_02/out gnd 0.03fF
C263 adder_top_00/dff_44/a_37_n69# adder_top_00/phibar 0.30fF
C264 adder_top_00/c2bar gnd 0.17fF
C265 adder_top_00/carry_c3_72/p2_2_10/out adder_top_00/carry_c3_72/p2_2_12/out 0.20fF
C266 adder_top_01/phibar adder_top_01/p3 0.22fF
C267 adder_top_01/a2_dff gnd 0.23fF
C268 adder_top_01/g0 adder_top_01/phibar 2.56fF
C269 adder_top_01/dff_46/a_66_0# gnd 0.01fF
C270 adder_top_01/carry_c4_73/n3_3_20/in_2 adder_top_01/g3 0.99fF
C271 adder_top_00/carry_c3_72/p2_2_10/out adder_top_00/g2 0.66fF
C272 adder_top_00/p2 adder_top_00/g3 0.32fF
C273 adder_top_01/c4_in adder_top_01/phibar 0.96fF
C274 adder_top_01/dff_100/a_37_n69# adder_top_01/phibar 0.30fF
C275 adder_top_01/carry_c3_72/p2_2_12/out vdd 0.10fF
C276 adder_top_01/carry_c2_71/n1_2_00/out gnd 0.15fF
C277 adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# adder_top_00/carry_c4_73/n3_3_20/in_2 0.48fF
C278 adder_top_00/dff_40/a_16_n67# gnd 0.06fF
C279 adder_top_00/p3 adder_top_00/g3 0.32fF
C280 adder_top_01/xor_51/a_21_n18# adder_top_01/p0 0.48fF
C281 vdd adder_top_00/phibar 12.49fF
C282 S7 gnd 0.01fF
C283 adder_top_00/c4bar adder_top_00/carry_c4_73/n3_3_20/a_16_n71# 0.75fF
C284 adder_top_00/xor_93/a_21_n18# gnd 0.09fF
C285 adder_top_00/carry_c3_72/n1_3_01/out vdd 0.50fF
C286 adder_top_00/dff_104/a_66_0# vdd 0.19fF
C287 adder_top_01/p2 adder_top_01/p3 3.20fF
C288 adder_top_01/xor_93/a_21_n18# adder_top_01/s3_in 0.48fF
C289 adder_top_01/g0 adder_top_01/carry_c1_70/p2_1_10/out 0.66fF
C290 adder_top_00/carry_c1_70/n1_3_00/out vdd 0.23fF
C291 adder_top_01/dff_41/a_16_n67# adder_top_01/dff_41/a_37_n69# 0.15fF
C292 vdd adder_top_00/carry_c3_72/n1_2_00/out 0.22fF
C293 adder_top_01/carry_c4_73/n1_2_00/out adder_top_01/carry_c4_73/n3_3_20/in_1 0.09fF
C294 B3 clk 0.11fF
C295 adder_top_01/dff_100/a_16_n67# vdd 0.10fF
C296 adder_top_01/p2 adder_top_01/c4_in 0.42fF
C297 adder_top_01/c0_dff adder_top_01/g0bar 0.43fF
C298 vdd adder_top_00/s0_in 0.15fF
C299 adder_top_01/phibar adder_top_01/dff_41/a_66_0# 0.20fF
C300 adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# vdd 0.20fF
C301 A3 adder_top_00/phibar 1.09fF
C302 adder_top_01/carry_c1_70/n1_3_00/out adder_top_01/c0_dff 0.12fF
C303 adder_top_00/phi_3 vdd 0.42fF
C304 adder_top_01/dff_45/a_37_n69# adder_top_01/phibar 0.30fF
C305 adder_top_00/dff_44/a_66_0# gnd 0.01fF
C306 vdd adder_top_00/carry_c3_72/p2_2_12/out 0.10fF
C307 adder_top_01/g3 gnd 1.46fF
C308 adder_top_01/xor_91/a_21_n18# adder_top_01/s1_in 0.48fF
C309 adder_top_00/p2 adder_top_00/b2_dff 0.35fF
C310 adder_top_00/carry_c2_71/p2_2_10/out adder_top_00/phi 0.09fF
C311 adder_top_01/dff_104/a_66_0# gnd 0.01fF
C312 adder_top_01/b3_dff adder_top_01/xor_57/a_21_n18# 0.01fF
C313 C4_0 adder_top_01/phibar 0.85fF
C314 adder_top_01/dff_48/a_16_n67# adder_top_01/phibar 0.38fF
C315 A7 B6 4.57fF
C316 adder_top_00/b1_dff vdd 1.58fF
C317 vdd adder_top_00/xor_92/a_21_n18# 0.02fF
C318 adder_top_00/g2 vdd 0.54fF
C319 adder_top_00/carry_c2_71/n1_2_00/out adder_top_00/g0bar 0.56fF
C320 C4_0 A5 0.11fF
C321 adder_top_01/s3_in gnd 0.11fF
C322 adder_top_00/carry_c3_72/p2_2_10/out vdd 0.10fF
C323 adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/carry_c3_72/n3_4_20/a_16_n80# 0.22fF
C324 A6 vdd 0.76fF
C325 adder_top_00/dff_48/a_16_n67# vdd 0.10fF
C326 adder_top_00/b3_dff adder_top_00/p3 0.35fF
C327 adder_top_01/c0_dff gnd 0.88fF
C328 vdd adder_top_01/p1 2.59fF
C329 gnd adder_top_01/s1_in 0.11fF
C330 adder_top_01/carry_c3_72/n3_4_20/a_16_n80# gnd 0.11fF
C331 adder_top_00/xor_55/a_21_n18# adder_top_00/b2_dff 0.01fF
C332 adder_top_01/carry_c2_71/n1_2_02/out adder_top_01/carry_c2_71/n1_3_01/out 0.87fF
C333 adder_top_00/dff_45/a_16_n67# adder_top_00/phibar 0.38fF
C334 vdd B0 0.65fF
C335 adder_top_00/g1 gnd 0.74fF
C336 adder_top_01/c1bar gnd 0.14fF
C337 adder_top_00/c2 adder_top_00/c0_dff 0.11fF
C338 B5 gnd 0.11fF
C339 adder_top_01/c2 gnd 0.16fF
C340 vdd adder_top_00/carry_c4_73/n3_3_20/in_2 0.17fF
C341 adder_top_00/b3_dff adder_top_00/a3_dff 2.18fF
C342 adder_top_00/c3bar adder_top_00/carry_c3_72/n3_4_20/a_16_n80# 1.26fF
C343 adder_top_00/g1 adder_top_00/carry_c2_71/n1_2_02/out 0.11fF
C344 adder_top_01/g3bar vdd 0.29fF
C345 adder_top_00/dff_47/a_16_n67# gnd 0.06fF
C346 adder_top_00/c3 adder_top_00/xor_93/a_21_n18# 0.01fF
C347 adder_top_00/dff_44/a_37_n69# vdd 0.19fF
C348 adder_top_01/dff_46/a_66_0# adder_top_01/phibar 0.20fF
C349 adder_top_00/g1 adder_top_00/p0 0.22fF
C350 adder_top_01/g1bar adder_top_01/p1 1.08fF
C351 adder_top_00/dff_40/a_16_n67# adder_top_00/dff_40/a_37_n69# 0.15fF
C352 adder_top_00/dff_42/a_66_0# gnd 0.01fF
C353 adder_top_01/carry_c2_71/n1_2_00/out adder_top_01/phibar 0.24fF
C354 adder_top_01/dff_100/a_37_n69# adder_top_01/dff_100/a_16_n67# 0.15fF
C355 S6 vdd 0.10fF
C356 adder_top_00/dff_47/a_66_0# adder_top_00/phibar 0.20fF
C357 B6 gnd 0.11fF
C358 adder_top_01/a2_dff adder_top_01/b2_dff 2.51fF
C359 adder_top_00/dff_103/a_66_0# gnd 0.01fF
C360 vdd adder_top_01/dff_43/a_37_n69# 0.19fF
C361 adder_top_01/xor_93/a_21_n18# adder_top_01/c3 0.01fF
C362 adder_top_00/carry_c4_73/n1_4_01/out gnd 0.11fF
C363 adder_top_01/carry_c2_71/p2_2_10/out adder_top_01/g1 0.66fF
C364 S0 vdd 0.10fF
C365 adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/phibar 0.20fF
C366 adder_top_00/s1_in adder_top_00/c1 0.35fF
C367 B2 gnd 0.22fF
C368 adder_top_00/carry_c4_73/n3_3_20/in_1 gnd 0.12fF
C369 adder_top_00/dff_43/a_16_n67# adder_top_00/dff_43/a_37_n69# 0.15fF
C370 adder_top_01/g3 adder_top_01/g2 0.47fF
C371 adder_top_01/p1 adder_top_01/p3 0.31fF
C372 adder_top_01/g1 adder_top_01/phi 4.72fF
C373 adder_top_00/g2bar adder_top_00/phibar 2.61fF
C374 adder_top_00/xor_57/a_21_n18# vdd 0.02fF
C375 adder_top_00/g0 gnd 1.31fF
C376 adder_top_01/b1_dff adder_top_01/c0_dff 0.11fF
C377 A3 vdd 0.65fF
C378 adder_top_00/p2 adder_top_00/p3 3.20fF
C379 adder_top_01/g3 adder_top_01/phibar 0.11fF
C380 adder_top_01/g1bar vdd 1.18fF
C381 adder_top_01/xor_53/a_21_n18# adder_top_01/p1 0.48fF
C382 adder_top_01/dff_104/a_66_0# adder_top_01/phibar 0.20fF
C383 A2 clk 0.11fF
C384 adder_top_01/g2 adder_top_01/c0_dff 0.22fF
C385 adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/c3bar 0.11fF
C386 adder_top_00/g0bar gnd 3.81fF
C387 adder_top_01/a3_dff adder_top_01/g3bar 0.15fF
C388 B7 vdd 0.76fF
C389 adder_top_01/c3 gnd 0.06fF
C390 adder_top_01/xor_92/a_21_n18# vdd 0.02fF
C391 adder_top_01/s3_in adder_top_01/phibar 0.96fF
C392 adder_top_01/dff_104/a_16_n67# vdd 0.10fF
C393 adder_top_00/dff_103/a_37_n69# adder_top_00/phibar 0.30fF
C394 adder_top_01/g3bar adder_top_01/p3 0.13fF
C395 adder_top_01/dff_41/a_37_n69# adder_top_01/phibar 0.30fF
C396 adder_top_01/s0_in adder_top_01/c0_dff 0.35fF
C397 adder_top_01/carry_c3_72/n3_4_20/a_16_n80# adder_top_01/g2 0.21fF
C398 adder_top_00/p2 adder_top_00/xor_55/a_21_n18# 0.48fF
C399 adder_top_00/b0_dff adder_top_00/a0_dff 3.22fF
C400 adder_top_01/carry_c2_71/p2_2_10/out adder_top_01/phi 0.09fF
C401 adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# 0.21fF
C402 adder_top_00/dff_102/a_16_n67# adder_top_00/dff_102/a_37_n69# 0.15fF
C403 adder_top_01/c0_dff adder_top_01/phibar 9.05fF
C404 adder_top_00/dff_41/a_16_n67# gnd 0.06fF
C405 adder_top_01/phi B4 0.35fF
C406 adder_top_01/dff_101/a_66_0# vdd 0.19fF
C407 vdd adder_top_01/carry_c4_73/n1_3_03/out 0.28fF
C408 adder_top_01/dff_44/a_16_n67# vdd 0.10fF
C409 adder_top_01/phi adder_top_01/carry_c4_73/n1_4_01/out 0.11fF
C410 adder_top_00/p0 adder_top_00/g0bar 2.73fF
C411 adder_top_01/phibar adder_top_01/s1_in 0.86fF
C412 gnd adder_top_01/carry_c2_71/n1_3_01/out 0.03fF
C413 adder_top_01/g2bar adder_top_01/carry_c4_73/n1_4_01/out 0.11fF
C414 adder_top_01/p2 adder_top_01/g3 0.32fF
C415 adder_top_00/carry_c3_72/n1_3_02/out adder_top_00/phibar 0.13fF
C416 adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/carry_c3_72/n1_3_02/out 0.86fF
C417 adder_top_00/g2 adder_top_00/g2bar 0.18fF
C418 adder_top_00/dff_45/a_16_n67# vdd 0.10fF
C419 adder_top_01/phi adder_top_01/g2bar 0.22fF
C420 adder_top_01/carry_c4_73/n3_3_20/in_2 adder_top_01/carry_c4_73/n3_3_20/in_1 1.03fF
C421 adder_top_01/a3_dff vdd 1.90fF
C422 adder_top_00/xor_53/a_21_n18# gnd 0.09fF
C423 B5 adder_top_01/phibar 1.36fF
C424 adder_top_00/phi gnd 5.09fF
C425 vdd adder_top_01/p3 3.55fF
C426 adder_top_01/b2_dff adder_top_01/c0_dff 0.22fF
C427 adder_top_00/c0_dff adder_top_00/c1 0.11fF
C428 adder_top_00/carry_c2_71/p2_2_11/out vdd 0.10fF
C429 adder_top_01/g0 vdd 0.11fF
C430 adder_top_01/p1 adder_top_01/c1 1.64fF
C431 adder_top_00/carry_c2_71/n1_2_02/out adder_top_00/phi 0.11fF
C432 adder_top_01/carry_c3_72/p2_2_11/out adder_top_01/c3bar 0.11fF
C433 C4_0 A6 0.11fF
C434 adder_top_01/p2 adder_top_01/c0_dff 0.32fF
C435 adder_top_01/g0bar adder_top_01/carry_c4_73/n3_3_20/in_1 0.09fF
C436 adder_top_00/xor_51/a_21_n18# gnd 0.09fF
C437 adder_top_01/xor_53/a_21_n18# vdd 0.02fF
C438 adder_top_01/c4_in vdd 0.57fF
C439 adder_top_01/dff_100/a_37_n69# vdd 0.19fF
C440 adder_top_00/a1_dff gnd 0.23fF
C441 adder_top_00/dff_40/a_16_n67# adder_top_00/phibar 0.38fF
C442 adder_top_00/phi_2 gnd 0.16fF
C443 adder_top_00/p0 adder_top_00/phi 3.04fF
C444 adder_top_01/g1bar adder_top_01/carry_c4_73/n1_3_03/out 0.11fF
C445 adder_top_01/carry_c4_73/n3_3_20/in_2 adder_top_01/carry_c4_73/n1_3_02/out 0.09fF
C446 gnd A0 8.41fF
C447 adder_top_01/g0bar adder_top_01/carry_c3_72/n1_3_01/out 0.78fF
C448 adder_top_01/carry_c3_72/n3_4_20/a_16_n80# adder_top_01/carry_c3_72/p2_2_10/out 0.11fF
C449 adder_top_01/b0_dff adder_top_01/p0 0.35fF
C450 clk A1 0.11fF
C451 B6 adder_top_01/phibar 1.11fF
C452 adder_top_01/p2 adder_top_01/c2 1.47fF
C453 adder_top_00/p0 adder_top_00/xor_51/a_21_n18# 0.48fF
C454 adder_top_00/dff_47/a_66_0# vdd 0.19fF
C455 adder_top_00/c1bar adder_top_00/c1 0.07fF
C456 adder_top_01/g1bar adder_top_01/p3 0.52fF
C457 adder_top_01/phi_2 vdd 0.33fF
C458 adder_top_00/g1 adder_top_00/p1 0.22fF
C459 adder_top_00/dff_100/a_16_n67# gnd 0.06fF
C460 adder_top_01/xor_51/a_21_n18# gnd 0.09fF
C461 adder_top_00/carry_c4_73/n1_2_00/out vdd 0.17fF
C462 vdd adder_top_01/dff_41/a_66_0# 0.19fF
C463 gnd adder_top_01/carry_c4_73/n3_3_20/in_1 0.12fF
C464 adder_top_00/s1_in gnd 0.11fF
C465 adder_top_00/dff_44/a_66_0# adder_top_00/phibar 0.20fF
C466 vdd adder_top_01/c1 1.41fF
C467 vdd adder_top_01/dff_45/a_37_n69# 0.19fF
C468 adder_top_00/c4bar adder_top_00/carry_c4_73/n3_3_20/in_2 0.11fF
C469 adder_top_00/g2bar vdd 1.10fF
C470 gnd adder_top_01/carry_c3_72/n1_3_01/out 0.14fF
C471 adder_top_01/a1_dff gnd 0.23fF
C472 adder_top_01/dff_48/a_16_n67# vdd 0.10fF
C473 C4_0 vdd 33.96fF
C474 adder_top_01/dff_103/a_16_n67# gnd 0.06fF
C475 gnd adder_top_01/carry_c4_73/n1_3_02/out 0.03fF
C476 adder_top_01/carry_c2_71/n1_2_00/out adder_top_01/p1 0.10fF
C477 adder_top_00/carry_c1_70/n3_2_20/a_16_n62# gnd 0.08fF
C478 adder_top_01/phibar adder_top_01/c3 0.11fF
C479 adder_top_01/g1 adder_top_01/p0 0.22fF
C480 adder_top_01/carry_c3_72/n3_4_20/a_16_n80# adder_top_01/carry_c3_72/p2_2_12/out 0.22fF
C481 adder_top_00/dff_103/a_37_n69# vdd 0.19fF
C482 vdd adder_top_00/carry_c1_70/p2_1_10/out 0.10fF
C483 adder_top_01/c4_in adder_top_01/p3 0.11fF
C484 adder_top_00/carry_c4_73/n1_3_02/out gnd 0.03fF
C485 adder_top_00/g1 adder_top_00/phibar 0.11fF
C486 adder_top_01/phibar adder_top_01/carry_c2_71/n1_3_01/out 0.13fF
C487 vdd adder_top_00/c4bar 0.52fF
C488 adder_top_00/c2 adder_top_00/p2 1.47fF
C489 adder_top_00/dff_47/a_16_n67# adder_top_00/phibar 0.38fF
C490 vdd adder_top_00/carry_c3_72/n1_3_02/out 0.32fF
C491 adder_top_00/dff_46/a_37_n69# adder_top_00/dff_46/a_16_n67# 0.15fF
C492 adder_top_00/phi_1 gnd 0.22fF
C493 vdd adder_top_00/c2bar 0.32fF
C494 adder_top_01/p2 adder_top_01/c3 0.11fF
C495 adder_top_01/a2_dff vdd 1.90fF
C496 B7 C4_0 4.03fF
C497 adder_top_01/dff_46/a_66_0# vdd 0.19fF
C498 adder_top_01/carry_c3_72/p2_2_11/out adder_top_01/phi 0.09fF
C499 adder_top_01/dff_103/a_16_n67# adder_top_01/dff_103/a_37_n69# 0.15fF
C500 adder_top_00/dff_42/a_66_0# adder_top_00/phibar 0.20fF
C501 adder_top_00/dff_40/a_66_0# gnd 0.01fF
C502 adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# vdd 0.20fF
C503 adder_top_00/p1 adder_top_00/g0bar 1.85fF
C504 adder_top_00/c0_dff gnd 0.88fF
C505 adder_top_01/carry_c4_73/n1_2_00/out adder_top_01/carry_c4_73/n1_4_01/out 1.42fF
C506 adder_top_01/carry_c2_71/n1_2_00/out vdd 0.22fF
C507 adder_top_01/phi adder_top_01/p0 3.04fF
C508 adder_top_01/g2bar adder_top_01/p0 0.11fF
C509 adder_top_00/dff_43/a_37_n69# adder_top_00/phibar 0.30fF
C510 adder_top_00/dff_40/a_16_n67# vdd 0.10fF
C511 A4 clk 0.11fF
C512 adder_top_00/dff_103/a_66_0# adder_top_00/phibar 0.20fF
C513 adder_top_00/carry_c2_71/n1_2_02/out adder_top_00/c0_dff 0.10fF
C514 S7 vdd 0.10fF
C515 adder_top_00/xor_93/a_21_n18# vdd 0.02fF
C516 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/phibar 0.40fF
C517 adder_top_01/g2bar adder_top_01/carry_c4_73/n1_2_00/out 0.94fF
C518 adder_top_01/p1 adder_top_01/c0_dff 1.13fF
C519 adder_top_00/c0_dff adder_top_00/p0 12.01fF
C520 adder_top_01/g3bar adder_top_01/g3 0.07fF
C521 B2 adder_top_00/phibar 1.11fF
C522 adder_top_01/b1_dff adder_top_01/a1_dff 3.25fF
C523 adder_top_00/dff_102/a_37_n69# adder_top_00/phibar 0.30fF
C524 adder_top_00/phibar_1 gnd 0.12fF
C525 B5 A6 4.43fF
C526 adder_top_00/p1 adder_top_00/xor_53/a_21_n18# 0.48fF
C527 adder_top_01/g2 adder_top_01/carry_c3_72/n1_3_01/out 0.11fF
C528 adder_top_01/phi_3 adder_top_01/phi 0.25fF
C529 adder_top_00/p1 adder_top_00/phi 1.24fF
C530 adder_top_00/c1bar gnd 0.14fF
C531 adder_top_00/g1bar gnd 3.50fF
C532 adder_top_01/c2 adder_top_01/p1 0.11fF
C533 adder_top_00/g0 adder_top_00/phibar 2.56fF
C534 adder_top_00/dff_104/a_16_n67# adder_top_00/dff_104/a_37_n69# 0.15fF
C535 adder_top_00/dff_44/a_66_0# vdd 0.19fF
C536 adder_top_01/g3 vdd 0.60fF
C537 adder_top_01/phibar adder_top_01/carry_c3_72/n1_3_01/out 1.65fF
C538 adder_top_00/xor_90/a_21_n18# adder_top_00/c0_dff 0.01fF
C539 adder_top_01/a1_dff adder_top_01/phibar 0.11fF
C540 adder_top_01/dff_104/a_66_0# vdd 0.19fF
C541 adder_top_00/p0 adder_top_00/g1bar 0.22fF
C542 adder_top_00/g0bar adder_top_00/phibar 5.92fF
C543 adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/g0bar 0.78fF
C544 adder_top_01/dff_103/a_16_n67# adder_top_01/phibar 0.38fF
C545 adder_top_01/phibar adder_top_01/carry_c4_73/n1_3_02/out 0.09fF
C546 adder_top_01/xor_57/a_21_n18# gnd 0.09fF
C547 adder_top_00/g2bar adder_top_00/carry_c4_73/n1_2_00/out 0.94fF
C548 adder_top_01/s3_in vdd 0.26fF
C549 adder_top_01/dff_41/a_37_n69# vdd 0.19fF
C550 adder_top_00/carry_c2_71/p2_2_11/out adder_top_00/c2bar 0.11fF
C551 adder_top_00/dff_41/a_16_n67# adder_top_00/phibar 0.38fF
C552 S2 gnd 0.01fF
C553 adder_top_00/dff_43/a_66_0# gnd 0.01fF
C554 gnd adder_top_00/g3 1.46fF
C555 vdd adder_top_01/c0_dff 4.01fF
C556 vdd adder_top_01/s1_in 0.26fF
C557 adder_top_00/a2_dff gnd 0.23fF
C558 adder_top_01/carry_c4_73/p2_2x2_10/a_16_0# adder_top_01/carry_c4_73/n3_3_20/in_1 0.48fF
C559 adder_top_01/p2 adder_top_01/carry_c3_72/n1_3_01/out 0.12fF
C560 adder_top_00/p2 adder_top_00/c4_in 0.42fF
C561 adder_top_00/xor_91/a_21_n18# adder_top_00/s1_in 0.48fF
C562 adder_top_01/a0_dff adder_top_01/b0_dff 3.22fF
C563 adder_top_01/g3 adder_top_01/g1bar 2.86fF
C564 adder_top_01/xor_90/a_21_n18# gnd 0.09fF
C565 adder_top_00/c3 adder_top_00/c0_dff 0.11fF
C566 adder_top_00/phi adder_top_00/phibar 9.21fF
C567 adder_top_01/c1bar vdd 0.21fF
C568 adder_top_00/p0 adder_top_00/g3 0.11fF
C569 adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/phi 0.11fF
C570 adder_top_00/g1 vdd 0.49fF
C571 adder_top_00/p3 adder_top_00/c4_in 0.11fF
C572 B5 vdd 0.76fF
C573 adder_top_01/c2 vdd 1.41fF
C574 adder_top_01/g3 adder_top_01/carry_c4_73/n3_3_20/a_16_n71# 0.22fF
C575 adder_top_01/g1 adder_top_01/carry_c2_71/n1_2_02/out 0.11fF
C576 adder_top_01/dff_40/a_66_0# gnd 0.01fF
C577 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/carry_c4_73/n3_3_20/in_2 0.09fF
C578 adder_top_00/dff_47/a_16_n67# vdd 0.10fF
C579 adder_top_00/dff_42/a_16_n67# gnd 0.06fF
C580 adder_top_01/carry_c3_72/n1_3_02/out gnd 0.03fF
C581 gnd adder_top_01/dff_42/a_66_0# 0.01fF
C582 adder_top_01/b0_dff adder_top_01/g0bar 0.41fF
C583 adder_top_00/a1_dff adder_top_00/phibar 0.11fF
C584 adder_top_00/g2 adder_top_00/g0bar 2.76fF
C585 clk gnd 0.32fF
C586 gnd adder_top_00/a0_dff 0.23fF
C587 adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/carry_c4_73/n3_3_20/in_2 1.03fF
C588 adder_top_00/dff_100/a_37_n69# adder_top_00/phibar 0.30fF
C589 adder_top_01/dff_47/a_16_n67# gnd 0.06fF
C590 adder_top_01/g1bar adder_top_01/c0_dff 2.06fF
C591 adder_top_01/carry_c4_73/n3_3_20/in_2 adder_top_01/carry_c4_73/p2_2x2_11/a_16_0# 0.48fF
C592 adder_top_00/phibar A0 1.75fF
C593 adder_top_00/g3 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# 0.22fF
C594 vdd adder_top_00/dff_42/a_66_0# 0.19fF
C595 adder_top_01/phibar_2 gnd 0.12fF
C596 adder_top_01/carry_c2_71/p2_2_10/out adder_top_01/c2bar 0.11fF
C597 adder_top_00/phi_3 adder_top_00/phi 0.25fF
C598 B6 vdd 0.76fF
C599 adder_top_00/b2_dff gnd 0.23fF
C600 adder_top_00/dff_43/a_37_n69# vdd 0.19fF
C601 adder_top_00/carry_c3_72/p2_2_12/out adder_top_00/phi 0.29fF
C602 adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# adder_top_00/carry_c4_73/n1_2_00/out 0.09fF
C603 adder_top_00/dff_103/a_66_0# vdd 0.19fF
C604 adder_top_01/g3 adder_top_01/p3 0.32fF
C605 adder_top_01/dff_40/a_37_n69# adder_top_01/dff_40/a_16_n67# 0.15fF
C606 adder_top_00/dff_48/a_66_0# gnd 0.01fF
C607 adder_top_00/dff_100/a_16_n67# adder_top_00/phibar 0.38fF
C608 adder_top_01/c0_dff adder_top_01/carry_c4_73/n1_3_03/out 0.12fF
C609 adder_top_00/carry_c4_73/n1_4_01/out vdd 0.34fF
C610 adder_top_00/b3_dff gnd 0.12fF
C611 adder_top_00/b1_dff adder_top_00/xor_53/a_21_n18# 0.01fF
C612 adder_top_00/g2 adder_top_00/phi 0.52fF
C613 adder_top_01/c3bar gnd 0.15fF
C614 adder_top_01/c2 adder_top_01/xor_92/a_21_n18# 0.01fF
C615 adder_top_01/phi adder_top_01/carry_c2_71/n1_2_02/out 0.11fF
C616 adder_top_00/g2bar adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# 0.09fF
C617 adder_top_00/phi_2 adder_top_00/phi_3 0.16fF
C618 B2 vdd 0.65fF
C619 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# gnd 0.11fF
C620 adder_top_00/carry_c3_72/p2_2_10/out adder_top_00/phi 0.09fF
C621 vdd adder_top_00/carry_c4_73/n3_3_20/in_1 0.17fF
C622 adder_top_00/s1_in adder_top_00/phibar 0.86fF
C623 adder_top_01/b0_dff gnd 0.23fF
C624 adder_top_00/dff_102/a_37_n69# vdd 0.19fF
C625 adder_top_01/a3_dff adder_top_01/c0_dff 0.22fF
C626 adder_top_00/dff_46/a_37_n69# adder_top_00/phibar 0.30fF
C627 adder_top_01/phi A4 0.07fF
C628 adder_top_01/c0_dff adder_top_01/p3 0.11fF
C629 adder_top_01/dff_42/a_16_n67# gnd 0.06fF
C630 adder_top_00/b1_dff adder_top_00/a1_dff 3.25fF
C631 adder_top_01/s2_in gnd 0.11fF
C632 vdd adder_top_00/g0 0.11fF
C633 adder_top_01/g1 adder_top_01/g0bar 0.22fF
C634 C8 gnd 0.01fF
C635 adder_top_01/phi_1 clk 0.07fF
C636 adder_top_00/p1 adder_top_00/c0_dff 1.13fF
C637 adder_top_00/phi B0 0.35fF
C638 A3 B2 4.57fF
C639 adder_top_00/g1 adder_top_00/carry_c2_71/p2_2_11/out 0.09fF
C640 adder_top_00/carry_c2_71/p2_2_10/out adder_top_00/carry_c2_71/n3_3_20/a_16_n71# 0.11fF
C641 adder_top_00/phi adder_top_00/carry_c4_73/n3_3_20/in_2 0.31fF
C642 adder_top_01/c1bar adder_top_01/g0 0.11fF
C643 vdd adder_top_00/g0bar 1.38fF
C644 vdd adder_top_01/c3 1.41fF
C645 adder_top_01/carry_c4_73/n3_3_20/in_2 adder_top_01/c4bar 0.11fF
C646 adder_top_01/carry_c4_73/n3_3_20/in_2 adder_top_01/carry_c4_73/n1_4_01/out 0.09fF
C647 adder_top_01/carry_c1_70/n3_2_20/a_16_n62# gnd 0.08fF
C648 adder_top_00/carry_c4_73/n1_3_02/out adder_top_00/phibar 0.09fF
C649 vdd adder_top_00/dff_41/a_16_n67# 0.10fF
C650 adder_top_01/xor_90/a_21_n18# adder_top_01/s0_in 0.48fF
C651 B1 clk 0.11fF
C652 adder_top_01/phi adder_top_01/carry_c4_73/n3_3_20/in_2 0.31fF
C653 vdd adder_top_01/carry_c2_71/n1_3_01/out 0.33fF
C654 adder_top_01/g0bar adder_top_01/carry_c4_73/n1_4_01/out 1.25fF
C655 adder_top_01/g1 gnd 0.74fF
C656 adder_top_00/p1 adder_top_00/g1bar 1.08fF
C657 adder_top_00/phibar_2 adder_top_00/phibar_1 0.16fF
C658 adder_top_00/xor_53/a_21_n18# vdd 0.02fF
C659 adder_top_00/dff_104/a_16_n67# gnd 0.06fF
C660 vdd adder_top_00/phi 5.14fF
C661 adder_top_01/phi adder_top_01/g0bar 0.97fF
C662 adder_top_01/g2bar adder_top_01/g0bar 2.72fF
C663 adder_top_01/c0_dff adder_top_01/c1 0.11fF
C664 adder_top_01/dff_40/a_66_0# adder_top_01/phibar 0.20fF
C665 adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# adder_top_00/carry_c4_73/n1_3_02/out 0.09fF
C666 adder_top_00/dff_40/a_66_0# adder_top_00/phibar 0.20fF
C667 adder_top_01/dff_47/a_37_n69# adder_top_01/phibar 0.30fF
C668 adder_top_01/carry_c3_72/n1_3_02/out adder_top_01/phibar 0.13fF
C669 adder_top_00/dff_42/a_16_n67# adder_top_00/dff_42/a_37_n69# 0.15fF
C670 adder_top_01/phibar adder_top_01/dff_42/a_66_0# 0.20fF
C671 adder_top_01/c1 adder_top_01/s1_in 0.35fF
C672 B3 gnd 0.22fF
C673 adder_top_00/c0_dff adder_top_00/phibar 9.05fF
C674 vdd adder_top_00/xor_51/a_21_n18# 0.02fF
C675 adder_top_00/carry_c3_72/p2_2_11/out gnd 0.12fF
C676 vdd adder_top_00/a1_dff 1.90fF
C677 adder_top_01/dff_47/a_16_n67# adder_top_01/phibar 0.38fF
C678 adder_top_00/g3bar adder_top_00/g3 0.07fF
C679 adder_top_00/p2 gnd 0.76fF
C680 adder_top_00/phi_2 vdd 0.33fF
C681 adder_top_00/dff_100/a_37_n69# vdd 0.19fF
C682 adder_top_01/c1bar adder_top_01/c1 0.07fF
C683 adder_top_00/carry_c4_73/n1_3_03/out gnd 0.03fF
C684 vdd A0 0.11fF
C685 adder_top_01/c2 adder_top_01/c1 0.29fF
C686 gnd adder_top_01/c4bar 0.06fF
C687 adder_top_01/phibar adder_top_01/phibar_2 0.34fF
C688 adder_top_01/carry_c2_71/p2_2_10/out gnd 0.12fF
C689 adder_top_00/carry_c1_70/n1_3_00/out adder_top_00/c0_dff 0.12fF
C690 adder_top_00/p3 gnd 0.43fF
C691 gnd B4 0.11fF
C692 gnd adder_top_01/carry_c4_73/n1_4_01/out 0.11fF
C693 B5 C4_0 0.11fF
C694 adder_top_00/c0_dff adder_top_00/s0_in 0.35fF
C695 adder_top_00/p2 adder_top_00/p0 0.22fF
C696 adder_top_01/dff_104/a_37_n69# adder_top_01/phibar 0.30fF
C697 adder_top_00/c3bar gnd 0.15fF
C698 adder_top_01/phi gnd 5.09fF
C699 adder_top_01/g2bar gnd 0.46fF
C700 adder_top_00/p0 adder_top_00/p3 0.11fF
C701 vdd adder_top_00/dff_100/a_16_n67# 0.10fF
C702 adder_top_01/xor_51/a_21_n18# vdd 0.02fF
C703 adder_top_01/c3 adder_top_01/p3 1.31fF
C704 adder_top_00/xor_55/a_21_n18# gnd 0.09fF
C705 adder_top_00/g1bar adder_top_00/phibar 1.82fF
C706 C0 clk 0.11fF
C707 adder_top_00/a3_dff gnd 0.10fF
C708 adder_top_01/dff_44/a_66_0# gnd 0.01fF
C709 adder_top_00/c2 adder_top_00/c1 0.29fF
C710 vdd adder_top_01/carry_c4_73/n3_3_20/in_1 0.17fF
C711 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/carry_c4_73/n1_2_00/out 1.42fF
C712 adder_top_00/s1_in vdd 0.26fF
C713 adder_top_00/dff_48/a_37_n69# adder_top_00/phibar 0.30fF
C714 adder_top_01/dff_42/a_16_n67# adder_top_01/phibar 0.38fF
C715 adder_top_01/a2_dff adder_top_01/c0_dff 0.22fF
C716 adder_top_01/s2_in adder_top_01/phibar 0.86fF
C717 adder_top_00/c0_dff adder_top_00/b1_dff 0.11fF
C718 adder_top_00/g2 adder_top_00/c0_dff 0.22fF
C719 adder_top_00/carry_c4_73/n1_3_02/out adder_top_00/carry_c4_73/n3_3_20/in_2 0.09fF
C720 adder_top_00/g1bar adder_top_00/carry_c3_72/n1_2_00/out 0.65fF
C721 adder_top_01/c4_in adder_top_01/c3 0.29fF
C722 adder_top_00/dff_46/a_37_n69# vdd 0.19fF
C723 adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/carry_c4_73/n3_3_20/in_1 0.09fF
C724 C4_0 B6 0.11fF
C725 vdd adder_top_01/carry_c3_72/n1_3_01/out 0.50fF
C726 S3 gnd 0.01fF
C727 adder_top_01/a1_dff vdd 1.90fF
C728 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/g2bar 0.11fF
C729 adder_top_01/dff_44/a_37_n69# adder_top_01/phibar 0.30fF
C730 adder_top_01/dff_103/a_16_n67# vdd 0.10fF
C731 adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# adder_top_00/g1bar 0.09fF
C732 vdd adder_top_01/carry_c4_73/n1_3_02/out 0.28fF
C733 adder_top_00/g2bar adder_top_00/carry_c4_73/n3_3_20/in_1 0.15fF
C734 adder_top_00/b3_dff adder_top_00/g3bar 0.41fF
C735 adder_top_00/dff_43/a_66_0# adder_top_00/phibar 0.20fF
C736 adder_top_01/c3bar adder_top_01/carry_c3_72/p2_2_10/out 0.11fF
C737 adder_top_00/phibar adder_top_00/g3 0.11fF
C738 adder_top_00/carry_c2_71/p2_2_11/out adder_top_00/phi 0.09fF
C739 adder_top_01/b3_dff gnd 0.12fF
C740 adder_top_01/phibar_1 clk 0.07fF
C741 adder_top_00/dff_44/a_16_n67# gnd 0.06fF
C742 adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/g0bar 0.11fF
C743 adder_top_01/phibar_1 adder_top_01/phibar_2 0.16fF
C744 adder_top_00/g2 adder_top_00/g1bar 0.22fF
C745 adder_top_00/carry_c4_73/n1_3_02/out vdd 0.28fF
C746 adder_top_00/b1_dff adder_top_00/g1bar 0.41fF
C747 adder_top_01/carry_c4_73/n3_3_20/a_16_n71# adder_top_01/carry_c4_73/n3_3_20/in_1 0.21fF
C748 adder_top_00/c3 adder_top_00/p2 0.11fF
C749 adder_top_01/g1 adder_top_01/phibar 0.11fF
C750 adder_top_01/g1bar adder_top_01/a1_dff 0.15fF
C751 adder_top_01/dff_40/a_16_n67# gnd 0.06fF
C752 adder_top_00/g2bar adder_top_00/g0bar 2.72fF
C753 adder_top_00/dff_42/a_16_n67# adder_top_00/phibar 0.38fF
C754 gnd adder_top_01/dff_43/a_16_n67# 0.06fF
C755 adder_top_01/carry_c2_71/n3_3_20/a_16_n71# adder_top_01/g1 0.21fF
C756 vdd adder_top_00/phi_1 0.22fF
C757 adder_top_01/g1bar adder_top_01/carry_c4_73/n1_3_02/out 0.86fF
C758 adder_top_00/c3 adder_top_00/p3 1.31fF
C759 adder_top_01/dff_42/a_16_n67# adder_top_01/dff_42/a_37_n69# 0.15fF
C760 adder_top_00/dff_48/a_16_n67# adder_top_00/dff_48/a_37_n69# 0.15fF
C761 adder_top_00/carry_c2_71/n3_3_20/a_16_n71# gnd 0.08fF
C762 adder_top_00/s3_in gnd 0.11fF
C763 adder_top_00/g0 adder_top_00/carry_c1_70/p2_1_10/out 0.66fF
C764 adder_top_01/carry_c1_70/n3_2_20/a_16_n62# adder_top_01/carry_c1_70/p2_1_10/out 0.21fF
C765 adder_top_01/g3 adder_top_01/c0_dff 0.11fF
C766 adder_top_00/dff_40/a_66_0# vdd 0.19fF
C767 adder_top_00/g2 adder_top_00/g3 0.47fF
C768 adder_top_00/g1bar adder_top_00/carry_c4_73/n3_3_20/in_2 0.15fF
C769 adder_top_00/c3 adder_top_00/c3bar 0.07fF
C770 adder_top_00/c0_dff vdd 4.01fF
C771 adder_top_01/dff_47/a_66_0# gnd 0.01fF
C772 adder_top_01/p0 adder_top_01/g0bar 2.73fF
C773 adder_top_01/carry_c4_73/n1_3_02/out adder_top_01/carry_c4_73/n1_3_03/out 0.11fF
C774 adder_top_01/phi adder_top_01/g2 0.52fF
C775 adder_top_01/g2bar adder_top_01/g2 0.18fF
C776 adder_top_01/g1 adder_top_01/carry_c2_71/p2_2_11/out 0.09fF
C777 adder_top_01/c3bar adder_top_01/carry_c3_72/p2_2_12/out 0.22fF
C778 adder_top_00/g2bar adder_top_00/phi 0.22fF
C779 adder_top_00/dff_48/a_66_0# adder_top_00/phibar 0.20fF
C780 adder_top_01/phibar B4 2.11fF
C781 adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# adder_top_00/carry_c4_73/n3_3_20/in_1 0.48fF
C782 adder_top_01/phibar adder_top_01/carry_c4_73/n1_4_01/out 0.40fF
C783 adder_top_01/carry_c2_71/p2_2_10/out adder_top_01/carry_c2_71/n3_3_20/a_16_n71# 0.11fF
C784 adder_top_00/dff_101/a_37_n69# adder_top_00/dff_101/a_16_n67# 0.15fF
C785 B4 A5 4.29fF
C786 adder_top_01/carry_c4_73/n1_2_00/out adder_top_01/g0bar 0.11fF
C787 A2 gnd 0.22fF
C788 adder_top_01/p3 adder_top_01/carry_c4_73/n1_3_02/out 0.12fF
C789 adder_top_01/phi adder_top_01/phibar 9.21fF
C790 vdd adder_top_00/phibar_1 0.44fF
C791 adder_top_01/g2bar adder_top_01/phibar 2.61fF
C792 adder_top_01/dff_100/a_66_0# gnd 0.01fF
C793 C0 B3 4.71fF
C794 vdd adder_top_00/c1bar 0.21fF
C795 adder_top_01/dff_48/a_37_n69# adder_top_01/phibar 0.30fF
C796 adder_top_01/dff_44/a_66_0# adder_top_01/phibar 0.20fF
C797 adder_top_01/carry_c3_72/p2_2_11/out gnd 0.12fF
C798 adder_top_00/carry_c4_73/n3_3_20/in_2 adder_top_00/g3 0.99fF
C799 gnd adder_top_00/b0_dff 0.23fF
C800 adder_top_00/g1bar vdd 1.18fF
C801 adder_top_01/c2 adder_top_01/c0_dff 0.11fF
C802 adder_top_00/phi adder_top_00/carry_c1_70/p2_1_10/out 0.26fF
C803 adder_top_01/carry_c2_71/p2_2_10/out adder_top_01/carry_c2_71/p2_2_11/out 1.12fF
C804 adder_top_00/dff_48/a_37_n69# vdd 0.19fF
C805 adder_top_00/g3bar adder_top_00/p3 0.13fF
C806 adder_top_00/c2 gnd 0.16fF
C807 adder_top_01/p0 gnd 0.87fF
C808 adder_top_00/dff_41/a_37_n69# adder_top_00/phibar 0.30fF
C809 adder_top_00/p1 adder_top_00/p2 3.44fF
C810 adder_top_01/b2_dff adder_top_01/g2bar 0.41fF
C811 adder_top_00/p0 adder_top_00/b0_dff 0.35fF
C812 adder_top_01/p2 adder_top_01/phi 1.33fF
C813 adder_top_01/p2 adder_top_01/g2bar 1.98fF
C814 adder_top_00/p1 adder_top_00/p3 0.31fF
C815 gnd adder_top_01/carry_c4_73/n1_2_00/out 0.15fF
C816 adder_top_01/phi adder_top_01/carry_c1_70/p2_1_10/out 0.26fF
C817 adder_top_01/phi adder_top_01/carry_c3_72/p2_2_10/out 0.09fF
C818 adder_top_01/phi adder_top_01/carry_c2_71/p2_2_11/out 0.09fF
C819 adder_top_00/dff_45/a_37_n69# adder_top_00/phibar 0.30fF
C820 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# adder_top_00/carry_c3_72/p2_2_12/out 0.22fF
C821 adder_top_01/xor_57/a_21_n18# vdd 0.02fF
C822 clk B0 0.11fF
C823 adder_top_01/dff_46/a_16_n67# gnd 0.06fF
C824 adder_top_00/c2 adder_top_00/p0 0.11fF
C825 S2 vdd 0.10fF
C826 adder_top_00/carry_c2_71/n1_3_01/out gnd 0.03fF
C827 adder_top_01/g2bar adder_top_01/carry_c4_73/p2_2x2_10/a_16_0# 0.09fF
C828 adder_top_00/dff_43/a_66_0# vdd 0.19fF
C829 adder_top_00/g3bar adder_top_00/a3_dff 0.15fF
C830 vdd adder_top_00/g3 0.60fF
C831 adder_top_00/g2 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# 0.21fF
C832 adder_top_00/c3 adder_top_00/s3_in 0.35fF
C833 adder_top_00/carry_c2_71/n1_2_02/out adder_top_00/carry_c2_71/n1_3_01/out 0.87fF
C834 adder_top_01/phi_3 gnd 0.04fF
C835 adder_top_00/a2_dff vdd 1.90fF
C836 adder_top_00/dff_41/a_66_0# gnd 0.01fF
C837 adder_top_00/carry_c3_72/p2_2_10/out adder_top_00/carry_c3_72/n3_4_20/a_16_n80# 0.11fF
C838 adder_top_00/dff_104/a_16_n67# adder_top_00/phibar 0.38fF
C839 adder_top_01/xor_90/a_21_n18# vdd 0.02fF
C840 adder_top_00/carry_c2_71/n1_3_01/out adder_top_00/p0 0.12fF
C841 A1 gnd 0.22fF
C842 adder_top_01/dff_40/a_16_n67# adder_top_01/phibar 0.38fF
C843 adder_top_01/phibar adder_top_01/dff_43/a_16_n67# 0.38fF
C844 vdd adder_top_01/dff_40/a_66_0# 0.19fF
C845 B3 adder_top_00/phibar 0.86fF
C846 vdd adder_top_00/dff_42/a_16_n67# 0.10fF
C847 adder_top_01/dff_47/a_37_n69# vdd 0.19fF
C848 adder_top_01/carry_c3_72/n1_3_02/out vdd 0.32fF
C849 adder_top_01/dff_101/a_16_n67# gnd 0.06fF
C850 vdd adder_top_01/dff_42/a_66_0# 0.19fF
C851 adder_top_00/p2 adder_top_00/phibar 0.54fF
C852 vdd clk 1.17fF
C853 vdd adder_top_00/a0_dff 1.79fF
C854 adder_top_00/carry_c3_72/n1_3_01/out adder_top_00/p2 0.12fF
C855 adder_top_01/dff_47/a_16_n67# vdd 0.10fF
C856 adder_top_01/s3_in adder_top_01/c3 0.35fF
C857 adder_top_00/carry_c4_73/n1_3_03/out adder_top_00/phibar 1.27fF
C858 A2 B1 4.43fF
C859 adder_top_00/dff_101/a_16_n67# gnd 0.06fF
C860 adder_top_00/p3 adder_top_00/phibar 0.22fF
C861 vdd adder_top_01/phibar_2 0.63fF
C862 adder_top_01/dff_47/a_66_0# adder_top_01/phibar 0.20fF
C863 S4 gnd 0.01fF
C864 adder_top_00/p2 adder_top_00/carry_c3_72/n1_2_00/out 0.10fF
C865 adder_top_01/c0_dff adder_top_01/c3 0.11fF
C866 adder_top_00/carry_c1_70/n3_2_20/a_16_n62# adder_top_00/carry_c1_70/p2_1_10/out 0.21fF
C867 adder_top_01/dff_45/a_16_n67# gnd 0.06fF
C868 adder_top_01/phi adder_top_01/carry_c3_72/p2_2_12/out 0.29fF
C869 vdd adder_top_00/b2_dff 1.58fF
C870 adder_top_01/carry_c3_72/p2_2_11/out adder_top_01/g2 0.09fF
C871 adder_top_00/dff_48/a_66_0# vdd 0.19fF
C872 adder_top_00/g1 adder_top_00/g0bar 0.22fF
C873 adder_top_00/c2 adder_top_00/s2_in 0.35fF
C874 A3 clk 0.11fF
C875 adder_top_01/dff_104/a_37_n69# vdd 0.19fF
C876 adder_top_00/b3_dff vdd 1.58fF
C877 adder_top_00/c3 adder_top_00/c2 0.29fF
C878 adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/carry_c3_72/p2_2_12/out 1.23fF
C879 adder_top_01/c2 adder_top_01/c3 0.29fF
C880 adder_top_01/c3bar vdd 0.32fF
C881 adder_top_01/xor_57/a_21_n18# adder_top_01/p3 0.48fF
C882 adder_top_00/carry_c2_71/p2_2_10/out gnd 0.12fF
C883 adder_top_00/g2bar adder_top_00/c0_dff 0.11fF
C884 adder_top_01/g1 adder_top_01/p1 0.22fF
C885 adder_top_01/b0_dff vdd 1.47fF
C886 adder_top_01/dff_100/a_66_0# adder_top_01/phibar 0.20fF
C887 adder_top_01/g2 adder_top_01/p0 0.11fF
C888 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/carry_c4_73/n3_3_20/in_1 0.09fF
C889 adder_top_00/carry_c3_72/p2_2_11/out adder_top_00/g2 0.09fF
C890 adder_top_01/dff_42/a_16_n67# vdd 0.10fF
C891 gnd adder_top_00/c4_in 0.06fF
C892 adder_top_01/s2_in vdd 0.26fF
C893 adder_top_00/p2 adder_top_00/g2 0.22fF
C894 adder_top_00/carry_c3_72/p2_2_10/out adder_top_00/carry_c3_72/p2_2_11/out 1.20fF
C895 C8 vdd 0.10fF
C896 adder_top_00/dff_46/a_66_0# gnd 0.01fF
C897 adder_top_00/xor_57/a_21_n18# adder_top_00/b3_dff 0.01fF
C898 adder_top_01/p0 adder_top_01/phibar 0.54fF
C899 adder_top_01/dff_46/a_37_n69# adder_top_01/dff_46/a_16_n67# 0.15fF
C900 adder_top_00/g1 adder_top_00/phi 4.72fF
C901 vdd adder_top_01/carry_c4_73/p2_2x2_11/a_16_0# 0.20fF
C902 adder_top_01/dff_44/a_37_n69# vdd 0.19fF
C903 adder_top_00/c3bar adder_top_00/carry_c3_72/p2_2_12/out 0.22fF
C904 adder_top_00/dff_41/a_37_n69# vdd 0.19fF
C905 gnd adder_top_00/c1 0.16fF
C906 S5 gnd 0.01fF
C907 adder_top_00/dff_44/a_16_n67# adder_top_00/phibar 0.38fF
C908 adder_top_00/dff_102/a_66_0# gnd 0.01fF
C909 adder_top_01/phibar adder_top_01/carry_c4_73/n1_2_00/out 0.20fF
C910 adder_top_00/g2bar adder_top_00/g1bar 0.11fF
C911 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/g0bar 1.25fF
C912 adder_top_01/dff_48/a_66_0# gnd 0.01fF
C913 adder_top_01/dff_46/a_16_n67# adder_top_01/phibar 0.38fF
C914 adder_top_01/c2bar gnd 0.17fF
C915 adder_top_00/dff_45/a_37_n69# vdd 0.19fF
C916 adder_top_01/g3 adder_top_01/carry_c4_73/n3_3_20/in_1 0.20fF
C917 adder_top_01/dff_104/a_16_n67# adder_top_01/dff_104/a_37_n69# 0.15fF
C918 adder_top_00/carry_c2_71/n1_2_00/out gnd 0.15fF
C919 adder_top_01/carry_c3_72/p2_2_11/out adder_top_01/carry_c3_72/p2_2_10/out 1.20fF
C920 adder_top_00/carry_c3_72/p2_2_10/out adder_top_00/c3bar 0.11fF
C921 gnd adder_top_00/dff_101/a_66_0# 0.01fF
C922 adder_top_00/p0 adder_top_00/c1 0.11fF
C923 adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/g0bar 0.09fF
C924 adder_top_01/carry_c2_71/n1_2_02/out gnd 0.04fF
C925 adder_top_00/c0_dff adder_top_00/carry_c3_72/n1_3_02/out 0.12fF
C926 adder_top_01/a0_dff adder_top_01/g0bar 0.15fF
C927 adder_top_00/carry_c4_73/n1_3_03/out adder_top_00/carry_c4_73/n3_3_20/in_2 0.09fF
C928 adder_top_01/p2 adder_top_01/p0 0.22fF
C929 adder_top_01/phi adder_top_01/p1 1.24fF
C930 A4 gnd 8.30fF
C931 adder_top_01/g1 vdd 0.49fF
C932 adder_top_00/g0bar adder_top_00/g0 0.07fF
C933 adder_top_01/xor_92/a_21_n18# adder_top_01/s2_in 0.48fF
C934 adder_top_01/dff_103/a_66_0# gnd 0.01fF
C935 adder_top_01/g1bar adder_top_01/carry_c4_73/p2_2x2_11/a_16_0# 0.09fF
C936 adder_top_00/dff_104/a_16_n67# vdd 0.10fF
C937 adder_top_00/s3_in adder_top_00/phibar 0.96fF
C938 adder_top_01/dff_101/a_37_n69# adder_top_01/dff_101/a_16_n67# 0.15fF
C939 adder_top_00/p1 adder_top_00/c2 0.11fF
C940 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/phi 0.11fF
C941 adder_top_00/g2bar adder_top_00/g3 0.22fF
C942 adder_top_01/dff_101/a_16_n67# adder_top_01/phibar 0.38fF
C943 adder_top_01/carry_c4_73/n1_2_00/out adder_top_01/carry_c4_73/p2_2x2_10/a_16_0# 0.09fF
C944 B3 vdd 0.65fF
C945 adder_top_01/a1_dff adder_top_01/c0_dff 0.11fF
C946 adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/phi 0.10fF
C947 adder_top_00/carry_c3_72/p2_2_11/out vdd 0.10fF
C948 adder_top_00/g2bar adder_top_00/a2_dff 0.15fF
C949 adder_top_00/p2 vdd 2.48fF
C950 adder_top_01/dff_40/a_37_n69# adder_top_01/phibar 0.30fF
C951 adder_top_01/dff_44/a_16_n67# adder_top_01/dff_44/a_37_n69# 0.15fF
C952 adder_top_00/carry_c4_73/n1_3_03/out vdd 0.28fF
C953 A7 gnd 0.11fF
C954 vdd adder_top_01/c4bar 0.52fF
C955 adder_top_01/carry_c2_71/p2_2_10/out vdd 0.10fF
C956 adder_top_00/p3 vdd 3.55fF
C957 adder_top_01/carry_c3_72/n1_2_00/out gnd 0.15fF
C958 adder_top_00/phi adder_top_00/g0 0.53fF
C959 vdd B4 0.76fF
C960 adder_top_01/dff_45/a_16_n67# adder_top_01/phibar 0.38fF
C961 adder_top_01/a0_dff gnd 0.23fF
C962 adder_top_01/g1 adder_top_01/g1bar 0.07fF
C963 vdd adder_top_01/carry_c4_73/n1_4_01/out 0.34fF
C964 adder_top_01/carry_c4_73/n3_3_20/in_2 gnd 0.12fF
C965 adder_top_00/c3 adder_top_00/c4_in 0.29fF
C966 A2 adder_top_00/phibar 1.34fF
C967 adder_top_01/carry_c3_72/p2_2_11/out adder_top_01/carry_c3_72/p2_2_12/out 1.23fF
C968 adder_top_00/c4bar adder_top_00/g3 0.11fF
C969 adder_top_00/c3bar vdd 0.32fF
C970 adder_top_01/phi vdd 5.14fF
C971 adder_top_00/phi adder_top_00/g0bar 0.97fF
C972 adder_top_01/g2bar vdd 1.10fF
C973 adder_top_01/xor_93/a_21_n18# gnd 0.09fF
C974 gnd adder_top_01/g0bar 3.81fF
C975 adder_top_01/dff_41/a_16_n67# gnd 0.06fF
C976 adder_top_00/xor_55/a_21_n18# vdd 0.02fF
C977 adder_top_00/dff_45/a_16_n67# adder_top_00/dff_45/a_37_n69# 0.15fF
C978 adder_top_00/dff_103/a_16_n67# gnd 0.06fF
C979 C4_0 clk 0.11fF
C980 adder_top_01/dff_48/a_37_n69# vdd 0.19fF
C981 vdd adder_top_00/a3_dff 1.90fF
C982 adder_top_01/dff_44/a_66_0# vdd 0.19fF
C983 adder_top_00/xor_57/a_21_n18# adder_top_00/p3 0.48fF
C984 adder_top_01/b3_dff adder_top_01/g3bar 0.41fF
C985 adder_top_01/carry_c1_70/n1_3_00/out gnd 0.03fF
C986 adder_top_00/dff_44/a_16_n67# adder_top_00/dff_44/a_37_n69# 0.15fF
C987 adder_top_01/carry_c1_70/n3_2_20/a_16_n62# adder_top_01/g0 0.11fF
C988 adder_top_00/g2bar adder_top_00/b2_dff 0.41fF
C989 gnd adder_top_01/xor_91/a_21_n18# 0.09fF
C990 S3 vdd 0.10fF
C991 adder_top_01/g1bar adder_top_01/carry_c4_73/n1_4_01/out 0.22fF
C992 adder_top_01/carry_c4_73/n3_3_20/a_16_n71# adder_top_01/c4bar 0.75fF
C993 adder_top_01/dff_43/a_66_0# gnd 0.01fF
C994 adder_top_01/phi adder_top_01/g1bar 0.43fF
C995 adder_top_00/carry_c2_71/n1_3_01/out adder_top_00/phibar 0.13fF
C996 adder_top_01/g2bar adder_top_01/g1bar 0.11fF
C997 adder_top_01/b3_dff vdd 1.58fF
C998 adder_top_01/dff_102/a_66_0# gnd 0.01fF
C999 adder_top_00/dff_44/a_16_n67# vdd 0.10fF
C1000 adder_top_00/dff_47/a_37_n69# adder_top_00/phibar 0.30fF
C1001 adder_top_01/dff_48/a_66_0# adder_top_01/phibar 0.20fF
C1002 adder_top_00/g1 adder_top_00/c0_dff 0.11fF
C1003 adder_top_00/dff_41/a_66_0# adder_top_00/phibar 0.20fF
C1004 adder_top_01/carry_c4_73/n1_3_03/out adder_top_01/carry_c4_73/n1_4_01/out 1.42fF
C1005 adder_top_01/carry_c2_71/n3_3_20/a_16_n71# adder_top_01/c2bar 0.75fF
C1006 adder_top_01/carry_c2_71/n1_2_02/out adder_top_01/phibar 0.83fF
C1007 adder_top_00/carry_c2_71/n1_2_02/out gnd 0.04fF
C1008 adder_top_00/phi A0 0.07fF
C1009 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/carry_c4_73/n1_3_02/out 1.39fF
C1010 A1 adder_top_00/phibar 1.70fF
C1011 A4 adder_top_01/phibar 1.75fF
C1012 adder_top_01/dff_45/a_66_0# gnd 0.01fF
C1013 adder_top_01/dff_40/a_16_n67# vdd 0.10fF
C1014 adder_top_00/carry_c1_70/n3_2_20/a_16_n62# adder_top_00/g0 0.11fF
C1015 adder_top_00/dff_43/a_16_n67# gnd 0.06fF
C1016 adder_top_00/p0 gnd 0.87fF
C1017 adder_top_01/p3 adder_top_01/carry_c4_73/n1_4_01/out 0.12fF
C1018 adder_top_01/dff_43/a_16_n67# adder_top_01/dff_43/a_37_n69# 0.15fF
C1019 adder_top_01/dff_103/a_66_0# adder_top_01/phibar 0.20fF
C1020 adder_top_00/c2 adder_top_00/xor_92/a_21_n18# 0.01fF
C1021 vdd adder_top_01/dff_43/a_16_n67# 0.10fF
C1022 adder_top_01/c4_in adder_top_01/c4bar 0.07fF
C1023 adder_top_00/xor_91/a_21_n18# adder_top_00/c1 0.01fF
C1024 adder_top_00/s3_in vdd 0.26fF
C1025 adder_top_01/phi adder_top_01/p3 1.55fF
C1026 adder_top_01/c2bar adder_top_01/carry_c2_71/p2_2_11/out 0.11fF
C1027 adder_top_00/dff_101/a_16_n67# adder_top_00/phibar 0.38fF
C1028 adder_top_01/g2bar adder_top_01/p3 0.64fF
C1029 gnd S1 0.01fF
C1030 adder_top_00/dff_45/a_66_0# gnd 0.01fF
C1031 adder_top_00/g1 adder_top_00/g1bar 0.07fF
C1032 adder_top_01/g0 adder_top_01/phi 0.53fF
C1033 adder_top_01/p1 adder_top_01/p0 6.88fF
C1034 adder_top_00/p1 adder_top_00/c1 1.64fF
C1035 adder_top_00/dff_102/a_16_n67# gnd 0.06fF
C1036 gnd adder_top_00/carry_c4_73/n3_3_20/a_16_n71# 0.08fF
C1037 adder_top_01/dff_47/a_66_0# vdd 0.19fF
C1038 A7 adder_top_01/phibar 1.09fF
C1039 adder_top_00/p1 adder_top_00/carry_c2_71/n1_2_00/out 0.10fF
C1040 adder_top_00/dff_46/a_16_n67# gnd 0.06fF
C1041 adder_top_00/xor_90/a_21_n18# gnd 0.09fF
C1042 adder_top_01/g2 adder_top_01/g0bar 2.76fF
C1043 adder_top_01/carry_c3_72/n1_2_00/out adder_top_01/phibar 0.24fF
C1044 adder_top_00/dff_104/a_37_n69# adder_top_00/phibar 0.30fF
C1045 adder_top_00/dff_100/a_37_n69# adder_top_00/dff_100/a_16_n67# 0.15fF
C1046 adder_top_01/phi_1 gnd 0.22fF
C1047 adder_top_01/xor_55/a_21_n18# gnd 0.09fF
C1048 adder_top_00/carry_c4_73/n1_2_00/out adder_top_00/p3 0.10fF
C1049 A2 vdd 0.65fF
C1050 adder_top_01/a3_dff adder_top_01/b3_dff 2.18fF
C1051 adder_top_01/dff_100/a_66_0# vdd 0.19fF
C1052 adder_top_00/p2 adder_top_00/g2bar 1.98fF
C1053 adder_top_01/b3_dff adder_top_01/p3 0.35fF
C1054 adder_top_01/xor_90/a_21_n18# adder_top_01/c0_dff 0.01fF
C1055 adder_top_01/phibar adder_top_01/g0bar 5.92fF
C1056 adder_top_01/dff_41/a_16_n67# adder_top_01/phibar 0.38fF
C1057 adder_top_00/phibar adder_top_00/c4_in 0.96fF
C1058 adder_top_01/carry_c3_72/p2_2_11/out vdd 0.10fF
C1059 vdd adder_top_00/b0_dff 1.47fF
C1060 adder_top_00/g2bar adder_top_00/p3 0.64fF
C1061 adder_top_01/carry_c1_70/n1_3_00/out adder_top_01/phibar 0.69fF
C1062 adder_top_01/p2 adder_top_01/carry_c3_72/n1_2_00/out 0.10fF
C1063 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/g1bar 0.22fF
C1064 adder_top_00/dff_46/a_66_0# adder_top_00/phibar 0.20fF
C1065 adder_top_01/b1_dff gnd 0.21fF
C1066 gnd adder_top_00/s2_in 0.11fF
C1067 adder_top_01/carry_c3_72/n1_3_02/out adder_top_01/c0_dff 0.12fF
C1068 adder_top_00/c0_dff adder_top_00/g0bar 0.43fF
C1069 B1 gnd 0.22fF
C1070 adder_top_00/c3 gnd 0.06fF
C1071 C4_0 B4 0.11fF
C1072 A1 B0 4.29fF
C1073 adder_top_00/c2 vdd 1.41fF
C1074 vdd adder_top_01/p0 2.48fF
C1075 adder_top_00/dff_102/a_66_0# adder_top_00/phibar 0.20fF
C1076 adder_top_01/g2 gnd 1.36fF
C1077 gnd adder_top_00/dff_100/a_66_0# 0.01fF
C1078 adder_top_01/dff_43/a_66_0# adder_top_01/phibar 0.20fF
C1079 adder_top_01/p2 adder_top_01/g0bar 1.20fF
C1080 vdd adder_top_01/carry_c4_73/n1_2_00/out 0.17fF
C1081 adder_top_00/c1bar adder_top_00/g0 0.11fF
C1082 adder_top_01/s0_in gnd 0.11fF
C1083 adder_top_00/carry_c2_71/n1_2_00/out adder_top_00/phibar 0.24fF
C1084 adder_top_01/dff_46/a_16_n67# vdd 0.10fF
C1085 adder_top_00/phibar adder_top_00/dff_101/a_66_0# 0.20fF
C1086 adder_top_01/dff_102/a_66_0# adder_top_01/phibar 0.20fF
C1087 adder_top_00/carry_c2_71/n1_3_01/out vdd 0.33fF
C1088 adder_top_01/dff_48/a_16_n67# adder_top_01/dff_48/a_37_n69# 0.15fF
C1089 adder_top_00/carry_c2_71/p2_2_11/out adder_top_00/carry_c2_71/n3_3_20/a_16_n71# 0.22fF
C1090 adder_top_01/phibar gnd 3.60fF
C1091 adder_top_00/carry_c4_73/n1_4_01/out adder_top_00/g3 0.11fF
C1092 adder_top_00/dff_47/a_37_n69# vdd 0.19fF
C1093 adder_top_00/phi_2 adder_top_00/phi_1 0.07fF
C1094 adder_top_00/c0_dff adder_top_00/phi 1.49fF
C1095 gnd A5 0.11fF
C1096 adder_top_01/carry_c2_71/n3_3_20/a_16_n71# gnd 0.08fF
C1097 adder_top_01/phi_3 vdd 0.42fF
C1098 vdd adder_top_00/dff_41/a_66_0# 0.19fF
C1099 adder_top_00/g1bar adder_top_00/g0bar 2.98fF
C1100 adder_top_00/dff_101/a_37_n69# adder_top_00/phibar 0.30fF
C1101 adder_top_00/carry_c4_73/n3_3_20/in_1 adder_top_00/g3 0.20fF
C1102 adder_top_01/g1bar adder_top_01/p0 0.22fF
C1103 adder_top_01/dff_45/a_66_0# adder_top_01/phibar 0.20fF
C1104 vdd A1 0.65fF
C1105 adder_top_01/c3bar adder_top_01/carry_c3_72/n3_4_20/a_16_n80# 1.26fF
C1106 adder_top_00/c0_dff adder_top_00/a1_dff 0.11fF
C1107 adder_top_01/b2_dff gnd 0.23fF
C1108 gnd adder_top_01/dff_102/a_16_n67# 0.06fF
C1109 adder_top_01/dff_101/a_16_n67# vdd 0.10fF
C1110 adder_top_01/p2 gnd 0.76fF
C1111 adder_top_01/carry_c1_70/p2_1_10/out gnd 0.09fF
C1112 adder_top_01/carry_c2_71/p2_2_11/out gnd 0.12fF
C1113 C0 gnd 0.11fF
C1114 adder_top_01/a2_dff adder_top_01/g2bar 0.15fF
C1115 gnd adder_top_01/carry_c3_72/p2_2_10/out 0.12fF
C1116 adder_top_01/dff_40/a_37_n69# vdd 0.19fF
C1117 adder_top_00/g3bar gnd 0.03fF
C1118 adder_top_00/dff_101/a_16_n67# vdd 0.10fF
C1119 adder_top_00/g1bar adder_top_00/phi 0.43fF
C1120 adder_top_00/xor_91/a_21_n18# gnd 0.09fF
C1121 B2 clk 0.11fF
C1122 adder_top_01/c2 adder_top_01/s2_in 0.35fF
C1123 S4 vdd 0.10fF
C1124 adder_top_01/phibar adder_top_01/dff_103/a_37_n69# 0.30fF
C1125 adder_top_00/p1 gnd 5.12fF
C1126 vdd adder_top_01/dff_45/a_16_n67# 0.10fF
C1127 adder_top_01/p0 adder_top_01/p3 0.11fF
C1128 adder_top_00/g1bar adder_top_00/a1_dff 0.15fF
C1129 adder_top_00/dff_104/a_37_n69# vdd 0.19fF
C1130 adder_top_00/phibar_2 gnd 0.12fF
C1131 adder_top_00/dff_103/a_16_n67# adder_top_00/phibar 0.38fF
C1132 adder_top_01/carry_c4_73/n1_2_00/out adder_top_01/p3 0.10fF
C1133 adder_top_00/p1 adder_top_00/p0 6.88fF
C1134 adder_top_01/carry_c1_70/n3_2_20/a_16_n62# adder_top_01/c1bar 0.60fF
C1135 adder_top_00/carry_c2_71/p2_2_10/out vdd 0.10fF
C1136 adder_top_01/g1 adder_top_01/c0_dff 0.11fF
C1137 adder_top_01/phibar_1 gnd 0.12fF
C1138 adder_top_00/phi adder_top_00/g3 0.42fF
C1139 adder_top_00/g0bar adder_top_00/a0_dff 0.15fF
C1140 adder_top_01/g3 adder_top_01/c4bar 0.11fF
C1141 vdd adder_top_00/c4_in 0.57fF
C1142 adder_top_01/xor_57/a_21_n18# Gnd 0.74fF
C1143 adder_top_01/carry_c4_73/p2_2x2_11/a_16_0# Gnd 0.12fF
C1144 adder_top_01/carry_c4_73/n1_3_03/out Gnd 1.50fF
C1145 adder_top_01/carry_c4_73/n3_3_20/in_1 Gnd 1.82fF
C1146 adder_top_01/carry_c4_73/p2_2x2_10/a_16_0# Gnd 0.12fF
C1147 adder_top_01/g2bar Gnd 1.62fF
C1148 adder_top_01/carry_c4_73/n1_4_01/out Gnd 2.20fF
C1149 adder_top_01/carry_c4_73/n3_3_20/a_16_n71# Gnd 0.83fF
C1150 adder_top_01/g3 Gnd 1.43fF
C1151 adder_top_01/c4bar Gnd 1.51fF
C1152 adder_top_01/carry_c4_73/n1_3_02/out Gnd 0.90fF
C1153 adder_top_01/p3 Gnd 2.29fF
C1154 adder_top_01/carry_c4_73/n1_2_00/out Gnd 1.30fF
C1155 adder_top_01/xor_55/a_21_n18# Gnd 0.74fF
C1156 adder_top_01/dff_48/a_37_n69# Gnd 1.11fF
C1157 adder_top_01/dff_48/a_16_n67# Gnd 1.07fF
C1158 adder_top_01/dff_48/a_66_0# Gnd 1.11fF
C1159 adder_top_01/g3bar Gnd 1.03fF
C1160 adder_top_01/xor_53/a_21_n18# Gnd 0.74fF
C1161 adder_top_01/dff_47/a_37_n69# Gnd 1.11fF
C1162 adder_top_01/dff_47/a_16_n67# Gnd 1.07fF
C1163 B7 Gnd 3.92fF
C1164 adder_top_01/dff_47/a_66_0# Gnd 1.11fF
C1165 adder_top_01/phi_3 Gnd 0.70fF
C1166 adder_top_01/xor_51/a_21_n18# Gnd 0.74fF
C1167 adder_top_01/a3_dff Gnd 1.37fF
C1168 adder_top_01/dff_46/a_37_n69# Gnd 1.11fF
C1169 adder_top_01/dff_46/a_16_n67# Gnd 1.07fF
C1170 A7 Gnd 0.42fF
C1171 adder_top_01/dff_46/a_66_0# Gnd 1.11fF
C1172 adder_top_01/carry_c1_70/n3_2_20/a_16_n62# Gnd 0.77fF
C1173 adder_top_01/g0 Gnd 1.12fF
C1174 adder_top_01/c1bar Gnd 0.77fF
C1175 adder_top_01/p0 Gnd 2.72fF
C1176 adder_top_01/c0_dff Gnd 3.45fF
C1177 adder_top_01/carry_c1_70/n1_3_00/out Gnd 0.81fF
C1178 adder_top_01/carry_c1_70/p2_1_10/out Gnd 1.11fF
C1179 adder_top_01/b2_dff Gnd 1.68fF
C1180 adder_top_01/dff_45/a_37_n69# Gnd 1.11fF
C1181 adder_top_01/dff_45/a_16_n67# Gnd 1.07fF
C1182 B6 Gnd 3.92fF
C1183 adder_top_01/dff_45/a_66_0# Gnd 1.11fF
C1184 adder_top_01/a2_dff Gnd 1.37fF
C1185 adder_top_01/dff_44/a_37_n69# Gnd 1.11fF
C1186 adder_top_01/dff_44/a_16_n67# Gnd 1.07fF
C1187 A6 Gnd 1.38fF
C1188 adder_top_01/dff_44/a_66_0# Gnd 1.11fF
C1189 adder_top_01/phibar_1 Gnd 0.44fF
C1190 adder_top_01/s3_in Gnd 1.14fF
C1191 adder_top_01/xor_93/a_21_n18# Gnd 0.74fF
C1192 adder_top_01/dff_43/a_37_n69# Gnd 1.11fF
C1193 adder_top_01/dff_43/a_16_n67# Gnd 1.07fF
C1194 B5 Gnd 8.04fF
C1195 adder_top_01/dff_43/a_66_0# Gnd 1.11fF
C1196 adder_top_01/phi_1 Gnd 0.60fF
C1197 adder_top_01/s2_in Gnd 1.09fF
C1198 adder_top_01/xor_92/a_21_n18# Gnd 0.74fF
C1199 adder_top_01/dff_42/a_37_n69# Gnd 1.11fF
C1200 adder_top_01/dff_42/a_16_n67# Gnd 1.07fF
C1201 A5 Gnd 0.42fF
C1202 adder_top_01/dff_42/a_66_0# Gnd 1.11fF
C1203 adder_top_01/g0bar Gnd 3.01fF
C1204 adder_top_01/s1_in Gnd 1.03fF
C1205 adder_top_01/xor_91/a_21_n18# Gnd 0.74fF
C1206 adder_top_01/dff_41/a_37_n69# Gnd 1.11fF
C1207 adder_top_01/dff_41/a_16_n67# Gnd 1.07fF
C1208 B4 Gnd 6.43fF
C1209 adder_top_01/dff_41/a_66_0# Gnd 1.11fF
C1210 adder_top_01/s0_in Gnd 1.01fF
C1211 adder_top_01/xor_90/a_21_n18# Gnd 0.74fF
C1212 adder_top_01/a0_dff Gnd 1.55fF
C1213 adder_top_01/dff_40/a_37_n69# Gnd 1.11fF
C1214 adder_top_01/dff_40/a_16_n67# Gnd 1.07fF
C1215 A4 Gnd 1.72fF
C1216 adder_top_01/dff_40/a_66_0# Gnd 1.11fF
C1217 adder_top_01/carry_c3_72/p2_2_11/out Gnd 1.34fF
C1218 adder_top_01/carry_c3_72/n1_3_01/out Gnd 2.14fF
C1219 adder_top_01/carry_c3_72/p2_2_10/out Gnd 2.08fF
C1220 adder_top_01/carry_c3_72/n1_2_00/out Gnd 1.13fF
C1221 adder_top_01/carry_c3_72/n1_3_02/out Gnd 0.96fF
C1222 adder_top_01/carry_c3_72/n3_4_20/a_16_n80# Gnd 1.57fF
C1223 adder_top_01/carry_c3_72/p2_2_12/out Gnd 2.22fF
C1224 adder_top_01/g2 Gnd 1.48fF
C1225 adder_top_01/c3bar Gnd 1.96fF
C1226 adder_top_01/p2 Gnd 3.59fF
C1227 adder_top_01/c1 Gnd 1.30fF
C1228 S7 Gnd 0.90fF
C1229 adder_top_01/dff_103/a_37_n69# Gnd 1.11fF
C1230 adder_top_01/dff_103/a_16_n67# Gnd 1.07fF
C1231 adder_top_01/dff_103/a_66_0# Gnd 1.11fF
C1232 C8 Gnd 0.90fF
C1233 adder_top_01/dff_104/a_37_n69# Gnd 1.11fF
C1234 adder_top_01/dff_104/a_16_n67# Gnd 1.07fF
C1235 adder_top_01/dff_104/a_66_0# Gnd 1.11fF
C1236 adder_top_01/phibar_2 Gnd 0.55fF
C1237 S6 Gnd 0.90fF
C1238 adder_top_01/dff_102/a_37_n69# Gnd 1.11fF
C1239 adder_top_01/dff_102/a_16_n67# Gnd 1.07fF
C1240 adder_top_01/dff_102/a_66_0# Gnd 1.11fF
C1241 S5 Gnd 0.90fF
C1242 adder_top_01/dff_101/a_37_n69# Gnd 1.11fF
C1243 adder_top_01/dff_101/a_16_n67# Gnd 1.07fF
C1244 adder_top_01/dff_101/a_66_0# Gnd 1.11fF
C1245 S4 Gnd 0.85fF
C1246 adder_top_01/dff_100/a_37_n69# Gnd 1.11fF
C1247 adder_top_01/dff_100/a_16_n67# Gnd 1.07fF
C1248 adder_top_01/dff_100/a_66_0# Gnd 1.11fF
C1249 adder_top_01/phi_2 Gnd 0.69fF
C1250 adder_top_01/carry_c2_71/n3_3_20/a_16_n71# Gnd 0.83fF
C1251 adder_top_01/carry_c2_71/p2_2_11/out Gnd 1.06fF
C1252 adder_top_01/c2bar Gnd 1.51fF
C1253 adder_top_01/carry_c2_71/n1_2_02/out Gnd 0.50fF
C1254 adder_top_01/carry_c2_71/p2_2_10/out Gnd 2.01fF
C1255 adder_top_01/carry_c2_71/n1_3_01/out Gnd 0.95fF
C1256 adder_top_01/p1 Gnd 3.33fF
C1257 adder_top_01/carry_c2_71/n1_2_00/out Gnd 0.98fF
C1258 adder_top_00/xor_57/a_21_n18# Gnd 0.74fF
C1259 adder_top_00/carry_c4_73/p2_2x2_11/a_16_0# Gnd 0.12fF
C1260 adder_top_00/carry_c4_73/n1_3_03/out Gnd 1.50fF
C1261 adder_top_00/carry_c4_73/n3_3_20/in_1 Gnd 1.82fF
C1262 adder_top_00/carry_c4_73/p2_2x2_10/a_16_0# Gnd 0.12fF
C1263 adder_top_00/g2bar Gnd 1.62fF
C1264 adder_top_00/carry_c4_73/n1_4_01/out Gnd 2.20fF
C1265 adder_top_00/carry_c4_73/n3_3_20/a_16_n71# Gnd 0.83fF
C1266 adder_top_00/g3 Gnd 1.43fF
C1267 adder_top_00/c4bar Gnd 1.51fF
C1268 adder_top_00/carry_c4_73/n1_3_02/out Gnd 0.90fF
C1269 adder_top_00/p3 Gnd 2.29fF
C1270 adder_top_00/carry_c4_73/n1_2_00/out Gnd 1.30fF
C1271 adder_top_00/xor_55/a_21_n18# Gnd 0.74fF
C1272 adder_top_00/dff_48/a_37_n69# Gnd 1.11fF
C1273 adder_top_00/dff_48/a_16_n67# Gnd 1.07fF
C1274 C0 Gnd 1.38fF
C1275 adder_top_00/dff_48/a_66_0# Gnd 1.11fF
C1276 adder_top_00/g3bar Gnd 1.03fF
C1277 adder_top_00/xor_53/a_21_n18# Gnd 0.74fF
C1278 adder_top_00/dff_47/a_37_n69# Gnd 1.11fF
C1279 adder_top_00/dff_47/a_16_n67# Gnd 1.07fF
C1280 B3 Gnd 3.92fF
C1281 adder_top_00/dff_47/a_66_0# Gnd 1.11fF
C1282 adder_top_00/phi_3 Gnd 0.70fF
C1283 adder_top_00/xor_51/a_21_n18# Gnd 0.74fF
C1284 adder_top_00/a3_dff Gnd 1.37fF
C1285 adder_top_00/dff_46/a_37_n69# Gnd 1.11fF
C1286 adder_top_00/dff_46/a_16_n67# Gnd 1.07fF
C1287 A3 Gnd 0.42fF
C1288 adder_top_00/dff_46/a_66_0# Gnd 1.11fF
C1289 adder_top_00/carry_c1_70/n3_2_20/a_16_n62# Gnd 0.77fF
C1290 adder_top_00/g0 Gnd 1.12fF
C1291 adder_top_00/c1bar Gnd 0.77fF
C1292 adder_top_00/p0 Gnd 2.72fF
C1293 adder_top_00/c0_dff Gnd 3.45fF
C1294 adder_top_00/carry_c1_70/n1_3_00/out Gnd 0.81fF
C1295 adder_top_00/carry_c1_70/p2_1_10/out Gnd 1.11fF
C1296 adder_top_00/b2_dff Gnd 1.68fF
C1297 adder_top_00/dff_45/a_37_n69# Gnd 1.11fF
C1298 adder_top_00/dff_45/a_16_n67# Gnd 1.07fF
C1299 B2 Gnd 3.92fF
C1300 adder_top_00/dff_45/a_66_0# Gnd 1.11fF
C1301 adder_top_00/a2_dff Gnd 1.37fF
C1302 adder_top_00/dff_44/a_37_n69# Gnd 1.11fF
C1303 adder_top_00/dff_44/a_16_n67# Gnd 1.07fF
C1304 A2 Gnd 0.42fF
C1305 adder_top_00/dff_44/a_66_0# Gnd 1.11fF
C1306 adder_top_00/phibar_1 Gnd 0.44fF
C1307 adder_top_00/s3_in Gnd 1.14fF
C1308 adder_top_00/xor_93/a_21_n18# Gnd 0.74fF
C1309 adder_top_00/dff_43/a_37_n69# Gnd 1.11fF
C1310 adder_top_00/dff_43/a_16_n67# Gnd 1.07fF
C1311 B1 Gnd 8.04fF
C1312 adder_top_00/dff_43/a_66_0# Gnd 1.11fF
C1313 gnd Gnd 379.94fF
C1314 adder_top_00/phi_1 Gnd 0.60fF
C1315 clk Gnd 2.08fF
C1316 vdd Gnd 866.56fF
C1317 adder_top_00/s2_in Gnd 1.09fF
C1318 adder_top_00/xor_92/a_21_n18# Gnd 0.74fF
C1319 adder_top_00/dff_42/a_37_n69# Gnd 1.11fF
C1320 adder_top_00/dff_42/a_16_n67# Gnd 1.07fF
C1321 A1 Gnd 0.42fF
C1322 adder_top_00/dff_42/a_66_0# Gnd 1.11fF
C1323 adder_top_00/g0bar Gnd 3.01fF
C1324 adder_top_00/s1_in Gnd 1.03fF
C1325 adder_top_00/xor_91/a_21_n18# Gnd 0.74fF
C1326 adder_top_00/dff_41/a_37_n69# Gnd 1.11fF
C1327 adder_top_00/dff_41/a_16_n67# Gnd 1.07fF
C1328 B0 Gnd 6.43fF
C1329 adder_top_00/dff_41/a_66_0# Gnd 1.11fF
C1330 adder_top_00/s0_in Gnd 1.01fF
C1331 adder_top_00/xor_90/a_21_n18# Gnd 0.74fF
C1332 adder_top_00/a0_dff Gnd 1.55fF
C1333 adder_top_00/dff_40/a_37_n69# Gnd 1.11fF
C1334 adder_top_00/dff_40/a_16_n67# Gnd 1.07fF
C1335 A0 Gnd 0.77fF
C1336 adder_top_00/dff_40/a_66_0# Gnd 1.11fF
C1337 adder_top_00/carry_c3_72/p2_2_11/out Gnd 1.34fF
C1338 adder_top_00/carry_c3_72/n1_3_01/out Gnd 2.14fF
C1339 adder_top_00/carry_c3_72/p2_2_10/out Gnd 2.08fF
C1340 adder_top_00/carry_c3_72/n1_2_00/out Gnd 1.13fF
C1341 adder_top_00/carry_c3_72/n1_3_02/out Gnd 0.96fF
C1342 adder_top_00/carry_c3_72/n3_4_20/a_16_n80# Gnd 1.57fF
C1343 adder_top_00/carry_c3_72/p2_2_12/out Gnd 2.22fF
C1344 adder_top_00/g2 Gnd 1.48fF
C1345 adder_top_00/c3bar Gnd 1.96fF
C1346 adder_top_00/p2 Gnd 3.59fF
C1347 adder_top_00/c1 Gnd 1.30fF
C1348 S3 Gnd 0.73fF
C1349 adder_top_00/dff_103/a_37_n69# Gnd 1.11fF
C1350 adder_top_00/dff_103/a_16_n67# Gnd 1.07fF
C1351 adder_top_00/dff_103/a_66_0# Gnd 1.11fF
C1352 C4_0 Gnd 39.46fF
C1353 adder_top_00/dff_104/a_37_n69# Gnd 1.11fF
C1354 adder_top_00/dff_104/a_16_n67# Gnd 1.07fF
C1355 adder_top_00/dff_104/a_66_0# Gnd 1.11fF
C1356 adder_top_00/phibar_2 Gnd 0.55fF
C1357 S2 Gnd 0.90fF
C1358 adder_top_00/dff_102/a_37_n69# Gnd 1.11fF
C1359 adder_top_00/dff_102/a_16_n67# Gnd 1.07fF
C1360 adder_top_00/dff_102/a_66_0# Gnd 1.11fF
C1361 S1 Gnd 0.90fF
C1362 adder_top_00/dff_101/a_37_n69# Gnd 1.11fF
C1363 adder_top_00/dff_101/a_16_n67# Gnd 1.07fF
C1364 adder_top_00/dff_101/a_66_0# Gnd 1.11fF
C1365 S0 Gnd 0.90fF
C1366 adder_top_00/dff_100/a_37_n69# Gnd 1.11fF
C1367 adder_top_00/dff_100/a_16_n67# Gnd 1.07fF
C1368 adder_top_00/dff_100/a_66_0# Gnd 1.11fF
C1369 adder_top_00/phi_2 Gnd 0.69fF
C1370 adder_top_00/carry_c2_71/n3_3_20/a_16_n71# Gnd 0.83fF
C1371 adder_top_00/carry_c2_71/p2_2_11/out Gnd 1.06fF
C1372 adder_top_00/c2bar Gnd 1.51fF
C1373 adder_top_00/carry_c2_71/n1_2_02/out Gnd 0.50fF
C1374 adder_top_00/carry_c2_71/p2_2_10/out Gnd 2.01fF
C1375 adder_top_00/carry_c2_71/n1_3_01/out Gnd 0.95fF
C1376 adder_top_00/p1 Gnd 3.33fF
C1377 adder_top_00/carry_c2_71/n1_2_00/out Gnd 0.98fF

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
meas tran tb trig v(adder_top_00/phibar) val=0.9 td=6.4n rise=1 targ v(C4_0) val=0.9 td=6.4n rise=1
meas tran tl1 trig v(adder_top_01/phibar) val=0.9 td=8.4n rise=1 targ v(adder_top_01/c0_dff) val=0.9 td=8.4n rise=1
meas tran te1 trig v(adder_top_01/phi) val=0.9 td=9.8n rise=1 targ v(adder_top_01/s3_in) val=0.9 td=9.8n fall=1
meas tran s7 find v(S7) at=12.5n
let tpd8 = tl0 + te0 + tb + tl1 + te1
set s_tpd8 = $&tpd8
set s_s7 = $&s7
alterparam TCLK = 1.22n
reset
run
meas tran iavg avg i(VVDD) from=4.88n to=17.08n
let p = -1.8*iavg
set p_base = $&p
alterparam TCLK = 2n
reset
run
echo
echo "tpd Cin0 -> S7, 8-bit mode      : $s_tpd8 s   (S7 after = $s_s7 V)"
echo "Pavg at 820 MHz                 : $p_base W"
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q2-PartII-Base8-Post"
plot v(C0) v(adder_top_00/c4_in)+2 v(C4_0)+4 v(adder_top_01/s3_in)+6 v(S7)+8 v(C8)+10 xlimit 3n 13n
.endc
.end
