.include "TSMC_180nm.txt"

.param SUPPLY = 1.8
.param LAM = 0.09u
.param LCH = {2*LAM}
.param WN = 0.36u
.param WP = {2.5*WN}

.global VDD

VVDD VDD 0 {SUPPLY}

.subckt DFF D Q CK
M1000 a_16_0# D vdd vdd CMOSP W=0.9u L=0.18u ad=0.648p pd=3.24u as=1.798p ps=9.72u
M1001 Q a_66_0# gnd Gnd CMOSN W=0.81u L=0.18u ad=0.4374p pd=2.7u as=1.11p ps=7.38u
M1002 a_16_n67# CK a_16_0# vdd CMOSP W=0.9u L=0.18u ad=0.567p pd=3.06u as=0p ps=0u
M1003 gnd CK a_45_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.3888p ps=2.52u
M1004 a_66_0# CK a_66_n69# Gnd CMOSN W=0.54u L=0.18u ad=0.2916p pd=2.16u as=0.3888p ps=2.52u
M1005 Q a_66_0# vdd vdd CMOSP W=1.35u L=0.18u ad=0.729p pd=3.78u as=0p ps=0u
M1006 a_45_n69# a_16_n67# a_37_n69# Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0.2916p ps=2.16u
M1007 a_66_n69# a_37_n69# gnd Gnd CMOSN W=0.54u L=0.18u ad=0p pd=0u as=0p ps=0u
M1008 vdd CK a_37_n69# vdd CMOSP W=0.72u L=0.18u ad=0p pd=0u as=0.4536p ps=2.7u
M1009 a_16_n67# D gnd Gnd CMOSN W=0.36u L=0.18u ad=0.2349p pd=1.98u as=0p ps=0u
M1010 a_66_0# a_37_n69# vdd vdd CMOSP W=0.72u L=0.18u ad=0.4536p pd=2.7u as=0p ps=0u
C0 Q vdd 0.10fF
C1 CK a_66_0# 0.20fF
C2 a_66_0# gnd 0.01fF
C3 D vdd 0.11fF
C4 a_16_n67# CK 0.38fF
C5 a_16_n67# gnd 0.06fF
C6 CK a_37_n69# 0.30fF
C7 Q gnd 0.01fF
C8 CK vdd 0.13fF
C9 CK D 0.25fF
C10 a_66_0# vdd 0.19fF
C11 a_16_n67# a_37_n69# 0.15fF
C12 a_16_n67# vdd 0.10fF
C13 a_37_n69# vdd 0.19fF
C14 gnd Gnd 0.75fF
C15 Q Gnd 0.69fF
C16 a_37_n69# Gnd 1.11fF
C17 a_16_n67# Gnd 1.07fF
C18 CK Gnd 1.07fF
C19 D Gnd 0.40fF
C20 a_66_0# Gnd 1.11fF
C21 vdd Gnd 3.73fF
.ends DFF

.subckt INV_LOAD IN OUT VDD GND
MP_LOAD OUT IN VDD VDD CMOSP W=1.8u L=0.18u
MN_LOAD OUT IN GND GND CMOSN W=0.9u L=0.18u
.ends INV_LOAD

.param TSU1 = 500p
.param TSU0 = 500p
.param TH1 = 500p
.param TH0 = 500p

VCLK clk 0 PULSE(0 {SUPPLY} 1n 50p 50p 1n 2n)

VDS1 ds1 0 PULSE(0 {SUPPLY} {3n-TSU1} 50p 50p 3n 6n)
VDS0 ds0 0 PULSE({SUPPLY} 0 {3n-TSU0} 50p 50p 3n 6n)
VDH1 dh1 0 PULSE(0 {SUPPLY} 2n 50p 50p {0.95n+TH1} 6n)
VDH0 dh0 0 PULSE({SUPPLY} 0 2n 50p 50p {0.95n+TH0} 6n)

X_S1 ds1 qs1 clk DFF
X_S0 ds0 qs0 clk DFF
X_H1 dh1 qh1 clk DFF
X_H0 dh0 qh0 clk DFF
XL1 qs1 qs1_load VDD 0 INV_LOAD
XL2 qs0 qs0_load VDD 0 INV_LOAD
XL3 qh1 qh1_load VDD 0 INV_LOAD
XL4 qh0 qh0_load VDD 0 INV_LOAD

.tran 5p 4n

.control
set noaskquit
run
meas tran tcq_rise trig v(clk) val=0.9 rise=2 targ v(qs1) val=0.9 rise=1
meas tran tcq_fall trig v(clk) val=0.9 rise=2 targ v(qs0) val=0.9 fall=1
let t1 = 3.025n + 1.1*tcq_rise
let t0 = 3.025n + 1.1*tcq_fall
set tcqr = $&tcq_rise
set tcqf = $&tcq_fall
set tl1 = $&t1
set tl0 = $&t0

set lo = -200e-12
set hi = 500e-12
repeat 10
  let mid = ($lo + $hi)/2
  set m = $&mid
  alterparam TSU1 = $m
  reset
  run
  meas tran q find v(qs1) at=$tl1
  if q > 0.9
    set hi = $m
  else
    set lo = $m
  end
end
set tsu1 = $hi
alterparam TSU1 = 500p

set lo = -200e-12
set hi = 500e-12
repeat 10
  let mid = ($lo + $hi)/2
  set m = $&mid
  alterparam TSU0 = $m
  reset
  run
  meas tran q find v(qs0) at=$tl0
  if q < 0.9
    set hi = $m
  else
    set lo = $m
  end
end
set tsu0 = $hi
alterparam TSU0 = 500p

set lo = -500e-12
set hi = 500e-12
repeat 10
  let mid = ($lo + $hi)/2
  set m = $&mid
  alterparam TH1 = $m
  reset
  run
  meas tran q find v(qh1) at=$tl1
  meas tran qend find v(qh1) at=3.9n
  if q > 0.9 & qend > 0.9
    set hi = $m
  else
    set lo = $m
  end
end
set th1 = $hi
alterparam TH1 = 500p

set lo = -500e-12
set hi = 500e-12
repeat 10
  let mid = ($lo + $hi)/2
  set m = $&mid
  alterparam TH0 = $m
  reset
  run
  meas tran q find v(qh0) at=$tl0
  meas tran qend find v(qh0) at=3.9n
  if q < 0.9 & qend < 0.9
    set hi = $m
  else
    set lo = $m
  end
end
set th0 = $hi
alterparam TH0 = 500p

reset
run
echo
echo "clock-to-Q delay, Q rising  : $tcqr s"
echo "clock-to-Q delay, Q falling : $tcqf s"
echo "setup time, D rising        : $tsu1 s"
echo "setup time, D falling       : $tsu0 s"
echo "hold time,  D falling       : $th1 s"
echo "hold time,  D rising        : $th0 s"
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q1-Part10-DFF-Timing-Post"
plot v(clk) v(ds1)+2 v(qs1)+4 v(ds0)+6 v(qs0)+8 xlimit 2.5n 3.5n
.endc
.end
