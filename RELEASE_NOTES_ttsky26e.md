## BoMu — TinyTapeout ttsky26e sign-off (fab submission)

Fab-submission snapshot of **BoMu**, a resistively-loaded NMOS differential pair
(SKY130A), carried through the open-source TinyTapeout `ttsky26e` shuttle.

This release pins the exact signed-off design state and bundles the GDS and
verification reports as frozen, downloadable deliverables.

### Design
- **Adopted point:** `W = 80 µm`, `L = 0.15 µm`, the point the `g_m/I_D` sizing flow
  produces directly; signed off at the SKY130A `tt` corner (1.20 V, 27 °C). `R_D` is
  the `212 Ω` small-signal target from the bandwidth equation
  `R_D = 1/(2π·f₋₃dB·C_L)`; the realized drain load (`2× res_high_po_5p73`, `L = 3.17 µm`)
  extracts to `≈ 245 Ω` (length nudged up from the target for gain margin).
- **Tapeout cell:** `bomu_tt` (`Rref` removed, tail-mirror node `nbias` exposed),
  wrapped in the 1×2 tile `tt_um_bomu_mthanson1`. The 1.2 V core rail is derived
  **on-chip** from TT's 1.8 V via a series poly dropper `R_B` (~264 Ω); an `i_trim`
  pad trims the bias at `nbias`; 10 kΩ series resistors isolate the analog pads.
- A conservative `W = 320 µm` operating point is characterized as the PVT-robust
  alternate (61/63 PVT corners, 21/21 under a regulated rail) via the `sim/corners.py`
  width sweep; an early floorplan (`layout/bomu_W320.mag`) is kept for reference only —
  it is **not** carried through LVS/DRC/GDS sign-off.

### Sign-off
- **LVS:** netgen — *circuits match uniquely* (core, `bomu_tt`, and tile).
- **DRC:** Magic geometric 0 errors + KLayout `sky130A_mr` CLEAN (feol/beol/offgrid/floating_met).
- **TinyTapeout precheck:** passes.
- **PEX AC:** tile subcell `A_{v0}` = 10.27 dB / `f_{-3dB}` = 163.3 MHz; standalone
  `bomu` RCX 10.19 dB / 164.1 MHz. Both exceed the 10 dB / 150 MHz targets.
- **Large-signal / quality:** THD 0.61 % (H3-dominant), offset σ ≈ 2.8 mV
  (3σ ≈ 8.3 mV, native sky130A mismatch MC), CMRR ≈ 67 dB, PSRR ≈ 53 dB,
  input-referred noise ≈ 93 µV_rms.

### Assets
- `bomu_tt.gds` — tapeout cell layout (instantiated in the TT tile).
- `bomu.gds` — standalone self-contained IP core.
- `tt_um_bomu_mthanson1_lvs.report` — tile-level netgen LVS report.
- `SIGNOFF.md` — full sign-off bundle manifest, verdicts, and GDS checksums.

Full writeup: `docs/main.pdf`. Reproduce with the scripts under `verify/`.
