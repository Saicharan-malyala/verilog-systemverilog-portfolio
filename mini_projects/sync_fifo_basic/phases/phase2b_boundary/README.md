# Phase 2b — Boundary Conditions (Cases 12–19)

- **Testbench:** [`phase2b_boundary_tb.sv`](phase2b_boundary_tb.sv)
- **Status:** Passed (0 errors) — QuestaSim 2024.1 (`transcript.log` saved with Phase 1-style `$monitor` trace)
- **Transcript:** `transcript.log`
- **Waveforms:** `waveform.png` (or split per pair: `cases_12_13.png`, `cases_14_15.png`, `cases_16_17.png`, `cases_18_19.png` for crisp readability)

## Cases Covered
| Case | Scenario | Expected Behavior |
|---|---|---|
| 12 | Write exactly `DEPTH` (8) | `count` climbs `1..8`; `full = 1` on write #8 |
| 13 | Read exactly `DEPTH` (8) | Reads `1..8` in order; `empty = 1` on read #8 |
| 14 | Repeated 1-element W/R | `count` toggles `0 <-> 1` cleanly |
| 15 | Alternating R/W | Preserves FIFO order (`10, 20, 30`) |
| 16 | Sim R/W at `count = 1` | Accepts both; `data_out = 10`, `count = 1`, both pointers advance |
| 17 | Sim R/W at `count = DEPTH-1` | Accepts both; `count` remains `7` |
| 18 | Sim R/W when `full = 1` | Read accepted, write `255` blocked, `count -> 7` |
| 19 | Sim R/W when `empty = 1` | Write `77` accepted, read blocked, `count -> 1` |


## Run Commands (from `sim/`)
```bash
# Save backup transcript
vsim -c -do "set PHASE phase2b; set MODE batch; do run_phase.do"

# Open GUI & stop at Wave tab for screenshot
vsim -do "set PHASE phase2b; set MODE gui; do run_phase.do"
```

## Results & Notes
- Full cycle-by-cycle `$monitor` trace + pass checks saved in [`transcript.log`](transcript.log).
- `PHASE 2B RESULT: PASS (0 errors) — Cases 12–19 verified.` (`Errors: 0, Warnings: 0`).
- Waveform screenshot: captured below.

![Phase 2b Waveform](waveform.png)
