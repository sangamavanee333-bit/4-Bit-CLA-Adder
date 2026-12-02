.include "TSMC_180nm.txt"

.param SUPPLY = 1.8
.param LAM = 0.09u
.param LCH = {2*LAM}
.param WN = 0.36u
.param WP = {2.5*WN}

.global VDD

VVDD VDD 0 {SUPPLY}

.subckt DFF IN Q clk LEN={LCH} W1P={10*LAM} W1N={4*LAM} W2P={8*LAM} W2N={6*LAM}
+ W3P={8*LAM} W3N={6*LAM} WOUTP={15*LAM} WOUTN={9*LAM}

MP1 a IN VDD VDD CMOSP W={W1P} L=LEN
+ AS = {2.5*W1P*LEN} PS = {5*LEN+2*W1P}
+ AD = {2.5*W1P*LEN} PD = {5*LEN+2*W1P}
MP2 b clk a VDD CMOSP W={W1P} L=LEN
+ AS = {2.5*W1P*LEN} PS = {5*LEN+2*W1P}
+ AD = {2.5*W1P*LEN} PD = {5*LEN+2*W1P}
MN1 b IN 0 0 CMOSN W={W1N} L=LEN
+ AS = {2.5*W1N*LEN} PS = {5*LEN+2*W1N}
+ AD = {2.5*W1N*LEN} PD = {5*LEN+2*W1N}

MP3 c clk VDD VDD CMOSP W={W2P} L=LEN
+ AS = {2.5*W2P*LEN} PS = {5*LEN+2*W2P}
+ AD = {2.5*W2P*LEN} PD = {5*LEN+2*W2P}
MN2 c b d 0 CMOSN W={W2N} L=LEN
+ AS = {2.5*W2N*LEN} PS = {5*LEN+2*W2N}
+ AD = {2.5*W2N*LEN} PD = {5*LEN+2*W2N}
MN3 d clk 0 0 CMOSN W={W2N} L=LEN
+ AS = {2.5*W2N*LEN} PS = {5*LEN+2*W2N}
+ AD = {2.5*W2N*LEN} PD = {5*LEN+2*W2N}

MP4 e c VDD VDD CMOSP W={W3P} L=LEN
+ AS = {2.5*W3P*LEN} PS = {5*LEN+2*W3P}
+ AD = {2.5*W3P*LEN} PD = {5*LEN+2*W3P}
MN4 e clk f 0 CMOSN W={W3N} L=LEN
+ AS = {2.5*W3N*LEN} PS = {5*LEN+2*W3N}
+ AD = {2.5*W3N*LEN} PD = {5*LEN+2*W3N}
MN5 f c 0 0 CMOSN W={W3N} L=LEN
+ AS = {2.5*W3N*LEN} PS = {5*LEN+2*W3N}
+ AD = {2.5*W3N*LEN} PD = {5*LEN+2*W3N}

MP5 Q e VDD VDD CMOSP W={WOUTP} L=LEN
+ AS = {2.5*WOUTP*LEN} PS = {5*LEN+2*WOUTP}
+ AD = {2.5*WOUTP*LEN} PD = {5*LEN+2*WOUTP}
MN6 Q e 0 0 CMOSN W={WOUTN} L=LEN
+ AS = {2.5*WOUTN*LEN} PS = {5*LEN+2*WOUTN}
+ AD = {2.5*WOUTN*LEN} PD = {5*LEN+2*WOUTN}
.ends DFF

.subckt INV_LOAD IN OUT VDD GND
MP_LOAD OUT IN VDD VDD CMOSP W=1.8u L=0.18u
+ AS = {2.5*1.8u*0.18u} PS = {5*0.18u+2*1.8u}
+ AD = {2.5*1.8u*0.18u} PD = {5*0.18u+2*1.8u}
MN_LOAD OUT IN GND GND CMOSN W=0.9u L=0.18u
+ AS = {2.5*0.9u*0.18u} PS = {5*0.18u+2*0.9u}
+ AD = {2.5*0.9u*0.18u} PD = {5*0.18u+2*0.9u}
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

X_S1 ds1 qs1 clk DFF LEN={LCH}
X_S0 ds0 qs0 clk DFF LEN={LCH}
X_H1 dh1 qh1 clk DFF LEN={LCH}
X_H0 dh0 qh0 clk DFF LEN={LCH}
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
set curplottitle = "Avanee-2025102007-Q1-PartI-DFF-Timing"
plot v(clk) v(ds1)+2 v(qs1)+4 v(ds0)+6 v(qs0)+8 xlimit 2.5n 3.5n
.endc
.end
