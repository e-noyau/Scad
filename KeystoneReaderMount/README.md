# U12 Port 1 — Alien Xeno-Claw 2-Piece Flush UGREEN SD/MicroSD Reader Mount

Lightweight, 100% support-free 2-piece rear-clipping keystone exoskeleton (`14.71 cm³` combined at `0.6 mm` nozzle, `−44.6%` vs the boxy 2-piece design) that snaps into **Port 1** of a standard 1U 24-port keystone patch panel and holds the **UGREEN USB 3.0 SD/MicroSD Card Reader (`B01EFPX9XA` / `20250`)** **dead-flush (`Y = 0.00 mm`)** above the panel bezel. Leaves **Port 2** open and clears `50 mm` rack headroom.

Designed around the measured reader body (`36.0 × 13.0 × 44.0 mm` + `6.0 mm` stepped rear collar `34.0 × 11.0 mm` + `Ø 7.0 mm` strain-relief boot).

## Key Design Features

- **Fit-verified `U12` `Port 1` clip:** `2.90 × 3.00 mm` top catch pocket, snug `2.00 mm` bottom groove, `0.00 mm` flush front nose, and a softer `1.50 mm` J-hinge release lever with a rounded `r = 1.40 mm` thumb pad.
- **Unified smooth dorsal crest & `R = 3.2 mm` bone-web fillets:** One continuous Bézier profile flows across the `G1`-tangent front brow, fenestrated left cheek tendons, sweeping diagonal dorsal/ventral fins, and right dovetail rail — zero cliff steps or jagged corners.
- **Smooth foot-to-body junctions:** Flared 3-cell keystone truss root (`truss_crown_y = 37.0 mm`), twin curved `U12` rear-flange talons with a support-free `<= 40°` gothic-parabolic arch, and tucked rear cliff-hook talons gripping the `44.0 mm` reader cliff.
- **Flat-printing shark-fin locking mandible:** `28.37 × 15.89 × 4.85 mm` continuous `C^∞` Bezier fin (`0°` overhang on the bed, teardrop gill window) sliding into `45°` top/bottom dovetail grooves (`0.20 → 0.08 mm` snug press-fit taper over the final `5 mm`).
- **Both pieces print dead-flat on one plate (`Z = 0.000 mm`, zero supports, zero brim).**

## Files & Pre-Sliced G-Code Summary (`0.20 mm` layer, `10%` infill, no supports)

| File | Printer / Nozzle | Filament | Temps (Nozzle / Bed) | Est. Time | Filament Used | Notes |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| [`keystone_reader_mount_mk3s_06n_petg.gcode`](keystone_reader_mount_mk3s_06n_petg.gcode) | Prusa MK3S+ (`0.6 mm`) | Generic PETG | `240 °C` / `85 °C` | `1h 29m 14s` | `15.74 g` (`5.15 m`) | **Recommended** for warm rack hardware (`218` layers, staged on OctoPi) |
| [`keystone_reader_mount_mk4s_04n_prusament_petg.gcode`](keystone_reader_mount_mk4s_04n_prusament_petg.gcode) | Prusa MK4S (`HF0.4`) | Prusament PETG | `250 °C` / `85 °C` | `59m 09s` | `12.94 g` (`4.24 m`) | **Recommended** for work MK4S (`219` layers) |
| [`keystone_reader_mount_mk4s_04n_prusament_pla.gcode`](keystone_reader_mount_mk4s_04n_prusament_pla.gcode) | Prusa MK4S (`HF0.4`) | Prusament PLA | `230 °C` / `60 °C` | `55m 15s` | `12.63 g` (`4.24 m`) | **Room-temp / fit-test only** (not recommended for warm `45–55 °C` rack hardware) |

- Source: [`keystone_reader_mount.scad`](keystone_reader_mount.scad) (`part = "plate" | "main" | "cap" | "installed" | "exploded"`, `nozzle = 0.6 | 0.4`; `test_fit.scad` / `test_fit.stl` preserved for clip-coupon reference)
- `0.6 mm` 1-plate STL: [`keystone_reader_mount.stl`](keystone_reader_mount.stl) (`47.75 × 71.87 × 43.55 mm`, `14.708 cm³`, `7,246` tris, `Status: NoError`, `Genus: 7`)
- `0.4 mm` 1-plate STL: [`keystone_reader_mount_04n.stl`](keystone_reader_mount_04n.stl) (`47.75 × 71.67 × 43.70 mm`, `14.627 cm³`, `7,240` tris, `Status: NoError`, `Genus: 7`)

## Exporting STLs via CLI

```bash
OPENSCADPATH="$PWD/libraries" openscad --backend=Manifold --export-format=binstl -D 'part="plate"' -D 'nozzle=0.6' -o KeystoneReaderMount/keystone_reader_mount.stl KeystoneReaderMount/keystone_reader_mount.scad
OPENSCADPATH="$PWD/libraries" openscad --backend=Manifold --export-format=binstl -D 'part="plate"' -D 'nozzle=0.4' -o KeystoneReaderMount/keystone_reader_mount_04n.stl KeystoneReaderMount/keystone_reader_mount.scad
```
