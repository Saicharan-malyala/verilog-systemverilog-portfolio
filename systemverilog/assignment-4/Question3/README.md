# Constrained Randomization, Soft Constraints & Inheritance

## Problem Statement
Verify `soft` constraints, weighted `dist` constraints, inline `randomize() with`, and constraint overriding in a derived class.

## Approach & Key Concepts
SystemVerilog `constraint` (`soft`, `inside`, `dist`), inline `with`, and OOP constraint inheritance.

## Code Summary
`packet` constrains `length` (soft `1..64`), 4-byte-aligned `addr` (`0x1000..0x1FFF`), and `pkt_type` weights; `short_packet` overrides `c_len` to `1..8`.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c tb -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output confirms 0 errors across 100 base runs (`READ=55 WRITE=30 CTRL=15`), 100 inline `length==100` runs, and 100 derived `1..8` runs.
