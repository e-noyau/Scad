// ODROID-N2+ (Official Polycarbonate Shell + Bare Passive Heatsink) 19-inch 1U Side Rack (v3)
// Print-time & material optimized 2-post cantilever mount (125.0 x 136.0 x 43.66 mm) with
// dead-flush front face (Y = 0.0 mm), two compact channel posts (Y = 16.75 & 88.25 mm),
// lightweighted L-deck, and two rear EliteDeskRack-style U-saddle cable posts.
//
// Wall thicknesses are tuned to Prusa MK3S+ 0.6 mm nozzle (0.65 mm line width) perimeter
// multiples and 0.30 mm layer multiples for fast, support-free PETG printing on Z = 0.

include <BOSL2/std.scad>
use <noyau/utils.scad>

/* [Render Selection] */
// View assembly with extruded-fin ODROID ghost in GUI (F5), or export printable tray STL (F6 / CLI)
part = "auto"; // ["auto", "tray", "assembly"]
// Target nozzle diameter in mm (0.6 = home MK3S+ PETG; 0.4 = work MK4S HF0.4 PLA/PETG)
nozzle = 0.6; // [0.6, 0.4]
// Which front rack rail to mount onto ("left" = e.g. U6-U4 beside Synology, "right" = below EliteDesk)
rail_side = "left"; // ["left", "right"]
// Show translucent ODROID-N2+ heatsink (with 15 fins & recessed channels), case, and M3x16 bolts
show_ghosts = true;

/* [ODROID-N2+ Heatsink Channel Mounting] */
// Bottom M3 bolt head recess style at Z = 0
screw_style = "recessed_bridge"; // ["recessed_bridge", "countersunk", "through"]
// Center-to-center Y spacing between the two M3 holes in the recessed heatsink channel
hole_pitch = 71.5;
// Y-axis slot half-travel (+/-1.8 mm -> covers 67.9..75.1 mm pitch)
slot_y_travel = 1.8; // [0.0:0.2:3.0]

/* [Rear Cable Strain-Relief Posts] */
// Ethernet U-saddle post X coordinate (aligned behind rear RJ45 port)
post_eth_x = 42.0;
// 12V DC Power U-saddle post X coordinate (aligned behind rear DC barrel jack)
post_pwr_x = 119.0;
// Post Y center (23.5 mm behind Y = 105.0 mm rear case face for plug boot clearance)
post_y = 128.5;
// Saddle cradle floor height above Z = 0
post_saddle_z = 23.5;

/* [Hidden] */
$fn = $preview ? 36 : 96;

// --- EIA-310 19-inch 1U & Extralink rail dimensions (matches EliteDeskRack/elitedesk_1u_rack.scad) ---
rack_h = 43.66;            // Standard 1U panel height (44.45 - 0.79 mm)
ear_vert_span = 31.75;     // Top-to-bottom 1U M6 rail slot pitch
ear_slot_w = 10.0;
ear_slot_h = 6.5;
ear_slot_x = 8.55;         // Outer rail edge (X = 0) to M6 slot center
inner_rail_x = 18.1;       // Clears Extralink 450.85 mm inner rail opening by 2.4 mm/side
// --- Nozzle-matched wall & layer multiples (0.65 mm / 0.30 mm vs 0.45 mm / 0.20 mm) ---
is_04 = (nozzle <= 0.45);
bridge_t = is_04 ? 0.20 : 0.30; // 1-layer sacrificial bridge inside M3 counterbores
face_t = is_04 ? 4.5 : 5.2;     // Front 1U ear thickness (10x 0.45 mm vs 8x 0.65 mm, flush at Y = 0.0)
gusset_w = is_04 ? 3.6 : 3.9;   // Tapered side gusset wall (8x 0.45 mm vs 6x 0.65 mm solid perimeters)
ear_w = inner_rail_x + gusset_w + 0.2; // 21.9 or 22.2 mm front ear (0.2 mm gusset inset -> 0 coplanar seams)
tray_w = 130.0;                 // Overall X span across rear cable-post crossbar
tray_d = 136.0;                 // Overall Y depth (includes rear plug clearance + U-saddle posts)
floor_t = is_04 ? 4.4 : 4.5;    // Lightweighted deck & crossbar height (22x 0.20 mm vs 15x 0.30 mm layers)
post_body_d = is_04 ? 9.0 : 9.1;// Rear cable post Y thickness (20x 0.45 mm vs 14x 0.65 mm)
spine_w = is_04 ? 9.9 : 10.4;   // Side spine X width (22x 0.45 mm vs 16x 0.65 mm)

// --- ODROID-N2+ flush alignment & 2-post recessed channel geometry ---
case_x0 = 28.0;            // Outer left edge of polycarbonate shell & outer heatsink skirt
case_w = 100.0;
case_d = 105.0;            // Flush at Y = 0.0 -> rear edge at Y = 105.0 mm
skirt_z = 9.5;             // Bottom tips of outer skirts hang 5.0 mm above Z = 4.5 deck
channel_z = skirt_z + 6.0; // 15.5 mm flat recessed floor inside heatsink channel
m3_x = 42.25;              // M3 hole X center (~14.25 mm from outer skirt edge, ~3.75 mm from 1st fin)
m3_cy = case_d / 2;        // 52.5 mm -> M3 Y centers at 16.75 & 88.25 mm
post_x0 = 35.0;            // Asymmetric 10.5 mm posts (X = 35.0..45.5): clear X = 31 skirt & X = 46 fin
post_w = 10.5;
post_l = 15.5;             // Compact 15.5 mm Y length per post (middle 56 mm completely open air)

// --- DIN 912 M3 fastener pockets (15.5 - 3.10 = 12.40 mm clamping column -> M3x16 gives 3.6 mm bite) ---
m3_slot_w = 3.6;           // Generous M3 clearance width inside deep 12.4 mm column
m3_cb_d = 6.6;             // DIN 912 M3 SHCS head counterbore diameter (5.5 mm nominal head)
m3_cb_h = 3.10;            // Flush bottom pocket at Z = 0

// ----------------------------------------------------------------------------
// Helpers
// ----------------------------------------------------------------------------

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

// Self-supporting X-axis zip-tie tunnel (5.0 mm wide in Y, 45-deg peaked roof)
module ziptie_x_tunnel(x_c, y_c, z_bot, w = 16.0) {
    translate([x_c, y_c, z_bot])
        rotate([90, 0, 90])
            linear_extrude(height = w, center = true)
                polygon([
                    [-2.5, 0.0],
                    [ 2.5, 0.0],
                    [ 2.5, 1.8],
                    [ 0.0, 4.3],
                    [-2.5, 1.8]
                ]);
}

// 1U rack ear M6 slots at X = ear_slot_x (31.75 mm vertical pitch)
module rack_ear_slots(x_c) {
    for (z_c = [rack_h / 2 - ear_vert_span / 2, rack_h / 2 + ear_vert_span / 2]) {
        translate([x_c, face_t / 2, z_c])
            rotate([90, 0, 0])
                linear_extrude(height = face_t + 2.0, center = true)
                    stadium_2d(ear_slot_w, ear_slot_h);
    }
}

// Y-slotted M3 cutout + Z = 0 head recess inside a left-channel post
module m3_channel_cutout(x_c, y_c) {
    slot_l = m3_slot_w + 2 * slot_y_travel;

    translate([x_c, y_c, 0]) {
        if (screw_style == "recessed_bridge") {
            // Bottom counterbore for DIN 912 M3 socket head (Z = -0.1 .. 3.10)
            translate([0, 0, -0.1])
                linear_extrude(height = m3_cb_h + 0.1)
                    stadium_2d(m3_cb_d, m3_cb_d + 2 * slot_y_travel);
            // Upper M3 clearance slot above 1-layer sacrificial bridge (Z = 3.40 .. 16.5)
            translate([0, 0, m3_cb_h + bridge_t])
                linear_extrude(height = channel_z + 1.0)
                    stadium_2d(m3_slot_w, slot_l);
        } else if (screw_style == "countersunk") {
            translate([0, 0, -0.5])
                linear_extrude(height = channel_z + 1.5)
                    stadium_2d(m3_slot_w, slot_l);
            hull() {
                translate([0, -slot_y_travel, -0.05])
                    cylinder(h = 1.70, d1 = m3_cb_d, d2 = m3_slot_w);
                translate([0,  slot_y_travel, -0.05])
                    cylinder(h = 1.70, d1 = m3_cb_d, d2 = m3_slot_w);
            }
        } else {
            translate([0, 0, -0.5])
                linear_extrude(height = channel_z + 1.5)
                    stadium_2d(m3_slot_w, slot_l);
        }
    }
}

// Streamlined EliteDeskRack-style U-saddle cable strain-relief post (seated on Z = 4.0 crossbar)
module cable_post_positive(x_c, y_c, saddle_d = 8.0) {
    top_z = post_saddle_z + saddle_d / 2;
    base_z = floor_t - 0.5; // Embed 0.5 mm into Z = 4.5 crossbar

    // Flared base foot (Z = 4.0..7.5, Y = 123.0..134.0)
    translate([x_c, y_c, base_z + 3.5 / 2])
        cuboid([14.5, 11.0, 3.5], rounding = 1.4, edges = TOP);
    // Upright saddle pillar body (12.5 x 9.0 or 9.1 mm)
    translate([x_c, y_c, (base_z + top_z) / 2])
        cuboid([12.5, post_body_d, top_z - base_z], rounding = 1.1, edges = "Z");
}

module cable_post_negative(x_c, y_c, saddle_d = 8.0) {
    top_z = post_saddle_z + saddle_d / 2;

    // Top Y-axis U-cradle trough (floor at post_saddle_z)
    translate([x_c, y_c, top_z])
        rotate([90, 0, 0])
            cylinder(h = 14.0, d = saddle_d, center = true);
    // Horizontal X zip-tie tunnel beneath U-saddle (Z = 14.5..18.8 -> 3.2 mm solid bridge; Y = 126..131)
    ziptie_x_tunnel(x_c, y_c, post_saddle_z - 7.5, 16.0);
    // Side strap indexing grooves seated directly on top of flared base foot (Z = 7.5..top_z+0.5)
    for (dir = [-1, 1]) {
        translate([x_c + dir * 6.25, y_c, (7.5 + top_z + 0.5) / 2])
            cuboid([1.5, 5.2, top_z - 7.0]);
    }
}

// ----------------------------------------------------------------------------
// Main Printable Mount (Left-Rail Canonical Orientation)
// ----------------------------------------------------------------------------

module odroid_side_tray_left() {
    spine_x0 = inner_rail_x;               // 18.1 mm
    tab_x0 = inner_rail_x + spine_w - 0.5; // Overlaps 0.5 mm into side spine (27.5 or 28.0 mm)
    tab_w = 48.0 - tab_x0;                 // X = tab_x0..48.0 mm
    crossbar_x0 = tab_x0;                  // X = tab_x0..130.0 mm
    crossbar_w = tray_w - crossbar_x0;
    crossbar_d = 13.0;                     // Y = 123.0..136.0 mm
    gusset_y0 = face_t - 1.0;              // Embeds 1.0 mm inside front ear

    difference() {
        union() {
            // 1. 1U front mounting ear (X = 0..ear_w, Y = 0..face_t, Z = 0..43.66)
            translate([ear_w / 2, face_t / 2, rack_h / 2])
                cuboid([ear_w, face_t, rack_h], rounding = 1.0, edges = [LEFT+FRONT, LEFT+BACK]);

            // 2. Tapered left cantilever gusset (0.2 mm X inset from ear_w & 0.46 mm below Z = 43.66)
            translate([inner_rail_x + gusset_w / 2, 0, 0])
                rotate([90, 0, 90])
                    linear_extrude(height = gusset_w, center = true)
                        polygon([
                            [gusset_y0, floor_t - 0.5],
                            [gusset_y0, rack_h - 0.46],
                            [9.5,       rack_h - 0.46],
                            [45.0,      18.0],
                            [tray_d,    9.0],
                            [tray_d,    floor_t - 0.5]
                        ]);

            // 3. Front-left X-Z knee fillet (clears ODROID X >= 28)
            translate([0, face_t / 2, 0])
                rotate([90, 0, 0])
                    linear_extrude(height = face_t, center = true)
                        polygon([
                            [ear_w - 0.4, floor_t - 0.5],
                            [ear_w - 0.4, 16.5],
                            [27.0,        floor_t - 0.5]
                        ]);

            // 4. Slim side spine rail (flush front Y = 0)
            translate([spine_x0 + spine_w / 2, tray_d / 2, floor_t / 2])
                cuboid([spine_w, tray_d, floor_t]);

            // 5. Front & rear M3 mounting tabs (X = tab_x0..48.0; middle Y = 26..79 open air)
            // Front tab: Y = 0.0..26.0 (flush front Y = 0.0)
            translate([tab_x0 + tab_w / 2, 26.0 / 2, floor_t / 2])
                cuboid([tab_w, 26.0, floor_t], rounding = 2.0, edges = [RIGHT+FRONT, RIGHT+BACK]);
            // Rear tab: Y = 79.0..97.5
            translate([tab_x0 + tab_w / 2, (79.0 + 97.5) / 2, floor_t / 2])
                cuboid([tab_w, 97.5 - 79.0, floor_t], rounding = 2.0, edges = [RIGHT+FRONT, RIGHT+BACK]);

            // 6. Smooth X-Y transition fillets linking tabs to the side spine (Z = 0..floor_t)
            linear_extrude(height = floor_t) {
                polygon([[tab_x0, 25.5],  [tab_x0, 31.0],  [tab_x0 + 5.5, 25.5]]);
                polygon([[tab_x0, 79.5],  [tab_x0, 74.0],  [tab_x0 + 5.5, 79.5]]);
                polygon([[tab_x0, 97.0],  [tab_x0, 102.5], [tab_x0 + 5.5, 97.0]]);
                // L-junction corner gusset into rear crossbar
                polygon([[tab_x0, 113.0], [tab_x0, 123.5], [tab_x0 + 10.5, 123.5]]);
            }

            // 7. Two compact asymmetric channel posts (X = 35.0..45.5, Y = 16.75 & 88.25, Z = floor_t-0.5..15.5)
            for (sy = [-1, 1]) {
                translate([post_x0 + post_w / 2, m3_cy + sy * hole_pitch / 2, (floor_t - 0.5 + channel_z) / 2])
                    cuboid([post_w, post_l, channel_z - floor_t + 0.5], chamfer = 0.8, edges = TOP);
            }

            // 8. Slim rear cable-post crossbar (X = tab_x0..130.0, Y = 123.0..136.0)
            translate([crossbar_x0 + crossbar_w / 2, tray_d - crossbar_d / 2, floor_t / 2])
                cuboid([crossbar_w, crossbar_d, floor_t], rounding = 3.0, edges = [RIGHT+FRONT, RIGHT+BACK]);

            // 9. Rear stiffening spine (Y = 136 - gusset_w .. 136.0, Z = floor_t-0.8 .. 8.8; avoids coplanar seams with gusset)
            translate([(ear_w - 0.4 + tray_w - 3.0) / 2, tray_d - gusset_w / 2, (floor_t - 0.8 + 8.8) / 2])
                cuboid([tray_w - 3.0 - (ear_w - 0.4), gusset_w, 8.8 - (floor_t - 0.8)], rounding = 0.6, edges = TOP);

            // 10. Two streamlined rear U-saddle cable posts (Ethernet + 12V DC Power)
            cable_post_positive(post_eth_x, post_y, 8.0);
            cable_post_positive(post_pwr_x, post_y, 6.0);
        }

        // --- Subtractions ---
        // Left 1U ear M6 mounting slots
        rack_ear_slots(ear_slot_x);

        // Two Y-slotted M3 bores along the left heatsink channel (71.5 mm pitch)
        for (sy = [-1, 1]) {
            m3_channel_cutout(m3_x, m3_cy + sy * hole_pitch / 2);
        }

        // Rear U-saddle troughs, 45-deg zip-tie tunnels, and side strap grooves
        cable_post_negative(post_eth_x, post_y, 8.0);
        cable_post_negative(post_pwr_x, post_y, 6.0);
    }
}

module odroid_side_tray() {
    if (rail_side == "right") {
        translate([tray_w, 0, 0])
            mirror([1, 0, 0])
                odroid_side_tray_left();
    } else {
        odroid_side_tray_left();
    }
}

// ----------------------------------------------------------------------------
// Accurate Extruded-Fin ODROID-N2+ Ghost Model (Preview Assembly Only)
// ----------------------------------------------------------------------------

module odroid_ghost_left() {
    hs_y0 = 7.0;
    hs_l = 91.0;

    // 1. Aluminium heatsink extrusion (X = 28..128, Y = 7..98)
    %color([0.18, 0.20, 0.24, 0.78]) {
        // Upper thermal block (Z = 15.5..22.5)
        translate([case_x0 + case_w / 2, hs_y0 + hs_l / 2, channel_z + 7.0 / 2])
            cuboid([case_w, hs_l, 7.0]);
        // Tall outer side skirts (3.0 mm wide, Z = 9.5..15.5 -> 6.0 mm below channel floor)
        for (sx = [case_x0 + 1.5, case_x0 + case_w - 1.5]) {
            translate([sx, hs_y0 + hs_l / 2, skirt_z + 6.0 / 2])
                cuboid([3.0, hs_l, 6.0]);
        }
        // 15 shorter middle cooling fins (X = 46..110, Z = 12.0..15.5 -> 3.5 mm deep)
        for (i = [0 : 14]) {
            fx = 46.8 + i * ((109.2 - 46.8) / 14);
            translate([fx, hs_y0 + hs_l / 2, 12.0 + 3.5 / 2])
                cuboid([1.6, hs_l, 3.5]);
        }
    }

    // 2. Official polycarbonate top shell (100 x 105 x 18.0 mm -> flush at Y = 0, Z_top = 40.5 mm < 1U)
    %color([0.35, 0.65, 0.90, 0.35])
        translate([case_x0 + case_w / 2, case_d / 2, channel_z + 7.0 + 18.0 / 2])
            cuboid([case_w, case_d, 18.0], rounding = 2.0, edges = TOP);

    // 3. Rear I/O port markers facing +Y at Y = 105 (RJ45, HDMI, 4x USB3, 12V DC)
    %color([0.75, 0.78, 0.82, 0.55]) {
        translate([post_eth_x, case_d + 3.0, 29.0]) cuboid([16.0, 6.0, 13.0]); // RJ45 Ethernet
        translate([62.0,       case_d + 3.0, 27.0]) cuboid([15.0, 6.0, 6.0]);  // HDMI 2.0
        translate([88.0,       case_d + 3.0, 29.0]) cuboid([34.0, 6.0, 12.0]); // 4x USB 3.0
        translate([post_pwr_x, case_d + 3.0, 28.0]) cuboid([9.0,  6.0, 10.0]); // 12V DC barrel
    }

    // 4. Two DIN 912 M3 x 16 SHCS bolts in left channel (Z = 0.1..19.1 mm)
    %stainless() {
        for (sy = [-1, 1]) {
            translate([m3_x, m3_cy + sy * hole_pitch / 2, 0.1]) {
                cylinder(h = 3.0, d = 5.5);
                translate([0, 0, 3.0])
                    cylinder(h = 16.0, d = 3.0);
            }
        }
    }
}

module odroid_ghost() {
    if (rail_side == "right") {
        translate([tray_w, 0, 0])
            mirror([1, 0, 0])
                odroid_ghost_left();
    } else {
        odroid_ghost_left();
    }
}

// ----------------------------------------------------------------------------
// Top-Level Dispatch
// ----------------------------------------------------------------------------

effective_part = (part == "auto") ? ($preview ? "assembly" : "tray") : part;

if (effective_part == "assembly") {
    orange() odroid_side_tray();
    if (show_ghosts) {
        odroid_ghost();
    }
} else {
    orange() odroid_side_tray();
}
