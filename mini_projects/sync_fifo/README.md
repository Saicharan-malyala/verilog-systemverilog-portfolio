# Synchronous FIFO (8 x 8) — SystemVerilog Verification Project

## 1. What the Circuit Was Meant to Do
An 8-entry deep, 8-bit wide synchronous FIFO (`rtl/sync_fifo.sv`) operating on a single rising clock edge (`clk`) with active-high synchronous reset (`rst`). It uses 4-bit write and read pointers (`[3]` wrap bit + `[2:0]` memory index) to distinguish `full` from `empty` without wasting a storage slot:
- **Empty:** `write_ptr == read_ptr`
- **Full:** `(write_ptr[3] != read_ptr[3]) && (write_ptr[2:0] == read_ptr[2:0])`
- **Overflow / Underflow Protection:** Writes are accepted only when `write_en && !full`; reads are accepted only when `read_en && !empty`.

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

2. **Segment 2 (`350 ns – 647 ns`) — Wrap-Around, Mid-Op Reset & Final Drain:**
   - Alternating read/write transactions exercise pointer wrap-around (`write_ptr` and `read_ptr` wrapping `0xf -> 0x0`).
   - Mid-operation reset (`607–617 ns`) clears the queued byte (`write_ptr=0`, `read_ptr=0`, `empty=1`), followed by final write `0x77` and clean drain.
   ![Clean Run 350-647ns](waveforms/image2.png)

---

### Fault 1: Missing `!full` Guard (`assign write_accepted = write_en;`)
- **Tcl Log:** [`logs/fault1_missing_full_guard.log`](logs/fault1_missing_full_guard.log) (`errors=9 | RESULT: FAIL`)

1. **Segment 1 (`0 ns – 300 ns`) — Overflow Overwrites Valid Data:**
   - At `140–165 ns` (`full=1`), `write_ptr` fails to freeze at `0xa`—it advances to `0xb` and `0xc` during overflow writes `0xee` and `0xff`, overwriting valid queued entries.
   - Subsequent reads return corrupted data (`0xee`, `0xff` instead of `0xa0`, `0xa1`), triggering `[SCB FAIL]` mismatches.
   ![Fault 1 0-300ns](waveforms/image3.png)

2. **Segment 2 (`290 ns – 600 ns`) — Persistent Pointer Misalignment:**
   - The 2-entry pointer offset from the overflow persists through alternating read/write cycles, causing premature `empty` assertions.
   ![Fault 1 290-600ns](waveforms/image4.png)

3. **Segment 3 (`390 ns – 647 ns`) — End-of-Run Recovery After Reset:**
   - Mid-operation reset (`607–617 ns`) resynchronizes `write_ptr=0` and `read_ptr=0` for the final `0x77` write/read, while the earlier 9 errors confirm the overflow bug.
   ![Fault 1 390-647ns](waveforms/image5.png)

---

### Fault 2: Broken `full` MSB Check (`assign full = (write_ptr[2:0] == read_ptr[2:0]);`)
- **Tcl Log:** [`logs/fault2_broken_full_msb.log`](logs/fault2_broken_full_msb.log) (`errors=65 | RESULT: FAIL`)

1. **Segment 1 (`0 ns – 300 ns`) — Simultaneous `full=1` and `empty=1` After Reset:**
   - Immediately after reset (`0–27 ns`), `write_ptr=0` and `read_ptr=0` cause `full=1` and `empty=1` to assert simultaneously.
   - Because `full` is stuck high, every write is blocked (`write_ptr=0`, `read_ptr=0`).
   ![Fault 2 0-300ns](waveforms/image9.png)

2. **Segment 2 (`290 ns – 585 ns`) — All Transactions Blocked:**
   - `full=1` and `empty=1` remain stuck high across the entire mid-simulation window with zero pointer movement.
   ![Fault 2 290-585ns](waveforms/image10.png)

3. **Segment 3 (`360 ns – 647 ns`) — Stuck Through Reset to `$finish`:**
   - Even after mid-op reset (`607–617 ns`), `full=1` and `empty=1` remain asserted until `$finish` at `647 ns`.
   ![Fault 2 360-647ns](waveforms/image11.png)

---

### Fault 3: Missing Pointer Wrap Bit (`write_ptr <= {1'b0, write_ptr[2:0] + 3'd1};`)
- **Tcl Log:** [`logs/fault3_missing_wrap_bit.log`](logs/fault3_missing_wrap_bit.log) (`errors=94 | RESULT: FAIL`)

1. **Segment 1 (`0 ns – 300 ns`) — Pointers Stuck at `0`, `empty=1`:**
   - `write_ptr[3:0]` and `read_ptr[3:0]` fail to advance (`wr_ptr did not increment (0 -> 0)`), leaving `empty=1` and `read_data=0x00` throughout all writes and reads.
   ![Fault 3 0-300ns](waveforms/image6.png)

2. **Segment 2 (`295 ns – 600 ns`) — Continuous Empty Mismatch:**
   - `write_ptr` and `read_ptr` remain frozen at `0` while the scoreboard queue grows, causing continuous `empty mismatch` failures.
   ![Fault 3 295-600ns](waveforms/image7.png)

3. **Segment 3 (`390 ns – 647 ns`) — End of Simulation:**
   - Remains stuck at `0` through mid-op reset and `$finish` at `647 ns` (`errors=94`).
   ![Fault 3 390-647ns](waveforms/image8.png)

---

## 4. What Surprised Me & Key Takeaway
- **A single missing `!full` gate silently corrupts future reads:** In Fault 1, allowing `write_en` to advance `write_ptr` while `full=1` didn't just cause an error on Cycle 16—it shifted the pointer by 2 entries and corrupted `read_data` several cycles later (`0xee`/`0xff` instead of `0xa0`/`0xa1`).
- **One wrong bit in `full` can deadlock the entire FIFO:** In Fault 2, dropping the MSB wrap-bit comparison (`write_ptr[3] != read_ptr[3]`) made `full=1` and `empty=1` assert together right after reset, blocking every single write (`errors=65`).
- **Reading the first divergent cycle in the waveform is the fastest debug tool:** Comparing the Vivado timing diagram against the `[SCB FAIL]` log at the exact cycle of divergence immediately showed whether the bug was in `write_ptr`/`read_ptr` update logic or flag generation.

---

## 5. Future Verification Scope
- **Simultaneous R/W at `FULL` & `EMPTY`:** Verifies pre-edge flag gating when `write_en=1` and `read_en=1` collide on boundary cycles (only 1 side executes; the scoreboard `exp_q` must not pop a just-pushed byte in the same cycle).
- **SystemVerilog Assertions (SVA):** Add concurrent assertions for pointer stability during blocked overflow/underflow cycles and reset invariants.
