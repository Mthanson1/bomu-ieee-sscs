# BoMu -- Resistively-Loaded NMOS Differential Pair (SKY130A / TinyTapeout)

A single-stage differential amplifier built from a resistively-loaded NMOS
source-coupled pair, designed for the [SKY130A](https://github.com/google/skywater-pdk)
PDK and the open-source [TinyTapeout](https://tinytapeout.com) flow. Devices are
sized by a $g_m/I_D$ methodology and the design is carried all the way through
layout, LVS/DRC sign-off, and parasitic-extracted re-simulation to a signed-off GDS.

The full design writeup is in [`docs/main.pdf`](docs/main.pdf).

## Targets

| Parameter | Target |
|-----------|--------|
| Differential DC gain $A_{v0}$ | 10 dB |
| Small-signal bandwidth $f_{-3\mathrm{dB}}$ | 150 MHz |
| Differential output swing | 400 mV$_{pp}$ |
| Supply $V_{DD}$ / pad load $C_L$ | 1.2 V / 5 pF (fixed) |
| Channel length $L$ | 0.15 µm |

## Key result

The 10 dB / 150 MHz spec sits right on the single-stage gain–bandwidth wall
$g_m/(2\pi C_L)$, so meeting it is a power (transconductance) problem. The adopted
design ($W=80\mu m$) is the point the $g_m/I_D$ sizing flow produces directly,
signed off at the SKY130A `tt` corner (1.20 V, 27 °C). The $212\,\Omega$ figure is
the small-signal $R_D$ *target* from the bandwidth equation
$R_D=1/(2\pi f_{-3\mathrm{dB}}C_L)$; the *realized* drain load is
$2\times$`res_high_po_5p73` at $L=3.17\,\mu m$, which extracts to $\approx245\,\Omega$
(length nudged up from the pure target to recover gain margin). The block
is laid out **LVS/DRC-clean**, and the parasitic-extracted (RCX) netlist *meets both
specs with parasitics*: post-layout $A_{v0}$ = **10.19 dB** and $f_{-3\mathrm{dB}}$ =
**164.1 MHz** (schematic 10.1 dB / 168 MHz). Large-signal THD is 0.61 % (H3-dominant),
offset $\sigma\approx2.8mV$ ($3\sigma\approx8.3mV$, native sky130A mismatch MC),
CMRR $\approx$ 67 dB, PSRR $\approx$ 53 dB, input-referred noise $\approx$ 93 µV$_{rms}$.

A more conservative $W=320\mu m$ operating point trades ~4× the area and power for
full-PVT robustness: it passes **61/63** PVT corners open-loop and **21/21** under a
regulated 1.20 V rail. This point is characterized by the `sim/corners.py` width
sweep; an early floorplan (`layout/bomu_W320.mag`) is kept for reference only — it is
**not** carried through LVS/DRC/GDS sign-off (the signed-off cell is the $W=80\mu m$
`bomu`).

## Repository layout

| Path | Contents |
|------|----------|
| `ip/` | xschem schematic (`bomu.sch`), symbol, and swing testbench |
| `sim/` | $g_m/I_D$ sizing, PVT/bias/plot scripts (`sizing.py`, `corners.py`, `bias.py`, `plot_figures.py`) and ngspice decks |
| `layout/` | Magic layout (`bomu.mag`) with edge dummies and guard rings |
| `verify/` | LVS/DRC/PEX/RCX decks, run scripts, and reports |
| `tapeout/` | Signed-off GDS, DRC/LVS reports, and `SIGNOFF.md` |
| `docs/` | LaTeX design writeup, figures, and bibliography |
| `env/` | Tool rc files (`.magicrc`, `.spiceinit`, `.xschemrc`) |
| `extern/sky130A-gmid` | $g_m/I_D$ lookup grid (git submodule) |

## Toolchain

Fully open-source: [xschem](https://xschem.sourceforge.io/),
[ngspice](https://ngspice.sourceforge.io/),
[magic](http://opencircuitdesign.com/magic/), and
[KLayout](https://www.klayout.de/). As bundled in
[IIC-OSIC-TOOLS](https://github.com/iic-jku/IIC-OSIC-TOOLS).

## Getting started

```bash
# Clone with the gm/ID lookup submodule
git clone --recurse-submodules https://github.com/Mthanson1/bomu-ieee-sscs.git

# If you already cloned without --recursive-submodules:
git submodule update --init

# Reproduce the sign-off (inside IIC-OSIC-TOOLS, PDK=sky130A)
verify/write_gds.sh   # layout/bomu.mag -> tapeout/bomu.gds
verify/drc.sh         # Magic + KLayout DRC
verify/run_lvs.sh     # extract layout, netgen compare vs ip/bomu.sch
```

Sizing and PVT scripts run standalone with ngspice, e.g. `python sim/corners.py pex`.

## Status

Signed off on 2026-10-28 (see [`tapeout/SIGNOFF.md`](tapeout/SIGNOFF.md)):
LVS *circuits match uniquely*, DRC clean (Magic + KLayout `sky130A_mr`).

## Tiny Tapeout tapeout (ttsky26e)

The signed-off core was adapted for a TinyTapeout analog shuttle as `bomu_tt`
(internal reference `Rref` removed, tail-mirror node `nbias` exposed) and wrapped
in a 1×2 tile, `tt_um_bomu_mthanson1`: the amp's 1.2 V rail is derived on-chip
from TT's 1.8 V via a series poly dropper `R_B` (mirror re-referenced through
`R_bias`), an `i_trim` pad trims the bias current at `nbias`, and 10 kΩ series
input resistors isolate the pads. The tile is Magic + KLayout (`sky130A_mr`)
DRC-clean, passes TinyTapeout precheck, and netgen LVS matches uniquely. A
parasitic-extracted (RCX) AC re-sim of the integrated subcell holds the spec with
margin: **$A_{v0}$ = 10.27 dB** and **$f_{-3\mathrm{dB}}$ = 163 MHz** (targets
10 dB / 150 MHz) — the layout parasitics leave both targets met. Submitted for
fabrication on the ttsky26e shuttle.
