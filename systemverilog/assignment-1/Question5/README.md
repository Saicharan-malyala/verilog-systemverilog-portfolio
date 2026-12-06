# Sign Extension (Signed vs. Unsigned)

## Problem Statement
Observe sign extension when assigning `8'hFF` from signed `byte` and unsigned `logic [7:0]` into 32-bit `int` and 16-bit `logic [15:0]`.

## Approach & Key Concepts
Signed (`byte`, `int`) vs. unsigned (`logic [7:0]`, `logic [15:0]`) assignment and sign extension.

## Code Summary
`five` assigns `8'hFF` to `s_byte` and `u_byte`, then assigns them to `result_signed` and `result_unsigned`.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <top_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows `result_signed: -1 (ffffffff)` due to sign extension and `result_unsigned: 255 (00ff)` due to zero extension.
