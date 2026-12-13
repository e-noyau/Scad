# Nexus 7 (2013, `flo` / `deb`) — Streamlined Fast-Print Qi Desk Dock (`X820`)

Parametric single-piece `62°` **reversible landscape (*paysage `0°` & `180°`*)** wireless charging dock (`209.6 × 84.8 × 95.5 mm`, `153.9 cm³` solid volume) built with `BOSL2` (`offset_sweep`) for the **curved-back Google / ASUS Nexus 7 (2013)** (`200.0 × 114.0 × 8.65 mm`) and a captive top-sleeve **[Nongxiang X820](https://www.amazon.fr/dp/B0CXDLWLDK)** ultra-thin aluminum USB-C Qi wireless charging pad (`Ø 85.0 × 6.2 mm`).

Prints upright in **one piece** flat on `Z = 0` on a **`250 × 210 mm`** bed (optimized for Prusa MK4S `0.4 mm` nozzle + Input Shaper, ~`1h 30m – 1h 55m` on `0.25mm` / `0.20mm SPEED`, `2` perimeters, `10%` Grid/Cubic infill, Variable Layer Height off) with **100% genuine zero supports**.

## Key Features

- **Relaxed `90°` Vertical Drop-In & Gravity Fall-Back Cradle:** Sweeps the full `90° → 62°` rotational fan of the curved-back Nexus 7 plus a flared vertical top mouth (`~10.7 → 12.5 mm` open vertical throat). Drop the tablet straight down vertically one-handed and let go — the curved bottom ramp guides the base backward while gravity settles the tablet smoothly onto the `62°` Qi face.
- **`0.4 mm`-Nozzle Perimeter-Matched Captive Top Mail-Slot Sleeve (`9.55 mm` net):** Encloses `100%` of the front with a **`1.12 mm` perpendicular Qi wall** (`1.27 mm` horizontal `XY` slice width at `62°` = 3 exact `0.45 mm` perimeters, zero gap-fill) and `95%` of the back with a **`1.83 mm` solid-perimeter rear wall** (`2.07 mm` `XY` = 4–5 continuous perimeter loops, zero internal sliver infill), plus an invisible `0.65 mm` internal rear-wall keyway (`7.25 mm` total clearance) along the USB-C plug slide path.
- **Streamlined `62 mm` T-Base Rear Pebble Spine & `50 mm` Analytical `R = 26 mm` Tangent Buttress (`−51.6%` Volume):** Eliminates the wide surfboard base slab while extending `47 mm` behind the seated tablet's center of gravity and burying the `-76°` USB-C plug + underside `45°`-roofed cable S-groove inside solid walls.
- **Ruler-Verified Right-Side `180°` Button Relief (`X = +20 .. +80 mm`):** Clears Power (`25..37 mm` from portrait-top corner) and Volume (`47..73 mm`) across the entire `90° → 62°` drop-in arc.

## Exporting STLs via CLI

```bash
OPENSCADPATH="$PWD/libraries" openscad --backend=Manifold -o Nexus7QiDock/nexus7_qi_dock.stl -D 'part="dock"' Nexus7QiDock/nexus7_qi_dock.scad
OPENSCADPATH="$PWD/libraries" openscad --backend=Manifold -o Nexus7QiDock/test_fit.stl Nexus7QiDock/test_fit.scad
```
