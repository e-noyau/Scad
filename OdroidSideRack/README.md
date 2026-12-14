# ODROID-N2+ 1U Side Rack Mount (v3.1)

Print-time-optimized **2-post side-channel cantilever rack** (`130.0 × 136.0 × 43.66 mm`) for an **ODROID-N2+** in the official Hardkernel polycarbonate top shell (bare passive bottom heatsink). Bolts onto either the **left** or **right** front rack rail (`rail_side = "left" | "right"`) with **2× M6 rack screws** — leaving the front dead flush (`Y = 0.0 mm`) and all 15 middle heatsink fins + mid-channel in open air.

## Key Features (v3.1)

- **Two Compact Asymmetric Channel Posts (`Y = 16.75 & 88.25 mm`, `71.5 mm` pitch):** Replaces the full-length rail with two `10.5 × 15.5 mm` posts (`Z = 4.0..15.5 mm`) that seat directly inside the heatsink's `15.0 mm` recessed left channel (`6.0 mm` above the outer skirt tips). Clears the outer skirt by `4.0 mm` (`5.0 mm` above the `4.5 mm` deck) and the 1st cooling fin by `0.5 mm`.
- **Print-Time & `0.6 mm`-Nozzle Optimization:** Wall thicknesses match exact `0.65 mm` extrusion multiples and `0.30 mm` layer multiples (`5.2 mm` ear = `8` perimeters, `3.9 mm` gusset/rear spine = `6` perimeters zero-infill, `4.5 mm` lightweighted L-deck = `15` layers, `12.5 × 9.1 mm` rear posts) for fast continuous perimeter printing with zero supports.
- **Dead-Flush Front Face (`Y = 0.0 mm`):** No front lip, bolts, or cable blocks protrude past the `1U` front ear plane — the ODROID-N2+ case front sits flush with the rack rail face (`31.0 mm` tall unit seated at `Z = 9.5..40.5 mm`, clearing `43.66 mm` `1U`).
- **Flush `Z = 0` Bottom Bolt Pockets (`recessed_bridge`):** `Ø 6.6 × 3.10 mm` bottom counterbores hide `DIN 912 M3` socket-head cap screws flush inside `Z = 0` (`12.40 mm` clamping column → **`3.6 mm` engagement with `M3 × 16`**, **`5.6 mm` with `M3 × 18`**), printed support-free via a 1-layer `0.30 mm` sacrificial bridge.
- **Two Rear `EliteDeskRack`-Style U-Saddle Cable Posts:** Positioned `23.5 mm` behind the rear case edge (`Y = 128.5 mm`) on a `13.0 mm` crossbar (`X = 28..130 mm`) for **Ethernet (`RJ45`, `X = 42.0`)** and **12V DC Power (`X = 119.0`)**, each with a `U`-cradle (`Z = 23.5`), `45°`-roofed zip-tie tunnel, and side strap-indexing grooves.

## Hardware Required

- **Rack rail:** `2× M6` rack screws + cage nuts (`2×` slots on left or right rail).
- **ODROID-N2+ heatsink:** `2×` **`M3 × 16 mm`** (gives `3.6 mm` thread engagement) or **`M3 × 18 mm`** (`5.6 mm` engagement) **DIN 912 SHCS** from the `A2-912-08` kit. Test `M3 × 16` on the `test_fit` coupon first to confirm blind-hole thread depth.
- **Cables:** `2×` standard nylon zip ties (`2.5–4.0 mm`).

## Print Settings (Prusa MK3S+ · `0.6 mm` Nozzle · PETG)

- **Material:** **PETG** (or ASA — avoid PLA inside warm rack enclosures).
- **Orientation:** Flat on `Z = 0`.
- **Supports:** **None** (`100%` support-free).
- **Layer height:** `0.30 mm` (`DRAFT` / `STRUCTURAL`, matches the `0.30 mm` sacrificial bridge inside each `M3` counterbore; extrusion width `0.65 mm`).
- **Perimeters / Infill:** `3` perimeters, `15–20%` Gyroid or Cubic infill.
- **Post-print:** Push a `2.5 mm` hex key up through both `M3` counterbores to punch out the 1-layer `0.30 mm` sacrificial bridge diaphragm.

## Test Coupon First (`test_fit.scad`)

Print `test_fit.stl` (~5 min) before committing to the full mount:
1. **`channel` coupon:** Slim `8.0 mm` spine + the 2 exact `10.5 × 15.5 mm` asymmetric posts (`71.5 mm` pitch) + `M3 × 16` counterbores. Drop it straight into your heatsink's `15 mm` recessed channel to confirm fin/skirt clearance and blind-hole thread depth.
2. **`rail` gauge:** Confirms `M6` screw & `31.75 mm` `1U` rail slot alignment on your Extralink rack rail.

## Exporting STLs via CLI

```bash
OPENSCADPATH="$PWD/libraries" openscad --backend=Manifold --export-format binstl -o OdroidSideRack/odroid_side_rack.stl -D 'part="tray"' OdroidSideRack/odroid_side_rack.scad
OPENSCADPATH="$PWD/libraries" openscad --backend=Manifold --export-format binstl -o OdroidSideRack/test_fit.stl -D 'test_part="all"' OdroidSideRack/test_fit.scad
```
