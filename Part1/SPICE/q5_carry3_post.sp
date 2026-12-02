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

M1000 c3bar phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=3.402p ps=20.16u
M1001 c3bar p2_2_11/out n3_4_20/a_16_n80# Gnd CMOSN W=0.72u L=0.18u ad=1.166p pd=6.12u as=1.555p ps=8.64u
M1002 c3bar g2 n3_4_20/a_16_n80# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1003 n3_4_20/a_16_n80# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=2.163p ps=15.66u
M1004 n3_4_20/a_16_n80# p2_2_12/out c3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1005 n3_4_20/a_16_n80# p2_2_10/out c3bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1006 n1_2_00/a_16_n42# phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1007 n1_2_00/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1008 n1_2_00/out p2 n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1009 n1_3_01/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1010 n1_3_01/a_25_n53# p2 n1_3_01/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1011 n1_3_01/a_16_n53# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1012 n1_3_01/out p1 n1_3_01/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1013 n1_3_02/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1014 n1_3_02/a_25_n53# c0_dff n1_3_02/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1015 n1_3_02/a_16_n53# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1016 n1_3_02/out p0 n1_3_02/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1017 p2_2_10/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1018 p2_2_10/a_24_0# n1_2_00/out p2_2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1019 p2_2_10/out g1bar p2_2_10/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1020 p2_2_10/out phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1021 p2_2_11/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1022 p2_2_11/a_24_0# n1_3_01/out p2_2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1023 p2_2_11/out g0bar p2_2_11/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1024 p2_2_11/out phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1025 p2_2_12/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1026 p2_2_12/a_24_0# n1_3_02/out p2_2_12/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1027 p2_2_12/out n1_3_01/out p2_2_12/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1028 p2_2_12/out phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
C0 p2_2_11/out c3bar 0.11fF
C1 vdd phibar 0.52fF
C2 p0 phi 0.20fF
C3 c3bar gnd 0.06fF
C4 vdd c0_dff 0.11fF
C5 p2_2_12/out p2_2_11/out 1.23fF
C6 p2 n1_2_00/out 0.10fF
C7 p2_2_12/out gnd 0.12fF
C8 vdd c3bar 0.10fF
C9 g0bar phi 0.22fF
C10 p2_2_10/out phi 0.09fF
C11 p2 phi 0.61fF
C12 p2_2_12/out vdd 0.10fF
C13 g1bar gnd 2.86fF
C14 g2 p2_2_11/out 0.09fF
C15 g2 gnd 1.14fF
C16 n1_3_02/out n1_3_01/out 0.86fF
C17 n1_3_01/out g0bar 0.78fF
C18 c3bar n3_4_20/a_16_n80# 1.26fF
C19 p2 n1_3_01/out 0.12fF
C20 vdd g1bar 0.06fF
C21 p2_2_12/out n3_4_20/a_16_n80# 0.22fF
C22 n1_3_01/out phi 0.11fF
C23 g2 vdd 0.32fF
C24 p0 vdd 0.11fF
C25 g2 n3_4_20/a_16_n80# 0.21fF
C26 p2_2_11/out p2_2_10/out 1.20fF
C27 gnd n1_2_00/out 0.15fF
C28 n1_3_02/out gnd 0.03fF
C29 g0bar gnd 0.22fF
C30 p2_2_10/out gnd 0.12fF
C31 p2 gnd 0.22fF
C32 p2_2_12/out c3bar 0.22fF
C33 phibar g1bar 0.97fF
C34 g2 phibar 0.11fF
C35 p2_2_11/out phi 0.09fF
C36 phi gnd 0.43fF
C37 vdd n1_2_00/out 0.22fF
C38 n1_3_02/out vdd 0.32fF
C39 vdd g0bar 0.52fF
C40 p2_2_10/out vdd 0.10fF
C41 p2 vdd 0.11fF
C42 n1_3_01/out gnd 0.14fF
C43 p2 p1 1.13fF
C44 vdd phi 0.87fF
C45 p0 c0_dff 1.18fF
C46 g2 p2_2_12/out 0.20fF
C47 p2_2_10/out n3_4_20/a_16_n80# 0.11fF
C48 phi p1 0.20fF
C49 n1_3_01/out vdd 0.50fF
C50 phibar n1_2_00/out 0.24fF
C51 n1_3_02/out phibar 0.13fF
C52 g0bar phibar 2.43fF
C53 n1_3_02/out c0_dff 0.12fF
C54 phibar phi 1.80fF
C55 p2_2_11/out gnd 0.12fF
C56 p2_2_10/out c3bar 0.11fF
C57 phi c0_dff 0.28fF
C58 n1_3_01/out phibar 1.65fF
C59 p2_2_12/out p2_2_10/out 0.20fF
C60 p2_2_11/out vdd 0.10fF
C61 vdd gnd 1.38fF
C62 p2_2_12/out phi 0.29fF
C63 p1 gnd 0.11fF
C64 g1bar n1_2_00/out 0.65fF
C65 g2 g0bar 1.77fF
C66 p2_2_11/out n3_4_20/a_16_n80# 0.22fF
C67 g2 p2_2_10/out 0.66fF
C68 n3_4_20/a_16_n80# gnd 0.11fF
C69 vdd p1 0.11fF
C70 phibar gnd 0.32fF
C71 g2 phi 0.41fF
C72 g2 n1_3_01/out 0.11fF
C73 p2_2_11/out Gnd 1.34fF
C74 g0bar Gnd 0.57fF
C75 p2_2_10/out Gnd 2.08fF
C76 g1bar Gnd 0.57fF
C77 phibar Gnd 1.72fF
C78 p0 Gnd 0.50fF
C79 c0_dff Gnd 0.19fF
C80 n1_3_02/out Gnd 0.96fF
C81 p1 Gnd 0.50fF
C82 n1_3_01/out Gnd 2.14fF
C83 gnd Gnd 9.46fF
C84 p2 Gnd 1.52fF
C85 n1_2_00/out Gnd 1.13fF
C86 phi Gnd 2.43fF
C87 vdd Gnd 12.45fF
C88 n3_4_20/a_16_n80# Gnd 1.57fF
C89 p2_2_12/out Gnd 2.22fF
C90 g2 Gnd 0.74fF
C91 c3bar Gnd 1.34fF


VPHI phi 0 PULSE(0 {SUPPLY} 500p 25p 25p 450p 1n)
VPHIBAR phibar 0 PULSE({SUPPLY} 0 500p 25p 25p 450p 1n)
VC0 c0_dff 0 PULSE(0 {SUPPLY} 2n 50p 50p 2n 4n)
VP0 p0 0 PULSE(0 {SUPPLY} 3n 50p 50p 3n 6n)
VP1 p1 0 PULSE(0 {SUPPLY} 4n 50p 50p 4n 8n)
VP2 p2 0 PULSE(0 {SUPPLY} 5n 50p 50p 5n 10n)
VG0 g0 0 PULSE(0 {SUPPLY} 6n 50p 50p 6n 12n)
VG0BAR g0bar 0 PULSE({SUPPLY} 0 6n 50p 50p 6n 12n)
VG1 g1 0 PULSE(0 {SUPPLY} 7n 50p 50p 7n 14n)
VG1BAR g1bar 0 PULSE({SUPPLY} 0 7n 50p 50p 7n 14n)
VG2 g2 0 PULSE(0 {SUPPLY} 8n 50p 50p 8n 16n)

XL1 c3bar out_load VDD 0 INV_LOAD

.tran 1p 32n

.control
run
meas tran tpd_eval trig v(phi) val=0.9 td=6n rise=1 targ v(c3bar) val=0.9 td=6n fall=1
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q1-Part5-Post-Carry3"
plot v(c0_dff) v(p0)+2 v(p1)+4 v(p2)+6 v(g0)+8 v(g1)+10 v(g2)+12 v(c3bar)+14
.endc
.end
