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

M1000 n1_2_00/a_16_n42# phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=1.831p ps=13.32u
M1001 n1_2_00/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=2.916p ps=17.28u
M1002 n1_2_00/out p1 n1_2_00/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1003 n1_2_02/a_16_n42# phi gnd Gnd CMOSN W=0.54u L=0.18u ad=0.3888p pd=2.52u as=0p ps=0u
M1004 n1_2_02/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1005 n1_2_02/out c0_dff n1_2_02/a_16_n42# Gnd CMOSN W=0.54u L=0.18u ad=0.3402p pd=2.34u as=0p ps=0u
M1006 n1_3_01/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1007 n1_3_01/a_25_n53# p0 n1_3_01/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1008 n1_3_01/a_16_n53# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1009 n1_3_01/out p1 n1_3_01/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
M1010 p2_2_10/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1011 p2_2_10/a_24_0# n1_2_00/out p2_2_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1012 p2_2_10/out g0bar p2_2_10/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1013 p2_2_10/out phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1014 p2_2_11/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1015 p2_2_11/a_24_0# n1_3_01/out p2_2_11/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=0p ps=0u
M1016 p2_2_11/out n1_2_02/out p2_2_11/a_24_0# vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1017 p2_2_11/out phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1018 c2bar phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1019 c2bar g1 n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=1.037p pd=5.76u as=1.102p ps=5.94u
M1020 n3_3_20/a_16_n71# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1021 n3_3_20/a_16_n71# p2_2_10/out c2bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1022 c2bar p2_2_11/out n3_3_20/a_16_n71# Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
C0 n1_2_02/out phibar 0.83fF
C1 n1_2_02/out c0_dff 0.10fF
C2 g0bar phibar 0.88fF
C3 n1_2_00/out g0bar 0.56fF
C4 vdd g1 0.28fF
C5 g1 phi 3.01fF
C6 vdd n1_3_01/out 0.33fF
C7 vdd phi 0.87fF
C8 p2_2_11/out p2_2_10/out 1.12fF
C9 g1 n3_3_20/a_16_n71# 0.21fF
C10 gnd g1 0.51fF
C11 vdd gnd 0.83fF
C12 c2bar vdd 0.10fF
C13 p1 vdd 0.11fF
C14 n1_2_00/out phibar 0.24fF
C15 g1 n1_2_02/out 0.11fF
C16 n1_3_01/out gnd 0.03fF
C17 vdd p0 0.11fF
C18 gnd phi 0.32fF
C19 p1 phi 0.51fF
C20 n1_3_01/out p0 0.12fF
C21 vdd n1_2_02/out 0.28fF
C22 phi p0 0.28fF
C23 n1_3_01/out n1_2_02/out 0.87fF
C24 gnd n3_3_20/a_16_n71# 0.08fF
C25 c2bar n3_3_20/a_16_n71# 0.75fF
C26 phi n1_2_02/out 0.11fF
C27 c2bar gnd 0.06fF
C28 p1 gnd 0.22fF
C29 vdd g0bar 0.06fF
C30 gnd p0 0.11fF
C31 p1 p0 0.93fF
C32 gnd n1_2_02/out 0.04fF
C33 g1 p2_2_11/out 0.09fF
C34 g1 p2_2_10/out 0.66fF
C35 gnd g0bar 2.74fF
C36 vdd p2_2_11/out 0.10fF
C37 vdd p2_2_10/out 0.10fF
C38 vdd phibar 0.35fF
C39 phi p2_2_11/out 0.09fF
C40 vdd n1_2_00/out 0.22fF
C41 phi p2_2_10/out 0.09fF
C42 vdd c0_dff 0.11fF
C43 n1_3_01/out phibar 0.13fF
C44 phi phibar 0.11fF
C45 phi c0_dff 0.21fF
C46 n3_3_20/a_16_n71# p2_2_11/out 0.22fF
C47 n3_3_20/a_16_n71# p2_2_10/out 0.11fF
C48 c2bar p2_2_11/out 0.11fF
C49 gnd p2_2_11/out 0.12fF
C50 c2bar p2_2_10/out 0.11fF
C51 gnd p2_2_10/out 0.12fF
C52 gnd phibar 0.68fF
C53 p1 phibar 0.11fF
C54 n1_2_00/out gnd 0.15fF
C55 p1 n1_2_00/out 0.10fF
C56 n3_3_20/a_16_n71# Gnd 0.83fF
C57 g1 Gnd 0.69fF
C58 c2bar Gnd 1.30fF
C59 p2_2_11/out Gnd 1.06fF
C60 n1_2_02/out Gnd 0.50fF
C61 p2_2_10/out Gnd 2.01fF
C62 g0bar Gnd 0.57fF
C63 p0 Gnd 0.52fF
C64 n1_3_01/out Gnd 0.95fF
C65 c0_dff Gnd 0.45fF
C66 gnd Gnd 7.51fF
C67 p1 Gnd 1.44fF
C68 n1_2_00/out Gnd 0.98fF
C69 phi Gnd 2.74fF
C70 vdd Gnd 9.64fF


VPHI phi 0 PULSE(0 {SUPPLY} 500p 25p 25p 450p 1n)
VPHIBAR phibar 0 PULSE({SUPPLY} 0 500p 25p 25p 450p 1n)
VC0 c0_dff 0 PULSE(0 {SUPPLY} 2n 50p 50p 2n 4n)
VP0 p0 0 PULSE(0 {SUPPLY} 3n 50p 50p 3n 6n)
VP1 p1 0 PULSE(0 {SUPPLY} 4n 50p 50p 4n 8n)
VG0 g0 0 PULSE(0 {SUPPLY} 5n 50p 50p 5n 10n)
VG0BAR g0bar 0 PULSE({SUPPLY} 0 5n 50p 50p 5n 10n)
VG1 g1 0 PULSE(0 {SUPPLY} 6n 50p 50p 6n 12n)

XL1 c2bar out_load VDD 0 INV_LOAD

.tran 1p 32n

.control
run
meas tran tpd_eval trig v(phi) val=0.9 td=5n rise=1 targ v(c2bar) val=0.9 td=5n fall=1
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q1-Part5-Post-Carry2"
plot v(c0_dff) v(p0)+2 v(p1)+4 v(g0)+6 v(g1)+8 v(c2bar)+10
.endc
.end
