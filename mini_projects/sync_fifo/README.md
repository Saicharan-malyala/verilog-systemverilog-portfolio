# Synchronous FIFO (8 x 8) — SystemVerilog Verification Project

> Verified an 8×8 synchronous FIFO (`rtl/sync_fifo.sv`) using a modular class-based SystemVerilog testbench (`tb_class/`) with a queue-based scoreboard. **Results:** Clean RTL passes (`errors=0`), while compile-time fault injection (`+define+FAULT1/2/3`) catches all 3 injected bugs (`errors=9`, `65`, `35`). Clean, F1, and F2 logs and waveforms: **Vivado XSim**. F3 log: **QuestaSim 2024.1**.

## 1. What the Circuit Was Meant to Do
An 8-entry deep, 8-bit wide synchronous FIFO (`rtl/sync_fifo.sv`) operating on a single rising clock edge (`clk`) with active-high synchronous reset (`reset`). It uses 4-bit write and read pointers (`[3]` wrap bit + `[2:0]` memory index) to distinguish `full` from `empty` without wasting a storage slot:
- **Empty:** `write_ptr == read_ptr`
- **Full:** `(write_ptr[3] != read_ptr[3]) && (write_ptr[2:0] == read_ptr[2:0])`
- **Overflow / Underflow Protection:** Writes are accepted only when `write_en && !full`; reads are accepted only when `read_en && !empty`.

### Expected Behavior (Spec-First)
| Condition | Expected Behavior |
| :--- | :--- |
| `reset = 1` | `write_ptr = 0`, `read_ptr = 0`, `empty = 1`, `full = 0`, `read_data = 0` |
| Write when `full = 1` | Ignored; `write_ptr` and memory remain frozen |
| Read when `empty = 1` | Ignored; `read_ptr` and `read_data` remain frozen |
| Accepted read (`read_en && !empty`) | `read_data` is registered, so data appears 1 clock cycle after the read request |
| Simultaneous R/W at mid-occupancy | Both write and read execute on the same clock edge |
| Simultaneous R/W at `FULL` or `EMPTY` | Gated by pre-edge flags: at `FULL` only read executes; at `EMPTY` only write executes |

---

## 2. How I Checked It (SystemVerilog Testbench Architecture)
I built a modular, class-based SystemVerilog verification environment (`tb_class/`) using a virtual interface (`fifo_if.sv`) and a queue-based reference model (`fifo_scoreboard.sv`) that mirrors accepted writes and reads cycle-by-cycle.

![SystemVerilog Testbench Architecture](tb_architecture.svg)

### File Mapping
- `tb_top.sv`, `fifo_pkg.sv`, `fifo_test.sv` — Top-level `test` orchestration, clock/reset generation, and scenarios (`T1–T9`)
- `fifo_environment.sv` — `env` container wiring `scoreboard` and `agent` components
- `fifo_generator.sv`, `fifo_driver.sv`, `fifo_monitor.sv`, `fifo_transaction.sv` — Stimulus generation, pin-level driving/sampling, and transaction passing
- `fifo_scoreboard.sv` — Queue-based reference model & cycle-accurate checker
- `fifo_if.sv` — SystemVerilog `interface` connecting TB to `sync_fifo.sv` (DUT)

---

## 3. Clean Simulation & Fault-Injection Verification

To prove the testbench catches real RTL bugs—not just passing on a clean design—I ran **Fault-Injection Verification** in Xilinx Vivado XSim across **1 clean baseline** and **3 injected RTL faults**. Because the full 647 ns simulation spans multiple scenarios, each run is captured in segmented Vivado timing diagrams alongside its **Tcl simulation log**.

---

### Baseline: Clean RTL Run (`errors=0`, `RESULT: PASS`)
- **Tcl Log:** [`logs/pass_clean_run.log`](logs/pass_clean_run.log) (`driven=63 | checked=65 | errors=0 | RESULT: PASS`)

1. **Segment 1 (`0 ns – 300 ns`) — Reset, Burst Fill, Overflow Block & Drain:**
   - Reset (`0–27 ns`) initializes `write_ptr=0`, `read_ptr=0`, `empty=1`, `full=0`.
   - After initial writes (`0x11`, `0x22`), burst writes `0xa0–0xa7` fill the FIFO until `full=1` asserts (`140–165 ns`).
   - Overflow writes (`0xee`, `0xff`) at Cycles 16–17 are cleanly blocked (`write_ptr` remains frozen at `0xa`).
   - Burst reads drain `0xa0–0xa7` in exact order until `empty=1` asserts at `237 ns`.
   ![Clean Run 0-300ns](waveforms/image1.png)

<details>
<summary>Segment 2 (350 ns – 647 ns) — Wrap-Around, Mid-Op Reset & Final Drain</summary>

   - Alternating read/write transactions exercise pointer wrap-around (`write_ptr` and `read_ptr` wrapping `0xf -> 0x0`).
   - Mid-operation reset (`607–617 ns`) clears the queued byte (`write_ptr=0`, `read_ptr=0`, `empty=1`), followed by final write `0x77` and clean drain.
   ![Clean Run 350-647ns](waveforms/image2.png)

</details>

---

### Fault 1: Missing `!full` Guard (`+define+FAULT1`: `assign write_accepted = write_en;`)
- **Tcl Log:** [`logs/fault1_missing_full_guard.log`](logs/fault1_missing_full_guard.log) (`errors=9 | RESULT: FAIL`)
- **Hypothesis → Test that would disprove it:** If the missing `!full` guard is the cause, a test with no overflow writes when `full=1` should pass with `errors=0`.

1. **Segment 1 (`0 ns – 300 ns`) — Overflow Overwrites Valid Data:**
   - At `140–165 ns` (`full=1`), `write_ptr` fails to freeze at `0xa`—it advances to `0xb` and `0xc` during overflow writes `0xee` and `0xff`, overwriting valid queued entries.
   - Subsequent reads return corrupted data (`0xee`, `0xff` instead of `0xa0`, `0xa1`), triggering `[SCB FAIL]` mismatches.
   ![Fault 1 0-300ns](waveforms/image3.png)

<details>
<summary>Segments 2 & 3 (290 ns – 647 ns) — Persistent Pointer Misalignment & Reset Recovery</summary>

2. **Segment 2 (`290 ns – 600 ns`) — Persistent Pointer Misalignment:**
   - The 2-entry pointer offset from the overflow persists through alternating read/write cycles, causing premature `empty` assertions.
   ![Fault 1 290-600ns](waveforms/image4.png)

3. **Segment 3 (`390 ns – 647 ns`) — End-of-Run Recovery After Reset:**
   - Mid-operation reset (`607–617 ns`) resynchronizes `write_ptr=0` and `read_ptr=0` for the final `0x77` write/read, while the earlier 9 errors confirm the overflow bug.
   ![Fault 1 390-647ns](waveforms/image5.png)

</details>

---

### Fault 2: Broken `full` MSB Check (`+define+FAULT2`: `assign full = (write_ptr[2:0] == read_ptr[2:0]);`)
- **Tcl Log:** [`logs/fault2_broken_full_msb.log`](logs/fault2_broken_full_msb.log) (`errors=65 | RESULT: FAIL`)
- **Hypothesis → Test that would disprove it:** If the broken MSB check is the cause, `full` will be `1` immediately after reset, when both pointers are `0` and nothing is stored. If `full=0` right after reset but writes still fail, the bug is elsewhere, such as write gating.

1. **Segment 1 (`0 ns – 300 ns`) — Simultaneous `full=1` and `empty=1` After Reset:**
   - Immediately after reset (`0–27 ns`), `write_ptr=0` and `read_ptr=0` cause `full=1` and `empty=1` to assert simultaneously.
   - Because `full` is stuck high, every write is blocked (`write_ptr=0`, `read_ptr=0`).
   ![Fault 2 0-300ns](waveforms/image9.png)

<details>
<summary>Segments 2 & 3 (290 ns – 647 ns) — All Transactions Blocked Through Reset</summary>

2. **Segment 2 (`290 ns – 585 ns`) — All Transactions Blocked:**
   - `full=1` and `empty=1` remain stuck high across the entire mid-simulation window with zero pointer movement.
   ![Fault 2 290-585ns](waveforms/image10.png)

3. **Segment 3 (`360 ns – 647 ns`) — Stuck Through Reset to `$finish`:**
   - Even after mid-op reset (`607–617 ns`), `full=1` and `empty=1` remain asserted until `$finish` at `647 ns`.
   ![Fault 2 360-647ns](waveforms/image11.png)

</details>

---

### Fault 3: Missing Pointer Wrap Bit (`+define+FAULT3`: `write_ptr <= {1'b0, write_ptr[2:0] + 3'd1};`)
- **QuestaSim Log:** [`logs/fault3_missing_wrap_bit.log`](logs/fault3_missing_wrap_bit.log) (`errors=35 | RESULT: FAIL`)
- **Hypothesis → Test that would disprove it:** If the missing wrap bit is the cause, a test that never writes more than 7 entries (no `7 -> 0` wrap) should pass with `errors=0`.

- **What the Log Shows:** Without the MSB wrap bit `[3]`, `write_ptr` wraps `7 -> 0` instead of `7 -> 8` at Cycle 12 (`wr_ptr did not increment (7 -> 0)`). Because `write_ptr[3]` never flips, `full` never asserts (`full=0` at `q_size=8`), and when `read_ptr` catches up to `write_ptr`, `empty=1` falsely asserts while 8 entries are still queued—causing 35 scoreboard mismatches (`rdata`, `empty`, and `full`).

---

## 4. Real Testbench Bugs & Debug Lessons
1. **Simulation Hang on `wait()`:** Waiting for completion with `wait(driver.driven_count == generator.total_sent);` inside `fifo_environment.sv` never woke up under QuestaSim GUI and Vivado XSim optimization—simulation ran past Cycle 364,815 repeating `[INFO] underflow read blocked at EMPTY` because `read_en` stayed `1`. Replaced with a clock-synced loop: `while (!generator.generation_done || driver.driven_count < generator.total_sent) @(posedge vif.clk);`.
2. **Fault 3 Comment Mistake:** While manually injecting Fault 3, commenting out `write_ptr <= write_ptr + 4'd1;` while accidentally leaving the replacement line commented out froze `write_ptr` at `0` from Cycle 4 (`errors=94`). Checking the waveform immediately revealed there was no active driver—leading to the `+define+FAULT1/2/3` macros.
3. **Why `driven=63 | checked=64/65`:** After the 63rd transaction (`T9_POST_RD`, `read_en=1`), the environment waits an extra `@(posedge vif.clk)` (plus startup/drain cycle in Vivado) without clearing `read_en` to `0`, so the monitor samples 1–2 extra harmless `[INFO] underflow read blocked at EMPTY` cycles.

## 5. Limitations & Reproducibility
- **Limitations:** The scoreboard checks internal `write_ptr` and `read_ptr` exposed on `sync_fifo.sv` for debug, making it a **white-box** checker; a black-box version would check only `read_data`, `full`, and `empty`.
- **How to Run:** See [`sim/README.md`](sim/README.md) for the exact QuestaSim 2024.1 (`vsim`) commands to reproduce the clean pass and all 3 `+define+FAULT1/2/3` runs.

## 6. Future Verification Scope
- **Simultaneous R/W at `FULL` & `EMPTY` (T10 & T11):** Verifies pre-edge flag gating when `write_en=1` and `read_en=1` collide on boundary cycles (only 1 side executes; the scoreboard `expected_queue` must not pop a just-pushed byte in the same cycle).
- **Functional Coverage (`covergroup`):** Sample `full`, `empty`, occupancy (`0..8`), `write_en x read_en x {empty, mid, full}`, pointer wrap, and mid-op reset in the testbench.
- **Constrained-Random Phase (`+seed=<n>`):** 2,000-cycle random `write_en`/`read_en`/`write_data` stress test with reproducible seeds.
