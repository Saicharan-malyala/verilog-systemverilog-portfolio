# Packed RGB Pixel Structure

## Problem Statement
Define a packed struct `rgb_t` with 8-bit `red`, `green`, and `blue` fields, initialize it to pure green, assign it to a 24-bit logic vector, and display it in hex.

## Approach & Key Concepts
Packed structures (`typedef struct packed`) allow direct bit-vector assignment without explicit field concatenation.

## Code Summary
`color` initializes `pixel` to `24'h00FF00`, assigns it to `pure_green`, and displays `24'h00ff00`.

## How to Run
Compile and simulate `codes/design.sv` using QuestaSim (`vlog codes/design.sv && vsim -c <top_module> -do "run -all; quit"`).

## Waveform / Output
![Waveform](waveform.png)

The QuestaSim console output confirms `Color Vector (hex): 24'h00ff00`.
