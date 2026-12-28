# Unpacked vs. Packed Structure Memory

## Problem Statement
Compare the bit-length (`$bits()`) of an unpacked structure and a packed structure with identical fields (`timestamp`, `sensor_id`, `temperature_val`).

## Approach & Key Concepts
Unpacked vs. packed `struct` declarations and the `$bits()` system function.

## Code Summary
`pack_unpack` declares `one` (unpacked) and `two` (packed) and prints `$bits(one)` and `$bits(two)`.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <top_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim output shows both `Bit length of unpacked : 52` and `Bit length of packed : 52`.

---

## Verification & Simulation Notes
- **What this exercise was meant to do:** Implement and verify **Unpacked vs. Packed Structure Memory** in SystemVerilog.
- **How it was checked:** Compiled and simulated in **Mentor/Siemens QuestaSim**, verifying functional behavior through terminal transcript outputs.
- **What I learned from simulation results:** Reviewing QuestaSim outputs for **Unpacked vs. Packed Structure Memory** confirmed how encapsulation, virtual methods, and dynamic dispatch structure reusable verification components.
- **Next test case to add:** Extend the class hierarchy with a constrained-random transaction test.
