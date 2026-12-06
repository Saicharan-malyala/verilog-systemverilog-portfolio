# 2-State vs. 4-State Data Types

## Problem Statement
Compare default values and `X`-bit handling between 4-state `logic [3:0]` and 2-state `bit [3:0]`.

## Approach & Key Concepts
4-state (`0, 1, X, Z`) `logic` vs. 2-state (`0, 1`) `bit` data types.

## Code Summary
`four` prints default values, assigns `4'b10X1` to `logic_bus`, copies it to `bit_bus`, and prints updated values.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <top_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows defaults `xxxx` / `0000` and updated `10x1` / `1001` (`X` converts to `0` in 2-state `bit`).
