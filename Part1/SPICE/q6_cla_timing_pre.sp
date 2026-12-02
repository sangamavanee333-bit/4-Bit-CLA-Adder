.include "TSMC_180nm.txt"

.param SUPPLY = 1.8
.param LAM = 0.09u
.param LCH = {2*LAM}
.param WN = 0.36u
.param WP = {2.5*WN}

.global VDD

VVDD VDD 0 {SUPPLY}

.param TCLK = 1n
VCLK clk 0 PULSE({SUPPLY} 0 {TCLK/2} 25p 25p {TCLK/2-50p} {TCLK})
VA0 A0 0 PULSE(0 {SUPPLY} {TCLK} 50p 50p {TCLK-50p} {2*TCLK})
VA1 A1 0 DC {SUPPLY}
VA2 A2 0 DC {SUPPLY}
VA3 A3 0 DC {SUPPLY}
VB0 B0 0 DC {SUPPLY}
VB1 B1 0 DC 0
VB2 B2 0 DC 0
VB3 B3 0 DC 0
VC0 C0 0 DC 0


.subckt INV IN OUT V G LEN={LCH} WP_INV={WP} WN_INV={WN}
M1 OUT IN V VDD CMOSP W={WP_INV} L=LEN
+ AS = {2.5*WP_INV*LEN} PS = {5*LEN+2*WP_INV}
+ AD = {2.5*WP_INV*LEN} PD = {5*LEN+2*WP_INV}
M2 OUT IN G 0 CMOSN W={WN_INV} L=LEN
+ AS = {2.5*WN_INV*LEN} PS = {5*LEN+2*WN_INV}
+ AD = {2.5*WN_INV*LEN} PD = {5*LEN+2*WN_INV}
.ends INV

.subckt XOR IN_1 IN_2 OUT VDD GND LEN={LCH}
M1 OUT IN_1 IN_2 VDD CMOSP W={1.1*WP} L=LEN
+ AS = {2.5*1.1*WP*LEN} PS = {5*LEN+2*1.1*WP}
+ AD = {2.5*1.1*WP*LEN} PD = {5*LEN+2*1.1*WP}
M2 OUT N1 IN_2 GND CMOSN W={WN} L=LEN
+ AS = {2.5*WN*LEN} PS = {5*LEN+2*WN}
+ AD = {2.5*WN*LEN} PD = {5*LEN+2*WN}

X3 IN_1 N1 VDD GND INV LEN=LEN

X4 IN_2 OUT IN_1 N1 INV LEN=LEN
.ends XOR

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

.subckt INV_PIPE IN OUT V G LEN={LCH}
M1 OUT IN V VDD CMOSP W={2*WP} L=LEN
+ AS = {2.5*2*WP*LEN} PS = {5*LEN+2*2*WP}
+ AD = {2.5*2*WP*LEN} PD = {5*LEN+2*2*WP}
M2 OUT IN G 0 CMOSN W={2*WN} L=LEN
+ AS = {2.5*2*WN*LEN} PS = {5*LEN+2*2*WN}
+ AD = {2.5*2*WN*LEN} PD = {5*LEN+2*2*WN}
.ends INV_PIPE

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


X_PHI1 clk phi_1 VDD 0 INV LEN={LCH} WP_INV={10*LAM} WN_INV={4*LAM}
X_PHI2 phi_1 phi_2 VDD 0 INV LEN={LCH} WP_INV={20*LAM} WN_INV={8*LAM}
X_PHI3 phi_2 phi_3 VDD 0 INV LEN={LCH} WP_INV={42*LAM} WN_INV={17*LAM}
X_PHI4 phi_3 phi VDD 0 INV LEN={LCH} WP_INV={90*LAM} WN_INV={36*LAM}

X_PHIBAR1 clk phibar_1 VDD 0 INV LEN={LCH} WP_INV={10*LAM} WN_INV={4*LAM}
X_PHIBAR2 phibar_1 phibar_2 VDD 0 INV LEN={LCH} WP_INV={32*LAM} WN_INV={13*LAM}
X_PHIBAR3 phibar_2 phibar VDD 0 INV LEN={LCH} WP_INV={112*LAM} WN_INV={45*LAM}


X_A0 A0 a0_dff phibar DFF LEN={LCH}
X_A1 A1 a1_dff phibar DFF LEN={LCH}
X_A2 A2 a2_dff phibar DFF LEN={LCH}
X_A3 A3 a3_dff phibar DFF LEN={LCH}
X_B0 B0 b0_dff phibar DFF LEN={LCH}
X_B1 B1 b1_dff phibar DFF LEN={LCH}
X_B2 B2 b2_dff phibar DFF LEN={LCH}
X_B3 B3 b3_dff phibar DFF LEN={LCH}
X_Cin C0 c0_dff phibar DFF LEN={LCH}

X_G00 a0_dff b0_dff g0bar VDD 0 NAND LEN={LCH}
X_G10 g0bar g0 VDD 0 INV LEN={LCH}

X_G01 a1_dff b1_dff g1bar VDD 0 NAND LEN={LCH}
X_G11 g1bar g1 VDD 0 INV LEN={LCH}

X_G02 a2_dff b2_dff g2bar VDD 0 NAND LEN={LCH}
X_G12 g2bar g2 VDD 0 INV LEN={LCH}

X_G03 a3_dff b3_dff g3bar VDD 0 NAND LEN={LCH}
X_G13 g3bar g3 VDD 0 INV LEN={LCH}

X_P0 a0_dff b0_dff p0 VDD 0 XOR LEN={LCH}
X_P1 a1_dff b1_dff p1 VDD 0 XOR LEN={LCH}
X_P2 a2_dff b2_dff p2 VDD 0 XOR LEN={LCH}
X_P3 a3_dff b3_dff p3 VDD 0 XOR LEN={LCH}

MP1_1_C1 c1_p0c0bar phi VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN1_1_C1 c1_p0c0bar p0 N1_1_C1 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}
MN2_1_C1 N1_1_C1 c0_dff N2_1_C1 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}
MN3_1_C1 N2_1_C1 phi 0 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}

MP1_2_C1 P1_2_C1 phibar VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP2_2_C1 c1_p0c0 c1_p0c0bar P1_2_C1 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN1_2_C1 c1_p0c0 phibar 0 0 CMOSN W={WN} L={LCH}
+ AS = {2.5*WN*LCH} PS = {5*LCH+2*WN}
+ AD = {2.5*WN*LCH} PD = {5*LCH+2*WN}

MP1_3_C1 c1bar phi VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN1_3_C1 c1bar c1_p0c0 N1_3_C1 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}
MN2_3_C1 c1bar g0 N1_3_C1 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}
MN3_3_C1 N1_3_C1 phi 0 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}

MP1_1_C2 c2_p1bar phi VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN1_1_C2 c2_p1bar p1 N1_1_C2 0 CMOSN W={6*LAM} L={LCH}
+ AS = {2.5*6*LAM*LCH} PS = {5*LCH+2*6*LAM}
+ AD = {2.5*6*LAM*LCH} PD = {5*LCH+2*6*LAM}
MN2_1_C2 N1_1_C2 phi 0 0 CMOSN W={6*LAM} L={LCH}
+ AS = {2.5*6*LAM*LCH} PS = {5*LCH+2*6*LAM}
+ AD = {2.5*6*LAM*LCH} PD = {5*LCH+2*6*LAM}

MP2_1_C2 c2_p1p0bar phi VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN3_1_C2 c2_p1p0bar p1 N2_1_C2 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}
MN4_1_C2 N2_1_C2 p0 N3_1_C2 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}
MN5_1_C2 N3_1_C2 phi 0 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}

MP3_1_C2 c2_c0bar phi VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN6_1_C2 c2_c0bar c0_dff N4_1_C2 0 CMOSN W={6*LAM} L={LCH}
+ AS = {2.5*6*LAM*LCH} PS = {5*LCH+2*6*LAM}
+ AD = {2.5*6*LAM*LCH} PD = {5*LCH+2*6*LAM}
MN7_1_C2 N4_1_C2 phi 0 0 CMOSN W={6*LAM} L={LCH}
+ AS = {2.5*6*LAM*LCH} PS = {5*LCH+2*6*LAM}
+ AD = {2.5*6*LAM*LCH} PD = {5*LCH+2*6*LAM}

MP1_2_C2 P1_2_C2 phibar VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP2_2_C2 P2_2_C2 c2_p1bar P1_2_C2 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP3_2_C2 c2_p1g0 g0bar P2_2_C2 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN1_2_C2 c2_p1g0 phibar 0 0 CMOSN W={WN} L={LCH}
+ AS = {2.5*WN*LCH} PS = {5*LCH+2*WN}
+ AD = {2.5*WN*LCH} PD = {5*LCH+2*WN}

MP4_2_C2 P3_2_C2 phibar VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP5_2_C2 P4_2_C2 c2_p1p0bar P3_2_C2 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP6_2_C2 c2_p1p0c0 c2_c0bar P4_2_C2 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN2_2_C2 c2_p1p0c0 phibar 0 0 CMOSN W={WN} L={LCH}
+ AS = {2.5*WN*LCH} PS = {5*LCH+2*WN}
+ AD = {2.5*WN*LCH} PD = {5*LCH+2*WN}

MP1_3_C2 c2bar phi VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN1_3_C2 c2bar g1 N1_3_C2 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}
MN2_3_C2 c2bar c2_p1g0 N1_3_C2 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}
MN3_3_C2 c2bar c2_p1p0c0 N1_3_C2 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}
MN4_3_C2 N1_3_C2 phi 0 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}

MP1_1_C3 c3_p2bar phi VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN1_1_C3 c3_p2bar p2 N1_1_C3 0 CMOSN W={6*LAM} L={LCH}
+ AS = {2.5*6*LAM*LCH} PS = {5*LCH+2*6*LAM}
+ AD = {2.5*6*LAM*LCH} PD = {5*LCH+2*6*LAM}
MN2_1_C3 N1_1_C3 phi 0 0 CMOSN W={6*LAM} L={LCH}
+ AS = {2.5*6*LAM*LCH} PS = {5*LCH+2*6*LAM}
+ AD = {2.5*6*LAM*LCH} PD = {5*LCH+2*6*LAM}

MP2_1_C3 c3_p2p1bar phi VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN3_1_C3 c3_p2p1bar p1 N2_1_C3 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}
MN4_1_C3 N2_1_C3 p2 N3_1_C3 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}
MN5_1_C3 N3_1_C3 phi 0 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}

MP3_1_C3 c3_p0c0bar phi VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN6_1_C3 c3_p0c0bar p0 N4_1_C3 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}
MN7_1_C3 N4_1_C3 c0_dff N5_1_C3 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}
MN8_1_C3 N5_1_C3 phi 0 0 CMOSN W={8*LAM} L={LCH}
+ AS = {2.5*8*LAM*LCH} PS = {5*LCH+2*8*LAM}
+ AD = {2.5*8*LAM*LCH} PD = {5*LCH+2*8*LAM}

MP1_2_C3 P1_2_C3 phibar VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP2_2_C3 P2_2_C3 c3_p2bar P1_2_C3 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP3_2_C3 c3_p2g1 g1bar P2_2_C3 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN1_2_C3 c3_p2g1 phibar 0 0 CMOSN W={WN} L={LCH}
+ AS = {2.5*WN*LCH} PS = {5*LCH+2*WN}
+ AD = {2.5*WN*LCH} PD = {5*LCH+2*WN}

MP4_2_C3 P3_2_C3 phibar VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP5_2_C3 P4_2_C3 c3_p2p1bar P3_2_C3 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP6_2_C3 c3_p2p1g0 g0bar P4_2_C3 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN2_2_C3 c3_p2p1g0 phibar 0 0 CMOSN W={WN} L={LCH}
+ AS = {2.5*WN*LCH} PS = {5*LCH+2*WN}
+ AD = {2.5*WN*LCH} PD = {5*LCH+2*WN}

MP7_2_C3 P5_2_C3 phibar VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP8_2_C3 P6_2_C3 c3_p0c0bar P5_2_C3 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MP9_2_C3 c3_p2p1p0c0 c3_p2p1bar P6_2_C3 VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN3_2_C3 c3_p2p1p0c0 phibar 0 0 CMOSN W={WN} L={LCH}
+ AS = {2.5*WN*LCH} PS = {5*LCH+2*WN}
+ AD = {2.5*WN*LCH} PD = {5*LCH+2*WN}

MP1_3_C3 c3bar phi VDD VDD CMOSP W={WP} L={LCH}
+ AS = {2.5*WP*LCH} PS = {5*LCH+2*WP}
+ AD = {2.5*WP*LCH} PD = {5*LCH+2*WP}
MN1_3_C3 c3bar g2 N1_3_C3 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}
MN2_3_C3 c3bar c3_p2g1 N1_3_C3 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}
MN3_3_C3 c3bar c3_p2p1g0 N1_3_C3 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}
MN4_3_C3 c3bar c3_p2p1p0c0 N1_3_C3 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}
MN5_3_C3 N1_3_C3 phi 0 0 CMOSN W={2*WN} L={LCH}
+ AS = {2.5*2*WN*LCH} PS = {5*LCH+2*2*WN}
+ AD = {2.5*2*WN*LCH} PD = {5*LCH+2*2*WN}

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

X_C1 c1bar c1 VDD 0 INV_PIPE LEN={LCH}
X_C2 c2bar c2 VDD 0 INV_PIPE LEN={LCH}
X_C3 c3bar c3 VDD 0 INV_PIPE LEN={LCH}
X_C4 c4bar c4_in VDD 0 INV_PIPE LEN={LCH}

X_S0 p0 c0_dff s0_in VDD 0 XOR LEN={LCH}
X_S1 p1 c1 s1_in VDD 0 XOR LEN={LCH}
X_S2 p2 c2 s2_in VDD 0 XOR LEN={LCH}
X_S3 p3 c3 s3_in VDD 0 XOR LEN={LCH}

X_S0_out s0_in S0 phibar DFF LEN={LCH}
X_S1_out s1_in S1 phibar DFF LEN={LCH}
X_S2_out s2_in S2 phibar DFF LEN={LCH}
X_S3_out s3_in S3 phibar DFF LEN={LCH}
X_C4_out c4_in C4 phibar DFF LEN={LCH}

XL1 S0 S0_load VDD 0 INV_LOAD
XL2 S1 S1_load VDD 0 INV_LOAD
XL3 S2 S2_load VDD 0 INV_LOAD
XL4 S3 S3_load VDD 0 INV_LOAD
XL5 C4 C4_load VDD 0 INV_LOAD

.tran 5p 30n

.control
run
meas tran t_p0 trig v(phibar) val=0.9 td=5.5n rise=1 targ v(p0) val=0.9 td=5.5n cross=1
meas tran t_g0 trig v(phibar) val=0.9 td=5.5n rise=1 targ v(g0) val=0.9 td=5.5n cross=1
meas tran t_c4 trig v(phi) val=0.9 td=6n rise=1 targ v(c4_in) val=0.9 td=6n rise=1
meas tran t_s3 trig v(phi) val=0.9 td=6n rise=1 targ v(s3_in) val=0.9 td=6n fall=1
let t_launch = t_p0
if t_g0 > t_p0
  let t_launch = t_g0
end
let t_eval = t_c4
if t_s3 > t_c4
  let t_eval = t_s3
end
let t_worst = t_launch + t_eval
set tl = $&t_launch
set te = $&t_eval
set tw = $&t_worst

set lo = 0.3e9
set hi = 3e9
repeat 8
  let mid = ($lo + $hi)/2
  let tc = 1/mid
  set m = $&mid
  set t = $&tc
  alterparam TCLK = $t
  reset
  run
  let ta = 7.25*$t
  let tb = 8.25*$t
  set sa = $&ta
  set sb = $&tb
  meas tran s0a find v(S0) at=$sa
  meas tran s3a find v(S3) at=$sa
  meas tran c4a find v(C4) at=$sa
  meas tran s0b find v(S0) at=$sb
  meas tran s3b find v(S3) at=$sb
  meas tran c4b find v(C4) at=$sb
  if s0a < 0.9 & s3a < 0.9 & c4a > 0.9 & s0b > 0.9 & s3b > 0.9 & c4b < 0.9
    set lo = $m
  else
    set hi = $m
  end
end

alterparam TCLK = 1n
reset
run
echo
echo "launch: phibar to p0/g0 (DFF clk-to-Q + XOR/NAND) : $tl s"
echo "evaluate: phi to c4_in/s3_in (carry + sum)        : $te s"
echo "worst-case delay (launch + evaluate)              : $tw s"
echo "maximum clock frequency                           : $lo Hz"
set color0=black
set color1=white
set color4=rgb:45/BF/FF
set xbrushwidth=2
set curplottitle = "Avanee-2025102007-Q1-Part6-CLA-Timing"
plot v(A0) v(p0)+2 v(c4_in)+4 v(s3_in)+6 v(C4)+8 v(S3)+10 xlimit 4n 9n
.endc
.end
