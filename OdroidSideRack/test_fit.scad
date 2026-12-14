// Fast tolerance & hardware verification coupons (~5 minutes total, MK3S+ 0.6 mm PETG):
//   - test_part = "all"     : Two-post left-channel skeleton coupon AND flat 1U rail M6 gauge
//   - test_part = "channel" : Slim 8.0 mm spine + 2 compact asymmetric posts (Y = 16.75 & 88.25)
//   - test_part = "rail"    : Flat 3.6 mm 1U rack-ear slot gauge (31.75 mm vertical M6 pitch)

include <BOSL2/std.scad>
use <odroid_side_rack.scad>
use <noyau/utils.scad>

/* [Test Selection] */
test_part = "all"; // ["all", "channel", "rail"]

/* [Hidden] */
$fn = $preview ? 36 : 96;

hole_pitch = 71.5;
floor_t = 4.5;
channel_z = 15.5;
m3_x = 42.25;
m3_cy = 52.5;
post_x0 = 35.0;
post_w = 10.5;
post_l = 15.5;

// --- Coupon 1: Lightweight Two-Post Channel Skeleton (X = 27..48, Y = 9..96, Z = 0..15.5) ---
module channel_test_coupon() {
    spine_x0 = 27.0;
    spine_w = 8.0;     // X = 27.0..35.0 mm (tests outer-skirt overhang clearance)
    tab_x0 = 34.5;
    tab_w = 48.0 - tab_x0; // X = 34.5..48.0 mm

    difference() {
        union() {
            // Slim spine connecting front & rear posts (Y = 9.0..96.0, Z = 0..4.5)
            translate([spine_x0 + spine_w / 2, m3_cy, floor_t / 2])
                cuboid([spine_w, 87.0, floor_t], rounding = 1.5, edges = "Z");

            // Two M3 tabs + compact asymmetric posts (Y = 16.75 & 88.25)
            for (sy = [-1, 1]) {
                yc = m3_cy + sy * hole_pitch / 2;
                translate([tab_x0 + tab_w / 2, yc, floor_t / 2])
                    cuboid([tab_w, post_l, floor_t], rounding = 2.0, edges = [RIGHT+FRONT, RIGHT+BACK]);
                translate([post_x0 + post_w / 2, yc, (floor_t - 0.5 + channel_z) / 2])
                    cuboid([post_w, post_l, channel_z - floor_t + 0.5], chamfer = 0.8, edges = TOP);
            }
        }

        // Production-exact Y-slotted recessed M3 bores (71.5 mm pitch)
        for (sy = [-1, 1]) {
            m3_channel_cutout(m3_x, m3_cy + sy * hole_pitch / 2);
        }
    }
}

// --- Coupon 2: Flat 3.6 mm 1U Rack-Ear Slot Gauge (22.2 x 43.66 mm) ---
module rail_test_coupon() {
    ear_w = 22.2;
    difference() {
        translate([ear_w / 2, 43.66 / 2, 3.6 / 2])
            cuboid([ear_w, 43.66, 3.6], rounding = 1.0, edges = [LEFT+FRONT, LEFT+BACK]);

        for (y_c = [43.66 / 2 - 31.75 / 2, 43.66 / 2 + 31.75 / 2]) {
            translate([8.55, y_c, -0.5])
                linear_extrude(height = 4.6)
                    stadium_2d(10.0, 6.5);
        }
    }
}

// Arrange selected coupon(s) flat on Z = 0 centered near origin
if (test_part == "all" || test_part == "channel") {
    x_shift = (test_part == "channel") ? -37.5 : -46.0;
    translate([x_shift, -m3_cy, 0])
        orange() channel_test_coupon();
}

if (test_part == "all" || test_part == "rail") {
    x_shift = (test_part == "rail") ? -11.1 : 12.0;
    translate([x_shift, -43.66 / 2, 0])
        steel() rail_test_coupon();
}
