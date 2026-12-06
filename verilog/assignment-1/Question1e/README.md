# Full Adder and Full Subtractor (Dataflow)

## Problem Statement
Design and verify a full adder and a full subtractor using dataflow modeling.

## Approach & Key Concepts
3-input XOR for `Sum`/`Difference` and combinational boolean expressions for `Cout` and `Bout`.

## Code Summary
Both `full_adder` and `full_subtractor` are tested across all 8 combinations of `A`, `B`, and `Cin`/`Bin`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform shows all 8 input combinations and the resulting `Sum`, `Cout`, `Difference`, and `Bout` signals.
