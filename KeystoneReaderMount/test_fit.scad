// Fit-test coupon for U12 (1U 24-port keystone patch panel) Port 1 left-edge mount
// Derived from the proven keystone_blank() geometry in EliteDeskRack/elitedesk_1u_rack.scad
// and tuned for MK3S+ PETG with a 0.6 mm nozzle (~0.65 mm perimeter width).
//
// Features verified for fast, zero-bridge, zero-support printing flat on Z = 0:
//   - 0.0 mm flush front nose (14.55 x 16.05 mm) with closed 4-wall cored box (2.60 mm walls)
//   - Uniform 1.95 mm (3-perimeter) J-hinge spring arm (~10 mm flex path, ~4% PETG snap strain)
//   - Proven 21.15 mm top catch peak & ramped bottom hook + Y = 10.10 mm positive rear stops
//     forming 2.00 mm double-sided capture grooves around U12's 1.6 mm steel catch bars
//   - Slot-inset top tooth & bottom hook (45-deg bed chamfers) clearing U12 steel side borders
//   - 45-deg asymmetrical rear release lever (short at Z = 0, full 20.60 mm paddle on open right bay)
//   - 5.85 mm 4-node multi-branch triangulated Warren truss (3 rounded cells, 2.60 mm 4-perimeter struts)
//   - 3.25 mm flush mini top platform (28.0 mm) + 3.25 mm rear-flange hook capturing U12's 11 mm shelf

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
ks_catch_h = 19.85;      // Proven keystone upper catch height above ks_bot_z (elitedesk_1u_rack.scad)
catch_bar_y0 = 8.35;
catch_bar_y1 = 9.95;     // 1.6 mm steel catch bar (Y = 8.35..9.95 mm)

/* [Keystone Clip & 0.6 mm Nozzle PETG Tuning (mm)] */
bw = 14.55;              // Proven keystone_blank() width (elitedesk_1u_rack.scad)
bh = 16.05;              // Flush front nose height
wall_t = 2.60;           // 4x 0.65 mm perimeters (truss & cored nose walls)
hinge_t = 1.95;          // 3x 0.65 mm solid perimeters throughout the entire J-hinge & lever neck
latch_peak_h = 21.15;    // Proven keystone_blank() & measured factory blank (~21.1 mm) catch peak
latch_neck_top = 19.30;  // Clears U12's y = 19.725 mm upper catch bar by 0.425 mm
latch_neck_bot = latch_neck_top - hinge_t; // 17.35 mm (exact 1.95 mm = 3 perimeters)
latch_slot_floor = 14.35;// 3.00 mm internal travel (>2x the 1.43 mm needed to snap/release)
j_slot_bot = 12.20;      // Front J-relief depth (~10 mm total flex path at 1.95 mm thickness)
slot_inset = 1.75;       // Clears steel side borders of U12 stamped slots
rear_stop_y = 10.10;     // Positive rear stop against back edge of U12's 9.95 mm catch bars

/* [Platform, Flange Hook & Multi-Branch Truss (mm)] */
plat_d = 28.0;           // Compact mini flush platform matching tightened truss arc
plat_t = 3.25;           // 5x 0.65 mm perimeters
jaw_gap = 1.80;          // Slip fit over U12's ~1.6 mm top steel flange
jaw_t = 3.25;            // 5x 0.65 mm perimeters
jaw_y0 = 8.5;            // Rear-flange hook start (clears 12-deg tilt-in)
jaw_y1 = 14.2;           // Compact hook block
truss_w = 5.85;          // 9x 0.65 mm solid truss on bed side (leaves 8.70 mm open right bay)
lever_base_y = 11.40;    // Lever end at Z = 0 (includes 1.3 mm rear stop; reaches 17.25 at Z = 5.85)
lever_end_y = 20.60;     // Extended thumb paddle tip on open right side (Z = 9.2..14.55)

/* [Hidden] */
$fn = $preview ? 36 : 64;

ks_top_z = panel_h - ks_top_drop;
ks_bot_z = ks_top_z - ks_h_front;
ks_catch_top_z = ks_bot_z + ks_catch_h;
ks_zc = (ks_top_z + ks_bot_z) / 2;
z0 = ks_zc - bh / 2;
panel_top_rel = panel_h - z0;            // 29.175 mm from nose bottom to U12 top surface
flange_bot = panel_top_rel - jaw_gap;    // 27.375 mm
jaw_bot = flange_bot - jaw_t;            // 24.125 mm

module round_window_2d(r = 0.80) {
    offset(r = r) offset(delta = -r) children();
}

// 1. Closed 4-wall cored keystone front box + uniform 1.95 mm (3-perimeter) J-hinge + bottom rear stop
module keystone_cored_base_2d() {
    ramp_dy = hinge_t / cos(atan2(latch_neck_top - bh, 8.10 - 2.20)); // 2.226 mm

    difference() {
        polygon([
            [ 0.00,  0.00],
            [rear_stop_y, 0.00],
            // Bottom rear positive stop (traps U12's 8.35..9.95 mm bottom catch bar in 2.00 mm groove)
            [rear_stop_y, -1.65],
            [rear_stop_y + 1.80, -1.65],
            [rear_stop_y + 2.30,  0.15],
            [rear_stop_y + 2.30,  wall_t],
            [10.20,  wall_t],
            [10.20, latch_neck_top],
            [ 8.10, latch_neck_top],
            [ 2.20, bh],
            [ 0.00, bh]
        ]);

        // Smooth wide J-slot keeping exact >= 1.95 mm (3 perimeters) along the entire hinge & arm
        round_window_2d(0.75)
            polygon([
                [hinge_t, j_slot_bot],
                [ 4.60,   j_slot_bot],
                [ 7.60,   latch_slot_floor],
                [11.40,   latch_slot_floor],
                [11.40,   latch_neck_bot],
                [ 8.10,   latch_neck_top - ramp_dy],
                [ 2.20,   bh - ramp_dy],
                [hinge_t, bh - ramp_dy]
            ]);

        // Closed 4-wall cored pocket (2.60 mm = 4 perimeters on all 4 sides, incl. diaphragm below J-slot)
        round_window_2d(0.85)
            translate([wall_t, wall_t])
                square([10.20 - 2 * wall_t, j_slot_bot - 2 * wall_t]);
    }
}

// 2. Slot-inset top catch tooth (peak 21.15 mm) & ramped bottom catch hook (-1.65 mm)
module keystone_inset_teeth() {
    tooth_h = latch_peak_h - latch_neck_top;
    active_w = bw - 2 * slot_inset;

    // Top catch tooth ramping cleanly from (2.20, 16.05) up to (8.10, 21.15)
    translate([0, 0, slot_inset])
    hull() {
        linear_extrude(height = 0.02)
            polygon([
                [2.20, bh],
                [8.10, latch_neck_top],
                [8.10, latch_neck_top - 0.10],
                [2.20, bh - 0.10]
            ]);
        translate([0, 0, tooth_h])
            linear_extrude(height = active_w - tooth_h)
                polygon([
                    [2.20, bh],
                    [8.10, latch_peak_h],
                    [8.10, latch_neck_top - 0.15],
                    [2.20, bh - 0.15]
                ]);
    }

    // Ramped bottom catch hook matching factory blank (45-deg lead-in 5.20..8.10 -> sharp drop at 8.10)
    chin_d = 1.65;
    translate([0, 0, slot_inset])
    hull() {
        linear_extrude(height = 0.02)
            translate([5.20, 0.00]) square([2.90, 0.05]);
        translate([0, 0, chin_d])
            linear_extrude(height = active_w - chin_d)
                polygon([
                    [5.20,  0.10],
                    [8.10,  0.10],
                    [8.10, -chin_d],
                    [6.85, -chin_d]
                ]);
    }
}

// 3. Asymmetrical 45-deg extended rear thumb lever with positive rear catch stop at Y = 10.10 mm
module asymmetrical_lever() {
    ramp_z = lever_end_y - lever_base_y; // 9.20 mm (exact 45 deg: dY/dZ = 1.0)
    hull() {
        linear_extrude(height = 0.02)
            polygon([
                [10.00,        latch_neck_bot],
                [lever_base_y, latch_neck_bot],
                [lever_base_y, 20.65],
                [rear_stop_y,  20.65],
                [rear_stop_y,  latch_neck_top],
                [10.00,        latch_neck_top]
            ]);
        translate([0, 0, ramp_z])
            linear_extrude(height = bw - ramp_z)
                polygon([
                    [10.00,       latch_neck_bot],
                    [lever_end_y, latch_neck_bot],
                    [lever_end_y, 20.20],
                    [lever_base_y, 20.20],
                    [lever_base_y, 20.65],
                    [rear_stop_y,  20.65],
                    [rear_stop_y,  latch_neck_top],
                    [10.00,       latch_neck_top]
                ]);
    }
    grip_z0 = 7.00;
    translate([0, 0, grip_z0])
    hull() {
        linear_extrude(height = 0.02)
            translate([17.60, 20.10]) square([0.45, 0.10]);
        translate([0, 0, ramp_z - grip_z0])
            linear_extrude(height = bw - ramp_z)
                polygon([
                    [17.60,       20.10],
                    [lever_end_y, 20.10],
                    [lever_end_y, 21.55],
                    [18.40,       21.55]
                ]);
    }
}

// 4. Unified 3-Window Multi-Branch Warren Truss Spine (Z = 0..5.85 mm)
module truss_envelope_2d() {
    inner_pts = bezier_curve([
        [10.10, latch_slot_floor],
        [17.80, 13.80],
        [21.40, 14.80],
        [21.60, 18.80],
        [21.40, 22.80],
        [17.80, jaw_bot + 0.05],
        [13.20, jaw_bot + 0.05]
    ], splinesteps = 36);
    outer_pts = bezier_curve([
        [11.80, 0.15],
        [21.40, 0.15],
        [28.00, 6.50],
        [28.40, 18.50],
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
                translate([15.0, 13.2]) circle(d = wall_t);
                translate([26.8,  8.5]) circle(d = wall_t);
            }
            // Diagonal Branch 2: Inner arch / flange-hook root -> upper-mid outer arc
            hull() {
                translate([18.8, 21.2]) circle(d = wall_t);
                translate([27.8, 23.0]) circle(d = wall_t);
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
            [flange_d+0.3, panel_top_rel + 0.10],
            [flange_d+0.3, flange_bot],
            [jaw_y0 + 0.4, flange_bot],
            [jaw_y0,       flange_bot - 0.4],
            [jaw_y0,       jaw_bot],
            [jaw_y1,       jaw_bot]
        ]);
    }

    linear_extrude(height = truss_w)
        multi_branch_truss_2d();
}

// Accurate ghost U12 steel panel cutout (top catch bar at true 19.85 mm height)
module ghost_u12_port1() {
    win_dx = (ks_w_front - bw) / 2;
    color([0.22, 0.24, 0.27])
    difference() {
        union() {
            translate([-win_dx - 1.0, 0, 0]) cube([bw + 17, steel_t, panel_h]);
            translate([-win_dx - 1.0, 0, panel_h - steel_t]) cube([bw + 17, flange_d, steel_t]);
            translate([-win_dx - 1.0, 0, 0]) cube([bw + 17, flange_d, steel_t]);
            translate([-win_dx, 0, ks_catch_top_z]) cube([ks_w_front, catch_bar_y1, steel_t]);
            translate([-win_dx, 0, ks_bot_z - steel_t]) cube([ks_w_front, catch_bar_y1, steel_t]);
        }
        translate([-win_dx, -1, ks_bot_z]) cube([ks_w_front, steel_t + 2, ks_h_front]);
        translate([1.75, 1.8, ks_catch_top_z - 0.5]) cube([bw - 3.50, catch_bar_y0 - 1.8, steel_t + 1.0]);
        translate([1.75, 1.8, ks_bot_z - steel_t - 0.5]) cube([bw - 3.50, catch_bar_y0 - 1.8, steel_t + 1.0]);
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
        translate([-14.0, -15.0, 0])
            keystone_test_coupon();
}
