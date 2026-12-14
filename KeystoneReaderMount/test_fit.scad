// Fit-test coupon for U12 (1U 24-port keystone patch panel) Port 1 left-edge mount
// Derived from the proven keystone_blank() geometry in EliteDeskRack/elitedesk_1u_rack.scad
// and tuned for MK3S+ PETG with a 0.6 mm nozzle (~0.65 mm perimeter width).
//
// Features verified for zero-bridge, zero-support printing flat on Z = 0:
//   - 0.0 mm flush front nose (14.55 x 16.05 mm) and 32 mm mini top platform
//   - 3.25 mm top platform + 3.25 mm rear flange hook capturing U12's 11 mm steel shelf
//   - 8.45 x 7.8 mm sweeping C-arc spine flat on Z = 0 (zero bridges or overhangs)
//   - 21.5 mm extended top release lever (+8 mm over keystone_blank) accessible straight
//     from the rear open bay (X = 8.45..14.55 mm) with ~12 mm downward travel inside the arc

include <BOSL2/std.scad>
include <BOSL2/beziers.scad>
use <noyau/utils.scad>

/* [Render Selection] */
// "print" = flat on Z = 0 ready to slice; "installed" = upright inside U12 Port 1 cutaway
part = "print"; // ["print", "installed"]

/* [U12 Patch Panel Dimensions (mm)] */
panel_h = 44.0;
steel_t = 1.6;
flange_d = 11.0;
ks_top_drop = 13.0;
ks_h_front = 16.3;
catch_bar_y0 = 8.35;
catch_bar_y1 = 10.0;

/* [Keystone Clip & 0.6 mm Nozzle PETG Tuning (mm)] */
bw = 14.55;              // Proven keystone_blank() width (elitedesk_1u_rack.scad)
bh = 16.05;              // Proven keystone_blank() flush front nose height
latch_peak_h = 19.20;    // Catch tooth height above nose bottom (+3.15 mm lock into U12 slot)
latch_slot_floor = 12.80;// Deep deflection floor so catch compresses below 16.05 mm

/* [Platform, Flange Hook & Zero-Bridge C-Arc (mm)] */
plat_d = 32.0;           // Mini flush platform depth for checking Y = 0 alignment
plat_t = 3.25;           // 5x 0.65 mm perimeters
jaw_gap = 1.80;          // Snug slip fit over U12's ~1.6 mm top steel flange
jaw_t = 3.25;            // 5x 0.65 mm perimeters
jaw_y0 = 8.5;            // Rear-flange hook start (clears 12-deg tilt-in over 11 mm flange)
arc_w = 8.45;            // C-arc width on Z = 0 (leaves X = 8.45..14.55 open behind lever)
lever_end_y = 21.5;      // Extended thumb release tip (1.7 mm clear inside 23.2 mm arc)

/* [Hidden] */
$fn = $preview ? 36 : 72;

ks_top_z = panel_h - ks_top_drop;
ks_bot_z = ks_top_z - ks_h_front;
ks_zc = (ks_top_z + ks_bot_z) / 2;
z0 = ks_zc - bh / 2;
panel_top_rel = panel_h - z0;            // 29.175 mm from nose bottom to U12 top surface
jaw_bot = panel_top_rel - jaw_gap - jaw_t;

// Keystone body + deep internal deflection slot matching elitedesk_1u_rack.scad keystone_blank()
module keystone_clip_profile_2d() {
    difference() {
        polygon([
            [ 0.00,  0.00],
            [ 3.20,  0.00],
            [ 3.20, -1.75],
            [ 8.10, -1.75],
            [ 8.10,  0.15],
            [10.20,  0.15],
            [10.20, 16.80],
            [13.50, 16.80],
            [13.50, 18.40],
            [ 8.10, 18.40],
            [ 8.10, latch_peak_h],
            [ 1.20, bh],
            [ 0.00, bh]
        ]);
        polygon([
            [ 2.80, latch_slot_floor],
            [10.50, latch_slot_floor],
            [10.50, 16.90],
            [ 8.00, 16.90],
            [ 2.80, 14.40]
        ]);
    }
}

// Sweeping ~7.8 mm thick C-arc looping clear behind the 21.5 mm lever
module c_arc_spine_2d() {
    inner_pts = bezier_curve([
        [10.15, 4.5],
        [20.5,  4.5],
        [23.2,  8.5],
        [23.2,  14.5],
        [23.2,  21.0],
        [21.5,  jaw_bot + 0.1],
        [16.0,  jaw_bot + 0.1]
    ], splinesteps = 36);
    outer_pts = bezier_curve([
        [10.15, 0.15],
        [23.0,  0.15],
        [31.2,  6.5],
        [31.0,  19.5],
        [29.5,  panel_top_rel]
    ], splinesteps = 36);
    polygon(concat(
        [[10.15, 0.15]],
        outer_pts,
        [[16.0, panel_top_rel]],
        reverse(inner_pts),
        [[10.15, 4.5]]
    ));
}

// Complete test coupon in bed coordinates (Z = 0..14.55 mm, zero bridges/overhangs)
module keystone_test_coupon() {
    // 1. Flush keystone nose, bottom chin, top latch & internal deflection slot
    linear_extrude(height = bw)
        keystone_clip_profile_2d();

    // 2. Extended rear thumb lever with raised grip step
    linear_extrude(height = bw)
        polygon([
            [13.45,       16.80],
            [lever_end_y, 16.80],
            [lever_end_y, 19.60],
            [18.50,       19.60],
            [18.10,       18.40],
            [13.45,       18.40]
        ]);

    // 3. Flush mini top platform + rear-flange anti-rocking hook
    linear_extrude(height = bw) {
        translate([0.0, panel_top_rel])
            square([plat_d, plat_t]);
        polygon([
            [29.5,         panel_top_rel],
            [flange_d+0.4, panel_top_rel],
            [flange_d+0.4, panel_top_rel - jaw_gap],
            [jaw_y0 + 0.4, panel_top_rel - jaw_gap],
            [jaw_y0,       panel_top_rel - jaw_gap - 0.4],
            [jaw_y0,       jaw_bot],
            [29.5,         jaw_bot]
        ]);
    }

    // 4. Left-aligned C-arc spine flat on Z = 0 (leaves right 6.1 mm wide open to press lever)
    linear_extrude(height = arc_w)
        c_arc_spine_2d();
}

// Ghost U12 steel panel cutout for installed visual inspection
module ghost_u12_port1() {
    color([0.22, 0.24, 0.27])
    difference() {
        union() {
            cube([bw + 16, steel_t, panel_h]);
            translate([0, 0, panel_h - steel_t]) cube([bw + 16, flange_d, steel_t]);
            cube([bw + 16, flange_d, steel_t]);
            translate([0, 0, ks_top_z]) cube([bw, catch_bar_y1, steel_t]);
            translate([0, 0, ks_bot_z - steel_t]) cube([bw, catch_bar_y1, steel_t]);
        }
        translate([0, -1, ks_bot_z]) cube([bw, steel_t + 2, ks_h_front]);
        translate([2.0, 1.8, ks_top_z - 0.5]) cube([bw - 4.0, catch_bar_y0 - 1.8, steel_t + 1.0]);
        translate([2.0, 1.8, ks_bot_z - steel_t - 0.5]) cube([bw - 4.0, catch_bar_y0 - 1.8, steel_t + 1.0]);
    }
}

if (part == "installed") {
    ghost_u12_port1();
    orange()
        translate([0, 0, z0])
            rotate([90, 0, 90])
                keystone_test_coupon();
} else {
    // Centered cleanly on Z = 0 for immediate MK3S+ slicing
    orange()
        translate([-16.0, -15.0, 0])
            keystone_test_coupon();
}
