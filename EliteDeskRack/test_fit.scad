// Quick tolerance coupons before committing to the full 244.6 x 160 mm halves:
//   - test_part = "all"      : Both the 2-deg tapered dovetail + M3 insert pair AND the 1U keystone receiver (~20 min)
//   - test_part = "keystone" : Fast ~7-minute keystone-only coupon
//   - test_part = "dovetail" : Dovetail + M3 brass insert pair only

include <BOSL2/std.scad>
use <elitedesk_1u_rack.scad>
use <noyau/utils.scad>

/* [Test Selection] */
test_part = "all"; // ["all", "keystone", "dovetail"]
// Slice keystone coupon down X = 0 in preview to inspect internal catch hooks & 50-deg latch ramp
keystone_cross_section = false;

/* [Hidden] */
$fn = $preview ? 36 : 96;

// --- Test Coupon 1: 24 mm 2-deg Tapered Dovetail Socket + M3 Brass Insert Boss ---
module joint_test_left() {
    difference() {
        // Left spine slice matching real X = -11.5..+3.5, Y = 36..80, Z = 0..24
        translate([-4.0, 58.0, 12.0])
            cuboid([15.0, 44.0, 24.0]);
        // Matching 2-deg tapered female socket (#2 spine dovetail at Y = 48.0)
        vertical_dovetail(y_c = 48.0, depth = 7.0, neck_bot = 13.0, h = 24.0, slop = 0.10);
        // Single M3 brass insert bore at Y = 71.0, Z = 12.0
        translate([0, 71.0, 12.0])
            brass_insert_pocket();
    }
}

module joint_test_right() {
    difference() {
        union() {
            // Right spine slice matching real X = +3.5..+16.0, Y = 36..80, Z = 0..24
            translate([9.75, 58.0, 12.0])
                cuboid([12.5, 44.0, 24.0]);
            // Full #2 spine 2-deg tapered male tail protruding -X
            vertical_dovetail(y_c = 48.0, depth = 7.0, neck_bot = 13.0, h = 24.0, slop = 0);
        }
        translate([0, 71.0, 12.0])
            right_bolt_bore();
    }
}

// --- Test Coupon 2: Full-Height 1U Upright Keystone Pocket Slice ---
module keystone_test_coupon() {
    difference() {
        union() {
            translate([-31.0, 3.0, 43.66 / 2])
                cuboid([28.0, 6.0, 43.66]);
            keystone_housing_positive(-31.0);
        }
        keystone_cutout_negative(-31.0);
    }
}

// Arrange selected coupon(s) flat on Z = 0 ready to slice
if (test_part == "all" || test_part == "dovetail") {
    translate([-42, 0, 0])
        translate([4.0, -58.0, 0])
            orange() joint_test_left();

    translate([-2, 0, 0])
        translate([-9.75, -58.0, 0])
            steel() joint_test_right();
}

if (test_part == "all" || test_part == "keystone") {
    ks_x_shift = (test_part == "keystone") ? 0 : 42;
    translate([ks_x_shift, -4.85, 0])
        yellow()
            difference() {
                translate([31.0, 0, 0])
                    keystone_test_coupon();
                if (keystone_cross_section) {
                    translate([15.0, 5.0, 22.0])
                        cuboid([30.0, 30.0, 60.0]);
                }
            }
}
