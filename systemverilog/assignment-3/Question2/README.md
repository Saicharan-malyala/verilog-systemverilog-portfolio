# Vehicle Management Inheritance

## Problem Statement
Create a `vehicle` base class and `car` / `bike` derived classes with `super.display()` and test in a `program` block.

## Approach & Key Concepts
OOP inheritance (`extends`) and `super.display()` method overriding.

## Code Summary
`car` adds `num_doors` and `bike` adds `num_wheels`; `vehicle_test` instantiates both, sets properties, and calls `display()`.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <program_name> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output prints the full details for `Sedan` (4 doors) and `Sports Bike` (2 wheels).
