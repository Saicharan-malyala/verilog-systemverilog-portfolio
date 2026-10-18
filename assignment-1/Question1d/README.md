# Half Adder and Half Subtractor (Dataflow)

## Problem Statement
Design and verify a half adder and a half subtractor using dataflow modeling.

## Approach & Key Concepts
Continuous `assign` statements for `Sum`/`Difference` (`A ^ B`), `Carry` (`A & B`), and `Borrow` (`(~A) & B`).

## Code Summary
Both `half_adder` and `half_subtractor` are instantiated in the testbench and driven across all 4 input combinations.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform verifies `Sum`, `Carry`, `Difference`, and `Borrow` for `{A, B}` from `00` to `11`.
