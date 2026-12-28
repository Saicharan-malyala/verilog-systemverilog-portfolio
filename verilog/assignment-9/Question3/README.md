# Clock Frequency Divider by 2 (D-Flip Flop)

## Problem Statement
Design a circuit using a D-Flip Flop that divides the input clock frequency by 2 (e.g., 100 MHz input to 50 MHz output).

## Approach and Key Concepts
- Toggle flip-flop configuration: `clk_out <= ~clk_out` on `posedge clk_in`.
- Asynchronous active-high reset (`posedge clk_in or posedge rst`) initializes `clk_out <= 1'b0`.

## Code Summary
- [`codes/design.v`](codes/design.v) (`dff_dv`): Toggles `clk_out` on every rising edge of `clk_in` when `rst` is low.
- [`codes/testbench.v`](codes/testbench.v) (`dff_dv_tb`): Drives a 10 ns period `clk_in` (100 MHz), asserts `rst` for 10 ns, and simulates for 100 ns.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- `clk_out` has a 20 ns period (50 MHz) compared to `clk_in`'s 10 ns period (100 MHz), confirming divide-by-2 operation.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Clock Frequency Divider by 2 (D-Flip Flop)** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Clock Frequency Divider by 2 (D-Flip Flop)** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
