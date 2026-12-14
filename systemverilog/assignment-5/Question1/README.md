# Concurrent Traffic Signals using fork...join

## Problem Statement
Run `red_signal()`, `yellow_signal()`, and `green_signal()` concurrently using `fork...join` and observe completion order.

## Approach & Key Concepts
Concurrent process spawning with `fork...join`.

## Code Summary
All three tasks start at `T=0`, turn OFF at `T=3` (yellow), `T=8` (green), and `T=10` (red), after which `join` releases.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <module_name> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows all three signals turning ON at `T=0` and `join` releasing at `T=10`.
