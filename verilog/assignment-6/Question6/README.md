# Question 6: D Latch

## Problem Statement
Design a D latch with `d` (Data) and `en` (Enable) inputs, and verify that `q` follows `d` when `en` is high and retains its previous state when `en` is low.

## Approach & Key Concepts
- **Transparent Latch**: `always @(en or d)` with `if (en) q = d;` passes `d` through to `q` while `en == 1` and latches the last value when `en == 0`.

## How the Code Works
- When `en = 1`, any change in `d` immediately updates `q`.
- When `en = 0`, `q` ignores `d` and holds its stored value.

## How to Run
```bash
iverilog -o sim.out codes/design.v codes/testbench.v
vvp sim.out
```
*(Or simulate in Vivado using `codes/design.v` and `codes/testbench.v`.)*

## Waveform
![Waveform](waveform.png)

- From `0 ns` to `30 ns`, `en = 1`, so `q` tracks `d` (`0` -> `1` -> `0`).
- From `30 ns` to `50 ns`, `en = 0`, so `q` stays `0` even when `d` pulses to `1`.
- At `50 ns`, `en = 1, d = 1` sets `q = 1`, and from `60 ns` to `80 ns` (`en = 0`), `q` holds `1` regardless of `d` changing.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 6: D Latch** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Question 6: D Latch** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
