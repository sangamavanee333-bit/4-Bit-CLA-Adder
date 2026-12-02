.include "TSMC_180nm.txt"

.param SUPPLY = 1.8
.param LAM = 0.09u
.param LCH = {2*LAM}
.param WN = 0.36u
.param WP = {2.5*WN}

.global VDD

VVDD VDD 0 {SUPPLY}

.subckt CGATE C4_IN SIMD CIN
M1 C4B C4_IN VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
M2 C4B C4_IN 0 0 CMOSN W={WN} L={LCH}
+ AS = {2.5*WN*LCH} PS = {5*LCH+2*WN}
+ AD = {2.5*WN*LCH} PD = {5*LCH+2*WN}
M3 X1 SIMD VDD VDD CMOSP W={2*WP} L={LCH}
+ AS = {2.5*2*WP*LCH} PS = {5*LCH+2*2*WP}
+ AD = {2.5*2*WP*LCH} PD = {5*LCH+2*2*WP}
M4 CIN C4B X1 VDD CMOSP W={2*WP} L={LCH}
+ AS = {2.5*2*WP*LCH} PS = {5*LCH+2*2*WP}
+ AD = {2.5*2*WP*LCH} PD = {5*LCH+2*2*WP}
M5 CIN SIMD 0 0 CMOSN W={WN} L={LCH}
+ AS = {2.5*WN*LCH} PS = {5*LCH+2*WN}
+ AD = {2.5*WN*LCH} PD = {5*LCH+2*WN}
M6 CIN C4B 0 0 CMOSN W={WN} L={LCH}
+ AS = {2.5*WN*LCH} PS = {5*LCH+2*WN}
+ AD = {2.5*WN*LCH} PD = {5*LCH+2*WN}
.ends CGATE

.subckt INV_LOAD IN OUT VDD GND
MP_LOAD OUT IN VDD VDD CMOSP W=1.8u L=0.18u
+ AS = {2.5*1.8u*0.18u} PS = {5*0.18u+2*1.8u}
+ AD = {2.5*1.8u*0.18u} PD = {5*0.18u+2*1.8u}
MN_LOAD OUT IN GND GND CMOSN W=0.9u L=0.18u
+ AS = {2.5*0.9u*0.18u} PS = {5*0.18u+2*0.9u}
+ AD = {2.5*0.9u*0.18u} PD = {5*0.18u+2*0.9u}
.ends INV_LOAD

VC4 c4 0 PULSE(0 {SUPPLY} 1n 50p 50p 1n 2n)
VSIMD simd 0 PULSE(0 {SUPPLY} 4n 50p 50p 4n 8n)

X_CGATE c4 simd cin CGATE
XL1 cin cin_load VDD 0 INV_LOAD

.tran 1p 8n

.control
run
meas tran tplh trig v(c4) val=0.9 rise=1 targ v(cin) val=0.9 rise=1
meas tran tphl trig v(c4) val=0.9 fall=1 targ v(cin) val=0.9 fall=1
let tpd_avg = (tplh + tphl)/2
print tpd_avg
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q2-PartII-CarryGate"
plot v(c4) v(simd)+2 v(cin)+4
.endc
.end
