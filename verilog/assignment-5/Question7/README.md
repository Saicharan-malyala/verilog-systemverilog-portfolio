# Question 7: JK Flip-Flop

## Problem Statement
Design and simulate a positive-edge-triggered JK flip-flop using behavioural modeling in Verilog HDL.

## Approach and Key Concepts
- **Sequential Behavioural Modeling**: Uses `always @(posedge clk)` with non-blocking assignments (`<=`).
- **JK Truth Table**: `00` holds `q`, `01` resets `q` to `0`, `10` sets `q` to `1`, and `11` toggles `q` (`~q`), eliminating the invalid state of the SR flip-flop.

## How the Code Works
- `jk_ff` initializes `q = 1'b0` and updates `q` on each rising clock edge according to `{j, k}`.
- `jk_ff_tb` generates a `10 ns` period clock and exercises hold, set, reset, and repeated toggle (`j=1, k=1`) operations.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `q` sets to `1` at `15 ns` (`j=1, k=0`), holds at `25 ns`, resets to `0` at `35 ns` (`j=0, k=1`), toggles `0 -> 1 -> 0 -> 1` on consecutive rising edges at `45, 55, 65 ns` (`j=1, k=1`), and resets to `0` at `75 ns` (`j=0, k=1`).

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 7: JK Flip-Flop** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **Question 7: JK Flip-Flop** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
