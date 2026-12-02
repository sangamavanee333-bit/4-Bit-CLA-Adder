# 4-Bit CLA Adder and SIMD 8-Bit Adder (TSMC 180 nm)
 
VLSI course project, IIIT Hyderabad
Avanee Vilas Sangam (2025102007)
 
A pipelined 4-bit carry look-ahead adder using static P/G gates, NORA domino carries and TSPC flip-flops. It was simulated in NGSPICE, laid out in MAGIC and simulated again after extraction. Two of these CLAs plus a carry-gating cell make an 8-bit adder that can also work as two separate 4-bit adders (SIMD mode). Both adders were also written in Verilog and tested on a Boolean FPGA board.
 
The full write-up is in the report.
 
## Folder structure
 
```
Part1/
  MAGIC/   layouts (.mag) and extracted netlists (.spice) of every cell, carry block and the full adder (adder_top)
           + SCN6M_DEEP.09.tech27
  SPICE/   pre-layout and post-layout NGSPICE netlists + TSMC_180nm.txt
Part2/
  MAGIC/   cgate, simd8_top (SIMD adder), base8_top (normal 8-bit adder) and the cells they use
           + SCN6M_DEEP.09.tech27
  SPICE/   SIMD / cgate / baseline netlists + TSMC_180nm.txt
part3/
  Part3_verilog/   cla_4.v, SIMD.v, their testbenches, COMMANDS_FOR_VERILOG.txt
  Part3_fpga/      top modules and .xdc files for the Boolean board, FPGA_PIN_CONNECTIONS.txt
```
 
The SPICE files are named `q<question>_<block>_<pre/post>.sp`, for example `q5_carry4_post.sp`.
 
| Files | What they check |
|---|---|
| `q2_*_pre` | pre-layout check of each block and of the full CLA |
| `q3_dff_timing_pre` | DFF setup, hold and clock-to-Q (pre-layout) |
| `q5_*_pre`, `q5_*_post` | each block before and after layout |
| `q6_cla_timing_pre` | CLA delay and max frequency (pre-layout) |
| `q8_cla_post`, `q8_cla_timing_post` | full CLA after layout |
| `q9_cla_critical_post` | critical path, f_max and power (post-layout) |
| `q10_dff_timing_post`, `q10_clock_skew_post` | DFF timing and clock skew (post-layout) |
| Part2 `q1_simd8_pre` | SIMD adder, pre-layout |
| Part2 `q2_cgate_pre` | carry-gating cell |
| Part2 `q3_simd8_post`, `q3_base8_post` | SIMD adder vs normal 8-bit adder after layout |
 
## How to run
 
NGSPICE (run it from inside the SPICE folder so `TSMC_180nm.txt` is found):
```
cd Part1/SPICE
ngspice q5_inv_pre.sp
```
 
MAGIC:
```
cd Part1/MAGIC
magic -T SCN6M_DEEP.09.tech27 adder_top.mag
```
 
Verilog (Icarus Verilog + GTKWave):
```
cd part3/Part3_verilog
iverilog -o cla4_sim cla_4.v cla_4_tb.v
vvp cla4_sim
gtkwave cla_4bit_registered.vcd
 
iverilog -o simd_sim SIMD.v SIMD_tb.v
vvp simd_sim
gtkwave simd_8bit_registered.vcd
```
 
FPGA (Vivado, board xc7s50csga324-1): add `cla_4.v` + `cla_4bit_dso_top.v` + `cla_4bit_dso_top.xdc` (or `SIMD.v` + `simd_8bit_dso_top.v` + `simd_8bit_dso_top.xdc`). Set the dso_top as the top module and generate the bitstream. The test inputs are generated inside the FPGA and change every 0.5 s. The outputs appear on the LEDs and on the Pmod A (`ja`) pins for the oscilloscope. `FPGA_PIN_CONNECTIONS.txt` lists which pin carries which signal.
 
## Main results
 
| | Pre-layout | Post-layout |
|---|---|---|
| Worst-case delay (4-bit CLA) | 682 ps | 1075 ps |
| Max clock frequency | 1.24 GHz | 823 MHz |
| Power at f_max | - | 2.35 mW |
| Layout size | - | 213 x 190 um |
 
SIMD adder (post-layout): 2030 ps in 8-bit mode vs 1729 ps for the normal 8-bit adder, which makes it about 17% slower. In dual 4-bit mode it takes 723 ps.
 
