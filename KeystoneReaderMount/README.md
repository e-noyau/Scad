# U12 Port 1 — Flush UGREEN USB 3.0 SD/MicroSD Reader Keystone Mount

Single-piece, support-free rear-clipping keystone cradle (`53.35 × 50.23 × 40.35 mm`, `20.58 cm³` at `0.6 mm` nozzle) that snaps into **Port 1** of a standard 1U 24-port keystone patch panel and sits **dead-flush (`Y = 0.00 mm`)** above the panel bezel, leaving **Port 2** open and clearing `50 mm` rack headroom (`19.20 mm` height above `U12`).

Designed around the **UGREEN USB 3.0 SD/MicroSD Card Reader (`B01EFPX9XA` / `20250`)** (`36.0 × 13.0 × 44.0 mm` main body + `6.0 mm` stepped rear collar `34.0 × 11.0 mm` + `Ø 7.0 mm` strain-relief boot).

## Key Design Features

- **Fit-verified `U12` `Port 1` clip:** `2.90 × 3.00 mm` top catch pocket, snug `2.00 mm` bottom groove, `0.00 mm` flush front nose, and a `1.50 mm` J-hinge release lever with a rounded `r = 1.40 mm` thumb pad.
- **Full-width anti-rocking flange hook:** Clamps `40.35 mm` (`0.4`: `40.45 mm`) of `U12`'s `11 mm` top steel flange while clearing the `Port 2` catch bar by `2.80 mm`.
- **Sideways slide-in cradle (`36.35 × 13.35 mm`, `+0.35 mm` fit):**
  - Registers the front face flush at `Y = 0.00 mm` against `0.70 mm` rear shoulder ledges (`Y = 44.25 mm`) and a `2.60 mm` backstop wall (`Y = 50.75 mm`).
  - **Shortened rounded rear cable U-slot:** `8.40 mm` slot stops at `X = 16.25 mm` (`r = 4.20 mm` semicircle `1.00 mm` left of the `Ø 7.0 mm` strain-relief boot), keeping a solid `16.25 mm` full-height rear wall directly above `Port 1`.
  - **Tool-free retention:** `0.65 mm` top right-edge `45°` snap detent + `0.45 mm` ceiling friction preload rib (`0°` overhang off the left wall with `45°` right taper -> `0.10 mm` gentle PETG preload).
- **Zero supports, left-side-down print orientation:** Flat on `Z = 0.000 mm`.

## Files & Pre-Sliced G-Code Summary (`0.20 mm` layer, `10%` infill, no supports)

| File | Printer / Nozzle | Filament | Temps (Nozzle / Bed) | Est. Time | Filament Used | Notes |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| [`keystone_reader_mount_mk3s_06n_petg.gcode`](keystone_reader_mount_mk3s_06n_petg.gcode) | Prusa MK3S+ (`0.6 mm`) | Generic PETG | `240 °C` / `85 °C` | `1h 24m 50s` | `22.98 g` (`7.52 m`) | **Recommended** for warm rack hardware (`202` layers, staged on OctoPi) |
| [`keystone_reader_mount_mk4s_04n_prusament_petg.gcode`](keystone_reader_mount_mk4s_04n_prusament_petg.gcode) | Prusa MK4S (`HF0.4`) | Prusament PETG | `250 °C` / `85 °C` | `1h 05m 23s` | `18.72 g` (`6.13 m`) | **Recommended** for work MK4S (`202` layers) |
| [`keystone_reader_mount_mk4s_04n_prusament_pla.gcode`](keystone_reader_mount_mk4s_04n_prusament_pla.gcode) | Prusa MK4S (`HF0.4`) | Prusament PLA | `230 °C` / `60 °C` | `1h 03m 14s` | `18.28 g` (`6.13 m`) | **Room-temp / fit-test only** (not recommended for warm `45–55 °C` rack hardware) |

- Source: [`keystone_reader_mount.scad`](keystone_reader_mount.scad) (`test_fit.scad` / `test_fit.stl` preserved for clip-coupon reference)
- `0.6 mm` STL: [`keystone_reader_mount.stl`](keystone_reader_mount.stl) (`53.35 × 50.23 × 40.35 mm`, `20.578 cm³`, `2,524` tris)
- `0.4 mm` STL: [`keystone_reader_mount_04n.stl`](keystone_reader_mount_04n.stl) (`53.45 × 50.23 × 40.45 mm`, `20.794 cm³`, `2,502` tris)

## Exporting STLs via CLI

```bash
OPENSCADPATH="$PWD/libraries" openscad --backend=Manifold --export-format=binstl -D 'part="print"' -D 'nozzle=0.6' -o KeystoneReaderMount/keystone_reader_mount.stl KeystoneReaderMount/keystone_reader_mount.scad
OPENSCADPATH="$PWD/libraries" openscad --backend=Manifold --export-format=binstl -D 'part="print"' -D 'nozzle=0.4' -o KeystoneReaderMount/keystone_reader_mount_04n.stl KeystoneReaderMount/keystone_reader_mount.scad
```
