# 4-bit Synchronous Counter with Modports

## Problem Statement
Design a 4-bit synchronous counter using `counter_if` with `dut` and `tb` modports, verifying reset, counting, and hold.

## Approach & Key Concepts
SystemVerilog `interface` with `modport dut` and `modport tb`, and `always_ff`.

## Code Summary
`counter_4b_sync` resets on `sig.reset` and increments when `sig.enable` is high; `tb_counter` verifies reset, 18 count cycles, and 3 hold cycles.

## How to Run
Compile and simulate `codes/design.sv` and `codes/testbench.sv` using QuestaSim (`vlog codes/design.sv codes/testbench.sv && vsim -c <tb_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output confirms `PASS: Reset`, counts 1–15 wrapping to 0–2, and `PASS: Hold = 2`.
