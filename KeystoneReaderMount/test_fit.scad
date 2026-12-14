// Fit-test coupon for U12 (1U 24-port keystone patch panel) Port 1 left-edge mount
// Derived from the proven keystone_blank() geometry in EliteDeskRack/elitedesk_1u_rack.scad
// and tuned for MK3S+ PETG with a 0.6 mm nozzle (~0.65 mm perimeter width).
//
// Features verified for fast, zero-bridge, zero-support printing flat on Z = 0:
//   - 0.0 mm flush front nose (14.55 x 16.05 mm) with closed 4-wall cored box (2.60 mm walls)
//   - Slot-inset top catch tooth & bottom chin (45-deg bed chamfers) clearing U12 steel side borders
//   - Stepped lever neck (15.95 mm) clearing U12's 16.18..17.78 mm steel catch cross-bar
//   - 45-deg asymmetrical rear release lever (short at Z = 0, full 20.20 mm paddle on open right bay)
//   - 5.85 mm 4-node multi-branch triangulated Warren truss (3 rounded cells, 2.60 mm 4-perimeter struts)
//   - 3.25 mm flush mini top platform (27.5 mm) + 3.25 mm rear-flange hook capturing U12's 11 mm shelf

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
ks_w_front = 14.9;
catch_bar_y0 = 8.35;
catch_bar_y1 = 10.0;

/* [Keystone Clip & 0.6 mm Nozzle PETG Tuning (mm)] */
bw = 14.55;              // Proven keystone_blank() width (elitedesk_1u_rack.scad)
bh = 16.05;              // Flush front nose height
wall_t = 2.60;           // 4x 0.65 mm perimeters (pure perimeter motion, zero zigzag infill)
latch_peak_h = 17.70;    // +1.525 mm engagement into U12's 1.6 mm top steel slot
latch_neck_top = 15.95;  // Clears U12's y = 16.175 mm steel catch bar when locked
latch_neck_bot = 14.00;  // 3x 0.65 mm perimeters (1.95 mm spring neck)
latch_slot_floor = 11.85;// 2.15 mm internal slot travel (>1.53 mm needed to snap/release)
slot_inset = 1.85;       // Clears ~1.8-2.0 mm steel side borders of U12 stamped slots

/* [Platform, Flange Hook & Multi-Branch Truss (mm)] */
plat_d = 27.5;           // Compact mini flush platform matching tightened truss arc
plat_t = 3.25;           // 5x 0.65 mm perimeters
jaw_gap = 1.80;          // Slip fit over U12's ~1.6 mm top steel flange
jaw_t = 3.25;            // 5x 0.65 mm perimeters
jaw_y0 = 8.5;            // Rear-flange hook start (clears 12-deg tilt-in)
jaw_y1 = 14.2;           // Compact hook block
truss_w = 5.85;          // 9x 0.65 mm solid truss on bed side (leaves 8.70 mm open right bay)
lever_base_y = 10.20;    // Lever end at Z = 0 (reaches 16.05 at Z = 5.85, >= 2.2 mm clear of truss)
lever_end_y = 20.20;     // Extended thumb paddle tip on open right side (Z = 10.0..14.55)

/* [Hidden] */
$fn = $preview ? 36 : 64;

ks_top_z = panel_h - ks_top_drop;
ks_bot_z = ks_top_z - ks_h_front;
ks_zc = (ks_top_z + ks_bot_z) / 2;
z0 = ks_zc - bh / 2;
panel_top_rel = panel_h - z0;            // 29.175 mm from nose bottom to U12 top surface
flange_bot = panel_top_rel - jaw_gap;    // 27.375 mm
jaw_bot = flange_bot - jaw_t;            // 24.125 mm

module round_window_2d(r = 0.80) {
    offset(r = r) offset(delta = -r) children();
}

// 1. Closed 4-wall cored keystone front box + flexible spring latch base (Z = 0..bw)
module keystone_cored_base_2d() {
    difference() {
        polygon([
            [ 0.00,  0.00],
            [ 8.10,  0.00],
            [ 8.10,  0.15],
            [10.20,  0.15],
            [10.20, latch_slot_floor],
            [ 2.50, latch_slot_floor],
            [ 1.35, 13.40],
            [ 1.35, 14.65],
            [ 8.10, latch_neck_bot],
            [lever_base_y, latch_neck_bot],
            [lever_base_y, latch_neck_top],
            [ 0.00, bh]
        ]);
        round_window_2d(0.85)
            translate([wall_t, wall_t])
                square([10.20 - 2 * wall_t, latch_slot_floor - 2 * wall_t]);
    }
}

// 2. Slot-inset top catch tooth & bottom chin (45-deg self-supporting chamfers)
module keystone_inset_teeth() {
    tooth_h = latch_peak_h - latch_neck_top;
    active_w = bw - 2 * slot_inset;

    translate([0, 0, slot_inset])
    hull() {
        linear_extrude(height = 0.02)
            polygon([
                [1.20, latch_neck_top],
                [8.10, latch_neck_top],
                [8.10, latch_neck_top + 0.02]
            ]);
        translate([0, 0, tooth_h])
            linear_extrude(height = active_w - tooth_h)
                polygon([
                    [1.20, bh],
                    [8.10, latch_peak_h],
                    [8.10, latch_neck_top - 0.10],
                    [1.20, latch_neck_top - 0.10]
                ]);
    }

    chin_d = 1.75;
    translate([0, 0, slot_inset])
    hull() {
        linear_extrude(height = 0.02)
            translate([3.20, 0.00]) square([4.90, 0.05]);
        translate([0, 0, chin_d])
            linear_extrude(height = active_w - chin_d)
                translate([3.20, -chin_d]) square([4.90, chin_d + 0.10]);
    }
}

// 3. Asymmetrical 45-deg extended rear thumb lever
module asymmetrical_lever() {
    ramp_z = lever_end_y - lever_base_y; // 10.00 mm (exact 45 deg: dx/dz = 1.0)
    hull() {
        linear_extrude(height = 0.02)
            polygon([
                [10.00,        latch_neck_bot],
                [lever_base_y, latch_neck_bot],
                [lever_base_y, latch_neck_top],
                [10.00,        latch_neck_top]
            ]);
        translate([0, 0, ramp_z])
            linear_extrude(height = bw - ramp_z)
                polygon([
                    [10.00,       latch_neck_bot],
                    [lever_end_y, latch_neck_bot],
                    [lever_end_y, 16.60],
                    [11.40,       16.60],
                    [10.60,       latch_neck_top],
                    [10.00,       latch_neck_top]
                ]);
    }
    grip_z0 = 7.60;
    translate([0, 0, grip_z0])
    hull() {
        linear_extrude(height = 0.02)
            translate([17.40, 16.50]) square([0.45, 0.10]);
        translate([0, 0, ramp_z - grip_z0])
            linear_extrude(height = bw - ramp_z)
                polygon([
                    [17.40,       16.50],
                    [lever_end_y, 16.50],
                    [lever_end_y, 18.25],
                    [18.20,       18.25]
                ]);
    }
}

// 4. Unified 3-Window Multi-Branch Warren Truss Spine (Z = 0..5.85 mm)
module truss_envelope_2d() {
    inner_pts = bezier_curve([
        [10.10, latch_slot_floor],
        [16.80, 10.80],
        [20.20, 11.80],
        [20.40, 16.50],
        [20.20, 21.20],
        [16.80, jaw_bot + 0.05],
        [13.20, jaw_bot + 0.05]
    ], splinesteps = 36);
    outer_pts = bezier_curve([
        [10.10, 0.15],
        [20.60, 0.15],
        [27.40, 5.50],
        [27.80, 17.50],
        [plat_d, panel_top_rel + 0.05]
    ], splinesteps = 36);
    polygon(concat(
        [[10.10, 0.15]],
        outer_pts,
        [[13.20, panel_top_rel + 0.05]],
        reverse(inner_pts),
        [[10.10, latch_slot_floor]]
    ));
}

module multi_branch_truss_2d() {
    difference() {
        truss_envelope_2d();

        round_window_2d(0.80)
        difference() {
            offset(delta = -wall_t) truss_envelope_2d();

            // Diagonal Branch 1: Keystone upper diaphragm -> lower-mid outer arc
            hull() {
                translate([14.5, 10.9]) circle(d = wall_t);
                translate([26.0,  7.2]) circle(d = wall_t);
            }
            // Diagonal Branch 2: Inner arch / flange-hook root -> upper-mid outer arc
            hull() {
                translate([18.0, 19.3]) circle(d = wall_t);
                translate([27.0, 22.0]) circle(d = wall_t);
            }
        }
    }
}

// Complete test coupon in bed coordinates (Z = 0..14.55 mm, zero bridges/supports)
module keystone_test_coupon() {
    linear_extrude(height = bw)
        keystone_cored_base_2d();

    keystone_inset_teeth();

    asymmetrical_lever();

    linear_extrude(height = bw) {
        translate([0.0, panel_top_rel])
            square([plat_d, plat_t]);
        polygon([
            [jaw_y1,       panel_top_rel + 0.10],
            [flange_d+0.4, panel_top_rel + 0.10],
            [flange_d+0.4, flange_bot],
            [jaw_y0 + 0.4, flange_bot],
            [jaw_y0,       flange_bot - 0.4],
            [jaw_y0,       jaw_bot],
            [jaw_y1,       jaw_bot]
        ]);
    }

    linear_extrude(height = truss_w)
        multi_branch_truss_2d();
}

// Ghost U12 steel panel cutout for installed visual inspection
module ghost_u12_port1() {
    win_dx = (ks_w_front - bw) / 2;
    color([0.22, 0.24, 0.27])
    difference() {
        union() {
            translate([-win_dx - 1.0, 0, 0]) cube([bw + 17, steel_t, panel_h]);
            translate([-win_dx - 1.0, 0, panel_h - steel_t]) cube([bw + 17, flange_d, steel_t]);
            translate([-win_dx - 1.0, 0, 0]) cube([bw + 17, flange_d, steel_t]);
            translate([-win_dx, 0, ks_top_z]) cube([ks_w_front, catch_bar_y1, steel_t]);
            translate([-win_dx, 0, ks_bot_z - steel_t]) cube([ks_w_front, catch_bar_y1, steel_t]);
        }
        translate([-win_dx, -1, ks_bot_z]) cube([ks_w_front, steel_t + 2, ks_h_front]);
        translate([1.80, 1.8, ks_top_z - 0.5]) cube([bw - 3.60, catch_bar_y0 - 1.8, steel_t + 1.0]);
        translate([1.80, 1.8, ks_bot_z - steel_t - 0.5]) cube([bw - 3.60, catch_bar_y0 - 1.8, steel_t + 1.0]);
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
        translate([-13.75, -15.0, 0])
            keystone_test_coupon();
}
