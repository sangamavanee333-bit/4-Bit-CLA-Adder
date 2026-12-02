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

X_DFF d q clk DFF LEN={LCH}
VCLK clk 0 PULSE(0 {SUPPLY} 0 25p 25p 450p 1n)
VD d 0 PULSE(0 {SUPPLY} 1.5n 50p 50p 2n 4n)

XL1 q out_load VDD 0 INV_LOAD

.tran 1p 7n

.control
run
meas tran tcq_lh trig v(clk) val=0.9 td=1.9n rise=1 targ v(q) val=0.9 td=1.9n rise=1
meas tran tcq_hl trig v(clk) val=0.9 td=3.9n rise=1 targ v(q) val=0.9 td=3.9n fall=1
let tpd_avg = (tcq_lh + tcq_hl)/2
print tpd_avg
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q1-Part5-Pre-Dff"
plot v(clk) v(d)+2 v(q)+4
.endc
.end
