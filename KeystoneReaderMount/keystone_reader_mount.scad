// Smoothed Alien Xeno-Claw 2-piece rear-clipping keystone exoskeleton for the
// UGREEN USB 3.0 SD/MicroSD Card Reader (B01EFPX9XA / 20250) mounted dead-flush
// (Y = 0.00 mm) into Port 1 of the U12 1U 24-port keystone patch panel.
//
// Features (100% support-free, zero overhangs > 45 deg, single print plate on Z = 0):
//   - Fit-verified U12 Port 1 clip (2.90 x 3.00 mm top catch pocket, 2.00 mm bottom
//     groove, 1.50 mm J-hinge with rounded r = 1.40 mm thumb pad)
//   - Unified smooth dorsal Bézier crest with R = 3.2 mm concave bone-web fillets
//     across the front halo, left cheek tendons, and diagonal sweeping dorsal/ventral fins
//   - Flared 3-cell keystone truss root + twin curved U12 flange talons (<= 40 deg arch)
//   - G1 tangent-continuous front brow arch & tucked rear cliff-hook talons
//   - Flat-printing C^inf shark-fin locking mandible (28.37 x 15.89 x 4.85 mm, 0 deg
//     overhang) sliding into 45 deg top/bottom dovetails (0.20 -> 0.08 mm snug taper)

include <BOSL2/std.scad>
include <BOSL2/beziers.scad>
use <noyau/utils.scad>

/* [Render & Nozzle Selection] */
// "plate" = both pieces flat on Z = 0 ready to slice
part = "plate"; // ["plate", "main", "cap", "installed", "exploded"]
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

/* [Nozzle-Matched Exoskeleton Tuning (mm)] */
is_04 = (nozzle <= 0.45);
tol_xy = 0.35;
wall_t = is_04 ? 2.25 : 2.15;
clip_wall_t = is_04 ? 2.70 : 2.60;
floor_t = is_04 ? 3.15 : 3.25;
roof_t = is_04 ? 3.15 : 3.25;
left_wall_t = is_04 ? 2.25 : 2.15;
jaw_t = is_04 ? 3.15 : 3.25;
truss_w = 5.85;
preload_rib_h = 0.45;

/* [Compact Front-Halo Sliding Dovetail Locking Mandible (mm)] */
halo_d = 16.50;
cap_d = 30.00;
dt_d = 1.35;
dt_throat = 2.40;
dt_lip_w = is_04 ? 1.35 : 1.30;
dt_clear = 0.20;
dt_snug = 0.08;
dt_tip_trim = 0.55;
dt_front_stop = 2.00;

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
truss_crown_y = 37.0;
lever_base_y = 12.40;
lever_end_y = 21.40;

$fn = 80;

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
slot_mid = (slot_bot + slot_top) / 2;

step_y = reader_body_d + 0.25;         // 44.25 mm (captures 44.0 mm body cliff)
claw_rear_y = step_y + 2.60;           // 46.85 mm (rear claw hook tip)
shoulder_ledge = 0.85;

bay_w = reader_w + tol_xy;             // 36.35 mm (invariant across nozzles)
z_bay_end = left_wall_t + bay_w;       // 38.50 mm (0.6) / 38.60 mm (0.4)
cradle_w = z_bay_end + dt_throat + dt_d + dt_lip_w; // 43.55 mm (0.6) / 43.70 mm (0.4)

module round_window_2d(r = 0.80) {
    offset(r = r) offset(delta = -r) children();
}

module concave_fillet_2d(r = 3.2) {
    offset(r = -r) offset(delta = r) children();
}

// Unified smooth dorsal silhouette used across left cheek, diagonal fin, halo, and dovetail rail
function dorsal_outer_pts() = bezier_curve([
    [0.00,        cradle_top],
    [12.0,        cradle_top + 1.40],
    [28.0,        cradle_top + 1.20],
    [41.5,        cradle_top + 0.10],
    [claw_rear_y, slot_top + 1.60]
], splinesteps = 48);

module keystone_cored_base_2d() {
    ramp_dy = hinge_t / cos(atan2(latch_neck_top - bh, catch_front_y - 2.20));
    difference() {
        polygon([
            [ 0.00,  0.00],
            [bot_rear_stop_y, 0.00],
            [bot_rear_stop_y, -1.85],
            [bot_rear_stop_y + 1.80, -1.85],
            [bot_rear_stop_y + 2.30,  0.15],
            [bot_rear_stop_y + 2.30,  clip_wall_t],
            [10.20,  clip_wall_t],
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
            translate([clip_wall_t, clip_wall_t])
                square([10.20 - 2 * clip_wall_t, j_slot_bot - 2 * clip_wall_t]);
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

// Smooth flared root where the 3-cell keystone truss merges organically into the floor/ventral rib
module truss_envelope_2d() {
    inner_pts = bezier_curve([
        [10.10, latch_slot_floor],
        [18.80, 13.20],
        [22.40, 14.40],
        [22.60, 18.40],
        [22.40, 22.40],
        [19.20, jaw_bot + 0.05],
        [13.60, jaw_bot + 0.05]
    ], splinesteps = 48);
    outer_pts = bezier_curve([
        [11.80, 0.15],
        [23.20, 0.15],
        [30.20, 6.20],
        [31.80, 17.50],
        [32.60, panel_top_rel - 3.60],
        [truss_crown_y, panel_top_rel + 0.10]
    ], splinesteps = 48);
    polygon(concat(
        [[10.10, 0.15]],
        outer_pts,
        [[13.60, panel_top_rel + 0.10]],
        reverse(inner_pts),
        [[10.10, latch_slot_floor]]
    ));
}

module multi_branch_truss_2d() {
    difference() {
        truss_envelope_2d();
        round_window_2d(0.95)
        difference() {
            offset(delta = -clip_wall_t) truss_envelope_2d();
            hull() {
                translate([15.5, 12.6]) circle(d = clip_wall_t);
                translate([28.8,  8.5]) circle(d = clip_wall_t);
            }
            hull() {
                translate([19.4, 21.0]) circle(d = clip_wall_t);
                translate([31.6, 22.4]) circle(d = clip_wall_t);
            }
        }
    }
}

// Smooth curved 11 mm U12 rear-flange gripping talon sweeping tangentially up into panel_top_rel
module flange_talon_2d() {
    rear_sweep = bezier_curve([
        [jaw_y1 - 0.6, jaw_bot],
        [jaw_y1 + 0.8, jaw_bot + 0.25],
        [15.8,         panel_top_rel - 2.6],
        [17.5,         panel_top_rel + 0.15]
    ], splinesteps = 36);
    front_hook = bezier_curve([
        [jaw_y0,       flange_bot - 0.4],
        [jaw_y0,       jaw_bot + 0.9],
        [jaw_y0 + 1.0, jaw_bot],
        [jaw_y1 - 0.6, jaw_bot]
    ], splinesteps = 24);
    polygon(concat(
        [
            [flange_d + 0.3, panel_top_rel + 0.15],
            [flange_d + 0.3, flange_bot],
            [jaw_y0 + 0.4,   flange_bot]
        ],
        front_hook,
        rear_sweep
    ));
}

// Sculpted alien left cheek & rear pincer claw (Z_bed = 0..left_wall_t, flat on Z = 0)
module left_alien_claw_2d() {
    rear_hook = bezier_curve([
        [claw_rear_y,       slot_top + 1.60],
        [claw_rear_y + 1.2, slot_mid + 2.5],
        [claw_rear_y + 1.2, slot_mid - 2.5],
        [claw_rear_y,       slot_bot + 0.20]
    ], splinesteps = 24);
    bot_outer = bezier_curve([
        [claw_rear_y, slot_bot + 0.20],
        [42.0,        panel_top_rel + 0.10],
        [28.0,        panel_top_rel - 0.25],
        [14.0,        panel_top_rel],
        [0.00,        panel_top_rel]
    ], splinesteps = 48);

    difference() {
        polygon(concat(dorsal_outer_pts(), rear_hook, bot_outer));
        round_window_2d(2.6)
            polygon([
                [ 4.2, slot_bot + 0.9],
                [22.5, slot_bot + 0.4],
                [40.2, slot_bot + 1.8],
                [38.5, slot_top - 1.6],
                [21.0, slot_top - 0.3],
                [ 4.2, slot_top - 0.8]
            ]);
    }
}

// Unified dorsal 2D planform with R = 3.2 mm concave bone-web fillets
module dorsal_plan_2d() {
    rib_lead = bezier_curve([
        [step_y - 3.0,  left_wall_t - 0.1],
        [36.5,          14.0],
        [24.0,          26.5],
        [halo_d - 5.5,  z_bay_end + 0.2]
    ], splinesteps = 48);
    rib_trail = bezier_curve([
        [halo_d,        z_bay_end + 0.2],
        [29.5,          29.0],
        [43.2,          17.2],
        [claw_rear_y,   12.6],
        [claw_rear_y,   left_wall_t - 0.1]
    ], splinesteps = 48);

    intersection() {
        square([claw_rear_y + 1.0, cradle_w]);
        concave_fillet_2d(3.2)
            union() {
                square([halo_d, cradle_w]);
                square([claw_rear_y, left_wall_t + 0.3]);
                polygon(concat(rib_lead, rib_trail));
            }
    }
}

// Unified ventral 2D planform with R = 3.2 mm concave bone-web fillets
module ventral_plan_2d() {
    rib_lead = bezier_curve([
        [step_y - 3.5,  left_wall_t - 0.1],
        [35.0,          13.5],
        [22.5,          26.0],
        [halo_d - 5.5,  z_bay_end + 0.2]
    ], splinesteps = 48);
    rib_trail = bezier_curve([
        [halo_d,        z_bay_end + 0.2],
        [28.5,          28.5],
        [42.8,          16.8],
        [claw_rear_y,   12.4],
        [claw_rear_y,   left_wall_t - 0.1]
    ], splinesteps = 48);

    intersection() {
        square([claw_rear_y + 1.0, cradle_w]);
        concave_fillet_2d(3.2)
            union() {
                square([halo_d, cradle_w]);
                square([claw_rear_y, left_wall_t + 0.3]);
                polygon(concat(rib_lead, rib_trail));
            }
    }
}

module unified_dorsal_shell() {
    intersection() {
        translate([0, cradle_top + 4.0, 0])
        rotate([90, 0, 0])
        linear_extrude(height = roof_t + 4.2)
            dorsal_plan_2d();

        linear_extrude(height = cradle_w + 0.5)
            polygon(concat(
                dorsal_outer_pts(),
                [[claw_rear_y, slot_top - 0.1], [0.00, slot_top - 0.1]]
            ));
    }
}

module unified_ventral_shell() {
    translate([0, slot_bot, 0])
    rotate([90, 0, 0])
    linear_extrude(height = floor_t)
        ventral_plan_2d();
}

// Rear cliff-hook talons tucked smoothly inside the dorsal/ventral curved fins
module rear_cliff_claws() {
    translate([0, slot_top + 0.20, 0])
    rotate([90, 0, 0])
    linear_extrude(height = shoulder_ledge + 0.20)
        round_window_2d(0.75)
        polygon([
            [step_y,            left_wall_t - 0.5],
            [claw_rear_y - 0.6, left_wall_t - 0.5],
            [claw_rear_y - 0.6, 11.2],
            [step_y,            13.0]
        ]);

    translate([0, slot_bot + shoulder_ledge, 0])
    rotate([90, 0, 0])
    linear_extrude(height = shoulder_ledge + 0.20)
        round_window_2d(0.75)
        polygon([
            [step_y,            left_wall_t - 0.5],
            [claw_rear_y - 0.6, left_wall_t - 0.5],
            [claw_rear_y - 0.6, 11.2],
            [step_y,            13.0]
        ]);

    translate([step_y, slot_bot - 0.20, 0])
        cube([claw_rear_y - step_y, slot_h + 0.40, left_wall_t + 0.9]);
}

module front_halo_preload() {
    rib_len = bay_w - 2.50;
    translate([0, 0, left_wall_t - 0.10])
    union() {
        linear_extrude(height = rib_len - preload_rib_h)
            intersection() {
                translate([6.0, slot_top - preload_rib_h - 0.10]) square([6.6, preload_rib_h + 0.20]);
                hull() {
                    translate([6.8, slot_top]) square([5.0, 0.10]);
                    translate([9.3, slot_top]) circle(r = preload_rib_h);
                }
            }
        translate([0, 0, rib_len - preload_rib_h - 0.02])
        hull() {
            linear_extrude(height = 0.02)
                intersection() {
                    translate([6.0, slot_top - preload_rib_h - 0.10]) square([6.6, preload_rib_h + 0.20]);
                    hull() {
                        translate([6.8, slot_top]) square([5.0, 0.10]);
                        translate([9.3, slot_top]) circle(r = preload_rib_h);
                    }
                }
            translate([0, 0, preload_rib_h])
                linear_extrude(height = 0.02)
                    translate([6.8, slot_top - 0.02]) square([5.0, 0.12]);
        }
    }
}

module dovetail_grooves_cut() {
    x_len = halo_d - dt_front_stop + 1.0;
    translate([dt_front_stop, 0, 0])
    rotate([90, 0, 90])
    linear_extrude(height = x_len) {
        polygon([
            [slot_top - 0.20, z_bay_end],
            [slot_top + dt_d, z_bay_end],
            [slot_top + dt_d, z_bay_end + dt_throat + dt_d],
            [slot_top - 0.20, z_bay_end + dt_throat - 0.20]
        ]);
        polygon([
            [slot_bot + 0.20, z_bay_end],
            [slot_bot + 0.20, z_bay_end + dt_throat - 0.20],
            [slot_bot - dt_d, z_bay_end + dt_throat + dt_d],
            [slot_bot - dt_d, z_bay_end]
        ]);
    }
}

// G1 tangent-continuous front brow arch + support-free <= 40 deg gothic-parabolic flange talon arch
module front_brow_and_flange_sculpt() {
    z_b0 = left_wall_t + 2.0;
    z_b1 = z_bay_end - 2.0;
    brow_curve = bezier_curve([
        [0.00, z_b0],
        [0.00, z_b0 + 5.5],
        [3.00, z_b0 + 11.5],
        [3.00, z_b1 - 11.5],
        [0.00, z_b1 - 5.5],
        [0.00, z_b1]
    ], splinesteps = 48);

    translate([0, cradle_top + 4.0, 0])
    rotate([90, 0, 0])
    linear_extrude(height = roof_t + 5.5)
        polygon(concat(
            [[-1.0, z_b0]],
            brow_curve,
            [[-1.0, z_b1]]
        ));

    xc_f = (jaw_y0 + 17.0) / 2;
    flange_arch_left = bezier_curve([
        [jaw_y0 - 0.5, 19.5],
        [jaw_y0 - 0.5, 25.0],
        [xc_f - 2.2,   28.6],
        [xc_f,         30.8]
    ], splinesteps = 28);
    flange_arch_right = bezier_curve([
        [xc_f,         30.8],
        [xc_f + 2.2,   28.6],
        [17.5,         25.0],
        [17.5,         19.5]
    ], splinesteps = 28);
    flange_arch_bot = bezier_curve([
        [17.5,         19.5],
        [17.5,         16.5],
        [jaw_y0 - 0.5, 16.5],
        [jaw_y0 - 0.5, 19.5]
    ], splinesteps = 24);

    translate([0, jaw_bot - 1.0, 0])
    rotate([90, 0, 0])
    linear_extrude(height = jaw_t + 2.5)
        polygon(concat(flange_arch_left, flange_arch_right, flange_arch_bot));
}

module keystone_reader_mount_main() {
    difference() {
        union() {
            linear_extrude(height = bw) keystone_cored_base_2d();
            keystone_inset_teeth();
            asymmetrical_lever();
            linear_extrude(height = truss_w) multi_branch_truss_2d();
            linear_extrude(height = cradle_w) flange_talon_2d();
            linear_extrude(height = left_wall_t) left_alien_claw_2d();
            unified_dorsal_shell();
            unified_ventral_shell();
            rear_cliff_claws();
            front_halo_preload();
        }
        dovetail_grooves_cut();
        front_brow_and_flange_sculpt();
    }
}

module cap_dovetail_profile_2d(clr) {
    z_in = z_bay_end + dt_clear;
    z_th = z_bay_end + dt_throat - clr;
    z_hk = z_bay_end + dt_throat + dt_d - clr - dt_tip_trim;
    dt_h = dt_d - clr;
    y_bot = slot_bot + 0.15;
    y_top = slot_top - 0.15;
    y_top_flank = slot_top + (z_hk - z_th);
    y_bot_flank = slot_bot - (z_hk - z_th);
    union() {
        polygon([
            [y_top - 0.20,    z_in],
            [slot_top + dt_h, z_in],
            [slot_top + dt_h, z_hk],
            [y_top_flank,     z_hk],
            [y_top - 0.20,    z_th - (slot_top - y_top + 0.20)]
        ]);
        polygon([
            [y_bot + 0.20,    z_in],
            [y_bot + 0.20,    z_th - (y_bot - slot_bot + 0.20)],
            [y_bot_flank,     z_hk],
            [slot_bot - dt_h, z_hk],
            [slot_bot - dt_h, z_in]
        ]);
    }
}

// Piece 2: Flat-printing C^inf shark-fin locking mandible (0 deg overhang on bed)
module right_end_cap_in_mount_coords() {
    z_in = z_bay_end + dt_clear;
    z_out = cradle_w;
    y_bot = slot_bot + 0.15;
    y_top = slot_top - 0.15;
    x_dt0 = dt_front_stop + 0.15;
    x_taper = x_dt0 + 5.0;

    fin_pts = bezier_curve([
        [halo_d, y_top],
        [21.5,   y_top],
        [28.5,   slot_mid + 4.8],
        [cap_d,  slot_mid + 1.6],
        [cap_d,  slot_mid - 1.6],
        [28.5,   slot_mid - 4.8],
        [21.5,   y_bot],
        [halo_d, y_bot]
    ], splinesteps = 64);

    gill_pts = bezier_curve([
        [ 5.4, y_bot + 2.8],
        [10.0, y_bot + 2.2],
        [19.2, y_bot + 2.6],
        [22.8, slot_mid],
        [19.2, y_top - 2.6],
        [10.0, y_top - 2.2],
        [ 5.4, y_top - 2.8]
    ], splinesteps = 48);

    difference() {
        union() {
            translate([0, 0, z_in])
            linear_extrude(height = z_out - z_in)
                polygon(concat(
                    [[0.00, y_bot], [0.00, y_top]],
                    fin_pts
                ));

            translate([x_taper, 0, 0])
            rotate([90, 0, 90])
            linear_extrude(height = halo_d - x_taper)
                cap_dovetail_profile_2d(dt_clear);

            hull() {
                translate([x_dt0, 0, 0])
                rotate([90, 0, 90])
                linear_extrude(height = 0.02)
                    cap_dovetail_profile_2d(dt_snug);
                translate([x_taper, 0, 0])
                rotate([90, 0, 90])
                linear_extrude(height = 0.02)
                    cap_dovetail_profile_2d(dt_clear);
            }
        }
        translate([0, 0, z_in - 1.0])
        linear_extrude(height = (z_out - z_in) + 2.0)
            round_window_2d(1.6)
                polygon(gill_pts);
    }
}

module right_end_cap_print() {
    translate([-cap_d/2, -slot_mid, -(z_bay_end + dt_clear)])
        right_end_cap_in_mount_coords();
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
                translate([0, 0, 6.0]) cylinder(d = 4.5, h = 24.0);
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
            translate([-7.0, 0, 0]) cube([60.0, steel_t, panel_h - 0.05]);
            translate([-7.0, 0, panel_h - steel_t - 0.05]) cube([60.0, flange_d, steel_t]);
            translate([-7.0, 0, 0]) cube([60.0, flange_d, steel_t]);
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

if (part == "plate") {
    orange() translate([-claw_rear_y/2, -14.0, 0]) keystone_reader_mount_main();
    color([0.20, 0.65, 0.90]) translate([0, -28.0, 0]) right_end_cap_print();
} else if (part == "main") {
    orange() translate([-claw_rear_y/2, -14.0, 0]) keystone_reader_mount_main();
} else if (part == "cap") {
    color([0.20, 0.65, 0.90]) right_end_cap_print();
} else if (part == "installed") {
    ghost_u12_panel();
    ghost_ugreen_reader();
    orange() translate([0, 0, z0]) rotate([90, 0, 90]) keystone_reader_mount_main();
    color([0.20, 0.65, 0.90]) translate([0, 0, z0]) rotate([90, 0, 90]) right_end_cap_in_mount_coords();
} else if (part == "exploded") {
    ghost_u12_panel();
    ghost_ugreen_reader();
    orange() translate([0, 0, z0]) rotate([90, 0, 90]) keystone_reader_mount_main();
    color([0.20, 0.65, 0.90]) translate([0, 20.0, z0]) rotate([90, 0, 90]) right_end_cap_in_mount_coords();
}
