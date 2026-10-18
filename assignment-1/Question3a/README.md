# 8:1 Multiplexer using 2:1 Multiplexers

## Problem Statement
Design and simulate an 8:1 multiplexer built hierarchically from 2:1 multiplexers.

## Approach & Key Concepts
Structural instantiation of seven `mux2` modules arranged in a 3-level binary tree.

## Code Summary
Level 1 (`m0`–`m3`) selects pairs using `S[0]`, Level 2 (`m4`–`m5`) uses `S[1]`, and Level 3 (`m6`) uses `S[2]`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform sweeps `S` from `0` to `7` with `D = 8'b1010_1100`, outputting each bit `D[S]` on `Y`.
