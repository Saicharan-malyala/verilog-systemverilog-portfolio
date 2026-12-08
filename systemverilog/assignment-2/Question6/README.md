# 4-bit Up/Down Counter with Interface & Clocking Block

## Problem Statement
Design a 4-bit up/down counter with `updown_if` (modports + clocking block) and test increment, decrement, hold, and reset.

## Approach & Key Concepts
Interface with `dut`/`tb` modports and `clocking cb @(posedge clock)`.

## Code Summary
`updown_counter` increments when `direction=1` and decrements when `direction=0`; `tb_updown` drives all four modes.

## How to Run
Compile and simulate `codes/design.sv` and `codes/testbench.sv` using QuestaSim (`vlog codes/design.sv codes/testbench.sv && vsim -c <tb_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows `PASS` for reset, up-counting `0`–`5`, hold at `2`, and final reset to `0`, with 3 `FAIL` lines during the direction-change pipeline cycle.
