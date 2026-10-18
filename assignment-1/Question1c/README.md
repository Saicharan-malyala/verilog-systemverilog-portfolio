# All Basic Logic Gates (Dataflow)

## Problem Statement
Design and verify AND, OR, NOT, NAND, NOR, XOR, and XNOR gates using dataflow modeling.

## Approach & Key Concepts
Continuous `assign` statements with bitwise operators (`&`, `|`, `~`, `^`).

## Code Summary
The `logic_gates` module computes all seven gate outputs simultaneously from inputs `A` and `B`.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform steps `{A, B}` through `00, 01, 10, 11` and displays the corresponding truth-table outputs.
