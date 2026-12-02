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
+ AS = {2.5*1.8u*0.18u} PS = {5*0.18u+2*1.8u}
+ AD = {2.5*1.8u*0.18u} PD = {5*0.18u+2*1.8u}
MN_LOAD OUT IN GND GND CMOSN W=0.9u L=0.18u
+ AS = {2.5*0.9u*0.18u} PS = {5*0.18u+2*0.9u}
+ AD = {2.5*0.9u*0.18u} PD = {5*0.18u+2*0.9u}
.ends INV_LOAD

.subckt INV_PIPE IN OUT V G LEN={LCH}
M1 OUT IN V VDD CMOSP W={2*WP} L=LEN
+ AS = {2.5*2*WP*LEN} PS = {5*LEN+2*2*WP}
+ AD = {2.5*2*WP*LEN} PD = {5*LEN+2*2*WP}
M2 OUT IN G 0 CMOSN W={2*WN} L=LEN
+ AS = {2.5*2*WN*LEN} PS = {5*LEN+2*2*WN}
+ AD = {2.5*2*WN*LEN} PD = {5*LEN+2*2*WN}
.ends INV_PIPE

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

MP1_1_C4 c4_p3bar phi VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN1_1_C4 c4_p3bar p3 N1_1_C4 0 CMOSN W={6*LAM} L={LCH}
+ AS = {2.5*6*LAM*LCH} PS = {5*LCH+2*6*LAM}
+ AD = {2.5*6*LAM*LCH} PD = {5*LCH+2*6*LAM}
MN2_1_C4 N1_1_C4 phi 0 0 CMOSN W={6*LAM} L={LCH}
+ AS = {2.5*6*LAM*LCH} PS = {5*LCH+2*6*LAM}
+ AD = {2.5*6*LAM*LCH} PD = {5*LCH+2*6*LAM}

MP2_1_C4 c4_p3p2p1bar phi VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN3_1_C4 c4_p3p2p1bar p1 N2_1_C4 0 CMOSN W={10*LAM} L={LCH}
+ AS = {2.5*10*LAM*LCH} PS = {5*LCH+2*10*LAM}
+ AD = {2.5*10*LAM*LCH} PD = {5*LCH+2*10*LAM}
MN4_1_C4 N2_1_C4 p2 N3_1_C4 0 CMOSN W={10*LAM} L={LCH}
+ AS = {2.5*10*LAM*LCH} PS = {5*LCH+2*10*LAM}
+ AD = {2.5*10*LAM*LCH} PD = {5*LCH+2*10*LAM}
MN5_1_C4 N3_1_C4 p3 N4_1_C4 0 CMOSN W={10*LAM} L={LCH}
+ AS = {2.5*10*LAM*LCH} PS = {5*LCH+2*10*LAM}
+ AD = {2.5*10*LAM*LCH} PD = {5*LCH+2*10*LAM}
MN6_1_C4 N4_1_C4 phi 0 0 CMOSN W={10*LAM} L={LCH}
+ AS = {2.5*10*LAM*LCH} PS = {5*LCH+2*10*LAM}
+ AD = {2.5*10*LAM*LCH} PD = {5*LCH+2*10*LAM}

MP3_1_C4 c4_p3p2bar phi VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN7_1_C4 c4_p3p2bar p2 N5_1_C4 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}
MN8_1_C4 N5_1_C4 p3 N6_1_C4 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}
MN9_1_C4 N6_1_C4 phi 0 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}

MP4_1_C4 c4_p0c0bar phi VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN10_1_C4 c4_p0c0bar p0 N7_1_C4 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}
MN11_1_C4 N7_1_C4 c0_dff N8_1_C4 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}
MN12_1_C4 N8_1_C4 phi 0 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}

MP1_2_C4 P1_2_C4 phibar VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP2_2_C4 P2_2_C4 c4_p3bar P1_2_C4 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP3_2_C4 c4_a g2bar P2_2_C4 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP4_2_C4 P3_2_C4 c4_p3p2p1bar P1_2_C4 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP5_2_C4 c4_a g0bar P3_2_C4 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN1_2_C4 c4_a phibar 0 0 CMOSN W={WN} L={LCH}
+ AS = {2.5*WN*LCH} PS = {5*LCH+2*WN}
+ AD = {2.5*WN*LCH} PD = {5*LCH+2*WN}

MP6_2_C4 P4_2_C4 phibar VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP7_2_C4 P5_2_C4 c4_p3p2bar P4_2_C4 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP8_2_C4 c4_b g1bar P5_2_C4 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP9_2_C4 P6_2_C4 c4_p3p2p1bar P4_2_C4 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP10_2_C4 c4_b c4_p0c0bar P6_2_C4 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN2_2_C4 c4_b phibar 0 0 CMOSN W={WN} L={LCH}
+ AS = {2.5*WN*LCH} PS = {5*LCH+2*WN}
+ AD = {2.5*WN*LCH} PD = {5*LCH+2*WN}

MP1_3_C4 c4bar phi VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN1_3_C4 c4bar c4_a N1_3_C4 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}
MN2_3_C4 c4bar c4_b N1_3_C4 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}
MN3_3_C4 c4bar g3 N1_3_C4 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}
MN4_3_C4 N1_3_C4 phi 0 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}

X_C4 c4bar c4_in VDD 0 INV_PIPE LEN={LCH}
XL1 c4_in c4_in_load VDD 0 INV_LOAD

.tran 10p 32n

.control
run
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q1-PartI-Carry4"
plot v(c0_dff) v(p0)+2 v(p1)+4 v(p2)+6 v(p3)+8 v(g0)+10 v(g1)+12 v(g2)+14 v(g3)+16 v(c4_in)+18
.endc
.end
