# Event Triggered State vs. Persistent Triggering

## Problem Statement
Compare `->` vs `->>` event triggering and `@(event)` vs `wait(event.triggered)` in the same time step.

## Approach & Key Concepts
Blocking (`->`) vs nonblocking (`->>`) event triggers and race-free `wait(event.triggered)`.

## Code Summary
`p4_event_triggered` triggers `signal_change` with both `->` and `->>` at `T=5` while two waiters use `@(signal_change)` and `wait(signal_change.triggered)`.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <module_name> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows `@(signal_change)` detecting 2 triggers and `wait(signal_change.triggered)` detecting 1 at `T=5`.
