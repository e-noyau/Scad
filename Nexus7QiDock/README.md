# Nexus 7 (2013, `flo` / `deb`) — Full-Sleeve Minimalist Qi Desk Dock (`X820`)

Parametric single-piece `62°` **reversible landscape (*paysage `0°` & `180°`*)** wireless charging dock (`216.0 × 101.5 × 95.0 mm`) built with `BOSL2` (`offset_sweep`) for the **curved-back Google / ASUS Nexus 7 (2013)** (`200.0 × 114.0 × 8.65 mm`) and a captive top-sleeve **[Nongxiang X820](https://www.amazon.fr/dp/B0CXDLWLDK)** ultra-thin aluminum USB-C Qi wireless charging pad (`Ø 85.0 × 6.2 mm`).

Prints upright in **one piece** flat on `Z = 0` on a **`250 × 210 mm`** bed (Prusa MK3S/MK4, Bambu) with **100% genuine zero supports**.

## Key Features

- **Relaxed `90°` Vertical Drop-In & Gravity Fall-Back Cradle:** Sweeps the full `90° → 62°` rotational fan of the curved-back Nexus 7 plus a flared vertical top mouth (`~10.7 → 12.5 mm` open vertical throat). Drop the tablet straight down vertically one-handed and let go — the curved bottom ramp guides the base backward while gravity settles the tablet smoothly onto the `62°` Qi face.
- **Slim `12.05 mm` Captive Top Mail-Slot Sleeve + 2-Line `0.6 mm`-Nozzle Front Wall:** Encloses `100%` of the front with a true **`1.30 mm` perpendicular Qi wall** (`1.47 mm` horizontal `XY` slice width at `62°` = 2 bonded `0.6 mm`-nozzle perimeters) and `95%` of the back (`4.15 mm` full-height solid rear wall), plus an invisible `0.65 mm` internal rear-wall keyway (`7.25 mm` total clearance) along the right-hand USB-C plug slide path.
- **Analytical `R = 34.0 mm` Tangent Concave Rear Buttress (Zero Banding):** Pure 64-segment circular fillet analytically tangent (`0.00°`) to both the `62°` rear wall and the `8.2 mm` closed-top rear pebble base, burying the `-64°` USB-C plug under solid wall.
- **Hidden Under-Base Cable S-Groove + Ruler-Verified Right-Side `180°` Button Relief (`X = +20 .. +80 mm`).**

## Exporting STLs via CLI

```bash
OPENSCADPATH="$PWD/libraries" openscad -o Nexus7QiDock/nexus7_qi_dock.stl -D 'part="dock"' Nexus7QiDock/nexus7_qi_dock.scad
OPENSCADPATH="$PWD/libraries" openscad -o Nexus7QiDock/test_fit.stl Nexus7QiDock/test_fit.scad
```
