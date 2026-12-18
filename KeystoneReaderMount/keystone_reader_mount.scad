// Flush 1-piece rear-clipping keystone cradle for UGREEN USB 3.0 SD/MicroSD Card Reader
// (B01EFPX9XA / 20250) mounted into Port 1 of the U12 1U 24-port keystone patch panel.
// Derived from the fit-verified KeystoneReaderMount/test_fit.scad coupon and tuned for
// support-free left-side-down FDM printing (0.6 mm PETG default or 0.4 mm HF option).
//
// Key features:
//   - Dead-flush Y = 0.00 mm front face; cradle sits cleanly above U12 (19.20 mm vs 50 mm headroom)
//   - Fit-verified U12 Port 1 clip (2.90 x 3.00 mm top pocket, 2.00 mm bottom groove,
//     1.50 mm J-hinge with rounded r = 1.40 mm thumb pad)
//   - Full-width 11 mm rear-flange anti-rocking clamp (clears Port 2 catch bar by 2.80 mm)
//   - 36.35 x 13.35 mm sideways slip bay (+0.35 mm fit), Y = 44.25 mm shoulder ledges,
//     Y = 50.75 mm rear collar wall, and shortened rounded 8.40 mm rear cable U-slot
//     (stops at X = 16.25 mm, reinforcing the left corner into a rigid box over Port 1)
//   - Single 0.65 mm top right-edge 45-deg snap detent + 0.45 mm ceiling friction preload rib

include <BOSL2/std.scad>
include <BOSL2/beziers.scad>
use <noyau/utils.scad>

/* [Render & Nozzle Selection] */
// "print" = left-side-down on Z = 0 ready to slice; "installed" = upright on U12 cutaway
part = "print"; // ["print", "installed"]
nozzle = 0.6;   // [0.6, 0.4]

/* [U12 Patch Panel Dimensions (mm)] */
panel_h = 44.0;
steel_t = 1.6;
flange_d = 11.0;
ks_top_drop = 13.0;
ks_h_front = 16.3;
ks_w_front = 14.9;
ks_catch_h = 19.85;
catch_bar_y0 = 8.35;
catch_bar_y1 = 9.95;

/* [Measured UGREEN USB 3.0 Reader (mm)] */
reader_w = 36.0;
reader_h = 13.0;
reader_body_d = 44.0;
reader_collar_d = 6.0;
reader_collar_w = 34.0;
reader_collar_h = 11.0;
reader_boot_d = 7.0;

/* [Nozzle-Matched Cradle Tuning (mm)] */
is_04 = (nozzle <= 0.45);
tol_xy = 0.35;
wall_t = is_04 ? 2.70 : 2.60;         // 6x 0.45 mm or 4x 0.65 mm perimeters
floor_t = is_04 ? 3.15 : 3.25;        // 7x 0.45 mm or 5x 0.65 mm perimeters
roof_t = is_04 ? 2.70 : 2.60;
left_wall_t = is_04 ? 2.70 : 2.60;
jaw_t = is_04 ? 3.15 : 3.25;
truss_w = 5.85;                       // 13x 0.45 mm = 9x 0.65 mm

detent_h = 0.65;                      // Gentle top right-edge snap detent (~0.30 mm flex)
detent_w = 1.40;                      // 0.65 mm 45-deg print ramp + 0.35 mm crest + 0.40 mm lead-in
preload_rib_h = 0.45;                 // 13.35 - 0.45 = 12.90 mm -> gentle 0.10 mm PETG preload

/* [Fit-Verified U12 Port 1 Keystone Clip (mm)] */
bw = 14.55;
bh = 16.05;
hinge_t = 1.50;
catch_front_y = 7.90;
rear_stop_y = 10.80;
bot_catch_front_y = 8.10;
bot_rear_stop_y = 10.10;
latch_peak_h = 21.60;
latch_neck_top = 18.60;
latch_rear_stop_h = 21.10;
latch_neck_bot = latch_neck_top - hinge_t;
latch_slot_floor = 13.65;
j_slot_bot = 11.60;
slot_inset = 1.50;

jaw_gap = 1.80;
jaw_y0 = 8.5;
jaw_y1 = 14.2;
truss_crown_y = 32.0;
lever_base_y = 12.40;
lever_end_y = 21.40;

$fn = 64;

/* [Derived Coordinates] */
ks_top_z = panel_h - ks_top_drop;
ks_bot_z = ks_top_z - ks_h_front;
ks_catch_top_z = ks_bot_z + ks_catch_h;
ks_zc = (ks_top_z + ks_bot_z) / 2;
z0 = ks_zc - bh / 2;
panel_top_rel = panel_h - z0;
flange_bot = panel_top_rel - jaw_gap;
jaw_bot = flange_bot - jaw_t;

slot_bot = panel_top_rel + floor_t;
slot_h = reader_h + tol_xy;
slot_top = slot_bot + slot_h;
cradle_top = slot_top + roof_t;

step_y = reader_body_d + 0.25;                 // 44.25 mm (registers front face dead-flush)
back_inner_y = step_y + reader_collar_d + 0.50; // 50.75 mm (clears 6.0 mm collar by 0.50 mm)
cradle_d = back_inner_y + wall_t;              // 53.35 mm (0.6) / 53.45 mm (0.4)
shoulder_ledge = 0.70;                         // 11.95 mm opening clears 11.0 mm collar cleanly
cable_slot_h = 8.40;                           // Clears Ø 7.0 mm strain relief on sideways slide-in
cable_slot_start_x = 16.25;                    // Stops U-slot 1.00 mm left of Ø 7.0 mm boot

bay_w = reader_w + tol_xy;                     // 36.35 mm (invariant across nozzles)
cradle_w = left_wall_t + bay_w + detent_w;     // 40.35 mm (0.6) / 40.45 mm (0.4)

module round_window_2d(r = 0.80) {
    offset(r = r) offset(delta = -r) children();
}

module keystone_cored_base_2d() {
    ramp_dy = hinge_t / cos(atan2(latch_neck_top - bh, catch_front_y - 2.20));
    difference() {
        polygon([
            [ 0.00,  0.00],
            [bot_rear_stop_y, 0.00],
            [bot_rear_stop_y, -1.85],
            [bot_rear_stop_y + 1.80, -1.85],
            [bot_rear_stop_y + 2.30,  0.15],
            [bot_rear_stop_y + 2.30,  wall_t],
            [10.20,  wall_t],
            [10.20, latch_slot_floor],
            [10.20, latch_neck_top],
            [catch_front_y, latch_neck_top],
            [ 2.20, bh],
            [ 0.00, bh]
        ]);
        round_window_2d(0.75)
            polygon([
                [hinge_t, j_slot_bot],
                [ 4.60,   j_slot_bot],
                [ 7.40,   latch_slot_floor],
                [11.40,   latch_slot_floor],
                [11.40,   latch_neck_bot],
                [catch_front_y, latch_neck_top - ramp_dy],
                [ 2.20,   bh - ramp_dy],
                [hinge_t, bh - ramp_dy]
            ]);
        round_window_2d(0.85)
            translate([wall_t, wall_t])
                square([10.20 - 2 * wall_t, j_slot_bot - 2 * wall_t]);
    }
}

module keystone_inset_teeth() {
    tooth_h = latch_peak_h - latch_neck_top;
    active_w = bw - 2 * slot_inset;

    translate([0, 0, slot_inset])
    hull() {
        linear_extrude(height = 0.02)
            polygon([
                [2.20, bh],
                [catch_front_y, latch_neck_top],
                [catch_front_y, latch_neck_top - 0.10],
                [2.20, bh - 0.10]
            ]);
        translate([0, 0, tooth_h])
            linear_extrude(height = active_w - tooth_h)
                polygon([
                    [2.20, bh],
                    [catch_front_y, latch_peak_h],
                    [catch_front_y, latch_neck_top - 0.15],
                    [2.20, bh - 0.15]
                ]);
    }

    chin_d = 1.85;
    translate([0, 0, slot_inset])
    hull() {
        linear_extrude(height = 0.02)
            translate([5.00, 0.00]) square([bot_catch_front_y - 5.00, 0.05]);
        translate([0, 0, chin_d])
            linear_extrude(height = active_w - chin_d)
                polygon([
                    [5.00,               0.10],
                    [bot_catch_front_y,  0.10],
                    [bot_catch_front_y, -chin_d],
                    [6.85,              -chin_d]
                ]);
    }
}

module asymmetrical_lever() {
    ramp_z = lever_end_y - lever_base_y;

    hull() {
        linear_extrude(height = 0.02)
            translate([10.00, latch_neck_bot])
                square([lever_base_y - 10.00, hinge_t]);
        translate([0, 0, ramp_z])
            linear_extrude(height = bw - ramp_z)
                translate([10.00, latch_neck_bot])
                    square([lever_end_y - 10.00, hinge_t]);
    }

    linear_extrude(height = bw)
        translate([rear_stop_y, latch_neck_top - 0.10])
            square([lever_base_y - rear_stop_y, latch_rear_stop_h - latch_neck_top + 0.10]);

    hull() {
        linear_extrude(height = 0.02)
            translate([lever_base_y - 0.40, latch_neck_top - 0.10])
                square([0.40, 1.40]);
        translate([0, 0, ramp_z])
            linear_extrude(height = bw - ramp_z)
                hull() {
                    translate([lever_base_y - 0.40, latch_neck_top - 0.10])
                        square([0.40, 1.40]);
                    translate([lever_end_y - 1.40, latch_neck_top + 1.10])
                        circle(r = 1.40);
                }
    }
}

module truss_envelope_2d() {
    inner_pts = bezier_curve([
        [10.10, latch_slot_floor],
        [18.80, 13.20],
        [22.40, 14.40],
        [22.60, 18.40],
        [22.40, 22.40],
        [18.20, jaw_bot + 0.05],
        [13.20, jaw_bot + 0.05]
    ], splinesteps = 36);
    outer_pts = bezier_curve([
        [11.80, 0.15],
        [22.80, 0.15],
        [30.50, 6.50],
        [31.80, 18.50],
        [truss_crown_y, panel_top_rel + 0.05]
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
            hull() {
                translate([15.5, 12.6]) circle(d = wall_t);
                translate([28.8,  8.5]) circle(d = wall_t);
            }
            hull() {
                translate([19.4, 21.0]) circle(d = wall_t);
                translate([31.0, 23.0]) circle(d = wall_t);
            }
        }
    }
}

module cradle_profile_2d() {
    slot_mid = (slot_bot + slot_top) / 2;
    cable_bot = slot_mid - cable_slot_h / 2;
    cable_top = slot_mid + cable_slot_h / 2;

    // Full-width 11 mm rear-flange anti-rocking hook (clamps full width of U12's top flange)
    polygon([
        [jaw_y1,       panel_top_rel + 0.10],
        [flange_d+0.3, panel_top_rel + 0.10],
        [flange_d+0.3, flange_bot],
        [jaw_y0 + 0.4, flange_bot],
        [jaw_y0,       flange_bot - 0.4],
        [jaw_y0,       jaw_bot],
        [jaw_y1,       jaw_bot]
    ]);

    // Floor + bottom rear shoulder stop + lower rear wall below cable slot
    polygon([
        [0.00,         panel_top_rel],
        [cradle_d,     panel_top_rel],
        [cradle_d,     cable_bot],
        [back_inner_y, cable_bot],
        [back_inner_y, slot_bot + shoulder_ledge],
        [step_y,       slot_bot + shoulder_ledge],
        [step_y,       slot_bot],
        [0.00,         slot_bot]
    ]);

    // Ceiling + top rear shoulder stop + upper rear wall above cable slot
    polygon([
        [0.00,         slot_top],
        [step_y,       slot_top],
        [step_y,       slot_top - shoulder_ledge],
        [back_inner_y, slot_top - shoulder_ledge],
        [back_inner_y, cable_top],
        [cradle_d,     cable_top],
        [cradle_d,     cradle_top],
        [0.00,         cradle_top]
    ]);
}

module cradle_left_wall_2d() {
    polygon([
        [0.00,     panel_top_rel],
        [cradle_d, panel_top_rel],
        [cradle_d, cradle_top],
        [0.00,     cradle_top]
    ]);
}

module rear_wall_reinforcement() {
    slot_mid = (slot_bot + slot_top) / 2;
    cable_r = cable_slot_h / 2;
    u_center_z = cable_slot_start_x + cable_r;
    difference() {
        translate([back_inner_y, slot_mid - cable_r - 0.15, 0])
            cube([wall_t, cable_slot_h + 0.30, u_center_z]);
        translate([back_inner_y - 0.5, slot_mid, u_center_z])
            rotate([0, 90, 0])
                cylinder(r = cable_r, h = wall_t + 1.0);
    }
}

// Single gentle top right-edge snap detent: 45-deg bottom print ramp + crest + 45-deg top lead-in
module right_retention_detent() {
    z0_d = left_wall_t + bay_w;
    crest_len = detent_w - detent_h - 0.40;
    translate([0, 0, z0_d]) {
        hull() {
            linear_extrude(height = 0.02)
                translate([6.0, slot_top - 0.02]) square([16.0, 0.12]);
            translate([0, 0, detent_h])
                linear_extrude(height = crest_len)
                    translate([6.0, slot_top - detent_h]) square([16.0, detent_h + 0.10]);
        }
        hull() {
            translate([0, 0, detent_h + crest_len - 0.02])
                linear_extrude(height = 0.02)
                    translate([6.0, slot_top - detent_h]) square([16.0, detent_h + 0.10]);
            translate([0, 0, detent_w - 0.02])
                linear_extrude(height = 0.02)
                    translate([6.0, slot_top - 0.25]) square([16.0, 0.35]);
        }
    }
}

// Gentle 0.45 mm ceiling friction preload rib (13.35 - 0.45 = 12.90 mm -> 0.10 mm PETG preload).
// Starts directly off the solid left end wall (0-deg overhang) with 45-deg right taper.
module ceiling_friction_rib() {
    rib_len = bay_w - 2.50;
    translate([0, 0, left_wall_t - 0.10])
    union() {
        linear_extrude(height = rib_len - preload_rib_h)
            intersection() {
                translate([17.0, slot_top - preload_rib_h - 0.10]) square([12.0, preload_rib_h + 0.20]);
                hull() {
                    translate([18.0, slot_top]) square([10.0, 0.10]);
                    translate([23.0, slot_top]) circle(r = preload_rib_h);
                }
            }
        translate([0, 0, rib_len - preload_rib_h - 0.02])
        hull() {
            linear_extrude(height = 0.02)
                intersection() {
                    translate([17.0, slot_top - preload_rib_h - 0.10]) square([12.0, preload_rib_h + 0.20]);
                    hull() {
                        translate([18.0, slot_top]) square([10.0, 0.10]);
                        translate([23.0, slot_top]) circle(r = preload_rib_h);
                    }
                }
            translate([0, 0, preload_rib_h])
                linear_extrude(height = 0.02)
                    translate([18.0, slot_top - 0.02]) square([10.0, 0.12]);
        }
    }
}

module keystone_reader_mount() {
    union() {
        linear_extrude(height = bw) keystone_cored_base_2d();
        keystone_inset_teeth();
        asymmetrical_lever();
        linear_extrude(height = truss_w) multi_branch_truss_2d();
        linear_extrude(height = cradle_w) cradle_profile_2d();
        linear_extrude(height = left_wall_t) cradle_left_wall_2d();
        rear_wall_reinforcement();
        right_retention_detent();
        ceiling_friction_rib();
    }
}

module ghost_ugreen_reader() {
    rx = left_wall_t + 0.15;
    rz = panel_h + floor_t;
    color([0.14, 0.15, 0.17]) {
        translate([rx, 0.0, rz]) cube([reader_w, reader_body_d, reader_h]);
        translate([rx + (reader_w - reader_collar_w)/2, reader_body_d, rz + (reader_h - reader_collar_h)/2])
            cube([reader_collar_w, reader_collar_d, reader_collar_h]);
        translate([rx + reader_w/2, reader_body_d + reader_collar_d, rz + reader_h/2])
            rotate([-90, 0, 0]) {
                cylinder(d = reader_boot_d, h = 6.0);
                translate([0, 0, 6.0]) cylinder(d = 4.5, h = 22.0);
            }
    }
    color([0.65, 0.68, 0.72]) {
        translate([rx + 12.0, -0.10, rz + 8.5]) cube([12.0, 0.25, 1.8]);
        translate([rx + 6.0,  -0.10, rz + 3.0]) cube([24.0, 0.25, 2.6]);
    }
}

module ghost_u12_panel() {
    win_dx = (ks_w_front - bw) / 2;
    color([0.24, 0.26, 0.29])
    difference() {
        union() {
            translate([-7.0, 0, 0]) cube([56.0, steel_t, panel_h]);
            translate([-7.0, 0, panel_h - steel_t]) cube([56.0, flange_d, steel_t]);
            translate([-7.0, 0, 0]) cube([56.0, flange_d, steel_t]);
            for (px = [0, 19.5]) {
                translate([px - win_dx, 0, ks_catch_top_z]) cube([ks_w_front, catch_bar_y1, steel_t]);
                translate([px - win_dx, 0, ks_bot_z - steel_t]) cube([ks_w_front, catch_bar_y1, steel_t]);
            }
        }
        for (px = [0, 19.5]) {
            translate([px - win_dx, -1, ks_bot_z]) cube([ks_w_front, steel_t + 2, ks_h_front]);
            translate([px + 1.75, 1.8, ks_catch_top_z - 0.5]) cube([bw - 3.50, catch_bar_y0 - 1.8, steel_t + 1.0]);
            translate([px + 1.75, 1.8, ks_bot_z - steel_t - 0.5]) cube([bw - 3.50, catch_bar_y0 - 1.8, steel_t + 1.0]);
        }
    }
}

if (part == "installed") {
    ghost_u12_panel();
    ghost_ugreen_reader();
    orange()
        translate([0, 0, z0])
            rotate([90, 0, 90])
                keystone_reader_mount();
} else {
    orange()
        translate([-cradle_d/2, -24.0, 0])
            keystone_reader_mount();
}
