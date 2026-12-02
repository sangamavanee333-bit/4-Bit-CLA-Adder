.include "TSMC_180nm.txt"

.param SUPPLY = 1.8
.param LAM = 0.09u
.param LCH = {2*LAM}
.param WN = 0.36u
.param WP = {2.5*WN}

.global VDD

VVDD VDD 0 {SUPPLY}

.param TCLK = 2n
.param TSU = 98p
.param TH = 41p
VCLK clk 0 PULSE({SUPPLY} 0 {TCLK/2} 25p 25p {TCLK/2-50p} {TCLK})
VA0 A0 0 PULSE(0 {SUPPLY} {2*TCLK} 50p 50p {2*TCLK-50p} {4*TCLK})
VA1 A1 0 DC {SUPPLY}
VA2 A2 0 DC {SUPPLY}
VA3 A3 0 DC {SUPPLY}
VB0 B0 0 DC {SUPPLY}
VB1 B1 0 DC 0
VB2 B2 0 DC 0
VB3 B3 0 DC 0
VC0 C0 0 DC 0


.subckt INV_LOAD IN OUT VDD GND
MP_LOAD OUT IN VDD VDD CMOSP W=1.8u L=0.18u
MN_LOAD OUT IN GND GND CMOSN W=0.9u L=0.18u
.ends INV_LOAD
M1000 phi phi_3 vdd vdd CMOSP W=2.7u L=0.18u ad=3.159p pd=13.14u as=62.32p ps=337u
M1001 phi phi_3 gnd Gnd CMOSN W=1.08u L=0.18u ad=1.264p pd=6.66u as=33.66p ps=229.5u
M1002 gnd phi_3 phi Gnd CMOSN W=1.08u L=0.18u ad=0p pd=0u as=0p ps=0u
M1003 phi phi_3 gnd Gnd CMOSN W=1.08u L=0.18u ad=0p pd=0u as=0p ps=0u
M1004 vdd phi_3 phi vdd CMOSP W=2.7u L=0.18u ad=0p pd=0u as=0p ps=0u
M1005 phi phi_3 vdd vdd CMOSP W=2.7u L=0.18u ad=0p pd=0u as=0p ps=0u
M1006 carry_c2_71/n1_2_00/a_16_n42# phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1007 carry_c2_71/n1_2_00/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1008 carry_c2_71/n1_2_00/out p1 carry_c2_71/n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1009 carry_c2_71/n1_2_02/a_16_n42# phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1010 carry_c2_71/n1_2_02/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1011 carry_c2_71/n1_2_02/out c0_dff carry_c2_71/n1_2_02/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1012 carry_c2_71/n1_3_01/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1013 carry_c2_71/n1_3_01/a_25_n53# p0 carry_c2_71/n1_3_01/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1014 carry_c2_71/n1_3_01/a_16_n53# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1015 carry_c2_71/n1_3_01/out p1 carry_c2_71/n1_3_01/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1016 carry_c2_71/p2_2_10/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1017 carry_c2_71/p2_2_10/a_24_0# carry_c2_71/n1_2_00/out carry_c2_71/p2_2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1018 carry_c2_71/p2_2_10/out g0bar carry_c2_71/p2_2_10/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1019 carry_c2_71/p2_2_10/out phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1020 carry_c2_71/p2_2_11/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1021 carry_c2_71/p2_2_11/a_24_0# carry_c2_71/n1_3_01/out carry_c2_71/p2_2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1022 carry_c2_71/p2_2_11/out carry_c2_71/n1_2_02/out carry_c2_71/p2_2_11/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1023 carry_c2_71/p2_2_11/out phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1024 c2bar phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1025 c2bar g1 carry_c2_71/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=1.037p pd=5.76u as=1.102p ps=5.94u
M1026 carry_c2_71/n3_3_20/a_16_n71# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1027 carry_c2_71/n3_3_20/a_16_n71# carry_c2_71/p2_2_10/out c2bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1028 c2bar carry_c2_71/p2_2_11/out carry_c2_71/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1029 phi_2 phi_1 vdd vdd CMOSP W=1.8u L=0.18u ad=0.972p pd=4.68u as=0p ps=0u
M1030 phi_2 phi_1 gnd Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1031 dff_100/a_16_0# s0_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1032 S0 dff_100/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1033 dff_100/a_16_n67# phibar dff_100/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1034 gnd phibar dff_100/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1035 dff_100/a_66_0# phibar dff_100/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1036 S0 dff_100/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1037 dff_100/a_45_n69# dff_100/a_16_n67# dff_100/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1038 dff_100/a_66_n69# dff_100/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1039 vdd phibar dff_100/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1040 dff_100/a_16_n67# s0_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1041 dff_100/a_66_0# dff_100/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1042 dff_101/a_16_0# s1_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1043 S1 dff_101/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1044 dff_101/a_16_n67# phibar dff_101/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1045 gnd phibar dff_101/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1046 dff_101/a_66_0# phibar dff_101/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1047 S1 dff_101/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1048 dff_101/a_45_n69# dff_101/a_16_n67# dff_101/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1049 dff_101/a_66_n69# dff_101/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1050 vdd phibar dff_101/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1051 dff_101/a_16_n67# s1_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1052 dff_101/a_66_0# dff_101/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1053 dff_102/a_16_0# s2_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1054 S2 dff_102/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1055 dff_102/a_16_n67# phibar dff_102/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1056 gnd phibar dff_102/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1057 dff_102/a_66_0# phibar dff_102/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1058 S2 dff_102/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1059 dff_102/a_45_n69# dff_102/a_16_n67# dff_102/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1060 dff_102/a_66_n69# dff_102/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1061 vdd phibar dff_102/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1062 dff_102/a_16_n67# s2_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1063 dff_102/a_66_0# dff_102/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1064 phibar_2 phibar_1 vdd vdd CMOSP W=1.44u L=0.18u ad=0.9072p pd=4.14u as=0p ps=0u
M1065 vdd phibar_1 phibar_2 vdd CMOSP W=1.44u L=0.18u ad=0p pd=0u as=0p ps=0u
M1066 phibar_2 phibar_1 gnd Gnd CMOSN W=0.63u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1067 gnd phibar_1 phibar_2 Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1068 dff_104/a_16_0# c4_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1069 C4 dff_104/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1070 dff_104/a_16_n67# phibar dff_104/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1071 gnd phibar dff_104/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1072 dff_104/a_66_0# phibar dff_104/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1073 C4 dff_104/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1074 dff_104/a_45_n69# dff_104/a_16_n67# dff_104/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1075 dff_104/a_66_n69# dff_104/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1076 vdd phibar dff_104/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1077 dff_104/a_16_n67# c4_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1078 dff_104/a_66_0# dff_104/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1079 dff_103/a_16_0# s3_in vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1080 S3 dff_103/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1081 dff_103/a_16_n67# phibar dff_103/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1082 gnd phibar dff_103/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1083 dff_103/a_66_0# phibar dff_103/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1084 S3 dff_103/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1085 dff_103/a_45_n69# dff_103/a_16_n67# dff_103/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1086 dff_103/a_66_n69# dff_103/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1087 vdd phibar dff_103/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1088 dff_103/a_16_n67# s3_in gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1089 dff_103/a_66_0# dff_103/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1090 gnd phibar_2 phibar Gnd CMOSN W=1.08u L=0.18u ad=0p pd=0u as=1.296p ps=6.66u
M1091 phibar phibar_2 vdd vdd CMOSP W=2.52u L=0.18u ad=3.175p pd=12.6u as=0p ps=0u
M1092 vdd phibar_2 phibar vdd CMOSP W=2.52u L=0.18u ad=0p pd=0u as=0p ps=0u
M1093 phibar phibar_2 gnd Gnd CMOSN W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1094 gnd phibar_2 phibar Gnd CMOSN W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1095 phibar phibar_2 gnd Gnd CMOSN W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1096 phibar phibar_2 vdd vdd CMOSP W=2.52u L=0.18u ad=0p pd=0u as=0p ps=0u
M1097 vdd phibar_2 phibar vdd CMOSP W=2.52u L=0.18u ad=0p pd=0u as=0p ps=0u
M1098 c1 c1bar vdd vdd CMOSP W=1.8u L=0.18u ad=1.417p pd=7.56u as=0p ps=0u
M1099 c1 c1bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.5508p pd=4.14u as=0p ps=0u
M1100 c2 c2bar vdd vdd CMOSP W=1.8u L=0.18u ad=1.417p pd=7.56u as=0p ps=0u
M1101 c2 c2bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.5508p pd=4.14u as=0p ps=0u
M1102 c3 c3bar vdd vdd CMOSP W=1.8u L=0.18u ad=1.417p pd=7.56u as=0p ps=0u
M1103 c3 c3bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.5508p pd=4.14u as=0p ps=0u
M1104 c4_in c4bar vdd vdd CMOSP W=1.8u L=0.18u ad=0.972p pd=4.68u as=0p ps=0u
M1105 c4_in c4bar gnd Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1106 carry_c3_72/n1_2_00/a_16_n42# phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1107 carry_c3_72/n1_2_00/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1108 carry_c3_72/n1_2_00/out p2 carry_c3_72/n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1109 c3bar phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1110 c3bar carry_c3_72/p2_2_11/out carry_c3_72/n3_4_20/a_16_n80# Gnd CMOSN W=0.72u L=0.18u ad=1.166p pd=6.12u as=1.555p ps=8.64u
M1111 c3bar g2 carry_c3_72/n3_4_20/a_16_n80# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1112 carry_c3_72/n3_4_20/a_16_n80# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1113 carry_c3_72/n3_4_20/a_16_n80# carry_c3_72/p2_2_12/out c3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1114 carry_c3_72/n3_4_20/a_16_n80# carry_c3_72/p2_2_10/out c3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1115 carry_c3_72/n1_3_01/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1116 carry_c3_72/n1_3_01/a_25_n53# p2 carry_c3_72/n1_3_01/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1117 carry_c3_72/n1_3_01/a_16_n53# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1118 carry_c3_72/n1_3_01/out p1 carry_c3_72/n1_3_01/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1119 carry_c3_72/n1_3_02/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1120 carry_c3_72/n1_3_02/a_25_n53# c0_dff carry_c3_72/n1_3_02/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1121 carry_c3_72/n1_3_02/a_16_n53# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1122 carry_c3_72/n1_3_02/out p0 carry_c3_72/n1_3_02/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1123 carry_c3_72/p2_2_10/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1124 carry_c3_72/p2_2_10/a_24_0# carry_c3_72/n1_2_00/out carry_c3_72/p2_2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1125 carry_c3_72/p2_2_10/out g1bar carry_c3_72/p2_2_10/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1126 carry_c3_72/p2_2_10/out phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1127 carry_c3_72/p2_2_11/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1128 carry_c3_72/p2_2_11/a_24_0# carry_c3_72/n1_3_01/out carry_c3_72/p2_2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1129 carry_c3_72/p2_2_11/out g0bar carry_c3_72/p2_2_11/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1130 carry_c3_72/p2_2_11/out phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1131 carry_c3_72/p2_2_12/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1132 carry_c3_72/p2_2_12/a_24_0# carry_c3_72/n1_3_02/out carry_c3_72/p2_2_12/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1133 carry_c3_72/p2_2_12/out carry_c3_72/n1_3_01/out carry_c3_72/p2_2_12/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1134 carry_c3_72/p2_2_12/out phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1135 g0 g0bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1136 g0 g0bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1137 g2 g2bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1138 g2 g2bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1139 g1 g1bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1140 g1 g1bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1141 g3 g3bar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1142 g3 g3bar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1143 dff_40/a_16_0# A0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1144 a0_dff dff_40/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1145 dff_40/a_16_n67# phibar dff_40/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1146 gnd phibar dff_40/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1147 dff_40/a_66_0# phibar dff_40/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1148 a0_dff dff_40/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1149 dff_40/a_45_n69# dff_40/a_16_n67# dff_40/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1150 dff_40/a_66_n69# dff_40/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1151 vdd phibar dff_40/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1152 dff_40/a_16_n67# A0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1153 dff_40/a_66_0# dff_40/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1154 s0_in xor_90/a_21_n18# c0_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0.5994p ps=4.32u
M1155 s0_in c0_dff p0 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1156 xor_90/a_21_n18# p0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1157 c0_dff p0 s0_in vdd CMOSP W=0.99u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1158 xor_90/a_21_n18# p0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1159 s0_in c0_dff xor_90/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1160 dff_41/a_16_0# B0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1161 b0_dff dff_41/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1162 dff_41/a_16_n67# phibar dff_41/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1163 gnd phibar dff_41/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1164 dff_41/a_66_0# phibar dff_41/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1165 b0_dff dff_41/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1166 dff_41/a_45_n69# dff_41/a_16_n67# dff_41/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1167 dff_41/a_66_n69# dff_41/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1168 vdd phibar dff_41/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1169 dff_41/a_16_n67# B0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1170 dff_41/a_66_0# dff_41/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1171 s1_in xor_91/a_21_n18# c1 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1172 s1_in c1 p1 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1173 xor_91/a_21_n18# p1 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1174 c1 p1 s1_in vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1175 xor_91/a_21_n18# p1 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1176 s1_in c1 xor_91/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1177 g0bar a0_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1178 vdd b0_dff g0bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1179 gnd b0_dff nand2_50/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1180 nand2_50/a_16_n44# a0_dff g0bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1181 dff_42/a_16_0# A1 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1182 a1_dff dff_42/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1183 dff_42/a_16_n67# phibar dff_42/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1184 gnd phibar dff_42/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1185 dff_42/a_66_0# phibar dff_42/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1186 a1_dff dff_42/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1187 dff_42/a_45_n69# dff_42/a_16_n67# dff_42/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1188 dff_42/a_66_n69# dff_42/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1189 vdd phibar dff_42/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1190 dff_42/a_16_n67# A1 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1191 dff_42/a_66_0# dff_42/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1192 s2_in xor_92/a_21_n18# c2 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1193 s2_in c2 p2 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1194 xor_92/a_21_n18# p2 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1195 c2 p2 s2_in vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1196 xor_92/a_21_n18# p2 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1197 s2_in c2 xor_92/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1198 g1bar a1_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1199 vdd b1_dff g1bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1200 gnd b1_dff nand2_52/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1201 nand2_52/a_16_n44# a1_dff g1bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1202 phi_1 clk vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1203 phi_1 clk gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1204 dff_43/a_16_0# B1 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1205 b1_dff dff_43/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1206 dff_43/a_16_n67# phibar dff_43/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1207 gnd phibar dff_43/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1208 dff_43/a_66_0# phibar dff_43/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1209 b1_dff dff_43/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1210 dff_43/a_45_n69# dff_43/a_16_n67# dff_43/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1211 dff_43/a_66_n69# dff_43/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1212 vdd phibar dff_43/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1213 dff_43/a_16_n67# B1 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1214 dff_43/a_66_0# dff_43/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1215 s3_in xor_93/a_21_n18# c3 Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1216 s3_in c3 p3 vdd CMOSP W=0.9u L=0.18u ad=0.8505p pd=5.58u as=1.255p ps=8.28u
M1217 xor_93/a_21_n18# p3 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1218 c3 p3 s3_in vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1219 xor_93/a_21_n18# p3 vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1220 s3_in c3 xor_93/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1221 phibar_1 clk vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1222 phibar_1 clk gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1223 dff_44/a_16_0# A2 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1224 a2_dff dff_44/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1225 dff_44/a_16_n67# phibar dff_44/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1226 gnd phibar dff_44/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1227 dff_44/a_66_0# phibar dff_44/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1228 a2_dff dff_44/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1229 dff_44/a_45_n69# dff_44/a_16_n67# dff_44/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1230 dff_44/a_66_n69# dff_44/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1231 vdd phibar dff_44/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1232 dff_44/a_16_n67# A2 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1233 dff_44/a_66_0# dff_44/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1234 dff_45/a_16_0# B2 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1235 b2_dff dff_45/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1236 dff_45/a_16_n67# phibar dff_45/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1237 gnd phibar dff_45/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1238 dff_45/a_66_0# phibar dff_45/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1239 b2_dff dff_45/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1240 dff_45/a_45_n69# dff_45/a_16_n67# dff_45/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1241 dff_45/a_66_n69# dff_45/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1242 vdd phibar dff_45/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1243 dff_45/a_16_n67# B2 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1244 dff_45/a_66_0# dff_45/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1245 g2bar a2_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1246 vdd b2_dff g2bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1247 gnd b2_dff nand2_54/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1248 nand2_54/a_16_n44# a2_dff g2bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1249 carry_c1_70/p2_1_10/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1250 carry_c1_70/p2_1_10/out carry_c1_70/n1_3_00/out carry_c1_70/p2_1_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1251 carry_c1_70/p2_1_10/out phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2673p pd=2.16u as=0p ps=0u
M1252 carry_c1_70/n1_3_00/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1253 carry_c1_70/n1_3_00/a_25_n53# c0_dff carry_c1_70/n1_3_00/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1254 carry_c1_70/n1_3_00/a_16_n53# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1255 carry_c1_70/n1_3_00/out p0 carry_c1_70/n1_3_00/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1256 c1bar phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1257 c1bar carry_c1_70/p2_1_10/out carry_c1_70/n3_2_20/a_16_n62# Gnd CMOSN W=0.72u L=0.18u ad=0.5832p pd=3.06u as=0.972p ps=5.58u
M1258 carry_c1_70/n3_2_20/a_16_n62# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1259 carry_c1_70/n3_2_20/a_16_n62# g0 c1bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1260 dff_46/a_16_0# A3 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1261 a3_dff dff_46/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=0p ps=0u
M1262 dff_46/a_16_n67# phibar dff_46/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1263 gnd phibar dff_46/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1264 dff_46/a_66_0# phibar dff_46/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1265 a3_dff dff_46/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.134p pd=6.48u as=0p ps=0u
M1266 dff_46/a_45_n69# dff_46/a_16_n67# dff_46/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1267 dff_46/a_66_n69# dff_46/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1268 vdd phibar dff_46/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1269 dff_46/a_16_n67# A3 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1270 dff_46/a_66_0# dff_46/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1271 p0 xor_51/a_21_n18# b0_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1272 p0 b0_dff a0_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1273 xor_51/a_21_n18# a0_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1274 b0_dff a0_dff p0 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1275 xor_51/a_21_n18# a0_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1276 p0 b0_dff xor_51/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1277 phi_3 phi_2 vdd vdd CMOSP W=1.89u L=0.18u ad=1.191p pd=5.04u as=0p ps=0u
M1278 phi_3 phi_2 gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5022p pd=2.88u as=0p ps=0u
M1279 vdd phi_2 phi_3 vdd CMOSP W=1.89u L=0.18u ad=0p pd=0u as=0p ps=0u
M1280 gnd phi_2 phi_3 Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1281 dff_47/a_16_0# B3 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1282 b3_dff dff_47/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.5994p pd=4.32u as=0p ps=0u
M1283 dff_47/a_16_n67# phibar dff_47/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1284 gnd phibar dff_47/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1285 dff_47/a_66_0# phibar dff_47/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1286 b3_dff dff_47/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=1.174p pd=6.66u as=0p ps=0u
M1287 dff_47/a_45_n69# dff_47/a_16_n67# dff_47/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1288 dff_47/a_66_n69# dff_47/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1289 vdd phibar dff_47/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1290 dff_47/a_16_n67# B3 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1291 dff_47/a_66_0# dff_47/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1292 p1 xor_53/a_21_n18# b1_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1293 p1 b1_dff a1_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1294 xor_53/a_21_n18# a1_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1295 b1_dff a1_dff p1 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1296 xor_53/a_21_n18# a1_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1297 p1 b1_dff xor_53/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1298 g3bar a3_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1299 vdd b3_dff g3bar vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1300 gnd b3_dff nand2_56/a_16_n44# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1301 nand2_56/a_16_n44# a3_dff g3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1302 dff_48/a_16_0# C0 vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1303 c0_dff dff_48/a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0p pd=0u as=0p ps=0u
M1304 dff_48/a_16_n67# phibar dff_48/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1305 gnd phibar dff_48/a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1306 dff_48/a_66_0# phibar dff_48/a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1307 c0_dff dff_48/a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0p pd=0u as=0p ps=0u
M1308 dff_48/a_45_n69# dff_48/a_16_n67# dff_48/a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1309 dff_48/a_66_n69# dff_48/a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1310 vdd phibar dff_48/a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1311 dff_48/a_16_n67# C0 gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1312 dff_48/a_66_0# dff_48/a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1313 p2 xor_55/a_21_n18# b2_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1314 p2 b2_dff a2_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1315 xor_55/a_21_n18# a2_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1316 b2_dff a2_dff p2 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1317 xor_55/a_21_n18# a2_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1318 p2 b2_dff xor_55/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
M1319 carry_c4_73/n1_2_00/a_16_n42# phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1320 carry_c4_73/n1_2_00/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1321 carry_c4_73/n1_2_00/out p3 carry_c4_73/n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1322 carry_c4_73/n1_3_02/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1323 carry_c4_73/n1_3_02/a_25_n53# p3 carry_c4_73/n1_3_02/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1324 carry_c4_73/n1_3_02/a_16_n53# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1325 carry_c4_73/n1_3_02/out p2 carry_c4_73/n1_3_02/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1326 carry_c4_73/n1_3_03/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1327 carry_c4_73/n1_3_03/a_25_n53# c0_dff carry_c4_73/n1_3_03/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1328 carry_c4_73/n1_3_03/a_16_n53# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1329 carry_c4_73/n1_3_03/out p0 carry_c4_73/n1_3_03/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1330 c4bar phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1331 c4bar carry_c4_73/n3_3_20/in_1 carry_c4_73/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=1.037p pd=5.76u as=1.102p ps=5.94u
M1332 carry_c4_73/n3_3_20/a_16_n71# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1333 carry_c4_73/n3_3_20/a_16_n71# carry_c4_73/n3_3_20/in_2 c4bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1334 c4bar g3 carry_c4_73/n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1335 carry_c4_73/n1_4_01/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1336 carry_c4_73/n1_4_01/out p1 carry_c4_73/n1_4_01/a_32_n64# Gnd CMOSN W=0.9u L=0.18u ad=0.567p pd=3.06u as=0.486p ps=2.88u
M1337 carry_c4_73/n1_4_01/a_32_n64# p2 carry_c4_73/n1_4_01/a_25_n64# Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1338 carry_c4_73/n1_4_01/a_25_n64# p3 carry_c4_73/n1_4_01/a_16_n64# Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0.567p ps=3.06u
M1339 carry_c4_73/n1_4_01/a_16_n64# phi gnd Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1340 carry_c4_73/p2_2x2_10/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=1.053p pd=5.94u as=0p ps=0u
M1341 carry_c4_73/p2_2x2_10/a_16_0# carry_c4_73/n1_2_00/out carry_c4_73/p2_2x2_10/a_34_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1342 carry_c4_73/p2_2x2_10/a_50_0# carry_c4_73/n1_4_01/out carry_c4_73/p2_2x2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1343 carry_c4_73/p2_2x2_10/a_34_0# g2bar carry_c4_73/n3_3_20/in_1 vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.972p ps=5.76u
M1344 carry_c4_73/n3_3_20/in_1 g0bar carry_c4_73/p2_2x2_10/a_50_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1345 carry_c4_73/n3_3_20/in_1 phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1346 carry_c4_73/p2_2x2_11/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=1.053p pd=5.94u as=0p ps=0u
M1347 carry_c4_73/p2_2x2_11/a_16_0# carry_c4_73/n1_3_02/out carry_c4_73/p2_2x2_11/a_34_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1348 carry_c4_73/p2_2x2_11/a_50_0# carry_c4_73/n1_4_01/out carry_c4_73/p2_2x2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1349 carry_c4_73/p2_2x2_11/a_34_0# g1bar carry_c4_73/n3_3_20/in_2 vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.972p ps=5.76u
M1350 carry_c4_73/n3_3_20/in_2 carry_c4_73/n1_3_03/out carry_c4_73/p2_2x2_11/a_50_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1351 carry_c4_73/n3_3_20/in_2 phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1352 p3 xor_57/a_21_n18# b3_dff Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1353 p3 b3_dff a3_dff vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1354 xor_57/a_21_n18# a3_dff gnd Gnd CMOSN W=0.36u L=0.18u ad=0.324p pd=3.24u as=0p ps=0u
M1355 b3_dff a3_dff p3 vdd CMOSP W=0.99u L=0.18u ad=0p pd=0u as=0p ps=0u
M1356 xor_57/a_21_n18# a3_dff vdd vdd CMOSP W=0.9u L=0.18u ad=0.405p pd=2.7u as=0p ps=0u
M1357 p3 b3_dff xor_57/a_21_n18# Gnd CMOSN W=0.36u L=0.18u ad=0p pd=0u as=0p ps=0u
C0 c1 p0 0.11fF
C1 g1 g1bar 0.07fF
C2 g3 p3 0.32fF
C3 carry_c4_73/p2_2x2_11/a_16_0# g1bar 0.09fF
C4 vdd xor_93/a_21_n18# 0.02fF
C5 phibar p0 0.54fF
C6 b2_dff gnd 0.23fF
C7 carry_c3_72/p2_2_12/out phi 0.29fF
C8 phibar c4_in 0.96fF
C9 a3_dff b3_dff 2.18fF
C10 carry_c2_71/p2_2_10/out carry_c2_71/n3_3_20/a_16_n71# 0.11fF
C11 phibar carry_c3_72/n1_3_01/out 1.65fF
C12 c1bar vdd 0.21fF
C13 gnd xor_51/a_21_n18# 0.09fF
C14 dff_46/a_37_n69# vdd 0.19fF
C15 p0 c2 0.11fF
C16 gnd b3_dff 0.12fF
C17 vdd c3 1.41fF
C18 gnd A0 8.12fF
C19 vdd dff_101/a_37_n69# 0.19fF
C20 phibar dff_40/a_66_0# 0.20fF
C21 c0_dff g0bar 0.43fF
C22 g2bar g1bar 0.11fF
C23 gnd s2_in 0.11fF
C24 B0 phi 0.35fF
C25 phibar dff_42/a_37_n69# 0.30fF
C26 carry_c3_72/p2_2_12/out carry_c3_72/p2_2_11/out 1.23fF
C27 gnd carry_c4_73/n1_3_02/out 0.03fF
C28 A2 gnd 0.11fF
C29 dff_46/a_16_n67# phibar 0.38fF
C30 phibar B3 0.86fF
C31 a2_dff gnd 0.23fF
C32 phi p1 1.24fF
C33 g2bar p3 0.64fF
C34 gnd S1 0.01fF
C35 gnd g3 1.46fF
C36 dff_102/a_66_0# gnd 0.01fF
C37 vdd phibar_1 0.44fF
C38 vdd c1 1.41fF
C39 carry_c4_73/p2_2x2_10/a_16_0# g2bar 0.09fF
C40 vdd a1_dff 1.90fF
C41 g1 carry_c2_71/n1_2_02/out 0.11fF
C42 dff_44/a_16_n67# gnd 0.06fF
C43 c0_dff carry_c3_72/n1_3_02/out 0.12fF
C44 g1 gnd 0.74fF
C45 carry_c1_70/p2_1_10/out gnd 0.09fF
C46 g0 vdd 0.11fF
C47 c2bar vdd 0.32fF
C48 vdd phibar 12.49fF
C49 carry_c4_73/n3_3_20/in_2 carry_c4_73/n1_3_02/out 0.09fF
C50 dff_45/a_37_n69# dff_45/a_16_n67# 0.15fF
C51 vdd c2 1.41fF
C52 g2 c0_dff 0.22fF
C53 vdd dff_43/a_66_0# 0.19fF
C54 vdd dff_102/a_16_n67# 0.10fF
C55 g3 carry_c4_73/n3_3_20/in_2 0.99fF
C56 carry_c4_73/n3_3_20/a_16_n71# c4bar 0.75fF
C57 phibar dff_48/a_66_0# 0.20fF
C58 xor_55/a_21_n18# p2 0.48fF
C59 vdd dff_41/a_37_n69# 0.19fF
C60 carry_c4_73/n3_3_20/in_1 carry_c4_73/n3_3_20/a_16_n71# 0.21fF
C61 gnd g2bar 0.46fF
C62 carry_c2_71/p2_2_10/out carry_c2_71/p2_2_11/out 1.12fF
C63 dff_100/a_66_0# gnd 0.01fF
C64 vdd dff_47/a_66_0# 0.19fF
C65 phibar carry_c2_71/n1_3_01/out 0.13fF
C66 B1 gnd 0.11fF
C67 vdd clk 0.53fF
C68 phi carry_c2_71/p2_2_11/out 0.09fF
C69 b1_dff a1_dff 3.25fF
C70 p3 g1bar 0.52fF
C71 carry_c4_73/p2_2x2_11/a_16_0# carry_c4_73/n3_3_20/in_2 0.48fF
C72 phibar dff_101/a_66_0# 0.20fF
C73 xor_92/a_21_n18# c2 0.01fF
C74 phibar b1_dff 0.11fF
C75 c0_dff p0 12.01fF
C76 A3 B2 3.00fF
C77 gnd dff_101/a_16_n67# 0.06fF
C78 dff_45/a_16_n67# gnd 0.06fF
C79 carry_c3_72/n3_4_20/a_16_n80# gnd 0.11fF
C80 phibar dff_43/a_16_n67# 0.38fF
C81 carry_c3_72/n1_2_00/out g1bar 0.65fF
C82 carry_c4_73/n1_4_01/out carry_c4_73/n1_3_03/out 1.42fF
C83 phi p2 1.33fF
C84 dff_104/a_66_0# gnd 0.01fF
C85 g1 g0bar 0.22fF
C86 c3bar carry_c3_72/p2_2_10/out 0.11fF
C87 c1 xor_91/a_21_n18# 0.01fF
C88 c1bar carry_c1_70/n3_2_20/a_16_n62# 0.60fF
C89 phibar carry_c1_70/n1_3_00/out 0.69fF
C90 carry_c2_71/n1_2_00/out gnd 0.15fF
C91 c3bar vdd 0.32fF
C92 phibar dff_103/a_16_n67# 0.38fF
C93 c2bar carry_c2_71/n3_3_20/a_16_n71# 0.75fF
C94 vdd xor_90/a_21_n18# 0.02fF
C95 phi_3 gnd 0.04fF
C96 g0bar g2bar 2.72fF
C97 phibar B0 2.11fF
C98 c1 p1 1.64fF
C99 gnd g1bar 3.50fF
C100 p0 xor_51/a_21_n18# 0.48fF
C101 dff_45/a_66_0# phibar 0.20fF
C102 vdd phibar_2 0.63fF
C103 phibar p1 1.95fF
C104 carry_c4_73/n1_2_00/out carry_c4_73/n1_4_01/out 1.42fF
C105 g2 g3 0.47fF
C106 vdd c0_dff 4.01fF
C107 gnd p3 0.43fF
C108 vdd S2 0.10fF
C109 vdd dff_103/a_37_n69# 0.19fF
C110 vdd s1_in 0.26fF
C111 p1 c2 0.11fF
C112 carry_c2_71/p2_2_10/out phi 0.09fF
C113 dff_41/a_66_0# gnd 0.01fF
C114 dff_102/a_37_n69# phibar 0.30fF
C115 carry_c3_72/n1_2_00/out gnd 0.15fF
C116 dff_46/a_66_0# phibar 0.20fF
C117 g0 carry_c1_70/n3_2_20/a_16_n62# 0.11fF
C118 carry_c4_73/n3_3_20/in_2 g1bar 0.15fF
C119 gnd b0_dff 0.23fF
C120 phi carry_c4_73/n1_4_01/out 0.11fF
C121 gnd dff_42/a_16_n67# 0.06fF
C122 vdd B2 0.65fF
C123 phibar s0_in 0.86fF
C124 p0 g3 0.11fF
C125 carry_c2_71/n1_2_00/out g0bar 0.56fF
C126 dff_40/a_37_n69# dff_40/a_16_n67# 0.15fF
C127 c3 p2 0.11fF
C128 dff_102/a_37_n69# dff_102/a_16_n67# 0.15fF
C129 c3bar carry_c3_72/p2_2_12/out 0.22fF
C130 g2 g2bar 0.18fF
C131 c0_dff b1_dff 0.11fF
C132 p0 g1 0.22fF
C133 a3_dff gnd 0.10fF
C134 dff_44/a_37_n69# phibar 0.30fF
C135 gnd dff_40/a_16_n67# 0.06fF
C136 phi carry_c3_72/p2_2_11/out 0.09fF
C137 vdd b2_dff 1.58fF
C138 b3_dff g3bar 0.41fF
C139 gnd dff_42/a_66_0# 0.01fF
C140 g0bar g1bar 2.98fF
C141 gnd carry_c2_71/n1_2_02/out 0.04fF
C142 g3 c4bar 0.11fF
C143 dff_41/a_16_n67# gnd 0.06fF
C144 carry_c4_73/n3_3_20/in_1 g3 0.20fF
C145 vdd xor_51/a_21_n18# 0.02fF
C146 vdd b3_dff 1.58fF
C147 dff_100/a_16_n67# gnd 0.06fF
C148 vdd A0 0.11fF
C149 c2bar carry_c2_71/p2_2_11/out 0.11fF
C150 vdd s2_in 0.26fF
C151 g0bar p3 0.22fF
C152 p0 g2bar 0.11fF
C153 A1 phibar 1.70fF
C154 gnd dff_48/a_16_n67# 0.06fF
C155 carry_c3_72/n3_4_20/a_16_n80# g2 0.21fF
C156 carry_c1_70/n1_3_00/out c0_dff 0.12fF
C157 vdd carry_c4_73/n1_3_02/out 0.28fF
C158 vdd A2 0.65fF
C159 vdd a2_dff 1.90fF
C160 phibar carry_c4_73/n1_3_03/out 1.27fF
C161 dff_103/a_16_n67# dff_103/a_37_n69# 0.15fF
C162 xor_91/a_21_n18# s1_in 0.48fF
C163 g3bar g3 0.07fF
C164 phibar p2 0.54fF
C165 b0_dff g0bar 0.41fF
C166 dff_100/a_16_n67# dff_100/a_37_n69# 0.15fF
C167 gnd carry_c4_73/n3_3_20/in_2 0.12fF
C168 vdd S1 0.10fF
C169 vdd g3 0.60fF
C170 carry_c4_73/n3_3_20/in_1 g2bar 0.15fF
C171 vdd dff_43/a_37_n69# 0.19fF
C172 dff_103/a_66_0# gnd 0.01fF
C173 vdd dff_102/a_66_0# 0.19fF
C174 phibar dff_104/a_16_n67# 0.38fF
C175 xor_92/a_21_n18# s2_in 0.48fF
C176 p2 c2 1.47fF
C177 c0_dff p1 1.13fF
C178 vdd dff_44/a_16_n67# 0.10fF
C179 xor_90/a_21_n18# s0_in 0.48fF
C180 vdd g1 0.49fF
C181 g2 g1bar 0.22fF
C182 carry_c1_70/p2_1_10/out vdd 0.10fF
C183 vdd carry_c4_73/p2_2x2_11/a_16_0# 0.20fF
C184 phibar dff_48/a_37_n69# 0.30fF
C185 phi_3 phi_2 0.16fF
C186 carry_c4_73/n1_2_00/out phibar 0.20fF
C187 gnd g0bar 3.81fF
C188 phi_1 gnd 0.22fF
C189 c0_dff s0_in 0.35fF
C190 vdd g2bar 1.10fF
C191 vdd dff_100/a_66_0# 0.19fF
C192 p0 g1bar 0.22fF
C193 phibar dff_47/a_16_n67# 0.38fF
C194 gnd S0 0.01fF
C195 c2bar carry_c2_71/p2_2_10/out 0.11fF
C196 vdd B1 0.65fF
C197 s3_in gnd 0.11fF
C198 g0 phi 0.53fF
C199 phibar phi 9.21fF
C200 dff_43/a_16_n67# dff_43/a_37_n69# 0.15fF
C201 p0 p3 0.11fF
C202 carry_c3_72/n3_4_20/a_16_n80# carry_c3_72/p2_2_10/out 0.11fF
C203 c4_in p3 0.11fF
C204 phibar carry_c4_73/n1_4_01/out 0.40fF
C205 gnd carry_c3_72/n1_3_02/out 0.03fF
C206 vdd dff_101/a_16_n67# 0.10fF
C207 c3 xor_93/a_21_n18# 0.01fF
C208 vdd dff_45/a_16_n67# 0.10fF
C209 vdd dff_47/a_37_n69# 0.19fF
C210 dff_104/a_66_0# vdd 0.19fF
C211 p0 b0_dff 0.35fF
C212 g2 gnd 1.36fF
C213 vdd dff_104/a_37_n69# 0.19fF
C214 A3 gnd 0.11fF
C215 vdd carry_c2_71/n1_2_00/out 0.22fF
C216 c0_dff carry_c4_73/n1_3_03/out 0.12fF
C217 dff_44/a_66_0# phibar 0.20fF
C218 g1 carry_c2_71/n3_3_20/a_16_n71# 0.21fF
C219 phi_2 gnd 0.16fF
C220 c0_dff p2 0.32fF
C221 vdd phi_3 0.42fF
C222 carry_c4_73/p2_2x2_10/a_16_0# carry_c4_73/n3_3_20/in_1 0.48fF
C223 dff_42/a_16_n67# dff_42/a_37_n69# 0.15fF
C224 vdd g1bar 1.18fF
C225 p0 gnd 0.87fF
C226 gnd c4_in 0.06fF
C227 g1 p1 0.22fF
C228 g3bar p3 0.13fF
C229 gnd carry_c3_72/n1_3_01/out 0.14fF
C230 c1bar c1 0.07fF
C231 vdd p3 3.55fF
C232 vdd dff_45/a_37_n69# 0.19fF
C233 g0 c1bar 0.11fF
C234 gnd dff_40/a_66_0# 0.01fF
C235 dff_46/a_37_n69# phibar 0.30fF
C236 phibar c3 0.11fF
C237 gnd c4bar 0.06fF
C238 carry_c4_73/n3_3_20/in_1 gnd 0.12fF
C239 vdd dff_41/a_66_0# 0.19fF
C240 carry_c3_72/n3_4_20/a_16_n80# carry_c3_72/p2_2_12/out 0.22fF
C241 phibar dff_101/a_37_n69# 0.30fF
C242 B3 gnd 0.11fF
C243 dff_46/a_16_n67# gnd 0.06fF
C244 carry_c1_70/p2_1_10/out carry_c1_70/n3_2_20/a_16_n62# 0.21fF
C245 vdd carry_c3_72/n1_2_00/out 0.22fF
C246 b2_dff p2 0.35fF
C247 vdd b0_dff 1.47fF
C248 vdd carry_c4_73/p2_2x2_10/a_16_0# 0.20fF
C249 c3 c2 0.29fF
C250 vdd dff_42/a_16_n67# 0.10fF
C251 g2 g0bar 2.76fF
C252 b1_dff g1bar 0.41fF
C253 a3_dff g3bar 0.15fF
C254 c3bar carry_c3_72/p2_2_11/out 0.11fF
C255 dff_44/a_16_n67# dff_44/a_37_n69# 0.15fF
C256 c0_dff phi 1.49fF
C257 gnd carry_c3_72/p2_2_10/out 0.12fF
C258 vdd dff_40/a_37_n69# 0.19fF
C259 carry_c4_73/n1_3_03/out carry_c4_73/n1_3_02/out 0.11fF
C260 xor_55/a_21_n18# b2_dff 0.01fF
C261 a3_dff vdd 1.90fF
C262 vdd dff_40/a_16_n67# 0.10fF
C263 gnd S3 0.01fF
C264 gnd g3bar 0.03fF
C265 vdd dff_42/a_66_0# 0.19fF
C266 c4bar carry_c4_73/n3_3_20/in_2 0.11fF
C267 vdd carry_c2_71/n1_2_02/out 0.28fF
C268 carry_c4_73/n3_3_20/in_1 carry_c4_73/n3_3_20/in_2 1.03fF
C269 phi_1 phi_2 0.07fF
C270 vdd dff_41/a_16_n67# 0.10fF
C271 vdd gnd 22.01fF
C272 p0 g0bar 2.73fF
C273 g1 carry_c2_71/p2_2_11/out 0.09fF
C274 vdd dff_100/a_16_n67# 0.10fF
C275 phibar a1_dff 0.11fF
C276 g0bar carry_c3_72/n1_3_01/out 0.78fF
C277 g0 phibar 2.56fF
C278 carry_c2_71/n1_2_00/out p1 0.10fF
C279 c1 c2 0.29fF
C280 g3 p2 0.32fF
C281 vdd dff_48/a_16_n67# 0.10fF
C282 gnd dff_48/a_66_0# 0.01fF
C283 c2bar c2 0.07fF
C284 carry_c2_71/n1_3_01/out carry_c2_71/n1_2_02/out 0.87fF
C285 carry_c4_73/n3_3_20/in_1 g0bar 0.09fF
C286 phibar dff_43/a_66_0# 0.20fF
C287 gnd xor_92/a_21_n18# 0.09fF
C288 phibar dff_102/a_16_n67# 0.38fF
C289 carry_c2_71/n1_3_01/out gnd 0.03fF
C290 clk phibar_1 0.07fF
C291 phibar dff_41/a_37_n69# 0.30fF
C292 p1 g1bar 1.08fF
C293 vdd dff_100/a_37_n69# 0.19fF
C294 vdd carry_c4_73/n3_3_20/in_2 0.17fF
C295 c3bar c3 0.07fF
C296 phibar dff_47/a_66_0# 0.20fF
C297 dff_103/a_66_0# vdd 0.19fF
C298 gnd dff_101/a_66_0# 0.01fF
C299 b1_dff gnd 0.21fF
C300 phi A0 0.07fF
C301 p1 p3 0.31fF
C302 carry_c3_72/n1_3_02/out carry_c3_72/n1_3_01/out 0.86fF
C303 gnd dff_43/a_16_n67# 0.06fF
C304 g2 p0 0.11fF
C305 g2bar p2 1.98fF
C306 g2 carry_c3_72/n1_3_01/out 0.11fF
C307 vdd g0bar 1.38fF
C308 c0_dff c3 0.11fF
C309 carry_c3_72/p2_2_12/out gnd 0.12fF
C310 carry_c4_73/n1_4_01/out carry_c4_73/n1_3_02/out 1.39fF
C311 b3_dff xor_57/a_21_n18# 0.01fF
C312 carry_c1_70/n1_3_00/out gnd 0.03fF
C313 gnd dff_103/a_16_n67# 0.06fF
C314 vdd phi_1 0.22fF
C315 phi g3 0.42fF
C316 gnd xor_91/a_21_n18# 0.09fF
C317 gnd carry_c2_71/n3_3_20/a_16_n71# 0.08fF
C318 vdd S0 0.10fF
C319 carry_c4_73/n1_4_01/out g3 0.11fF
C320 carry_c2_71/p2_2_10/out g1 0.66fF
C321 vdd s3_in 0.26fF
C322 B0 gnd 0.11fF
C323 carry_c4_73/n1_2_00/out g2bar 0.94fF
C324 phi g1 4.72fF
C325 carry_c1_70/p2_1_10/out phi 0.26fF
C326 phibar_1 phibar_2 0.16fF
C327 dff_45/a_66_0# gnd 0.01fF
C328 gnd p1 5.12fF
C329 B3 C0 3.14fF
C330 vdd carry_c3_72/n1_3_02/out 0.32fF
C331 g2 carry_c3_72/p2_2_10/out 0.66fF
C332 c1 c0_dff 0.11fF
C333 phibar phibar_2 0.34fF
C334 dff_104/a_37_n69# dff_104/a_16_n67# 0.15fF
C335 b0_dff a0_dff 3.22fF
C336 c4bar c4_in 0.07fF
C337 c0_dff a1_dff 0.11fF
C338 gnd xor_53/a_21_n18# 0.09fF
C339 gnd C4 0.01fF
C340 c1 s1_in 0.35fF
C341 carry_c4_73/n1_3_03/out g1bar 0.11fF
C342 phibar c0_dff 9.05fF
C343 phi g2bar 0.22fF
C344 g2 vdd 0.54fF
C345 phibar dff_103/a_37_n69# 0.30fF
C346 phibar s1_in 0.86fF
C347 p2 g1bar 1.32fF
C348 carry_c4_73/n1_4_01/out g2bar 0.11fF
C349 A3 vdd 0.65fF
C350 dff_46/a_66_0# gnd 0.01fF
C351 gnd carry_c1_70/n3_2_20/a_16_n62# 0.08fF
C352 c0_dff c2 0.11fF
C353 gnd s0_in 0.11fF
C354 vdd phi_2 0.33fF
C355 vdd C0 0.78fF
C356 p3 p2 3.20fF
C357 B2 phibar 1.11fF
C358 gnd a0_dff 0.23fF
C359 dff_47/a_16_n67# dff_47/a_37_n69# 0.15fF
C360 vdd p0 2.48fF
C361 vdd c4_in 0.57fF
C362 vdd carry_c3_72/n1_3_01/out 0.50fF
C363 carry_c3_72/n1_2_00/out p2 0.10fF
C364 p1 g0bar 1.85fF
C365 gnd carry_c2_71/p2_2_11/out 0.12fF
C366 vdd dff_40/a_66_0# 0.19fF
C367 carry_c4_73/n1_2_00/out p3 0.10fF
C368 vdd c4bar 0.52fF
C369 vdd carry_c4_73/n3_3_20/in_1 0.17fF
C370 phibar A0 1.75fF
C371 A1 gnd 0.11fF
C372 vdd dff_42/a_37_n69# 0.19fF
C373 carry_c3_72/n3_4_20/a_16_n80# carry_c3_72/p2_2_11/out 0.22fF
C374 p0 carry_c2_71/n1_3_01/out 0.12fF
C375 dff_46/a_16_n67# vdd 0.10fF
C376 vdd B3 0.65fF
C377 phi_3 phi 0.25fF
C378 phibar s2_in 0.86fF
C379 gnd carry_c4_73/n1_3_03/out 0.03fF
C380 phi g1bar 0.43fF
C381 g2 carry_c3_72/p2_2_12/out 0.20fF
C382 phibar carry_c4_73/n1_3_02/out 0.09fF
C383 A2 phibar 1.34fF
C384 gnd p2 0.76fF
C385 carry_c4_73/n1_4_01/out g1bar 0.22fF
C386 carry_c4_73/n1_2_00/out carry_c4_73/p2_2x2_10/a_16_0# 0.09fF
C387 s2_in c2 0.35fF
C388 c0_dff xor_90/a_21_n18# 0.01fF
C389 gnd dff_104/a_16_n67# 0.06fF
C390 phi p3 1.55fF
C391 vdd carry_c3_72/p2_2_10/out 0.10fF
C392 vdd S3 0.10fF
C393 vdd g3bar 0.29fF
C394 g0bar a0_dff 0.15fF
C395 phibar g3 0.11fF
C396 carry_c4_73/n1_4_01/out p3 0.12fF
C397 phibar dff_43/a_37_n69# 0.30fF
C398 phibar dff_102/a_66_0# 0.20fF
C399 xor_55/a_21_n18# gnd 0.09fF
C400 carry_c4_73/n1_3_03/out carry_c4_73/n3_3_20/in_2 0.09fF
C401 g2 p1 0.11fF
C402 dff_44/a_16_n67# phibar 0.38fF
C403 phibar g1 0.11fF
C404 carry_c4_73/n1_2_00/out gnd 0.15fF
C405 carry_c1_70/p2_1_10/out g0 0.66fF
C406 dff_101/a_37_n69# dff_101/a_16_n67# 0.15fF
C407 xor_57/a_21_n18# p3 0.48fF
C408 vdd dff_48/a_66_0# 0.19fF
C409 dff_48/a_16_n67# dff_48/a_37_n69# 0.15fF
C410 vdd carry_c2_71/n1_3_01/out 0.33fF
C411 dff_47/a_16_n67# gnd 0.06fF
C412 vdd xor_92/a_21_n18# 0.02fF
C413 carry_c2_71/p2_2_10/out gnd 0.12fF
C414 phibar g2bar 2.61fF
C415 phi carry_c2_71/n1_2_02/out 0.11fF
C416 p0 p1 6.88fF
C417 dff_100/a_66_0# phibar 0.20fF
C418 phi gnd 5.09fF
C419 vdd dff_101/a_66_0# 0.19fF
C420 g0bar p2 1.20fF
C421 vdd b1_dff 1.58fF
C422 phibar B1 1.36fF
C423 gnd carry_c4_73/n1_4_01/out 0.11fF
C424 b2_dff c0_dff 0.22fF
C425 g3 carry_c4_73/n3_3_20/a_16_n71# 0.22fF
C426 carry_c3_72/p2_2_12/out carry_c3_72/p2_2_10/out 0.20fF
C427 vdd dff_43/a_16_n67# 0.10fF
C428 phibar dff_101/a_16_n67# 0.38fF
C429 c0_dff b3_dff 0.47fF
C430 dff_45/a_16_n67# phibar 0.38fF
C431 gnd carry_c3_72/p2_2_11/out 0.12fF
C432 c3 p3 1.31fF
C433 carry_c3_72/p2_2_12/out vdd 0.10fF
C434 gnd xor_57/a_21_n18# 0.09fF
C435 dff_104/a_66_0# phibar 0.20fF
C436 phibar dff_47/a_37_n69# 0.30fF
C437 vdd carry_c1_70/n1_3_00/out 0.23fF
C438 carry_c4_73/n1_2_00/out g0bar 0.11fF
C439 phi carry_c4_73/n3_3_20/in_2 0.31fF
C440 dff_44/a_66_0# gnd 0.01fF
C441 vdd dff_103/a_16_n67# 0.10fF
C442 vdd xor_91/a_21_n18# 0.02fF
C443 phibar dff_104/a_37_n69# 0.30fF
C444 carry_c4_73/n1_4_01/out carry_c4_73/n3_3_20/in_2 0.09fF
C445 phibar carry_c2_71/n1_2_00/out 0.24fF
C446 a2_dff c0_dff 0.22fF
C447 vdd B0 0.65fF
C448 vdd dff_45/a_66_0# 0.19fF
C449 a1_dff g1bar 0.15fF
C450 g2 p2 0.22fF
C451 c0_dff g3 0.11fF
C452 vdd p1 2.59fF
C453 phibar g1bar 1.82fF
C454 phi g0bar 0.97fF
C455 xor_93/a_21_n18# gnd 0.09fF
C456 carry_c4_73/n1_4_01/out g0bar 1.25fF
C457 c1bar gnd 0.14fF
C458 vdd xor_53/a_21_n18# 0.02fF
C459 vdd C4 0.10fF
C460 c0_dff g1 0.11fF
C461 phibar p3 0.22fF
C462 c3 gnd 0.06fF
C463 dff_45/a_37_n69# phibar 0.30fF
C464 vdd dff_102/a_37_n69# 0.19fF
C465 p0 p2 0.22fF
C466 dff_46/a_66_0# vdd 0.19fF
C467 c4_in p2 0.42fF
C468 b2_dff a2_dff 2.51fF
C469 vdd s0_in 0.15fF
C470 phibar dff_41/a_66_0# 0.20fF
C471 p2 carry_c3_72/n1_3_01/out 0.12fF
C472 phibar carry_c3_72/n1_2_00/out 0.24fF
C473 phibar dff_42/a_16_n67# 0.38fF
C474 c0_dff g2bar 0.11fF
C475 b1_dff p1 0.35fF
C476 vdd a0_dff 1.79fF
C477 carry_c3_72/n3_4_20/a_16_n80# c3bar 1.26fF
C478 vdd dff_44/a_37_n69# 0.19fF
C479 b1_dff xor_53/a_21_n18# 0.01fF
C480 phibar_1 gnd 0.12fF
C481 phibar dff_40/a_37_n69# 0.30fF
C482 phibar dff_40/a_16_n67# 0.38fF
C483 g2 phi 0.52fF
C484 c1 gnd 0.16fF
C485 vdd carry_c2_71/p2_2_11/out 0.10fF
C486 phibar dff_42/a_66_0# 0.20fF
C487 gnd a1_dff 0.23fF
C488 phibar carry_c2_71/n1_2_02/out 0.83fF
C489 phibar dff_41/a_16_n67# 0.38fF
C490 g0 gnd 1.31fF
C491 c2bar gnd 0.17fF
C492 phibar gnd 3.60fF
C493 phibar dff_100/a_16_n67# 0.38fF
C494 A1 vdd 0.65fF
C495 gnd c2 0.16fF
C496 vdd carry_c4_73/n1_3_03/out 0.28fF
C497 carry_c4_73/n1_2_00/out carry_c4_73/n3_3_20/in_1 0.09fF
C498 b2_dff g2bar 0.41fF
C499 phibar dff_48/a_16_n67# 0.38fF
C500 gnd dff_43/a_66_0# 0.01fF
C501 g2 carry_c3_72/p2_2_11/out 0.09fF
C502 gnd dff_102/a_16_n67# 0.06fF
C503 dff_41/a_16_n67# dff_41/a_37_n69# 0.15fF
C504 p0 phi 3.04fF
C505 vdd p2 2.48fF
C506 carry_c4_73/p2_2x2_11/a_16_0# carry_c4_73/n1_3_02/out 0.09fF
C507 xor_93/a_21_n18# s3_in 0.48fF
C508 phi carry_c3_72/n1_3_01/out 0.11fF
C509 dff_47/a_66_0# gnd 0.01fF
C510 vdd dff_104/a_16_n67# 0.10fF
C511 phibar dff_100/a_37_n69# 0.30fF
C512 clk gnd 0.11fF
C513 c3 s3_in 0.35fF
C514 c0_dff g1bar 2.06fF
C515 dff_103/a_66_0# phibar 0.20fF
C516 xor_55/a_21_n18# vdd 0.02fF
C517 p1 xor_53/a_21_n18# 0.48fF
C518 carry_c4_73/n3_3_20/in_1 phi 0.10fF
C519 a2_dff g2bar 0.15fF
C520 vdd dff_48/a_37_n69# 0.19fF
C521 carry_c4_73/n3_3_20/in_1 carry_c4_73/n1_4_01/out 0.09fF
C522 c0_dff p3 0.11fF
C523 A2 B1 2.86fF
C524 carry_c4_73/n1_2_00/out vdd 0.17fF
C525 gnd carry_c4_73/n3_3_20/a_16_n71# 0.08fF
C526 g3 g2bar 0.22fF
C527 g0 g0bar 0.07fF
C528 phibar g0bar 5.92fF
C529 phi carry_c3_72/p2_2_10/out 0.09fF
C530 carry_c2_71/n3_3_20/a_16_n71# carry_c2_71/p2_2_11/out 0.22fF
C531 vdd dff_47/a_16_n67# 0.10fF
C532 carry_c2_71/p2_2_10/out vdd 0.10fF
C533 c3bar gnd 0.15fF
C534 gnd xor_90/a_21_n18# 0.09fF
C535 vdd phi 5.14fF
C536 phibar s3_in 0.96fF
C537 vdd carry_c4_73/n1_4_01/out 0.34fF
C538 A1 B0 2.72fF
C539 a3_dff c0_dff 0.22fF
C540 carry_c4_73/n3_3_20/a_16_n71# carry_c4_73/n3_3_20/in_2 0.11fF
C541 carry_c3_72/p2_2_10/out carry_c3_72/p2_2_11/out 1.20fF
C542 c3 c4_in 0.29fF
C543 gnd phibar_2 0.12fF
C544 c0_dff carry_c2_71/n1_2_02/out 0.10fF
C545 c0_dff gnd 0.88fF
C546 phibar carry_c3_72/n1_3_02/out 0.13fF
C547 gnd S2 0.01fF
C548 b3_dff p3 0.35fF
C549 clk phi_1 0.07fF
C550 vdd carry_c3_72/p2_2_11/out 0.10fF
C551 gnd s1_in 0.11fF
C552 carry_c4_73/n1_3_02/out g1bar 0.86fF
C553 vdd xor_57/a_21_n18# 0.02fF
C554 vdd dff_44/a_66_0# 0.19fF
C555 g2 phibar 0.32fF
C556 p1 p2 3.44fF
C557 p3 carry_c4_73/n1_3_02/out 0.12fF
C558 dff_46/a_16_n67# dff_46/a_37_n69# 0.15fF
C559 A3 phibar 1.09fF
C560 B2 gnd 0.11fF
C561 g3 g1bar 2.86fF
C562 b0_dff xor_51/a_21_n18# 0.01fF
C563 phibar C0 0.85fF
C564 xor_57/a_21_n18# Gnd 0.74fF
C565 carry_c4_73/p2_2x2_11/a_16_0# Gnd 0.12fF
C566 carry_c4_73/n1_3_03/out Gnd 1.50fF
C567 carry_c4_73/n3_3_20/in_1 Gnd 1.82fF
C568 carry_c4_73/p2_2x2_10/a_16_0# Gnd 0.12fF
C569 g2bar Gnd 1.62fF
C570 carry_c4_73/n1_4_01/out Gnd 2.20fF
C571 carry_c4_73/n3_3_20/a_16_n71# Gnd 0.83fF
C572 g3 Gnd 1.43fF
C573 c4bar Gnd 1.51fF
C574 carry_c4_73/n1_3_02/out Gnd 0.90fF
C575 p3 Gnd 2.29fF
C576 carry_c4_73/n1_2_00/out Gnd 1.30fF
C577 xor_55/a_21_n18# Gnd 0.74fF
C578 dff_48/a_37_n69# Gnd 1.11fF
C579 dff_48/a_16_n67# Gnd 1.07fF
C580 C0 Gnd 0.41fF
C581 dff_48/a_66_0# Gnd 1.11fF
C582 g3bar Gnd 1.03fF
C583 xor_53/a_21_n18# Gnd 0.74fF
C584 dff_47/a_37_n69# Gnd 1.11fF
C585 dff_47/a_16_n67# Gnd 1.07fF
C586 B3 Gnd 2.96fF
C587 dff_47/a_66_0# Gnd 1.11fF
C588 phi_3 Gnd 0.70fF
C589 xor_51/a_21_n18# Gnd 0.74fF
C590 a3_dff Gnd 1.37fF
C591 dff_46/a_37_n69# Gnd 1.11fF
C592 dff_46/a_16_n67# Gnd 1.07fF
C593 A3 Gnd 0.41fF
C594 dff_46/a_66_0# Gnd 1.11fF
C595 carry_c1_70/n3_2_20/a_16_n62# Gnd 0.77fF
C596 g0 Gnd 1.12fF
C597 c1bar Gnd 0.77fF
C598 p0 Gnd 2.72fF
C599 c0_dff Gnd 3.45fF
C600 carry_c1_70/n1_3_00/out Gnd 0.81fF
C601 carry_c1_70/p2_1_10/out Gnd 1.11fF
C602 b2_dff Gnd 1.68fF
C603 dff_45/a_37_n69# Gnd 1.11fF
C604 dff_45/a_16_n67# Gnd 1.07fF
C605 B2 Gnd 2.96fF
C606 dff_45/a_66_0# Gnd 1.11fF
C607 a2_dff Gnd 1.37fF
C608 dff_44/a_37_n69# Gnd 1.11fF
C609 dff_44/a_16_n67# Gnd 1.07fF
C610 A2 Gnd 0.41fF
C611 dff_44/a_66_0# Gnd 1.11fF
C612 phibar_1 Gnd 0.44fF
C613 s3_in Gnd 1.14fF
C614 xor_93/a_21_n18# Gnd 0.74fF
C615 dff_43/a_37_n69# Gnd 1.11fF
C616 dff_43/a_16_n67# Gnd 1.07fF
C617 B1 Gnd 7.07fF
C618 dff_43/a_66_0# Gnd 1.11fF
C619 gnd Gnd 173.03fF
C620 phi_1 Gnd 0.60fF
C621 clk Gnd 1.04fF
C622 vdd Gnd 416.24fF
C623 s2_in Gnd 1.09fF
C624 xor_92/a_21_n18# Gnd 0.74fF
C625 dff_42/a_37_n69# Gnd 1.11fF
C626 dff_42/a_16_n67# Gnd 1.07fF
C627 A1 Gnd 0.41fF
C628 dff_42/a_66_0# Gnd 1.11fF
C629 g0bar Gnd 3.01fF
C630 s1_in Gnd 1.03fF
C631 xor_91/a_21_n18# Gnd 0.74fF
C632 dff_41/a_37_n69# Gnd 1.11fF
C633 dff_41/a_16_n67# Gnd 1.07fF
C634 B0 Gnd 5.47fF
C635 dff_41/a_66_0# Gnd 1.11fF
C636 s0_in Gnd 1.01fF
C637 xor_90/a_21_n18# Gnd 0.74fF
C638 a0_dff Gnd 1.55fF
C639 dff_40/a_37_n69# Gnd 1.11fF
C640 dff_40/a_16_n67# Gnd 1.07fF
C641 A0 Gnd 0.75fF
C642 dff_40/a_66_0# Gnd 1.11fF
C643 carry_c3_72/p2_2_11/out Gnd 1.34fF
C644 carry_c3_72/n1_3_01/out Gnd 2.14fF
C645 carry_c3_72/p2_2_10/out Gnd 2.08fF
C646 carry_c3_72/n1_2_00/out Gnd 1.13fF
C647 carry_c3_72/n1_3_02/out Gnd 0.96fF
C648 carry_c3_72/n3_4_20/a_16_n80# Gnd 1.57fF
C649 carry_c3_72/p2_2_12/out Gnd 2.22fF
C650 g2 Gnd 1.48fF
C651 c3bar Gnd 1.96fF
C652 p2 Gnd 3.59fF
C653 c1 Gnd 1.30fF
C654 S3 Gnd 0.77fF
C655 dff_103/a_37_n69# Gnd 1.11fF
C656 dff_103/a_16_n67# Gnd 1.07fF
C657 dff_103/a_66_0# Gnd 1.11fF
C658 C4 Gnd 0.78fF
C659 dff_104/a_37_n69# Gnd 1.11fF
C660 dff_104/a_16_n67# Gnd 1.07fF
C661 dff_104/a_66_0# Gnd 1.11fF
C662 phibar_2 Gnd 0.55fF
C663 S2 Gnd 0.78fF
C664 dff_102/a_37_n69# Gnd 1.11fF
C665 dff_102/a_16_n67# Gnd 1.07fF
C666 dff_102/a_66_0# Gnd 1.11fF
C667 S1 Gnd 0.77fF
C668 dff_101/a_37_n69# Gnd 1.11fF
C669 dff_101/a_16_n67# Gnd 1.07fF
C670 dff_101/a_66_0# Gnd 1.11fF
C671 S0 Gnd 0.78fF
C672 dff_100/a_37_n69# Gnd 1.11fF
C673 dff_100/a_16_n67# Gnd 1.07fF
C674 dff_100/a_66_0# Gnd 1.11fF
C675 phi_2 Gnd 0.69fF
C676 carry_c2_71/n3_3_20/a_16_n71# Gnd 0.83fF
C677 carry_c2_71/p2_2_11/out Gnd 1.06fF
C678 c2bar Gnd 1.51fF
C679 carry_c2_71/n1_2_02/out Gnd 0.50fF
C680 carry_c2_71/p2_2_10/out Gnd 2.01fF
C681 carry_c2_71/n1_3_01/out Gnd 0.95fF
C682 p1 Gnd 3.33fF
C683 carry_c2_71/n1_2_00/out Gnd 0.98fF

XL1 S0 S0_load VDD 0 INV_LOAD
XL2 S1 S1_load VDD 0 INV_LOAD
XL3 S2 S2_load VDD 0 INV_LOAD
XL4 S3 S3_load VDD 0 INV_LOAD
XL5 C4 C4_load VDD 0 INV_LOAD

.tran 5p 20n

.control
run
meas tran tl_p0 trig v(phibar) val=0.9 td=4.4n rise=1 targ v(p0) val=0.9 td=4.4n fall=1
meas tran tl_g0 trig v(phibar) val=0.9 td=4.4n rise=1 targ v(g0) val=0.9 td=4.4n rise=1
meas tran tlh_s0 trig v(phibar) val=0.9 td=4.4n rise=1 targ v(s0_in) val=0.9 td=4.4n fall=1
meas tran te_s1 trig v(phi) val=0.9 td=5.8n rise=1 targ v(s1_in) val=0.9 td=5.8n fall=1
meas tran te_s2 trig v(phi) val=0.9 td=5.8n rise=1 targ v(s2_in) val=0.9 td=5.8n fall=1
meas tran te_s3 trig v(phi) val=0.9 td=5.8n rise=1 targ v(s3_in) val=0.9 td=5.8n fall=1
meas tran te_c4 trig v(phi) val=0.9 td=5.8n rise=1 targ v(c4_in) val=0.9 td=5.8n rise=1
meas tran tl_p0f trig v(phibar) val=0.9 td=8.4n rise=1 targ v(p0) val=0.9 td=8.4n rise=1
meas tran tl_g0f trig v(phibar) val=0.9 td=8.4n rise=1 targ v(g0) val=0.9 td=8.4n fall=1
meas tran tpre_s3 trig v(phi) val=0.9 td=6.4n fall=1 targ v(s3_in) val=0.9 td=6.4n rise=1
meas tran tpre_c4 trig v(phi) val=0.9 td=6.4n fall=1 targ v(c4_in) val=0.9 td=6.4n fall=1

let tl = tl_p0
if tl_g0 > tl
  let tl = tl_g0
end
let te = te_s1
if te_s2 > te
  let te = te_s2
end
if te_s3 > te
  let te = te_s3
end
if te_c4 > te
  let te = te_c4
end
let tpd_r = tl + te
let tlf = tl_p0f
if tl_g0f > tlf
  let tlf = tl_g0f
end
let tp = tpre_s3
if tpre_c4 > tp
  let tp = tpre_c4
end
let tpd_f = tlf + tp
let tpd = tpd_r
if tpd_f > tpd
  let tpd = tpd_f
end
let tclk = tpd + 98p + 41p
let fmax = 1/tclk
set s_tpdr = $&tpd_r
set s_tpdf = $&tpd_f
set s_tpd = $&tpd
set s_tclk = $&tclk
set s_fmax = $&fmax

alterparam TCLK = $s_tclk
reset
run
let a1 = 4*$s_tclk
let a2 = 8*$s_tclk
let k1 = 4.25*$s_tclk
let k2 = 6.25*$s_tclk
set sa1 = $&a1
set sa2 = $&a2
set sk1 = $&k1
set sk2 = $&k2
meas tran iavg avg i(VVDD) from=$sa1 to=$sa2
meas tran s0a find v(S0) at=$sk1
meas tran s3a find v(S3) at=$sk1
meas tran c4a find v(C4) at=$sk1
meas tran s0b find v(S0) at=$sk2
meas tran s3b find v(S3) at=$sk2
meas tran c4b find v(C4) at=$sk2
let pavg = -1.8*iavg
let pdp = pavg*$s_tpd
set s_pavg = $&pavg
set s_pdp = $&pdp
set ok = FAIL
if s0a < 0.9 & s3a < 0.9 & c4a > 0.9 & s0b > 0.9 & s3b > 0.9 & c4b < 0.9
  set ok = PASS
end

echo
echo "tpd, outputs 1111 -> 0000, C4 0 -> 1 : $s_tpdr s"
echo "tpd, outputs 0000 -> 1111, C4 1 -> 0 : $s_tpdf s"
echo "tpd,max                              : $s_tpd s"
echo "fmax = 1/(tpd,max + tsetup + thold)  : $s_fmax Hz"
echo "run at fmax, outputs correct         : $ok"
echo "average power at fmax                : $s_pavg W"
echo "PDP = Pavg x tpd,max                 : $s_pdp J"
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q1-Part9-Critical-Path-Post"
plot v(A0) v(p0)+2 v(g0)+4 v(c4_in)+6 v(s3_in)+8 v(S3)+10 v(C4)+12
.endc
.end
