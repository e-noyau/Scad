// HP EliteDesk 800 G5 Mini (177 x 175 x 34.2 mm) 19-inch 1U Rack Mount (U10)
// Two-piece split sized identically at 244.6 x 160.0 x 43.66 mm per half for
// 250 x 210 mm print beds (Prusa MK3/MK4, Bambu). Interlocked with 4 vertical
// sliding dovetails (20 deg flare + 2 deg self-wedging vertical taper, male
// tails on the heavy EliteDesk half) plus 4x M3 heat-set brass insert bolts.
// Supports 100 x 100 mm bottom VESA mounting (M4 slotted) and a zip-tied
// external HP Smart power brick alongside 0..3 snap-in keystone jacks.

include <BOSL2/std.scad>
use <noyau/utils.scad>

/* [Render Selection] */
// View assembled preview in GUI (F5) or select individual printable halves for F6 STL export
part = "auto"; // ["auto", "assembly", "exploded", "left_half", "right_half", "both_print", "keystone_blank"]
// Show translucent reference models (EliteDesk, 90W PSU, keystone, brass inserts) in preview
show_ghosts = true;

/* [Keystone Ports (Left Half)] */
// Number of snap-in keystone jack cutouts (1 = RJ45 Ethernet; 2 = RJ45 + front HDMI crash-cart port)
keystone_count = 1; // [0, 1, 2, 3]
// FDM clearance added to proven 14.9 x 16.3 mm front bezel & rear latch throat (test with test_fit.scad)
keystone_tol = 0.15; // [0.00:0.05:0.50]

/* [EliteDesk 800 G5 Mini Bay (Right Half)] */
// Chassis width/depth/height (G4/G5/G6 Desktop Mini = 177 x 175 x 34.2 mm)
pc_w = 177.0;
pc_d = 175.0;
pc_h = 34.2;
// Horizontal clearance on each side of the PC chassis
pc_side_tol = 0.8;
// Front-to-back VESA M4 slot travel around nominal 37.5 / 137.5 mm hole centers (+/- mm)
vesa_slot_travel = 3.75;
// VESA mounting screw head style on bottom surface (Z = 0)
vesa_screw_style = "countersunk"; // ["countersunk", "recessed_bridge"]
// Optional slim top bridge across the PC bezel cutout (keep false for support-free Z=0 printing)
pc_top_bridge = false;

/* [Tapered Dovetail Split Joint & Brass Inserts] */
// Clearance at bottom flush stop (Z = 0); 2 deg taper opens generous lead-in above
joint_slop = 0.10; // [0.00:0.05:0.30]
// Dovetail half-flare angle in X-Y plane (20 deg locks strongly against X pull-apart)
dovetail_ang = 20.0;
// Self-wedging vertical taper angle per side in Z (narrower at Z = 0, wider at Z = top)
dovetail_taper_deg = 2.0; // [0.0:0.5:3.5]
// Heat-set insert outer pilot hole diameter (4.0 mm for M3 Ruthex/CNC Kitchen; ~5.6 mm for M4)
insert_hole_d = 4.0;
// Heat-set insert bore depth in mm (blind bore adds relief pocket behind this)
insert_depth = 6.5;
// Cross-bolt clearance hole through Right half clamp web (3.4 mm for M3; 4.5 mm for M4)
insert_screw_d = 3.4;
// Socket-head cap screw counterbore diameter (6.5 mm for M3; 8.0 mm for M4)
insert_head_d = 6.5;

/* [Hidden] */
$fn = $preview ? 36 : 96;

// --- EIA-310 19-inch 1U envelope ---
rack_w = 482.2;            // Slightly undersized from 482.6 mm for clean rail entry
rack_h = 43.66;            // Standard 1U panel height (44.45 - 0.79 mm)
ear_hole_span = 465.1;     // Center-to-center rail slot pitch
ear_vert_span = 31.75;     // Top-to-bottom 1U slot pitch
ear_slot_w = 10.0;
ear_slot_h = 6.5;

face_t = 6.0;              // Front faceplate thickness (Y = 0..6 mm)
tray_w = 446.0;            // Narrower than 450.85 mm inner rail opening (2.4 mm/side margin)
tray_d = 160.0;            // Clears 210 mm bed and leaves rear 15 mm of PC open for cables
floor_t = 4.0;             // Flat Z = 0 base plate thickness

// --- EliteDesk VESA bay geometry (Right Half) ---
pc_cx = 128.0;
pc_bay_w = pc_w + 2 * pc_side_tol;                 // 178.6 mm -> X = [38.7, 217.3]
vesa_pitch = 100.0;
vesa_front_y = (pc_d - vesa_pitch) / 2;            // 37.5 mm from front bezel (Y = 0)
vesa_pad_h = (vesa_screw_style == "recessed_bridge") ? 3.0 : 2.0; // Z_pc = 6.0 (CSK) or 7.0 (bridge)
pc_floor_z = floor_t + vesa_pad_h;                 // Clears ~1.5 mm factory rubber feet

// --- Central split spine & 4 vertical self-wedging dovetails ---
// Male tails protrude -X from heavy Right half into Left sockets:
// Left half: [-241.1, +3.5] = 244.60 mm | Right half: [-3.5, +241.1] = 244.60 mm
split_x = 3.5;             // Seam face at X = +3.5 mm
spine_l_x = -11.5;         // 15.0 mm wide Left spine (7.85 mm backing wall behind sockets)
spine_r_x = 16.0;          // 12.5 mm wide Right spine (8 mm clamp web + 4.5 mm SHCS CB)
spine_front_y = 26.5;      // Full 1U height front collar depth
spine_slope_y = 36.0;      // Ramp down over Y = [26.5..36] to 24 mm rear spine
spine_rear_h = 24.0;       // Stiff 24 mm tall rear interlocking spine

dovetail_depth = 7.0;      // Spine dovetail depth (X = +3.5 -> -3.5)
dovetail_front_depth = 6.5;// Front hidden dovetail depth (X = +3.5 -> -3.0)
dovetail_bevel = 0.8;      // 45-deg bottom chamfer on male tails clears first-layer elephant foot

// Dovetail specs: [Y_center, depth, neck_at_Z0, height]
dovetails = [
    [  9.0, dovetail_front_depth,  5.0, rack_h],      // #1: Full-1U hidden behind 2.4 mm front seam
    [ 48.0, dovetail_depth,       13.0, spine_rear_h],// #2: Front-mid spine
    [ 94.0, dovetail_depth,       13.0, spine_rear_h],// #3: Mid spine
    [140.0, dovetail_depth,       13.0, spine_rear_h] // #4: Rear spine (~9.9 mm closed rear jaw)
];

// 4x horizontal M3 cross-bolts (Y, Z) centered in the clamping lands between dovetails
joint_bolts = [
    [ 21.0,  9.0],
    [ 21.0, 35.0],
    [ 71.0, 12.0],
    [117.0, 12.0]
];

// --- Keystone geometry (flush snap-in receiver: 14.9 W x 16.3 H front bezel, spring latch UP +Z) ---
ks_pitch = 24.0;
ks_first_x = -31.0;        // Clear of spine (-11.5) by 19.5 mm center-to-edge (8.7 mm housing gap)
ks_zc = rack_h / 2;        // 21.83 mm front bezel centerline in 1U
ks_w = 14.9 + keystone_tol;
ks_front_h = 16.3 + keystone_tol;
ks_housing_d = 9.7;        // Exact flush-mount receiver depth (open air behind Y = 9.7 mm for tilt-in)
ks_front_stop_d = 3.0;     // Front bezel shoulder depth before internal hook/latch cavity
ks_catch_front_y = 8.35;   // Locking plane of 1.35 mm rear catch bars (Y = 8.35 .. 9.70 mm)

// --- PSU zip-tie deck geometry (Left Half) ---
psu_cx = -142.0;           // Centered between X = [-212, -72] (fits 90W 55mm & 135W 65-75mm bricks)
psu_floor_t = 5.0;         // Height of the 3 transverse strap-tunnel ribs
psu_rib_ys = [36.0, 84.0, 132.0];
psu_slot_half_xs = [31.0, 39.0, 46.0]; // Supports 50-60 mm, 65-75 mm, and 80+ mm bricks

// ----------------------------------------------------------------------------
// Primitives & Helpers
// ----------------------------------------------------------------------------

// Support-free horizontal hole along X with a 45-degree teardrop top peak (+Z).
// rotate([90, 0, 90]) maps polygon [x_l, y_l] directly to world [Y, Z] and extrudes along +X.
module teardrop_x_hole(d, h) {
    r = d / 2;
    pts = concat(
        [[0, r * sqrt(2)]],
        [for (a = [45 : -15 : -225]) [r * cos(a), r * sin(a)]]
    );
    rotate([90, 0, 90])
        linear_extrude(height = h, center = true)
            polygon(pts);
}

// Stadium (obround) 2D shape centered at [0, 0]
module stadium_2d(w, h) {
    if (w >= h) {
        hull() {
            translate([-(w - h) / 2, 0]) circle(d = h);
            translate([(w - h) / 2, 0]) circle(d = h);
        }
    } else {
        hull() {
            translate([0, -(h - w) / 2]) circle(d = w);
            translate([0, (h - w) / 2]) circle(d = w);
        }
    }
}

// 2D dovetail trapezoid protruding in -X from X = +0.1 (Right spine root) to X = -d_eff
module dovetail_2d(depth, neck, ang, y_shrink = 0, x_shrink = 0, y_grow = 0) {
    d_eff = depth - x_shrink;
    y0 = neck / 2 - y_shrink + y_grow;
    y1 = neck / 2 + d_eff * tan(ang) - y_shrink + y_grow;
    polygon([
        [ 0.1,   -y0],
        [-d_eff, -y1],
        [-d_eff,  y1],
        [ 0.1,    y0]
    ]);
}

function dovetail_neck_at(neck_bot, z) = neck_bot + 2 * z * tan(dovetail_taper_deg);

// Full-height 2-deg vertically tapered sliding dovetail:
//   - slop == 0 : male tail protruding -X from Right spine (with bottom/top entry chamfers)
//   - slop > 0  : matching female wedge socket in Left spine
module vertical_dovetail(y_c, depth, neck_bot, h, slop = 0) {
    ang = dovetail_ang;
    if (slop == 0) {
        b = dovetail_bevel;
        b_top = 0.6;
        y_sh = b / cos(ang);
        y_sh_top = b_top / cos(ang);
        translate([split_x, y_c, 0]) {
            // Bottom 45-deg elephant-foot bevel (Z = 0 .. b)
            hull() {
                linear_extrude(height = 0.02)
                    dovetail_2d(depth, dovetail_neck_at(neck_bot, 0), ang, y_shrink = y_sh, x_shrink = b);
                translate([0, 0, b])
                    linear_extrude(height = 0.02)
                        dovetail_2d(depth, dovetail_neck_at(neck_bot, b), ang);
            }
            // Main 2-deg self-wedging tapered trunk (Z = b .. h - b_top)
            hull() {
                translate([0, 0, b])
                    linear_extrude(height = 0.02)
                        dovetail_2d(depth, dovetail_neck_at(neck_bot, b), ang);
                translate([0, 0, h - b_top])
                    linear_extrude(height = 0.02)
                        dovetail_2d(depth, dovetail_neck_at(neck_bot, h - b_top), ang);
            }
            // Subtle top edge break for clean assembly alignment (Z = h - b_top .. h)
            hull() {
                translate([0, 0, h - b_top])
                    linear_extrude(height = 0.02)
                        dovetail_2d(depth, dovetail_neck_at(neck_bot, h - b_top), ang);
                translate([0, 0, h - 0.02])
                    linear_extrude(height = 0.02)
                        dovetail_2d(depth, dovetail_neck_at(neck_bot, h), ang, y_shrink = y_sh_top, x_shrink = b_top);
            }
        }
    } else {
        // Female through-socket following identical 2-deg taper + uniform slop clearance
        y_gr = slop / cos(ang);
        translate([split_x, y_c, 0]) {
            hull() {
                translate([0, 0, -0.5])
                    linear_extrude(height = 0.02)
                        dovetail_2d(depth + slop, dovetail_neck_at(neck_bot, -0.5), ang, y_grow = y_gr);
                translate([0, 0, h + 0.5])
                    linear_extrude(height = 0.02)
                        dovetail_2d(depth + slop, dovetail_neck_at(neck_bot, h + 0.5), ang, y_grow = y_gr);
            }
        }
    }
}

module all_dovetails(slop = 0) {
    for (dt = dovetails) {
        vertical_dovetail(y_c = dt[0], depth = dt[1], neck_bot = dt[2], h = dt[3], slop = slop);
    }
}

// Smooth tapered central spine profile in Y-Z extruded along X.
// rotate([0, 90, 0]) maps [x_p, y_p] -> [z_ext, Y = y_p, Z = -x_p].
module spine_beam(x0, x1) {
    w = x1 - x0;
    translate([(x0 + x1) / 2, 0, 0])
        rotate([0, 90, 0])
            linear_extrude(height = w, center = true)
                polygon([
                    [0.0,           0.0],
                    [-rack_h,       0.0],
                    [-rack_h,       spine_front_y],
                    [-spine_rear_h, spine_slope_y],
                    [-spine_rear_h, tray_d],
                    [0.0,           tray_d]
                ]);
}

// Blind heat-set brass insert pocket in Left half (+X seam face at split_x -> -X)
module brass_insert_pocket() {
    chamfer_d = insert_hole_d + 0.8;
    relief_extra = 1.6; // Space at inner blind end for displaced molten plastic
    translate([split_x - 0.5, 0, 0])
        teardrop_x_hole(chamfer_d, 1.0);
    translate([split_x - insert_depth / 2, 0, 0])
        teardrop_x_hole(insert_hole_d, insert_depth);
    translate([split_x - insert_depth - relief_extra / 2, 0, 0])
        teardrop_x_hole(insert_hole_d * 0.85, relief_extra);
}

// Clearance + socket-head counterbore + long hex-driver channel in Right half
module right_bolt_bore() {
    clamp_t = 8.0; // X = [+3.5, +11.5] solid clamping web
    translate([split_x + clamp_t / 2, 0, 0])
        teardrop_x_hole(insert_screw_d, clamp_t + 0.4);
    // Socket-head counterbore (X = [+11.5, +16.0]) & open hex-key entry out past cheek
    translate([split_x + clamp_t + 20.0, 0, 0])
        teardrop_x_hole(insert_head_d, 40.0);
}

// Full-height rear keystone boss (Y = 0..9.7 mm, Z = 0..43.66 mm; 100% open behind Y = 9.7 mm)
module keystone_housing_positive(x_c) {
    translate([x_c, ks_housing_d / 2, rack_h / 2])
        cuboid([21.6, ks_housing_d, rack_h], chamfer = 1.0, edges = [BACK+LEFT, BACK+RIGHT]);
}

// Proven asymmetric snap-in keystone receiver (spring release lever UP +Z, fixed chin hook DOWN -Z):
//   - Y = 0.00..3.00 : 14.9 x 16.3 mm (+tol) front nose window + 50-deg top cantilever hinge ramp
//   - Y = 3.00..8.35 : 24.75 mm tall internal hook & latch expansion cavity (+ 45-deg X-Z gable roof)
//   - Y = 8.35..9.70 : 1.35 mm rear catch bars (19.85 mm + tol throat) with 45-deg rear entry chamfers
//   - Y > 9.70       : completely unobstructed rear envelope for 15-25 deg tilt-in & wide jack housings
module keystone_cutout_negative(x_c) {
    z_front_bot  = ks_zc - ks_front_h / 2;
    z_front_top  = ks_zc + ks_front_h / 2;
    z_pocket_bot = z_front_bot - 2.45;
    z_catch_bot  = z_front_bot;
    z_catch_top  = z_catch_bot + 19.85 + keystone_tol;
    z_ramp_end   = z_front_top + ks_front_stop_d * tan(50);
    z_pocket_top = z_catch_top + 2.30;
    rear_lead    = 0.65;
    crown_half_w = 5.00; // 10 mm micro-bridge crown at Z = 38.43 mm (leaves 5.23 mm solid top beam)
    crown_rise   = ks_w / 2 - crown_half_w;

    // 1. Main Y-Z asymmetric receiver profile extruded across X = [x_c - ks_w/2, x_c + ks_w/2]
    translate([x_c, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = ks_w, center = true)
                polygon([
                    [-1.0,                     z_front_bot],
                    [ks_front_stop_d,          z_front_bot],
                    [ks_front_stop_d,          z_pocket_bot],
                    [ks_catch_front_y,         z_pocket_bot],
                    [ks_catch_front_y,         z_catch_bot],
                    [ks_housing_d - rear_lead, z_catch_bot],
                    [ks_housing_d,             z_catch_bot - rear_lead],
                    [ks_housing_d + 1.5,       z_catch_bot - rear_lead],
                    [ks_housing_d + 1.5,       z_catch_top + rear_lead],
                    [ks_housing_d,             z_catch_top + rear_lead],
                    [ks_housing_d - rear_lead, z_catch_top],
                    [ks_catch_front_y,         z_catch_top],
                    [ks_catch_front_y,         z_pocket_top],
                    [ks_front_stop_d,          z_pocket_top],
                    [ks_front_stop_d,          z_ramp_end],
                    [0.0,                      z_front_top],
                    [-1.0,                     z_front_top]
                ]);

    // 2. Self-supporting 45-deg X-Z gable roof at top of internal spring-latch pocket (Y = 3.00..8.35)
    translate([x_c, (ks_front_stop_d + ks_catch_front_y) / 2, 0])
        rotate([90, 0, 0])
            linear_extrude(height = ks_catch_front_y - ks_front_stop_d, center = true)
                polygon([
                    [-ks_w / 2,     z_pocket_top - 0.1],
                    [ ks_w / 2,     z_pocket_top - 0.1],
                    [ crown_half_w, z_pocket_top + crown_rise],
                    [-crown_half_w, z_pocket_top + crown_rise]
                ]);

    // 3. Subtle 0.45 mm rear UP-arrow emboss into solid top beam (marks spring latch UP +Z)
    translate([x_c, ks_housing_d - 0.20, 0])
        rotate([90, 0, 0])
            linear_extrude(height = 0.55, center = true)
                polygon([
                    [-2.1, z_pocket_top + crown_rise + 0.6],
                    [ 2.1, z_pocket_top + crown_rise + 0.6],
                    [ 0.0, z_pocket_top + crown_rise + 3.8]
                ]);
}

// Self-supporting X-axis zip-tie tunnel (5.4 mm wide in Y, 45-deg peaked roof)
module ks_ziptie_x_tunnel(x_c, y_c, z_bot, w = 18.0) {
    translate([x_c, y_c, z_bot])
        rotate([90, 0, 90])
            linear_extrude(height = w, center = true)
                polygon([
                    [-2.7, 0.0],
                    [ 2.7, 0.0],
                    [ 2.7, 2.0],
                    [ 0.0, 4.7],
                    [-2.7, 2.0]
                ]);
}

// Per-keystone rear cable strain-relief bosses (Y = 42 low loop clearing tilt-in, Y = 70 U-saddle, Y = 150 rear loop)
module keystone_cable_ties_positive(x_c) {
    // Point 1 & 3: Low-profile floor tie blocks (Z = 3.8..9.0 mm)
    for (y_tie = [42.0, 150.0]) {
        translate([x_c, y_tie, (3.8 + 9.0) / 2])
            cuboid([13.0, 10.0, 5.2], rounding = 1.2, edges = TOP);
    }
    // Point 2: Elevated U-saddle strain-relief pillar directly behind RJ45/HDMI plug boot
    translate([x_c, 70.0, 5.5])
        cuboid([16.0, 13.0, 3.4], rounding = 1.5, edges = TOP); // Z = 3.8..7.2 flared base foot
    translate([x_c, 70.0, (3.8 + 21.0) / 2])
        cuboid([14.0, 10.0, 17.2], rounding = 1.2, edges = "Z"); // Z = 3.8..21.0 saddle body
}

module keystone_cable_ties_negative(x_c) {
    // Low-profile floor zip-tie tunnels (solid 2.0 mm Z=0 bottom skin, peak Z=6.7)
    for (y_tie = [42.0, 150.0]) {
        ks_ziptie_x_tunnel(x_c, y_tie, 2.0, 16.0);
    }
    // Top U-cradle along Y on elevated pillar (saddle floor Z = 17.0, side horns Z = 21.0)
    translate([x_c, 70.0, 21.0])
        rotate([90, 0, 0])
            cylinder(h = 14.0, d = 8.0, center = true);
    // Horizontal X zip-tie tunnel beneath U-saddle (Z = 10.0..14.7; 2.3 mm solid floor below cradle)
    ks_ziptie_x_tunnel(x_c, 70.0, 10.0, 18.0);
    // Side strap indexing grooves seated directly on top of flared base foot (Z = 7.2..21.5)
    for (dir = [-1, 1]) {
        translate([x_c + dir * 7.0, 70.0, (7.2 + 21.5) / 2])
            cuboid([1.6, 5.6, 14.3]);
    }
}

// Rack ear mounting slots at +/- 232.55 mm
module rack_ear_slots(x_c) {
    for (z_c = [rack_h / 2 - ear_vert_span / 2, rack_h / 2 + ear_vert_span / 2]) {
        translate([x_c, face_t / 2, z_c])
            rotate([90, 0, 0])
                linear_extrude(height = face_t + 2.0, center = true)
                    stadium_2d(ear_slot_w, ear_slot_h);
    }
}

// Single slotted M4 VESA through-hole + flush bottom screw recess
module vesa_hole_cutout(x_c, y_c) {
    slot_w = 4.6;
    slot_len = slot_w + 2 * vesa_slot_travel; // 12.1 mm total slot travel
    // Upper M4 slot through pad & floor (oriented front-to-back along Y)
    translate([x_c, y_c, -0.5])
        linear_extrude(height = pc_floor_z + 1.5)
            stadium_2d(slot_w, slot_len);

    if (vesa_screw_style == "countersunk") {
        // Slotted 90-deg countersink from Z = 0 (9.2 mm wide) tapering up to Z = 2.3 (4.6 mm wide)
        csk_h = 2.3;
        hull() {
            translate([x_c, y_c - vesa_slot_travel, -0.05])
                cylinder(h = csk_h + 0.05, d1 = 9.2, d2 = slot_w);
            translate([x_c, y_c + vesa_slot_travel, -0.05])
                cylinder(h = csk_h + 0.05, d1 = 9.2, d2 = slot_w);
        }
    } else {
        // Recessed flat counterbore + 0.25 mm sacrificial bridge diaphragm (punch out after print)
        cb_w = 10.2;
        cb_len = cb_w + 2 * vesa_slot_travel;
        translate([x_c, y_c, -0.05])
            linear_extrude(height = 3.25)
                stadium_2d(cb_w, cb_len);
    }
}

// ----------------------------------------------------------------------------
// Printable Left Half (PSU Deck + Keystones + 4 Tapered Sockets + Brass Inserts)
// ----------------------------------------------------------------------------

module left_half() {
    left_w = split_x - (-rack_w / 2);               // 244.6 mm faceplate left of split_x
    left_tray_w = split_x - (-tray_w / 2);          // 226.5 mm tray width behind faceplate

    difference() {
        union() {
            // 1. Front 1U faceplate (X = -241.1 .. +3.5, Y = 0..6.0, Z = 0..43.66)
            translate([(-rack_w / 2 + split_x) / 2, face_t / 2, rack_h / 2])
                cuboid([left_w, face_t, rack_h], rounding = 1.0, edges = [LEFT+FRONT, LEFT+BACK]);

            // 2. Left half base floor (Z = 0..4.0)
            translate([(-tray_w / 2 + split_x) / 2, tray_d / 2, floor_t / 2])
                cuboid([left_tray_w, tray_d, floor_t]);

            // 3. Three transverse PSU zip-tie deck ribs (Z = 0..5.0, Y = 36, 84, 132)
            for (y_rib = psu_rib_ys) {
                translate([psu_cx, y_rib, psu_floor_t / 2])
                    cuboid([112.0, 12.0, psu_floor_t]);
            }

            // 4. PSU front stop lip & rear cable tie blocks
            translate([psu_cx, 15.0, 7.0])
                cuboid([76.0, 4.0, 6.0], rounding = 1.0, edges = TOP);
            for (dx = [-22.0, 22.0]) {
                translate([psu_cx + dx, 152.0, 7.5])
                    cuboid([12.0, 10.0, 7.0], rounding = 1.0, edges = TOP);
            }

            // 5. Left outer structural side wall + triangular ear gusset (X = [-223.0, -217.3])
            translate([-tray_w / 2 + 5.7 / 2, 0, 0])
                rotate([0, 90, 0])
                    linear_extrude(height = 5.7, center = true)
                        polygon([
                            [-floor_t, 0],
                            [-rack_h, 0],
                            [-rack_h, face_t + 6.0],
                            [-14.0, tray_d],
                            [-floor_t, tray_d]
                        ]);

            // 6. Reinforced Left socket spine (X = [-11.5, +3.5], 43.66 -> 24.0 mm height)
            spine_beam(spine_l_x, split_x);

            // 7. Keystone rear housings & per-keystone cable strain-relief posts
            if (keystone_count > 0) {
                for (i = [0 : keystone_count - 1]) {
                    keystone_housing_positive(ks_first_x - i * ks_pitch);
                    keystone_cable_ties_positive(ks_first_x - i * ks_pitch);
                }
            }
        }

        // --- Subtractions ---
        // Left rack ear M6 slots (X = -232.55)
        rack_ear_slots(-ear_hole_span / 2);

        // Keystone cutout(s) & rear cable zip-tie tunnels / U-saddles
        if (keystone_count > 0) {
            for (i = [0 : keystone_count - 1]) {
                keystone_cutout_negative(ks_first_x - i * ks_pitch);
                keystone_cable_ties_negative(ks_first_x - i * ks_pitch);
            }
        }

        // Vertical cooling slots across left faceplate (X = -208 .. left of keystone block)
        vent_x_max = (keystone_count == 0)
            ? -26.0
            : ks_first_x - (keystone_count - 1) * ks_pitch - 18.0;
        for (vx = [-208.0 : 9.5 : vent_x_max]) {
            translate([vx, face_t / 2, rack_h / 2])
                rotate([90, 0, 0])
                    linear_extrude(height = face_t + 4.0, center = true)
                        stadium_2d(4.5, 25.0);
        }

        // PSU horizontal zip-tie tunnels (Z = 1.4..3.6 mm inside the 5.0 mm ribs; zero bottom holes)
        for (y_rib = psu_rib_ys) {
            translate([psu_cx, y_rib, 2.5])
                cuboid([100.0, 5.8, 2.2]);
            for (sx = psu_slot_half_xs) {
                for (dir = [-1, 1]) {
                    translate([psu_cx + dir * sx, y_rib, 4.1])
                        cuboid([4.2, 5.8, 3.0]);
                }
            }
        }

        // Rear cable strain-relief zip-tie tunnels at Y = 152
        for (dx = [-22.0, 22.0]) {
            translate([psu_cx + dx, 152.0, 6.2])
                cuboid([5.0, 14.0, 3.0]);
        }

        // Floor airflow cutouts between the PSU zip-tie ribs
        for (vy = [60.0, 108.0]) {
            translate([psu_cx, vy, floor_t / 2])
                linear_extrude(height = floor_t + 2.0, center = true)
                    stadium_2d(78.0, 22.0);
        }

        // 4x matching 2-deg vertically tapered dovetail sockets (leave 7.85 mm solid Left spine wall)
        all_dovetails(slop = joint_slop);

        // 4x blind M3 heat-set brass insert pockets on split_x clamping lands between sockets
        for (b = joint_bolts) {
            translate([0, b[0], b[1]])
                brass_insert_pocket();
        }
    }
}

// ----------------------------------------------------------------------------
// Printable Right Half (Heavy EliteDesk Bay + 4 Tapered Male Tails + Bolts)
// ----------------------------------------------------------------------------

module right_half() {
    right_w = (rack_w / 2) - split_x;               // 237.6 mm faceplate right of split_x
    right_tray_w = (tray_w / 2) - split_x;          // 219.5 mm tray width behind faceplate
    bay_right_x = pc_cx + pc_bay_w / 2;             // +217.3 mm

    difference() {
        union() {
            // 1. Front 1U faceplate (X = +3.5 .. +241.1, Y = 0..6.0, Z = 0..43.66)
            translate([(split_x + rack_w / 2) / 2, face_t / 2, rack_h / 2])
                cuboid([right_w, face_t, rack_h], rounding = 1.0, edges = [RIGHT+FRONT, RIGHT+BACK]);

            // 2. Right half base floor (Z = 0..4.0)
            translate([(split_x + tray_w / 2) / 2, tray_d / 2, floor_t / 2])
                cuboid([right_tray_w, tray_d, floor_t]);

            // 3. 4x raised VESA standoff pads clearing factory rubber feet (Z = 4.0 -> 6.0 / 7.0)
            for (vx = [pc_cx - vesa_pitch / 2, pc_cx + vesa_pitch / 2]) {
                for (vy = [vesa_front_y, vesa_front_y + vesa_pitch]) {
                    translate([vx, vy, floor_t + vesa_pad_h / 2 - 0.1])
                        cuboid([19.0, 25.0, vesa_pad_h + 0.2], rounding = 2.0, edges = "Z");
                }
            }

            // 4. Outer right structural side wall + triangular ear gusset (X = [+217.3, +223.0])
            translate([bay_right_x + 5.7 / 2, 0, 0])
                rotate([0, 90, 0])
                    linear_extrude(height = 5.7, center = true)
                        polygon([
                            [-floor_t, 0],
                            [-rack_h, 0],
                            [-rack_h, face_t + 6.0],
                            [-14.0, tray_d],
                            [-floor_t, tray_d]
                        ]);

            // 5. Reinforced Right tail spine (X = [+3.5, +16.0], 43.66 -> 24.0 mm height)
            spine_beam(split_x, spine_r_x);

            // 6. 4x 2-deg self-wedging dovetail tails protruding -X (X = +3.5 -> -3.5)
            all_dovetails(slop = 0);
        }

        // --- Subtractions ---
        // Right rack ear M6 slots (X = +232.55)
        rack_ear_slots(ear_hole_span / 2);

        // Front bezel cutout for EliteDesk 800 G5 Mini (open U-top default for Z=0 printability)
        bezel_top_z = pc_top_bridge ? (pc_floor_z + pc_h + 0.8) : (rack_h + 2.0);
        translate([pc_cx, face_t / 2, (pc_floor_z + bezel_top_z) / 2])
            cuboid([pc_bay_w, face_t + 4.0, bezel_top_z - pc_floor_z]);

        // 4x slotted M4 VESA through-holes + bottom flush screw recesses
        for (vx = [pc_cx - vesa_pitch / 2, pc_cx + vesa_pitch / 2]) {
            for (vy = [vesa_front_y, vesa_front_y + vesa_pitch]) {
                vesa_hole_cutout(vx, vy);
            }
        }

        // Cooling/service cutout in center of VESA bay floor (keeps outer frame 100% rigid)
        translate([pc_cx, vesa_front_y + vesa_pitch / 2, floor_t / 2])
            linear_extrude(height = floor_t + 2.0, center = true)
                stadium_2d(58.0, 58.0);

        // 4x horizontal bolt clearance bores + counterbores
        for (b = joint_bolts) {
            translate([0, b[0], b[1]])
                right_bolt_bore();
        }
    }
}

// Optional flush snap-in blank insert for an unused keystone port (prints flat on side Z = 0, zero supports)
module keystone_blank() {
    bw = 14.55; // 0.50 mm narrower than 15.05 mm pocket
    bh = 16.05; // Standard 16.05 mm flush front nose height
    linear_extrude(height = bw)
        difference() {
            polygon([
                [ 0.00,  0.00],
                [ 3.20,  0.00],
                [ 3.20, -1.75],
                [ 8.10, -1.75],
                [ 8.10,  0.15],
                [10.20,  0.15],
                [10.20, 17.60],
                [13.50, 17.60],
                [13.50, 19.30],
                [ 8.10, 19.30],
                [ 8.10, 21.15],
                [ 1.20,     bh],
                [ 0.00,     bh]
            ]);
            // Compliant spring-arm deflection slot so top release lever clicks & unlatches cleanly
            polygon([
                [ 2.80, 14.30],
                [10.50, 14.30],
                [10.50, 17.65],
                [ 8.00, 17.65],
                [ 2.80, 15.20]
            ]);
        }
}

// ----------------------------------------------------------------------------
// Ghost Fit Check Models ($preview assembly / exploded only)
// ----------------------------------------------------------------------------

module ghost_hardware() {
    // 1. HP EliteDesk 800 G5 Mini (177 x 175 x 34.2 mm) + rubber feet
    translate([pc_cx, pc_d / 2, pc_floor_z + pc_h / 2])
        %black() cuboid([pc_w, pc_d, pc_h], rounding = 1.5, edges = "Y");
    for (fx = [pc_cx - pc_w / 2 + 20, pc_cx + pc_w / 2 - 20]) {
        for (fy = [25, pc_d - 25]) {
            translate([fx, fy, pc_floor_z - 0.75])
                %gray() cylinder(h = 1.5, d = 12, center = true);
        }
    }
    // 2. HP 90W Smart AC brick (55 x 114.3 x 30 mm) resting on PSU deck (Z = 5.0)
    translate([psu_cx, 18 + 114.3 / 2, psu_floor_t + 30.0 / 2])
        %gray() cuboid([55.0, 114.3, 30.0], rounding = 2.0, edges = "Y");
    // 3. RJ45 keystone jack ghost(s)
    if (keystone_count > 0) {
        for (i = [0 : keystone_count - 1]) {
            translate([ks_first_x - i * ks_pitch, 14.0, ks_zc])
                %steel() cuboid([14.5, 28.0, 16.2]);
        }
    }
    // 4. 4x brass heat-set inserts inside Left seam face (split_x -> -X)
    for (b = joint_bolts) {
        translate([split_x - insert_depth / 2, b[0], b[1]])
            %gold() rotate([0, 90, 0]) cylinder(h = insert_depth, d = insert_hole_d + 0.4, center = true);
    }
}

// ----------------------------------------------------------------------------
// Top-Level Part Router
// ----------------------------------------------------------------------------

module render_selected_part() {
    effective = (part == "auto") ? ($preview ? "assembly" : "both_print") : part;

    if (effective == "assembly") {
        orange() left_half();
        steel() right_half();
        if (show_ghosts) ghost_hardware();
    } else if (effective == "exploded") {
        // Elevate Right (EliteDesk) half to illustrate dropping its 4 tapered tails down into Left sockets
        left(14) orange() left_half();
        right(14) up(26) steel() right_half();
        if (show_ghosts) right(14) up(26) ghost_hardware();
    } else if (effective == "left_half") {
        // Centered at origin on Z = 0 for immediate 250 x 210 mm slicing (244.6 x 160.0 mm)
        translate([-(-rack_w / 2 + split_x) / 2, -tray_d / 2, 0])
            left_half();
    } else if (effective == "right_half") {
        // Centered at origin on Z = 0 for immediate 250 x 210 mm slicing (244.6 x 160.0 mm)
        translate([-(split_x - dovetail_depth + rack_w / 2) / 2, -tray_d / 2, 0])
            right_half();
    } else if (effective == "both_print") {
        translate([0, -tray_d / 2 - 12, 0])
            translate([-(-rack_w / 2 + split_x) / 2, 0, 0])
                left_half();
        translate([0, tray_d / 2 + 12, 0])
            translate([-(split_x - dovetail_depth + rack_w / 2) / 2, 0, 0])
                right_half();
    } else if (effective == "keystone_blank") {
        keystone_blank();
    }
}

render_selected_part();
