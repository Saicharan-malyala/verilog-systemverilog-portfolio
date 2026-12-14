# fork...join, fork...join_any & fork...join_none

## Problem Statement
Compare `fork...join`, `fork...join_any`, and `fork...join_none` with `wait fork` using the three traffic signal tasks.

## Approach & Key Concepts
Process synchronization with `join`, `join_any`, `join_none`, and `wait fork`.

## Code Summary
`p2_join_any_none` runs the three tasks under all three `fork` variants and prints timestamps when the parent resumes and when `wait fork` completes.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <module_name> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows `join` releasing at `T=10`, `join_any` at `T=13` (first task), and `join_none` immediately at `T=20`.
