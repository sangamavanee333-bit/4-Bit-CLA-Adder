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

M1000 p2_1_10/a_16_0# phibar vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=1.458p ps=8.64u
M1001 p2_1_10/out n1_3_00/out p2_1_10/a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1002 p2_1_10/out phibar gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2673p pd=2.16u as=1.045p ps=7.2u
M1003 c1bar phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1004 c1bar p2_1_10/out n3_2_20/a_16_n62# Gnd CMOSN W=0.72u L=0.18u ad=0.5832p pd=3.06u as=0.972p ps=5.58u
M1005 n3_2_20/a_16_n62# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1006 n3_2_20/a_16_n62# g0 c1bar Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1007 n1_3_00/out phi vdd vdd CMOSP W=0.9u L=0.18u ad=0.486p pd=2.88u as=0p ps=0u
M1008 n1_3_00/a_25_n53# c0_dff n1_3_00/a_16_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.3888p pd=2.52u as=0.4536p ps=2.7u
M1009 n1_3_00/a_16_n53# phi gnd Gnd CMOSN W=0.72u L=0.18u ad=0p pd=0u as=0p ps=0u
M1010 n1_3_00/out p0 n1_3_00/a_25_n53# Gnd CMOSN W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
C0 vdd p2_1_10/out 0.10fF
C1 c0_dff phi 0.28fF
C2 phi gnd 2.97fF
C3 c1bar g0 0.11fF
C4 phibar g0 1.32fF
C5 vdd c1bar 0.10fF
C6 vdd phibar 0.06fF
C7 c0_dff p0 0.99fF
C8 gnd p2_1_10/out 0.09fF
C9 p2_1_10/out n3_2_20/a_16_n62# 0.21fF
C10 g0 gnd 1.08fF
C11 c1bar gnd 0.03fF
C12 phibar gnd 0.11fF
C13 g0 n3_2_20/a_16_n62# 0.11fF
C14 c1bar n3_2_20/a_16_n62# 0.60fF
C15 vdd n1_3_00/out 0.23fF
C16 n1_3_00/out phibar 0.69fF
C17 phi p2_1_10/out 0.26fF
C18 phi p0 0.20fF
C19 phi g0 0.42fF
C20 gnd n3_2_20/a_16_n62# 0.08fF
C21 vdd phi 0.22fF
C22 phi phibar 1.32fF
C23 n1_3_00/out c0_dff 0.12fF
C24 n1_3_00/out gnd 0.03fF
C25 g0 p2_1_10/out 0.66fF
C26 gnd Gnd 3.06fF
C27 p0 Gnd 0.44fF
C28 c0_dff Gnd 0.49fF
C29 n1_3_00/out Gnd 0.81fF
C30 phi Gnd 2.19fF
C31 n3_2_20/a_16_n62# Gnd 0.77fF
C32 g0 Gnd 0.62fF
C33 c1bar Gnd 0.56fF
C34 p2_1_10/out Gnd 1.11fF
C35 phibar Gnd 0.73fF
C36 vdd Gnd 6.06fF


VPHI phi 0 PULSE(0 {SUPPLY} 500p 25p 25p 450p 1n)
VPHIBAR phibar 0 PULSE({SUPPLY} 0 500p 25p 25p 450p 1n)
VC0 c0_dff 0 PULSE(0 {SUPPLY} 2n 50p 50p 2n 4n)
VP0 p0 0 PULSE(0 {SUPPLY} 3n 50p 50p 3n 6n)
VG0 g0 0 PULSE(0 {SUPPLY} 4n 50p 50p 4n 8n)

XL1 c1bar out_load VDD 0 INV_LOAD

.tran 1p 32n

.control
run
meas tran tpd_eval trig v(phi) val=0.9 td=3n rise=1 targ v(c1bar) val=0.9 td=3n fall=1
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q1-Part5-Post-Carry1"
plot v(c0_dff) v(p0)+2 v(g0)+4 v(c1bar)+6
.endc
.end
