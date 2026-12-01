# BoMu -- sky130A signoff bundle

Signoff date: 2026-10-28
Top cell: `bomu`
PDK: sky130A

## Artifacts (this directory)

| file | what |
|------|------|
| `bomu.gds`       | signed-off layout (Magic `gds write` from `layout/bomu.mag`) |
| `bomu_lvs.rpt`   | netgen LVS report -- layout vs `ip/bomu.sch` |
| `bomu_drc.rpt`   | DRC summary -- Magic geometric + KLayout `sky130A_mr.drc` sign-off |
| `bomu_drc.lyrdb` | KLayout DRC results database |

## Verdicts

- **LVS:** `Circuits match uniquely.`
- **DRC (Magic):** 0 errors.
- **DRC (KLayout sky130A_mr, feol+beol+offgrid+floating_met):** CLEAN: 0 violations.

## GDS checksum

```
sha256  ae7d3c812035b1ba8f9560c461c0b1ebbb2fc0ba43d2123ad1f54eaa9a64ffe5  bomu.gds
```

## Reproduce (inside IIC-OSIC-TOOLS, PDK=sky130A)

```
verify/write_gds.sh   # layout/bomu.mag -> tapeout/bomu.gds
verify/drc.sh         # Magic + KLayout DRC on tapeout/bomu.gds
verify/run_lvs.sh     # netlist ip/bomu.sch, extract layout, netgen compare
```

---

# bomu_tt -- Tiny Tapeout arrangement-Y core variant

Signoff date: 2026-11-28
Top cell: `bomu_tt`   (derived from `bomu`)

`bomu_tt` = the signed-off `bomu` core with the internal bias reference resistor
**`Rref` removed** and the tail-mirror gate node **`nbias` exposed as a port**. It is the
tapeout cell instantiated by the arrangement-Y TT tile (`tt_um_bomu_mthanson1`), which
supplies the bias externally (R_bias from 1.8 V + `i_trim`). It is **not** a standalone amp
-- it cannot self-bias -- so `bomu` is retained as the canonical self-contained IP and
fallback. The two differ by exactly that one controlled change (confirmed by LVS + PEX AC).

## Artifacts (this directory / verify/)

| file | what |
|------|------|
| `bomu_tt.gds`            | layout (Magic `gds write` from `layout/bomu_tt.mag`) |
| `verify/bomu_tt_lvs.report` | netgen LVS -- layout vs `ip/bomu_tt.sch` |
| `verify/bomu_tt_drc.lyrdb`  | KLayout DRC results database |
| `verify/bomu_tt_rcx.spice`  | RC-extracted netlist (for PEX AC) |
| `verify/tb_ac_tt_pex.spice` | PEX AC testbench (arrangement-Y bias, CM=0.90) |

## Verdicts

- **DRC (Magic):** 0 errors.
- **DRC (KLayout sky130A_mr, feol+beol+offgrid+floating_met):** CLEAN: 0 violations.
- **LVS (vs `ip/bomu_tt.sch`):** `Circuits match uniquely.`
- **PEX AC @ nominal (Itail = 2.28 mA, VDD = 1.20 V):** A_v0 = 10.27 dB, f-3dB = 163.3 MHz
  -- equivalent to signed-off `bomu` (RCX 10.19 dB / 164.1 MHz); removing Rref did not alter the
  amplifier. Both exceed the 10 dB / 150 MHz targets.

## GDS checksum

```
sha256  63eafad28c84255f5cfff7b0bfd8848f9094333cf92fc4dfcd9e7660a6a55dd5  bomu_tt.gds
```

## Reproduce (inside IIC-OSIC-TOOLS, PDK=sky130A)

The `verify/*.sh` drivers take a cell arg (`--tt` == `bomu_tt`; default `bomu`):

```
verify/write_gds.sh --tt   # layout/bomu_tt.mag -> tapeout/bomu_tt.gds
verify/drc.sh --tt         # Magic + KLayout DRC on tapeout/bomu_tt.gds
verify/run_lvs.sh --tt     # netlist ip/bomu_tt.sch, extract, netgen compare
CELL=bomu_tt magic -dnull -noconsole -rcfile env/.magicrc verify/ext_rcx.tcl  # PEX netlist
ngspice -b verify/tb_ac_tt_pex.spice                                          # PEX AC
```
