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
