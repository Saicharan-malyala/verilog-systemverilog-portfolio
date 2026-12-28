# Question 6: 8-bit Shift Register with Load (`sft8`)

## Problem Statement
Design and simulate an 8-bit shift register with synchronous parallel load, asynchronous reset, and right-shift functionality.

## Approach & Key Concepts
- **Asynchronous Reset & Synchronous Load**: `always @(posedge clk or posedge rst)` clears `q` on `rst`, loads `d` when `load` is high, and shifts right `{serial_in, q[7:1]}` otherwise.
- **Serial Output**: `serial_out` continuously outputs `q[0]`.

## Code Summary
- `sft8` implements an 8-bit register `q` with `rst`, `load`, and `serial_in` control.
- `sft8_tb` resets the register, loads `8'b10100101`, shifts in `1`s and `0`s, then loads `8'b00111100` and shifts right.

## How to Run
Compile and simulate `codes/design.v` and `codes/testbench.v` using Vivado Simulator or Icarus Verilog (`iverilog -o sim codes/design.v codes/testbench.v && vvp sim`).

## Waveform
![Waveform](waveform.png)

The waveform shows `rst` clearing `q` to `00000000`, `load` loading `10100101`, and subsequent clock edges shifting `serial_in` into `q[7]` while `serial_out` reflects `q[0]`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 6: 8-bit Shift Register with Load (`sft8`)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Question 6: 8-bit Shift Register with Load (`sft8`)** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
