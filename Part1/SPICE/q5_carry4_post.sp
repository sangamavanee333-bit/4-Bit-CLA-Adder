.include "TSMC_180nm.txt"

.param SUPPLY = 1.8
.param LAM = 0.09u
.param LCH = {2*LAM}
.param WN = 0.36u
.param WP = {2.5*WN}

.global VDD

VVDD VDD 0 {SUPPLY}

.subckt INV_LOAD IN OUT VDD GND
MP_LOAD OUT IN VDD VDD CMOSP W=1.8u L=0.18u
MN_LOAD OUT IN GND GND CMOSN W=0.9u L=0.18u
.ends INV_LOAD

M1000 n1_2_00/a_16_n42# phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=2.414p ps=16.56u
M1001 n1_2_00/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=3.402p ps=20.16u
M1002 n1_2_00/out p3 n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1003 n1_3_02/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1004 n1_3_02/a_25_n53# p3 n1_3_02/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1005 n1_3_02/a_16_n53# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1006 n1_3_02/out p2 n1_3_02/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1007 n1_3_03/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1008 n1_3_03/a_25_n53# c0_dff n1_3_03/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1009 n1_3_03/a_16_n53# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1010 n1_3_03/out p0 n1_3_03/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1011 c4bar phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1012 c4bar n3_3_20/in_1 n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=1.037p pd=5.76u as=1.102p ps=5.94u
M1013 n3_3_20/a_16_n71# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1014 n3_3_20/a_16_n71# n3_3_20/in_2 c4bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1015 c4bar g3 n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1016 n1_4_01/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1017 n1_4_01/out p1 n1_4_01/a_32_n64# Gnd CMOSN W=0.9u L=0.18u ad=0.567p pd=3.06u as=0.486p ps=2.88u
M1018 n1_4_01/a_32_n64# p2 n1_4_01/a_25_n64# Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1019 n1_4_01/a_25_n64# p3 n1_4_01/a_16_n64# Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0.567p ps=3.06u
M1020 n1_4_01/a_16_n64# phi gnd Gnd CMOSN W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1021 p2_2x2_10/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=1.053p pd=5.94u as=0p ps=0u
M1022 p2_2x2_10/a_16_0# n1_2_00/out p2_2x2_10/a_34_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1023 p2_2x2_10/a_50_0# n1_4_01/out p2_2x2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1024 p2_2x2_10/a_34_0# g2bar n3_3_20/in_1 vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.972p ps=5.76u
M1025 n3_3_20/in_1 g0bar p2_2x2_10/a_50_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1026 n3_3_20/in_1 phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1027 p2_2x2_11/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=1.053p pd=5.94u as=0p ps=0u
M1028 p2_2x2_11/a_16_0# n1_3_02/out p2_2x2_11/a_34_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.405p ps=2.7u
M1029 p2_2x2_11/a_50_0# n1_4_01/out p2_2x2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1030 p2_2x2_11/a_34_0# g1bar n3_3_20/in_2 vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0.972p ps=5.76u
M1031 n3_3_20/in_2 n1_3_03/out p2_2x2_11/a_50_0# vdd CMOSP W=0.9u L=0.18u ad=0p pd=0u as=0p ps=0u
M1032 n3_3_20/in_2 phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
C0 n1_3_02/out gnd 0.03fF
C1 n1_2_00/out g2bar 0.94fF
C2 p2_2x2_11/a_16_0# n3_3_20/in_2 0.48fF
C3 g1bar g0bar 2.03fF
C4 phi p0 0.20fF
C5 p2_2x2_10/a_16_0# n3_3_20/in_1 0.48fF
C6 n1_4_01/out n3_3_20/in_2 0.09fF
C7 n1_3_02/out n3_3_20/in_2 0.09fF
C8 p1 phi 0.20fF
C9 n1_2_00/out n3_3_20/in_1 0.09fF
C10 g0bar n1_4_01/out 1.25fF
C11 vdd p2_2x2_10/a_16_0# 0.20fF
C12 g1bar p2_2x2_11/a_16_0# 0.09fF
C13 p2 gnd 0.22fF
C14 vdd p0 0.11fF
C15 c0_dff n1_3_03/out 0.12fF
C16 n3_3_20/a_16_n71# gnd 0.08fF
C17 phibar n1_2_00/out 0.20fF
C18 g1bar n1_4_01/out 0.22fF
C19 g2bar p3 0.11fF
C20 n1_3_02/out g1bar 0.86fF
C21 n1_2_00/out vdd 0.17fF
C22 phi c0_dff 0.28fF
C23 p1 vdd 0.11fF
C24 n1_3_02/out p2_2x2_11/a_16_0# 0.09fF
C25 n3_3_20/a_16_n71# n3_3_20/in_2 0.11fF
C26 phi p3 1.44fF
C27 n1_3_02/out n1_4_01/out 1.39fF
C28 g0bar p2 0.11fF
C29 g3 p3 0.11fF
C30 phi g2bar 0.22fF
C31 c0_dff vdd 0.11fF
C32 g1bar p2 0.11fF
C33 phibar p3 0.11fF
C34 g2bar n3_3_20/in_1 0.15fF
C35 c4bar g3 0.11fF
C36 vdd p3 0.22fF
C37 n1_2_00/out gnd 0.15fF
C38 p1 gnd 0.11fF
C39 phibar g2bar 2.23fF
C40 g3 phi 0.42fF
C41 phi n3_3_20/in_1 0.10fF
C42 phibar n1_3_03/out 1.27fF
C43 vdd g2bar 0.17fF
C44 c4bar vdd 0.10fF
C45 g3 n3_3_20/in_1 0.20fF
C46 vdd n1_3_03/out 0.28fF
C47 phibar phi 2.06fF
C48 phi vdd 2.34fF
C49 g3 phibar 0.11fF
C50 g0bar n1_2_00/out 0.11fF
C51 g3 vdd 0.39fF
C52 vdd n3_3_20/in_1 0.17fF
C53 gnd p3 0.32fF
C54 phibar vdd 0.35fF
C55 gnd g2bar 0.22fF
C56 c4bar gnd 0.06fF
C57 gnd n1_3_03/out 0.03fF
C58 n1_2_00/out n1_4_01/out 1.42fF
C59 g0bar p3 0.11fF
C60 phi gnd 0.54fF
C61 c4bar n3_3_20/in_2 0.11fF
C62 g3 gnd 1.35fF
C63 gnd n3_3_20/in_1 0.12fF
C64 n1_3_03/out n3_3_20/in_2 0.09fF
C65 g1bar p3 0.11fF
C66 g0bar g2bar 2.23fF
C67 phi n3_3_20/in_2 0.31fF
C68 phibar gnd 0.22fF
C69 g3 n3_3_20/in_2 0.99fF
C70 n3_3_20/in_2 n3_3_20/in_1 1.03fF
C71 gnd vdd 1.39fF
C72 g0bar phi 0.22fF
C73 n1_4_01/out p3 0.12fF
C74 p1 p2 1.34fF
C75 n1_3_02/out p3 0.12fF
C76 g1bar n1_3_03/out 0.11fF
C77 g0bar n3_3_20/in_1 0.09fF
C78 g1bar phi 0.11fF
C79 vdd n3_3_20/in_2 0.17fF
C80 n1_4_01/out g2bar 0.11fF
C81 phibar g0bar 1.19fF
C82 g3 g1bar 2.23fF
C83 n1_4_01/out n1_3_03/out 1.42fF
C84 n1_3_02/out n1_3_03/out 0.11fF
C85 g0bar vdd 0.17fF
C86 phi n1_4_01/out 0.11fF
C87 phibar g1bar 0.31fF
C88 g3 n1_4_01/out 0.11fF
C89 n1_2_00/out p2_2x2_10/a_16_0# 0.09fF
C90 n1_4_01/out n3_3_20/in_1 0.09fF
C91 p2 p3 2.31fF
C92 g1bar vdd 0.50fF
C93 p2_2x2_11/a_16_0# vdd 0.20fF
C94 phibar n1_4_01/out 0.40fF
C95 p2 g2bar 0.11fF
C96 n1_3_02/out phibar 0.09fF
C97 gnd n3_3_20/in_2 0.12fF
C98 n1_4_01/out vdd 0.34fF
C99 c4bar n3_3_20/a_16_n71# 0.75fF
C100 n1_3_02/out vdd 0.28fF
C101 phi p2 0.50fF
C102 g0bar gnd 0.22fF
C103 c0_dff p0 1.27fF
C104 g3 p2 0.11fF
C105 g3 n3_3_20/a_16_n71# 0.22fF
C106 n3_3_20/a_16_n71# n3_3_20/in_1 0.21fF
C107 g1bar gnd 0.11fF
C108 phibar p2 0.11fF
C109 p2_2x2_10/a_16_0# g2bar 0.09fF
C110 n1_2_00/out p3 0.10fF
C111 p2 vdd 0.22fF
C112 p1 p3 0.20fF
C113 g1bar n3_3_20/in_2 0.15fF
C114 n1_4_01/out gnd 0.11fF
C115 p2_2x2_11/a_16_0# Gnd 0.12fF
C116 n1_3_03/out Gnd 1.50fF
C117 g1bar Gnd 0.58fF
C118 n3_3_20/in_1 Gnd 1.82fF
C119 p2_2x2_10/a_16_0# Gnd 0.12fF
C120 g0bar Gnd 0.83fF
C121 g2bar Gnd 0.58fF
C122 phibar Gnd 1.68fF
C123 p1 Gnd 0.55fF
C124 p2 Gnd 1.54fF
C125 n1_4_01/out Gnd 2.20fF
C126 n3_3_20/a_16_n71# Gnd 0.83fF
C127 g3 Gnd 0.65fF
C128 c4bar Gnd 1.30fF
C129 p0 Gnd 0.53fF
C130 c0_dff Gnd 0.59fF
C131 n1_3_02/out Gnd 0.90fF
C132 gnd Gnd 10.72fF
C133 p3 Gnd 1.77fF
C134 n1_2_00/out Gnd 1.30fF
C135 phi Gnd 2.72fF
C136 vdd Gnd 13.61fF


VPHI phi 0 PULSE(0 {SUPPLY} 500p 25p 25p 450p 1n)
VPHIBAR phibar 0 PULSE({SUPPLY} 0 500p 25p 25p 450p 1n)
VC0 c0_dff 0 PULSE(0 {SUPPLY} 2n 50p 50p 2n 4n)
VP0 p0 0 PULSE(0 {SUPPLY} 3n 50p 50p 3n 6n)
VP1 p1 0 PULSE(0 {SUPPLY} 4n 50p 50p 4n 8n)
VP2 p2 0 PULSE(0 {SUPPLY} 5n 50p 50p 5n 10n)
VP3 p3 0 PULSE(0 {SUPPLY} 6n 50p 50p 6n 12n)
VG0 g0 0 PULSE(0 {SUPPLY} 7n 50p 50p 7n 14n)
VG0BAR g0bar 0 PULSE({SUPPLY} 0 7n 50p 50p 7n 14n)
VG1 g1 0 PULSE(0 {SUPPLY} 8n 50p 50p 8n 16n)
VG1BAR g1bar 0 PULSE({SUPPLY} 0 8n 50p 50p 8n 16n)
VG2 g2 0 PULSE(0 {SUPPLY} 9n 50p 50p 9n 18n)
VG2BAR g2bar 0 PULSE({SUPPLY} 0 9n 50p 50p 9n 18n)
VG3 g3 0 PULSE(0 {SUPPLY} 10n 50p 50p 10n 20n)

XL1 c4bar out_load VDD 0 INV_LOAD

.tran 1p 32n

.control
run
meas tran tpd_eval trig v(phi) val=0.9 td=7n rise=1 targ v(c4bar) val=0.9 td=7n fall=1
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q1-Part5-Post-Carry4"
plot v(c0_dff) v(p0)+2 v(p1)+4 v(p2)+6 v(p3)+8 v(g0)+10 v(g1)+12 v(g2)+14 v(g3)+16 v(c4bar)+18
.endc
.end
