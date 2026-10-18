# 4-Bit Comparator (Dataflow)

## Problem Statement
Design and verify a 4-bit magnitude comparator using dataflow modeling.

## Approach & Key Concepts
Relational operators (`>`, `<`, `==`) in continuous `assign` statements.

## Code Summary
Compares 4-bit `A` and `B` and drives 1-bit outputs `GT`, `LT`, and `EQ`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform shows test cases `(5,3)`, `(2,9)`, `(7,7)`, `(15,0)`, and `(0,15)` with the corresponding `GT`, `LT`, `EQ` flags.
