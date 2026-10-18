# 1:4 Demultiplexer (Dataflow)

## Problem Statement
Design and verify a 1:4 demultiplexer using Verilog dataflow modeling.

## Approach & Key Concepts
Conditional operator and left-shift (`4'b0001 << S`) to route 1-bit input `D` to one of four outputs `Y[3:0]`.

## Code Summary
When `D` is 1, `Y` has a single high bit at index `S`; when `D` is 0, `Y` is `4'b0000`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform shows `D` toggling between 0 and 1 while `S` cycles `00` to `11`, shifting the active bit across `Y[3:0]`.
