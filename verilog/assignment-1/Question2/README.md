# 4-Bit Adder (Dataflow)

## Problem Statement
Design and simulate a 4-bit adder with carry-in and carry-out.

## Approach & Key Concepts
Concatenation `{Cout, Sum} = A + B + Cin` in a continuous `assign` statement.

## Code Summary
Adds two 4-bit inputs `A`, `B` and 1-bit `Cin` to produce 4-bit `Sum` and 1-bit `Cout`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform shows additions including overflow cases (`15+1+0` and `15+15+1`) where `Cout` asserts.
