# Event-Based Signal Synchronization

## Problem Statement
Synchronize `red_proc`, `green_proc`, and `yellow_proc` across 3 cycles using named events `red_done`, `green_done`, and `yellow_done`.

## Approach & Key Concepts
Named `event` triggering (`->`) and waiting (`@(event)`).

## Code Summary
Each signal process waits for the previous signal's `*_done` event, holds for its duration (`10`, `8`, `3`), and triggers its own `*_done` event.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <module_name> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows 3 sequential Red -> Green -> Yellow cycles.
