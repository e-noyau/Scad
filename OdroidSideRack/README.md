# ODROID-N2+ 1U Side Rack Mount (v3.1)

Dual-printer, print-time-optimized **2-post side-channel cantilever rack** (`130.0 × 136.0 × 43.66 mm`) for an **ODROID-N2+** in the official Hardkernel polycarbonate top shell (bare passive bottom heatsink). Bolts onto either the **left** or **right** front rack rail (`rail_side = "left" | "right"`) with **2× M6 rack screws** — leaving the front dead flush (`Y = 0.0 mm`) and all 15 middle heatsink fins + mid-channel in open air.

## Pre-Built STLs & G-Codes

- **Home Prusa MK3S+ (`0.6 mm` nozzle, Generic PETG, `0.30 mm`, `20%` infill):**
  - STL: `odroid_side_rack.stl` (`nozzle = 0.6`, `0.65 mm` perimeter multiples, `0.30 mm` sacrificial bridges)
  - G-code: `odroid_side_rack_mk3s_06n_petg.gcode`
- **Work Prusa MK4S (`HF0.4` nozzle, Prusament PLA / PETG, `0.20 mm` Structural, `20%` infill):**
  - STL: `odroid_side_rack_04n.stl` (`nozzle = 0.4`, `0.45 mm` perimeter multiples, `0.20 mm` sacrificial bridges)
  - G-code (PETG — recommended for warm rack hardware): `odroid_side_rack_mk4s_04n_prusament_petg.gcode`
  - G-code (PLA — room-temp / fit-test only): `odroid_side_rack_mk4s_04n_prusament_pla.gcode`

## Key Features (v3.1)

- **Two Compact Asymmetric Channel Posts (`Y = 16.75 & 88.25 mm`, `71.5 mm` pitch):** Two `10.5 × 15.5 mm` posts (`Z = 4.0..15.5 mm`) seat directly inside the heatsink's `15.0 mm` recessed left channel (`6.0 mm` above the outer skirt tips). Clears the outer skirt by `4.0 mm` (`5.0 mm` above the deck) and the 1st cooling fin by `0.5 mm`.
- **Dead-Flush Front Face (`Y = 0.0 mm`):** No front lip, bolts, or cable blocks protrude past the `1U` front ear plane (`31.0 mm` tall unit seated at `Z = 9.5..40.5 mm`, clearing `43.66 mm` `1U`).
- **Flush `Z = 0` Bottom Bolt Pockets (`recessed_bridge`):** `Ø 6.6 × 3.10 mm` bottom counterbores hide `DIN 912 M3` socket-head cap screws flush inside `Z = 0` (`12.40 mm` clamping column → **`3.6 mm` engagement with `M3 × 16`**, **`5.6 mm` with `M3 × 18`**), printed support-free via a 1-layer sacrificial bridge (`0.30 mm` for `0.6n`, `0.20 mm` for `0.4n`).
- **Two Rear `EliteDeskRack`-Style U-Saddle Cable Posts:** Positioned `23.5 mm` behind the rear case edge (`Y = 128.5 mm`) on a `13.0 mm` crossbar (`X = 28..130 mm`) for **Ethernet (`RJ45`, `X = 42.0`)** and **12V DC Power (`X = 119.0`)**, each with a `U`-cradle (`Z = 23.5`), `45°`-roofed zip-tie tunnel, and side strap-indexing grooves.

## Hardware Required

- **Rack rail:** `2× M6` rack screws + cage nuts (`2×` slots on left or right rail).
- **ODROID-N2+ heatsink:** `2×` **`M3 × 16 mm`** (`3.6 mm` bite) or **`M3 × 18 mm`** (`5.6 mm` bite) **DIN 912 SHCS**.
- **Cables:** `2×` standard nylon zip ties (`2.5–4.0 mm`).

## Post-Print

Push a **`2.5 mm` hex key** up through both `M3` counterbores on the underside to punch out the 1-layer sacrificial bridge diaphragm before threading the `M3 × 16` screws.

## Exporting STLs & Slicing via CLI

```bash
# STLs (0.6 mm and 0.4 mm nozzle)
OPENSCADPATH="$PWD/libraries" openscad --backend=Manifold --export-format binstl -o OdroidSideRack/odroid_side_rack.stl -D 'part="tray"' -D 'nozzle=0.6' OdroidSideRack/odroid_side_rack.scad
OPENSCADPATH="$PWD/libraries" openscad --backend=Manifold --export-format binstl -o OdroidSideRack/odroid_side_rack_04n.stl -D 'part="tray"' -D 'nozzle=0.4' OdroidSideRack/odroid_side_rack.scad

# Home MK3S+ (0.6 mm PETG) & Work MK4S (HF0.4 Prusament PLA / PETG)
/opt/mediaserver/prusaslicer-cli/slice-octopi.sh OdroidSideRack/odroid_side_rack.stl --printer mk3s --filament petg --layer 0.30 --infill 20% --out OdroidSideRack/odroid_side_rack_mk3s_06n_petg.gcode
/opt/mediaserver/prusaslicer-cli/slice-octopi.sh OdroidSideRack/odroid_side_rack_04n.stl --printer mk4s --filament pla --layer 0.20 --infill 20% --out OdroidSideRack/odroid_side_rack_mk4s_04n_prusament_pla.gcode
/opt/mediaserver/prusaslicer-cli/slice-octopi.sh OdroidSideRack/odroid_side_rack_04n.stl --printer mk4s --filament petg --layer 0.20 --infill 20% --out OdroidSideRack/odroid_side_rack_mk4s_04n_prusament_petg.gcode
```
