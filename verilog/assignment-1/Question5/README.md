# Logical Equality (==) vs Case Equality (===)

## Problem Statement
Compare two 4-bit inputs using `==` and `===`, including inputs with unknown (`x`) bits.

## Approach & Key Concepts
Comparison of logical equality `==` (returns `x` on unknown bits) vs case equality `===` (exact 4-state match).

## Code Summary
`EQ_Logical` evaluates `A == B` while `EQ_Case` evaluates `A === B`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

When `A = 4'b10x1` and `B = 4'b10x1`, `EQ_Logical` is `x` whereas `EQ_Case` is `1`.
