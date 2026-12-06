# 4:1 Multiplexer (Dataflow)

## Problem Statement
Design and verify a 4:1 multiplexer using Verilog dataflow modeling.

## Approach & Key Concepts
Continuous `assign` statement using boolean sum-of-products with select lines `s1` and `s0`.

## Code Summary
The `mux4to1` module selects one of four 1-bit inputs (`i0`–`i3`) based on `{s1, s0}` and drives output `y`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform shows `i0=0, i1=1, i2=0, i3=1` and `s1, s0` stepping through `00, 01, 10, 11`, producing `y = 0, 1, 0, 1`.
