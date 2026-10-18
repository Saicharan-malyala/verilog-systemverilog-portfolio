# 64:1 Multiplexer using 8:1 Multiplexers

## Problem Statement
Design and simulate a 64:1 multiplexer built from nine 8:1 multiplexers.

## Approach & Key Concepts
Two-level hierarchy: eight `mux8_unit` instances driven by `S[2:0]` feed a final `mux8_unit` driven by `S[5:3]`.

## Code Summary
Each of the 8 first-stage 8:1 MUXes selects 1 bit from an 8-bit slice of `D`, and `m8` selects the final output `Y`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform sweeps `S` from `0` to `63` with `D = 64'hA5A5_F0F0_1234_5678`, verifying `Y === D[i]`.
