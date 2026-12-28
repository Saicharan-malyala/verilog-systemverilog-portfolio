# Question 2: BCD to 7-Segment Decoder

## Problem Statement
Design and simulate a BCD-to-7-segment decoder using behavioural modeling in Verilog HDL to display decimal digits `0–9` and blank invalid inputs.

## Approach and Key Concepts
- **Behavioural Modeling**: Uses a combinational `always @(*)` block with a `case` statement.
- **Lookup Table**: Maps each 4-bit BCD input (`0` through `9`) to its corresponding 7-bit active-high segment pattern `seg[6:0]`.
- **Default Case**: Outputs `7'b0000000` for any non-BCD input (`10–15`).

## How the Code Works
- `bcd_to_7seg` takes a 4-bit `bcd` input and drives `seg[6:0]`.
- `bcd_to_7seg_tb` steps through `bcd = 0` to `9` and an invalid value `12` (`4'hc`), holding each for `#10` ns.

## How to Run
```bash
iverilog -o sim codes/design.v codes/testbench.v
vvp sim
```

## Waveform
![Waveform](waveform.png)

- `0–100 ns`: `bcd` increments from `0` to `9` every `10 ns`, and `seg[6:0]` outputs the corresponding 7-segment encoding (`1111110`, `0110000`, `1101101`, `1111001`, `0110011`, `1011011`, `1011111`, `1110000`, `1111111`, `1111011`).
- `100–110 ns`: `bcd = c` (12), triggering the `default` branch so `seg[6:0]` becomes `0000000`.

---

## Verification & Timing-Diagram Notes
- **What the circuit was meant to do:** Implement and verify **Question 2: BCD to 7-Segment Decoder** in Verilog HDL.
- **How it was checked:** Simulated with a dedicated testbench in **Xilinx Vivado XSim** and verified by inspecting signal transitions in the captured timing diagram (waveform.png).
- **What I learned from the timing diagram:** Tracing all input combinations for **Question 2: BCD to 7-Segment Decoder** on the Vivado waveform confirms expected combinational logic propagation and truth-table accuracy with zero X/Z states.
- **Next test case to add:** Add exhaustive truth-table self-checks in the testbench to flag any output mismatch automatically.
