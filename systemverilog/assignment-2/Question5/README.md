# Clocking Block with Input and Output Skew

## Problem Statement
Create a 4-bit up-counter interface with a clocking block using `input #1step` and `output #2ns` skew.

## Approach & Key Concepts
Clocking block skews (`default input #1step output #2ns`) for race-free driving and sampling.

## Code Summary
`skew_tb` drives `sig.cb.reset` and `sig.cb.enable` with `#2ns` output skew and checks `sig.count` across 11 count cycles and 3 hold cycles.

## How to Run
Compile and simulate `codes/design.sv` and `codes/testbench.sv` using QuestaSim (`vlog codes/design.sv codes/testbench.sv && vsim -c <tb_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows `PASS: Reset`, `Count = 1` through `10`, `Final Count = 11`, and `Hold = 11`.
