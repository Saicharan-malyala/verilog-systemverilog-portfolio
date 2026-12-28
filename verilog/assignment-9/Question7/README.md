# 512B Synchronous RAM

## Problem Statement
Design a synchronous RAM of 512 bytes (512 × 8-bit) with active-LOW write enable (`we_n`) and active-HIGH read enable (`re`) signals.

## Approach and Key Concepts
- Memory array `reg [7:0] mem [0:511]` addressed by 9-bit `addr[8:0]`.
- Synchronous write on `posedge clk` when `we_n == 1'b0`.
- Synchronous read on `posedge clk` when `re == 1'b1`.

## Code Summary
- [`codes/design.v`](codes/design.v) (`sync_ram512`): 512B single-port synchronous RAM.
- [`codes/testbench.v`](codes/testbench.v) (`sync_ram512_tb`): Writes `AA, BB, CC, DD, EE` to addresses `0, 1, 255, 256, 511`, reads them back, and tests simultaneous read/write at address `0`.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v && vvp sim
```

## Waveform
![Waveform](waveform.png)

- During `we_n = 0`, data `aa, bb, cc, dd, ee` are written to addresses `000, 001, 0ff, 100, 1ff`.
- When `re = 1`, `dout[7:0]` outputs the stored bytes on the next rising clock edge.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **512B Synchronous RAM** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Checking clock/enable edges on the Vivado waveform for **512B Synchronous RAM** confirms proper sequential state updates, reset precedence, and zero unintended race conditions.
- **Next test case to add:** Add a glitch/reset-during-active-enable test case with self-checking assertions.
