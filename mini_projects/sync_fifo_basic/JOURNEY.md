# Learning Journey — Counter-Based Synchronous FIFO (8×8)

[Overview](README.md) | **Learning Journey**

This companion journal captures my step-by-step understanding of designing and verifying a counter-based FIFO in SystemVerilog using QuestaSim—in my own words, with concrete examples, real mistakes from Phase 1, and basic questions for each phase.

---

## Part 1 — Phase 1: Basic FIFO & Core Concepts (Cases 1–8) *[Completed]*

### A. What I Built & Why
The goal of this first project was to understand how a FIFO (First In, First Out) works internally: how data is written and read, how pointers move across memory, how `count` tracks valid items, and how `full`/`empty` stop invalid operations.

The original draft started at `DEPTH = 16` and was scaled to a clean **8×8** design in [`sync_fifo_basic.sv`](sync_fifo_basic.sv) and [`sync_fifo_basic_tb.sv`](sync_fifo_basic_tb.sv).

### B. FIFO Signals
| Signal | Purpose |
|---|---|
| `clk` | Synchronizes FIFO operations on rising edge (`always #5 clk = ~clk;` → 10 ns period) |
| `rst_n` | Active-low asynchronous reset |
| `wr_en` | Write enable request |
| `rd_en` | Read enable request |
| `data_in` | 8-bit input data |
| `data_out` | 8-bit registered output data |
| `count` | Number of valid stored elements (`0` to `DEPTH`) |
| `full` | High when `count == DEPTH` (8) |
| `empty` | High when `count == 0` |
| `wr_ptr` | Next memory slot to write |
| `rd_ptr` | Next memory slot to read (oldest valid item) |
| `mem` | Storage array (`mem[0:7]`) |

### C. Understanding `count` & the Four `case` Operations
- `count` is **not** an address and **not** a data value—it strictly counts valid stored elements:
  - Write `10` → `count = 1` · Write `20` → `count = 2` · Write `30` → `count = 3`
  - Read `10` → `count = 2` · Read `20` → `count = 1` · Read `30` → `count = 0`

```systemverilog
case ({wr_en && !full, rd_en && !empty})
    2'b00:   count <= count;        // No accepted op
    2'b01:   count <= count - 1'b1; // Accepted read only
    2'b10:   count <= count + 1'b1; // Accepted write only
    2'b11:   count <= count;        // Simultaneous read & write
    default: count <= count;
endcase
```

- **`2'b00` (No operation):** Neither read nor write accepted; `count` unchanged.
- **`2'b01` (Read only):** Oldest item leaves logically; `count` decreases by 1.
- **`2'b10` (Write only):** New item enters; `count` increases by 1.
- **`2'b11` (Simultaneous R/W):** One item leaves and another enters on the same clock edge; `count` stays unchanged even though both pointers advance.

### D. Flags, Logical Deletion & Sequential Timing
- **Status flags:** `assign empty = (count == 0);` and `assign full = (count == DEPTH);`
- **Overflow / Underflow:** Writing when `full = 1` or reading when `empty = 1` is ignored; `count` stays unchanged.
- **Logical deletion:** Reading moves `rd_ptr` forward and lowers `count`. Old bits may remain inside `mem[rd_ptr]`, but that slot is logically free to be overwritten later.
- **Non-blocking assignments (`<=`):** Used inside `always_ff @(posedge clk or negedge rst_n)` so updates take effect cleanly at the end of the clock-edge time step.
- **`if-else` vs ternary (`? :`):** Both are valid SystemVerilog styles and synthesize identically.

### E. Real Compile & Debug Lessons from Phase 1
| Issue | What Happened | What Fixed It / Lesson |
|---|---|---|
| **Compile error `(vlog-13069)`** | Initial QuestaSim compile failed before simulation could run | Fixed syntax mistake in the early draft and recompiled with `Errors = 0, Warnings = 0` |
| **"Missing data `10`" in Case 3** | Value `10` looked skipped in early read-only output | Cases 1–4 drove before `@(negedge clk)` while Cases 5–8 waited after driving. Standardized every cycle in `sync_fifo_basic_tb.sv` to drive on `negedge clk` and observe after `posedge clk` |
| **Same `data_out` printed twice** | Looked like a duplicate read in `$monitor` | `data_out` is a registered output—it holds its last value until another valid read updates it |
| **Idle vs simultaneous R/W** | Both left `count` unchanged | Always check `wr_en`, `rd_en`, `wr_ptr`, and `rd_ptr` alongside `count` |

### F. Phase 1 — Questions I Asked & What I Understood (Q1–Q11)
1. **Q: What does `count` represent?**  
   *Understanding:* Strictly the number of valid elements currently stored inside the FIFO.
2. **Q: When does `count` become `1`, and when does it become `0`?**  
   *Understanding:* `1` after one accepted write into an empty FIFO; `0` after the last valid element is read.
3. **Q: Why did data `10` look missing in the read-only simulation?**  
   *Understanding:* `data_out` updates on `posedge clk`, while `$monitor` prints between edges too. Checking clock timing explains it.
4. **Q: Why does `data_out` sometimes display the same value twice?**  
   *Understanding:* Because it is a sequential register and retains its previous value between valid reads.
5. **Q: When `count` stays unchanged, did nothing happen?**  
   *Understanding:* Not always. It stays unchanged during both idle (`2'b00`) and simultaneous R/W (`2'b11`).
6. **Q: When both `wr_en` and `rd_en` are high, do both operations happen?**  
   *Understanding:* Yes, when both are accepted (`!full` and `!empty`). The oldest data is read and new data is written.
7. **Q: During simultaneous R/W (e.g., FIFO holds `30`, read `30` and write `40`), where does `30` go?**  
   *Understanding:* `30` moves to `data_out` and is logically removed; `40` is written into memory.
8. **Q: Does reading physically delete data from `mem`?**  
   *Understanding:* No—only logically. `rd_ptr` advances, `count` drops, and that slot becomes reusable.
9. **Q: Is simultaneous R/W a general FIFO feature?**  
   *Understanding:* Yes, though boundary behavior at `full`/`empty` depends on the design's exact specification.
10. **Q: Can we use `if-else` instead of a ternary operator?**  
    *Understanding:* Yes—both are valid; choice is about readability and style.
11. **Q: Why do we need all four `case` branches (`00, 01, 10, 11`)?**  
    *Understanding:* They cover every legal combination of accepted write/read so `count` updates safely.

**Phase 1 result:** Verified in QuestaSim 2024.1 (`Errors: 0, Warnings: 0`) — [`phases/phase1_basic/transcript.log`](phases/phase1_basic/transcript.log) & [`phases/phase1_basic/waveform.png`](phases/phase1_basic/waveform.png).

---

## Part 2 — Phase 2a: Reset Verification (Cases 9–11) *[Completed — PASS (0 errors)]*

Testbench: [`phases/phase2a_reset/phase2a_reset_tb.sv`](phases/phase2a_reset/phase2a_reset_tb.sv) · Style: **`$monitor` + waveform check**

### Basic Questions & What I Understood
1. **Q: Why does `rst_n` take effect immediately without waiting for `posedge clk`?**  
   *Understanding:* The sensitivity list is `always_ff @(posedge clk or negedge rst_n)`, so pulling `rst_n` low clears `wr_ptr`, `rd_ptr`, `count`, and `data_out` asynchronously right away.
2. **Q: If `wr_en = 1` and `rd_en = 1` while `rst_n = 0`, which one wins?**  
   *Understanding:* Reset has highest priority (`if (!rst_n)` comes before the write/read logic), so the FIFO clears instead of accepting new operations.
3. **Q: Does reset erase `mem[0:7]` physically?**  
   *Understanding:* No—only `wr_ptr`, `rd_ptr`, `count`, and `data_out` are reset. Because `count = 0` and `empty = 1`, old memory values are logically invalid and cannot be read.
4. **Q: Why did I test reset from FULL and from partial data, not just at startup?**  
   *Understanding:* A real system can reset mid-operation; checking recovery from `count = 8` and `count = 4` confirms the FIFO returns cleanly to `empty = 1`, `full = 0` and accepts fresh writes afterward.

**Verified:** [`phases/phase2a_reset/transcript.log`](phases/phase2a_reset/transcript.log) & [`phases/phase2a_reset/waveform.png`](phases/phase2a_reset/waveform.png).

---

## Part 3 — Phase 2b: Boundary Conditions (Cases 12–19) *[Completed — PASS (0 errors)]*

Testbench: [`phases/phase2b_boundary/phase2b_boundary_tb.sv`](phases/phase2b_boundary/phase2b_boundary_tb.sv) · Style: **`$monitor` + waveform check**

### Basic Questions & What I Understood
1. **Q: Why test writing *exactly* `DEPTH` (8) items and reading *exactly* `DEPTH` (8) items?**  
   *Understanding:* To catch off-by-one bugs where `full` asserts at 7 or 9 instead of 8, or `empty` asserts one read too early/late.
2. **Q: What should happen during simultaneous R/W when `count = 1` or `count = DEPTH - 1`?**  
   *Understanding:* Both `wr_en && !full` and `rd_en && !empty` are true (`2'b11`), so **both** are accepted, `count` stays unchanged (`1` or `7`), and both pointers advance.
3. **Q: Why is the write blocked during simultaneous R/W when `full = 1` (Case 18)?**  
   *Understanding:* In this RTL, acceptance is `{wr_en && !full, rd_en && !empty}`. Because `full` is already `1`, it becomes `2'b01`—only the read is accepted and `count` drops to `7`.
4. **Q: Why is the read blocked during simultaneous R/W when `empty = 1` (Case 19)?**  
   *Understanding:* Because `empty` is `1`, `{wr_en && !full, rd_en && !empty}` becomes `2'b10`—only the write is accepted, `count` rises to `1`, and `data_out` holds its previous value.

**Verified:** [`phases/phase2b_boundary/transcript.log`](phases/phase2b_boundary/transcript.log) & [`phases/phase2b_boundary/waveform.png`](phases/phase2b_boundary/waveform.png).

---

## Part 4 — Phase 3: Pointer Wrap-Around (Cases 20–23) *[Completed — PASS (0 errors)]*

Testbench: [`phases/phase3_wrap/phase3_wrap_tb.sv`](phases/phase3_wrap/phase3_wrap_tb.sv) · Style: **`$monitor` + waveform check**

### Basic Questions & What I Understood
1. **Q: What does pointer wrap-around actually mean?**  
   *Understanding:* An 8-deep FIFO only has valid memory slots `0..7`. After using slot `7`, the next pointer value must roll back to `0` instead of trying to access slot `8`.
2. **Q: Why doesn't wrapping `wr_ptr` back to `0` overwrite unread data?**  
   *Understanding:* The `full` flag (`count == DEPTH`) blocks writes until reads advance `rd_ptr` and free up the oldest slots first.
3. **Q: Why test multiple laps instead of just one wrap?**  
   *Understanding:* One wrap proves `7 -> 0` works once; multiple laps (5 laps = 40 items) prove repeated circular reuse keeps FIFO order intact without drifting pointers.
4. **Q: How can I spot a wrap bug in `$monitor`?**  
   *Understanding:* Watch `wr_p` and `rd_p` step `0,1,2,3,4,5,6,7,0` cleanly and confirm `out` still matches the exact order items were written.

**Verified:** [`phases/phase3_wrap/transcript.log`](phases/phase3_wrap/transcript.log) & [`phases/phase3_wrap/waveform.png`](phases/phase3_wrap/waveform.png).

---

## Part 5 — Phase 4: Data Patterns & Bursts (Cases 24–28) *[Completed — Automated Check Upgrade]*

Testbench: [`phases/phase4_data_burst/phase4_data_burst_tb.sv`](phases/phase4_data_burst/phase4_data_burst_tb.sv) · Style: **First upgrade to automated `[PASS]`/`[FAIL]` + `errors` counter**

### Basic Questions & What I Understood
1. **Q: Why switch from manual `$monitor` reading (Phases 1–3) to `[PASS]`/`[FAIL]` here?**  
   *Understanding:* Once we check dozens of bit patterns, ramps, repeated values, and back-to-back bursts, checking every single line by eye becomes slow and easy to miss. Adding `if (data_out !== exp) errors++` makes mismatches jump out immediately.
2. **Q: Why test `0x00`, `0xFF`, `0xAA` (`10101010`), and `0x55` (`01010101`)?**  
   *Understanding:* Every single bit of the 8-bit data path flips between `0` and `1`—catching stuck-at-0, stuck-at-1, or swapped-wire bugs that simple values like `10, 20, 30` might miss.
3. **Q: Why test repeated identical values (`10, 10, 10, 20, 20, 30`)?**  
   *Understanding:* To make sure the FIFO stores each entry independently and doesn't accidentally collapse or drop duplicates.
4. **Q: Why test `0` and `255` specifically?**  
   *Understanding:* Those are the minimum and maximum unsigned 8-bit values (`2^8 - 1 = 255`), proving the full bus width is preserved without truncation.

**Verified:** [`phases/phase4_data_burst/transcript.log`](phases/phase4_data_burst/transcript.log) & [`phases/phase4_data_burst/waveform.png`](phases/phase4_data_burst/waveform.png).

---

## Part 6 — Phase 5: Random & Stress Tests (Cases 29–31) *[Completed — Automated Queue Upgrade]*

Testbench: [`phases/phase5_random_stress/phase5_random_stress_tb.sv`](phases/phase5_random_stress/phase5_random_stress_tb.sv) · Style: **`$urandom_range(max, min)` + inline reference queue (`[$]`)**

### Basic Questions & What I Understood
1. **Q: Why use `$urandom_range(max, min)` instead of `rand` / `randc`?**  
   *Understanding:* `rand` and `randc` require a `class` and `.randomize()`. `$urandom_range(max, min)` works right inside a normal module `initial` block.
2. **Q: Why use a fixed seed (`$urandom(32'h2026_0005)`)?**  
   *Understanding:* If a random run ever finds a failure, keeping the seed lets me replay the *exact same* cycle sequence to debug it.
3. **Q: Why bias Phase 5 with write-heavy and read-heavy windows?**  
   *Understanding:* Pure 50/50 coin flips hover near the middle of the FIFO and rarely stay at `FULL` or `EMPTY`. Write-heavy cycles force overflow blocks (`ovf_blk = 57`); read-heavy cycles force underflow blocks (`udf_blk = 101`).
4. **Q: Why must the reference queue (`ref_q.delete()`) be cleared when random reset hits?**  
   *Understanding:* If the DUT resets to empty while the testbench's `ref_q` still holds old values, every future check will fail falsely. The reference model must mirror the DUT's reset rule.

**Verified:** `Summary: wr_acc=351 rd_acc=326 ovf_blk=57 udf_blk=101 resets=14` (`0 errors`) — [`phases/phase5_random_stress/transcript.log`](phases/phase5_random_stress/transcript.log) & [`phases/phase5_random_stress/waveform.png`](phases/phase5_random_stress/waveform.png).

---

## Part 7 — Key Things to Remember & What Came Next

### Core Checklist to Keep Fresh
1. FIFO = First In, First Out; `count` tracks valid stored entries (`0..DEPTH`).
2. `2'b00` (idle) and `2'b11` (simultaneous R/W) both keep `count` unchanged—always check enables and pointers too.
3. Reading is **logical deletion**; `data_out` holds its previous value until the next accepted read.
4. `full` prevents overflow, `empty` prevents underflow, and `rst_n = 0` takes priority immediately.
5. Wrapping `7 -> 0` reuses memory safely as long as `full`/`empty` gate acceptance.
6. Manual `$monitor` inspection builds intuition first (Phases 1–3); automated `[PASS]`/`[FAIL]` and reference queues scale verification when traffic grows (Phases 4–5).

### What Came Next
After this counter-based FIFO, I built a second 8×8 synchronous FIFO replacing the explicit `count` register with an **extra MSB wrap bit** on each pointer (`[3]` wrap flag + `[2:0]` slot index), kept separately in the sibling [`sync_fifo/`](../sync_fifo/) project.
