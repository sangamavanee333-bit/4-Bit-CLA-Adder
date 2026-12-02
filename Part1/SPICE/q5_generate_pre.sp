.include "TSMC_180nm.txt"

.param SUPPLY = 1.8
.param LAM = 0.09u
.param LCH = {2*LAM}
.param WN = 0.36u
.param WP = {2.5*WN}

.global VDD

VVDD VDD 0 {SUPPLY}

.subckt INV IN OUT V G LEN={LCH} WP_INV={WP} WN_INV={WN}
M1 OUT IN V VDD CMOSP W={WP_INV} L=LEN
+ AS = {2.5*WP_INV*LEN} PS = {5*LEN+2*WP_INV}
+ AD = {2.5*WP_INV*LEN} PD = {5*LEN+2*WP_INV}
M2 OUT IN G 0 CMOSN W={WN_INV} L=LEN
+ AS = {2.5*WN_INV*LEN} PS = {5*LEN+2*WN_INV}
+ AD = {2.5*WN_INV*LEN} PD = {5*LEN+2*WN_INV}
.ends INV
.subckt NAND IN_1 IN_2 OUT VDD GND LEN={LCH}
M1 OUT IN_1 VDD VDD CMOSP W={WP} L=LEN
+ AS = {2.5*WP*LEN} PS = {5*LEN+2*WP}
+ AD = {2.5*WP*LEN} PD = {5*LEN+2*WP}
M2 OUT IN_2 VDD VDD CMOSP W={WP} L=LEN
+ AS = {2.5*WP*LEN} PS = {5*LEN+2*WP}
+ AD = {2.5*WP*LEN} PD = {5*LEN+2*WP}

M3 OUT IN_1 N1 GND CMOSN W={2*WN} L=LEN
+ AS = {2.5*2*WN*LEN} PS = {5*LEN+2*2*WN}
+ AD = {2.5*2*WN*LEN} PD = {5*LEN+2*2*WN}
M4 N1 IN_2 GND GND CMOSN W={2*WN} L=LEN
+ AS = {2.5*2*WN*LEN} PS = {5*LEN+2*2*WN}
+ AD = {2.5*2*WN*LEN} PD = {5*LEN+2*2*WN}
.ends NAND
.subckt INV_LOAD IN OUT VDD GND
MP_LOAD OUT IN VDD VDD CMOSP W=1.8u L=0.18u
+ AS = {2.5*1.8u*0.18u} PS = {5*0.18u+2*1.8u}
+ AD = {2.5*1.8u*0.18u} PD = {5*0.18u+2*1.8u}
MN_LOAD OUT IN GND GND CMOSN W=0.9u L=0.18u
+ AS = {2.5*0.9u*0.18u} PS = {5*0.18u+2*0.9u}
+ AD = {2.5*0.9u*0.18u} PD = {5*0.18u+2*0.9u}
.ends INV_LOAD

X_G00 a b gbar VDD 0 NAND LEN={LCH}
X_G10 gbar g VDD 0 INV LEN={LCH}
VA a 0 PULSE(0 {SUPPLY} 1n 50p 50p 1n 2n)
VB b 0 PULSE(0 {SUPPLY} 1.5n 50p 50p 2n 4n)

XL1 g out_load VDD 0 INV_LOAD

.tran 1p 8n

.control
run
meas tran tplh trig v(b) val=0.9 rise=1 targ v(g) val=0.9 rise=1
meas tran tphl trig v(a) val=0.9 fall=1 targ v(g) val=0.9 fall=1
let tpd_avg = (tphl + tplh)/2
print tpd_avg
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q1-Part5-Pre-Generate"
plot v(a) v(b)+2 v(g)+4
.endc
.end
