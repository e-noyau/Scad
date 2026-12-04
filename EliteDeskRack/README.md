# EliteDesk 800 G5 Mini — 19" 1U Rack Mount (`U10`)

Parametric two-piece `19"` `1U` rack mount (`482.2 × 160.0 × 43.66 mm`) built with `BOSL2` for mounting an **HP EliteDesk 800 G5 Desktop Mini** (`177 × 175 × 34.2 mm`) via its bottom `100 × 100 mm` VESA holes alongside a zip-tied **HP `90 W` / `135 W` Smart power brick** and snap-in **Keystone jack(s)** on a **`250 × 210 mm`** build plate (Prusa MK3/MK4, Bambu) with **zero supports**.

## Print Footprint & Part Layout (`Z = 0` Flat on Bed)

| Part (`part = ...`) | Dimensions (`X × Y × Z`) | Purpose |
| :--- | :--- | :--- |
| **`left_half`** | `244.6 × 160.0 × 43.66 mm` | Left 1U ear, vented faceplate, `keystone_count` snap pocket(s), `90W`/`135W` PSU zip-tie deck, `4×` `2°` tapered dovetail sockets, `4×` blind `M3` brass insert bores |
| **`right_half`** | `244.6 × 160.0 × 43.66 mm` | Right 1U ear, open-top EliteDesk bezel cutout, `2 mm` VESA standoffs clearing rubber feet, slotted `M4` CSK holes, `4×` `2°` self-wedging dovetail tails + `8 mm` bolted spine flange |
| **`keystone_blank`** | `13.5 × 22.9 × 14.55 mm` | Optional flush snap-in blank insert (prints flat on side, zero supports) |
| **`test_fit.scad`** | `~115 × 44 × 43.66 mm` | Fast tolerance check (`test_part = "keystone"`, `"dovetail"`, or `"all"`) |

## Key Design Notes

- **4 Self-Wedging (`2°`) Vertical Sliding Dovetails + `M3` Cross-Bolts (`X = +3.5 mm`):** Male `20°` dovetail tails sit on the heavier **Right (EliteDesk) half** and taper **`2.0°` narrower toward `Z = 0`**. When you drop the EliteDesk half straight down into the Left half's matching tapered sockets, gravity wedges all 4 joints tight against `X` pull-apart, `Y` shear, and `-Z` sag right at `Z = 0` before adding any screws — while giving a generous `~1.5 mm` lead-in gap at the top of the stroke. Four `M3 × 16 mm` socket-head bolts into heat-set brass inserts then clamp the spine and lock vertical lift.
- **Why `keystone_count = 1` default (and why `2` is available):** Only `1` RJ45 Cat6 coupler keystone is needed for Ethernet (`keystone_count = 1`). Setting `keystone_count = 2` adds a second upright keystone slot right next to it — ideal for a **front HDMI "crash-cart" port** wired with an internal `DisplayPort → HDMI` pigtail from the EliteDesk's rear DisplayPort so you can attach a field monitor without reaching behind the rack. Each keystone port uses an asymmetric `9.7 mm`-deep flush snap-in receiver (`14.9 × 16.3 mm` front bezel window, `50°` top cantilever-hinge ramp, `24.75 mm` internal hook/latch cavity, `1.35 mm` rear catch bars with `▲` spring-latch-UP marker, and a completely unobstructed rear face for `15–25°` tilt-in insertion) backed by **3 rear zip-tie points**: a low floor loop (`Y = 42`), an elevated `U`-saddle strain-relief pillar behind the plug boot (`Y = 70`), and a rear edge loop (`Y = 150`).
- **Rubber Feet & VESA Clearance:** Raised `2.0 mm` VESA pads put the chassis bottom at `Z = 6.0 mm`, clearing the `~1.5 mm` factory rubber pads while keeping chassis top height at `40.2 mm` (`3.46 mm` clear inside `43.66 mm` 1U). Front-to-back `±3.75 mm` VESA slots let the bezel align flush at `Y = 0`.
- **Support-Free Geometry:** Vertical dovetails extrude straight up from `Z = 0` with `0.8 mm` `45°` bottom chamfers (clearing PEI first-layer squish), horizontal bolt holes use `45°` teardrop tops, rear keystone latch pockets and zip-tie tunnels use `45°` peaked roofs above solid `Z = 0` bottoms, and PSU strap tunnels bridge only `5.8 mm` horizontally above a solid `1.4 mm` bottom skin.

## Hardware BOM

- **4× `M3` heat-set brass inserts** (`4.0 mm` outer pilot bore × `6.5 mm` depth + relief, e.g., `Ruthex` / `CNC Kitchen`)
- **4× `M3 × 16 mm` socket-head cap screws** (or `M3 × 14 mm` without washers) locking the wedged dovetail spine
- **4× `M4 × 10 mm` flat countersunk (`90°` CSK) screws** for bottom `100 × 100 mm` VESA holes (`vesa_screw_style = "countersunk"` → safe `4.0 mm` thread engagement)
- **4× `M6` rack screws + cage nuts** for mounting into the 19" Extralink rack rails at `U10`
- **4–7× `4.8 mm` nylon zip-ties** for strapping the HP `90 W` / `135 W` brick and locking each keystone patch cord onto its rear strain-relief saddle/loops
- **1× (or 2×) snap-in Keystone jack** (Cat6 RJ45 coupler, plus optional HDMI female-to-female coupler)

## Slicer & Printing Recommendations (PETG / ASA Only)

- **Filament:** **PETG** or **ASA/ABS** (**never PLA** — enclosed rack temperatures near the fanless `GS108PP` and `65 W` `i7-8700` soften PLA over time).
- **Perimeters & Infill:** **`4` to `5` perimeters**, `25–30%` Gyroid or Cubic infill (`0.20 mm` layer height, `0.4 mm` nozzle).
- **Supports:** **OFF** (place flat on `Z = 0` using `part = "left_half"` and `part = "right_half"`).
- **Recommended Assembly Order:**
  1. Print and test [test_fit.scad](test_fit.scad) first to confirm the `2°` wedging dovetail flush seat (`joint_slop`), brass insert pilot (`insert_hole_d`), and keystone pocket (`keystone_tol`).
  2. Print `left_half` and `right_half` (`244.6 × 160.0 mm` each on a `250 × 210 mm` bed).
  3. Press the `4× M3` heat-set brass inserts flush into the `4` holes between the dovetail sockets on `left_half`.
  4. Hold `right_half` above `left_half`, drop its `4` tapered tails straight down into the `4` sockets, and press home on a flat table so both bottom plates sit flush at `Z = 0`.
  5. Drive the `4× M3 × 16 mm` bolts cleanly through `right_half` into `left_half` to lock vertical lift.
  6. Drop the EliteDesk 800 G5 Mini in from above, slide flush with `Y = 0`, torque `4× M4 × 10 mm` CSK VESA screws (`don't over-torque`), zip-tie the HP power brick, and mount into `U10`.

## Exporting STLs via CLI

Run from the root of this repository (pointing `OPENSCADPATH` at `libraries/`):

```bash
OPENSCADPATH="$PWD/libraries" openscad -o EliteDeskRack/elitedesk_1u_left.stl -D 'part="left_half"' EliteDeskRack/elitedesk_1u_rack.scad
OPENSCADPATH="$PWD/libraries" openscad -o EliteDeskRack/elitedesk_1u_right.stl -D 'part="right_half"' EliteDeskRack/elitedesk_1u_rack.scad
OPENSCADPATH="$PWD/libraries" openscad -o EliteDeskRack/test_fit.stl EliteDeskRack/test_fit.scad
```
