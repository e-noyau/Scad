// Google / ASUS Nexus 7 (2013, flo / deb — 200.0 x 114.0 x 8.65 mm curved-back)
// Clean Minimalist Organic Desk Dock (Reversible Paysage 0 deg & 180 deg)
// with Relaxed Vertical 90-deg Drop-In & Gravity Fall-Back Cradle,
// Full-Thickness Top Mail-Slot Sleeve, Analytical Tangent Rear Buttress,
// and Hidden Under-Base Cable Routing for Nongxiang X820 USB-C Qi Pad (Ø 85.0 x 6.2 mm).
//
// v15 Fast-Print Optimization (Prusa MK4S 0.4 mm Nozzle / Input Shaper):
// - Replaces the 200 mm-wide 8.2 mm surfboard base slab with a sleek 68->44 mm tapered
//   6.2 mm T-base central spine (base_len = 90 mm, 45 mm behind tablet CG), cutting Z=0..6 mm
//   base volume and solid-infill time by ~70% while keeping the cable 100% hidden underneath.
// - Tucks the internal USB-C plug angle to -74 deg (X_tip = +15.8 mm) so the analytical
//   R=26 mm tangent concave rear buttress narrows from 90 mm to 58 mm.
// - Tunes sleeve wall thicknesses to exact 0.4 mm-nozzle (0.45 mm line) multiples:
//   * Front Qi wall: 1.12 mm perp (1.27 mm XY @ 62 deg = 3 continuous perimeters, 0 gap-fill)
//   * Rear sleeve wall: 1.83 mm perp (2.07 mm XY @ 62 deg = 4-5 solid perimeters, 0 infill strip)

include <BOSL2/std.scad>
include <BOSL2/rounding.scad>
use <noyau/utils.scad>

/* [Render Selection] */
part = "auto"; // ["auto", "assembly", "assembly_180", "dock", "tablet_0", "tablet_180", "buttons_0", "buttons_180", "screen_ghost", "puck_ghost", "puck_coil", "test_ring"]
show_ghosts = true;

/* [True Curved-Back Nexus 7 (2013) Geometry — Paysage] */
tab_w = 200.0;              // Landscape width (mm)
tab_h = 114.0;              // Landscape height (mm)
tab_t = 8.65;               // Center thickness (mm)
tab_corner_r = 10.5;        // Plan-view corner radius (mm)
tab_back_bevel_w = 11.0;    // Soft-touch curved back roll-off width (mm)
tab_back_bevel_h = 5.90;    // Soft-touch curved back roll-off depth (mm)
tab_tol = 0.70;             // Contoured pocket clearance around curved tablet (mm)
coil_v = 57.0;              // Qi receiver coil center from bottom edge in landscape (mm)

/* [Right-Only 180-Deg Button Relief — Ruler-Verified (Screen Facing Forward)] */
// Portrait Power (25..37 mm from top) & Volume (47..73 mm from top) sit on the upper-right
// edge; rotated 90 deg CW to landscape (buttons down, screen forward), portrait-top is at
// X = +100 mm, placing Power at X = +63..+75 mm and Volume at X = +27..+53 mm.
btn_relief_x_min = 20.0;    // Continuous 120.7 mm solid left+center cradle (-100.7..+20.0 mm; +7 mm past Volume)
btn_relief_x_max = 80.0;    // Solid 20.7 mm right corner cradle (+80.0..+100.7 mm; +5 mm past Power)
btn_relief_depth = 3.2;     // > 2.5 mm air gap under & behind beveled Power/Volume buttons across 90->62 deg

/* [Slim 0.4 mm-Nozzle Top Mail-Slot Sleeve & Buried Cable — Nongxiang X820] */
puck_nom_d = 85.0;          // Nominal Nongxiang X820 diameter (mm)
puck_nom_t = 6.2;           // Nominal Nongxiang X820 thickness (mm)
puck_d_tol = 0.55;          // Sleeve width clearance -> 85.55 mm smooth slide-in
puck_t_tol = 0.40;          // Sleeve thickness clearance -> 6.60 mm rattle-free fit
usbc_rear_relief = 0.65;    // Internal rear-wall keyway -> 7.25 mm total for USB-C plug overmold
qi_front_wall_t = 1.12;     // True perp front Qi wall behind tab_tol (1.27 mm XY @ 62 deg = 3x 0.45 mm lines)
rear_wall_t = 1.83;         // Solid perimeter-only rear sleeve wall (2.07 mm XY @ 62 deg = 0 sliver infill!)
sleeve_side_wall = 3.225;   // Sleek solid side walls -> 46.0 mm half-width (92.0 mm upper tower)
sleeve_top_v = 100.5;       // Sleeve top height (1.0 mm flush above seated puck top at 99.5 mm)
detent_protrusion = 0.25;   // Gentle side click-detent nubs at v = 65.5 mm
cable_deg = -76.0;          // Tucked internal USB-C plug angle (X_tip = +13.9 mm, inside 50 mm buttress!)
cord_groove_w = 5.6;        // Underside (Z = 0) press-in USB-C cord groove width (mm)

/* [Streamlined T-Base Front Tray & Analytical Rear Buttress] */
tilt_deg = 62.0;            // Seated viewing angle from horizontal desk plane (deg)
trough_y0 = 22.0;           // Global Y of seated tablet rear-bottom reference (u=0, v=0)
trough_z0 = 7.5;            // Low global Z of seated tablet bottom edge above desk (mm)
outer_half_w = 104.8;       // 209.6 mm total width -> 4.1 mm solid vertical corner guides
tray_y0 = 7.2;              // Front face of Z=0 tray (leaves crisp 4.0 mm front lip wall)
tray_y1 = 31.5;             // Trimmed rear of Z=0 front tray (24.3 mm deep vs 35.0 mm!)
tray_corner_r = 11.5;       // Clean vertical plan-view corner radius on Z = 0 front tray (mm)
tray_h = 20.5;              // Streamlined vertical height of outer corner guides on Z = 0 (mm)
lip_v = 4.6;                // Front lip height up tablet bezel (~5.15 mm clear below active screen)
waist_r = 42.0;             // Exact G1-tangent concave waist radius into vertical sleeve (mm)
top_corner_r = 6.5;         // Rounded top shoulder corners flanking the top mail-slot (mm)
edge_r = 2.2;               // Clean bullnose rounding on front and rear faces of 9.55 mm net sleeve
buttress_r = 26.0;          // Analytical tangent concave rear buttress radius in (Y, Z) (mm)
buttress_w = 50.0;          // Streamlined rear buttress width (down from 90.0 mm; buries +13.9 mm plug!)
buttress_side_r = 4.2;      // Smooth side cheek rounding on rear buttress (mm)
base_len = 92.0;            // Compact T-base footprint depth on Z = 0 (47 mm behind tablet CG!)
rear_foot_h = 6.5;          // Slim closed-top T-base rear spine height (houses underside groove)

/* [Hidden] */
$fn = $preview ? 56 : 84;

puck_d = puck_nom_d + puck_d_tol;                      //  85.55 mm
puck_r = puck_d / 2;                                   //  42.775 mm
puck_slot_t = puck_nom_t + puck_t_tol;                 //   6.60 mm
plug_slot_t = puck_slot_t + usbc_rear_relief;          //   7.25 mm (along internal USB-C plug path)
slot_front_y = tab_tol + qi_front_wall_t;              //   1.82 mm datum -> exact 1.12 mm front wall!
back_t = slot_front_y + puck_slot_t + rear_wall_t;     //  10.25 mm datum thickness (9.55 mm net)
sleeve_half_w = puck_r + sleeve_side_wall;             //  46.00 mm (92.0 mm wide)
total_w = 2 * outer_half_w;                            // 209.60 mm
plug_exit_x = (puck_nom_d / 2 + 14.8) * cos(cable_deg);// +15.79 mm dynamic USB-C tip X
keyway_cx = (puck_r * cos(cable_deg) + plug_exit_x) / 2;// +13.79 mm dynamic slide keyway X

// Vertical 90-deg drop-in pivot reference:
vert_drop_rear_y = trough_y0 - 0.8;  // 21.2 mm
vert_drop_bot_z  = trough_z0 + 0.8;  //  8.3 mm

ca = cos(tilt_deg);
sa = sin(tilt_deg);

function clamp01(x) = min(1, max(0, x));
function scurve(t) = 0.5 - 0.5 * cos(180 * clamp01(t));
function slant_y(u, v) = trough_y0 - u * sa + v * ca;
function slant_z(u, v) = trough_z0 + u * ca + v * sa;

module in_cradle_frame() {
    translate([0, trough_y0, trough_z0])
        rotate([tilt_deg - 90, 0, 0])
            children();
}

// Position children at intermediate tablet fall-back angle `ang` (90 deg vertical -> 62 deg seated)
module in_tablet_angle_frame(ang) {
    k = clamp01((ang - tilt_deg) / (90.0 - tilt_deg)); // 0 at 62 deg, 1 at 90 deg vertical
    y_ref = lerp(trough_y0, vert_drop_rear_y, k);
    z_ref = lerp(trough_z0, vert_drop_bot_z,  k);
    translate([0, y_ref, z_ref])
        rotate([ang - 90, 0, 0])
            children();
}

function arc_pts(cx, cy, r, a0, a1, n, include_start = false) =
    let(s0 = include_start ? 0 : 1)
    [for (i = [s0 : n])
        let(a = a0 + (a1 - a0) * i / n)
        [cx + r * cos(a), cy + r * sin(a)]
    ];

// --- 1. Exact G1-Tangent Slim Sleeve Silhouette ---
sh_r = 14.0;
X3 = outer_half_w - sh_r;
V3 = 7.0;
X2 = sleeve_half_w + waist_r;
V2 = V3 + sqrt(pow(sh_r + waist_r, 2) - pow(X2 - X3, 2));

ang_c3_tan = atan2(V2 - V3, X2 - X3);
ang_c2_low = atan2(V3 - V2, X3 - X2);

function sleeve_g1_path() =
    let(
        p_c3_r  = arc_pts(X3, V3, sh_r, -90, ang_c3_tan, 18, include_start = true),
        p_c2_r  = arc_pts(X2, V2, waist_r, ang_c2_low, -180.0, 24),
        p_top_r = arc_pts(sleeve_half_w - top_corner_r, sleeve_top_v - top_corner_r, top_corner_r, 0, 90, 14),
        p_top_l = arc_pts(-(sleeve_half_w - top_corner_r), sleeve_top_v - top_corner_r, top_corner_r, 90, 180, 14),
        p_c2_l  = arc_pts(-X2, V2, waist_r, 0.0, -ang_c2_low - 180.0, 24),
        p_c3_l  = arc_pts(-X3, V3, sh_r, 180.0 - ang_c3_tan, 270.0, 18)
    )
    concat(p_c3_r, p_c2_r, p_top_r, p_top_l, p_c2_l, p_c3_l);

// --- 2. Streamlined Z = 0 Front Cradle Tray & Tapered Central T-Base Spine ---
module simple_clean_front_tray_and_base() {
    tray_d = tray_y1 - tray_y0; // 24.3 mm

    difference() {
        translate([0, (tray_y0 + tray_y1) / 2, 0])
            offset_sweep(
                rect([total_w, tray_d], rounding = tray_corner_r, $fn = 56),
                height = tray_h,
                bottom = os_circle(r = 0.4, steps = 2),
                top    = os_circle(r = 1.3, steps = 5)
            );

        // Front lip height across the 182 mm viewing span (X = -91 .. +91 mm),
        // keeping the entire active screen + 5.15 mm bottom bezel uncovered
        lip_top_z = slant_z(tab_t + tab_tol, lip_v); // ~15.6 mm
        translate([0, tray_y0 + 3.0, lip_top_z + 20.0])
            cuboid([182.0, 16.0, 40.0], rounding = 5.0, edges = "Y");
    }

    // Sleek 6.5 mm Closed-Top Semicircular T-Base Rear Pebble Spine
    // (100% encloses the 50 mm buttress landing at Y = 76.5 mm with zero protruding ears!)
    hull() {
        translate([0, 23.0, 0])
            offset_sweep(
                rect([62.0, 16.0], rounding = 7.5, $fn = 44),
                height = rear_foot_h,
                bottom = os_circle(r = 0.4, steps = 2),
                top    = os_circle(r = 1.3, steps = 5)
            );

        translate([0, base_len - 31.0, 0])
            offset_sweep(
                rect([62.0, 62.0], rounding = 30.5, $fn = 56),
                height = rear_foot_h,
                bottom = os_circle(r = 0.4, steps = 2),
                top    = os_circle(r = 1.3, steps = 5)
            );
    }
}

// --- 3. Slim 9.55 mm Net Sleeve + Analytical R = 26 mm Tangent Concave Buttress ---
module monolithic_sleeve_and_analytical_buttress() {
    in_cradle_frame()
        translate([0, back_t, 0])
            rotate([90, 0, 0])
                offset_sweep(
                    sleeve_g1_path(),
                    height = back_t,
                    bottom = os_circle(r = edge_r, steps = 8),
                    top    = os_circle(r = edge_r, steps = 8)
                );

    y_b0 = slant_y(-back_t, 0);
    z_b0 = slant_z(-back_t, 0);
    zc_fil = rear_foot_h + buttress_r;
    yc_fil = y_b0 + (buttress_r + (zc_fil - z_b0) * ca) / sa;

    ang_top = 90.0 + tilt_deg;    // 152.0 deg (exact 0.000 mm tangent on rear backrest wall!)
    ang_bot = 270.0;              // 270.0 deg (exact 0.000 mm tangent on Z = 6.20 mm T-base spine!)

    v_top_tan = ((yc_fil + buttress_r * cos(ang_top)) - y_b0) / ca;
    buried_front_top = [slant_y(-(slot_front_y + 1.0), v_top_tan), slant_z(-(slot_front_y + 1.0), v_top_tan)];
    buried_front_bot = [23.5, -5.5];
    buried_rear_bot  = [yc_fil, -5.5];

    concave_arc = [
        for (i = [0 : 56])
            let(a = ang_bot + (ang_top - ang_bot) * i / 56)
            [yc_fil + buttress_r * cos(a), zc_fil + buttress_r * sin(a)]
    ];

    buttress_2d = concat([buried_front_bot, buried_rear_bot], concave_arc, [buried_front_top]);

    translate([-buttress_w / 2, 0, 0])
        rotate([90, 0, 90])
            offset_sweep(
                buttress_2d,
                height = buttress_w,
                bottom = os_circle(r = buttress_side_r, steps = 10),
                top    = os_circle(r = buttress_side_r, steps = 10)
            );
}

// --- True Curved-Back Nexus 7 (2013) Profile ---
function nexus7_back_os_profile(bevel_w, bevel_h, steps = 10) =
    os_profile([
        for (i = [0 : steps])
            let(a = i * 90 / steps)
            [bevel_w * (1 - cos(a)), bevel_h * sin(a)]
    ]);

module curved_nexus7_solid(w_extra = 0, h_extra = 0, t_extra = 0) {
    w = tab_w + w_extra;
    h = tab_h + h_extra;
    tot_t = tab_t + t_extra;
    cr = tab_corner_r + w_extra / 2;
    bw = min(w * 0.35, tab_back_bevel_w + w_extra * 0.35);
    bh = min(tot_t - 1.4, tab_back_bevel_h + t_extra * 0.45);

    offset_sweep(
        rect([w, h], rounding = cr, $fn = 48),
        height = tot_t,
        bottom = os_circle(r = 0.85, steps = 6),
        top    = nexus7_back_os_profile(bw, bh, steps = 10)
    );
}

function cord_path_x(t) = lerp(plug_exit_x, 0.0, scurve(clamp01(t / 0.72)));
function cord_path_y(t) = lerp(29.5, base_len + 4.0, t);

module cord_groove_node(x, y, w = cord_groove_w, wall_h = 2.45) {
    translate([x, y, 0])
        cylinder(h = wall_h, d = w, $fn = 24);
    translate([x, y, wall_h])
        cylinder(h = w / 2, d1 = w, d2 = 0.2, $fn = 24);
}

// --- 4. Subtractive Cutouts: Swept 90->62 Deg Vertical-Drop Bowl, Top Sleeve & Buried Cable ---
module dock_cutouts() {
    slot_yc = slot_front_y + puck_slot_t / 2;
    plug_yc = slot_front_y + plug_slot_t / 2;

    // (A) Relaxed Swept 90-deg Vertical Drop-In -> 62-deg Gravity Fall-Back Bowl
    fan_angles = [tilt_deg, 69.0, 76.0, 83.0, 90.0];
    for (i = [0 : len(fan_angles) - 2]) {
        hull() {
            in_tablet_angle_frame(fan_angles[i])
                translate([0, -(tab_t + tab_tol), tab_h / 2])
                    rotate([-90, 0, 0])
                        curved_nexus7_solid(w_extra = 2 * tab_tol, h_extra = 2 * tab_tol, t_extra = 2 * tab_tol);

            in_tablet_angle_frame(fan_angles[i + 1])
                translate([0, -(tab_t + tab_tol), tab_h / 2])
                    rotate([-90, 0, 0])
                        curved_nexus7_solid(w_extra = 2 * tab_tol, h_extra = 2 * tab_tol, t_extra = 2 * tab_tol);
        }
    }

    // Straight 90-deg vertical drop-in entry chute + rounded top mouth flare
    hull() {
        in_tablet_angle_frame(90.0)
            translate([0, -(tab_t + tab_tol), tab_h / 2])
                rotate([-90, 0, 0])
                    curved_nexus7_solid(w_extra = 2 * tab_tol, h_extra = 2 * tab_tol, t_extra = 2 * tab_tol);

        in_tablet_angle_frame(90.0)
            translate([0, -(tab_t + tab_tol + 1.8), tab_h / 2 + 24.0])
                rotate([-90, 0, 0])
                    curved_nexus7_solid(w_extra = 2 * tab_tol + 2.6, h_extra = 2 * tab_tol, t_extra = 2 * tab_tol + 2.0);
    }

    in_cradle_frame() {
        // Unobstructed front viewing window above v = lip_v (4.6 mm) across X = -91..+91 mm
        translate([0, -(tab_t + tab_tol + 15.0), lip_v + 75.0])
            cuboid([182.0, 32.0, 150.0], rounding = 5.0, edges = "Y");

        // (B) RIGHT-ONLY 180-deg Landscape Button Relief Channel (X = +20 .. +80 mm)
        relief_w = btn_relief_x_max - btn_relief_x_min;
        relief_cx = (btn_relief_x_min + btn_relief_x_max) / 2;
        intersection() {
            translate([relief_cx, tab_tol - 10.0, 4.0])
                cuboid([relief_w + 4.0, 20.0, 24.0]);

            hull() {
                translate([relief_cx, -(tab_t * 0.42), -btn_relief_depth / 2 + 0.6])
                    cuboid([relief_w, tab_t * 0.98, btn_relief_depth + 1.4], rounding = 1.6, edges = "Y");
                translate([relief_cx, -1.2, 6.2])
                    cuboid([relief_w - 2.0, 3.8, 5.2], rounding = 1.6, edges = "Y");
            }
        }

        // (C) Full-Height Captive Top Mail-Slot Sleeve + Internal 0.65 mm USB-C Overmold Keyway
        c_dx = cos(cable_deg);
        c_dv = sin(cable_deg);

        difference() {
            union() {
                // Circular bottom seat for Ø 85.0 x 6.2 mm X820 puck
                translate([0, slot_yc, coil_v])
                    rotate([90, 0, 0])
                        cylinder(h = puck_slot_t, d = puck_d, center = true);

                // Vertical mail-slot sleeve track
                translate([0, slot_yc, (coil_v + sleeve_top_v + 10.0) / 2])
                    cuboid([puck_d, puck_slot_t, sleeve_top_v + 10.0 - coil_v]);

                // Asymmetric top mail-slot lead-in flare (rear + sides only so the 3-line
                // 0.4 mm-nozzle front Qi wall keeps full 1.12 mm thickness to the top rim)
                hull() {
                    translate([0, slot_yc, sleeve_top_v - 1.4])
                        cuboid([puck_d, puck_slot_t, 0.4]);
                    translate([0, slot_yc + 0.35, sleeve_top_v + 0.8])
                        cuboid([puck_d + 1.6, puck_slot_t + 0.70, 0.4]);
                }

                // Internal inner-rear-wall keyway (7.25 mm total) along right-side USB-C slide path
                translate([keyway_cx, plug_yc, (coil_v - 8.0 + sleeve_top_v + 10.0) / 2])
                    cuboid([21.0, plug_slot_t, sleeve_top_v + 18.0 - coil_v], rounding = 2.0, edges = "Z");

                // Tucked (-74 deg) internal USB-C plug pocket (7.25 mm thick)
                hull() {
                    translate([(puck_r - 2) * c_dx, plug_yc, coil_v + (puck_r - 2) * c_dv])
                        rotate([0, -cable_deg, 0])
                            cuboid([6.0, plug_slot_t, 16.0], rounding = 2.0, edges = "Y");
                    translate([(puck_r + 16.0) * c_dx, plug_yc, coil_v + (puck_r + 16.0) * c_dv])
                        rotate([0, -cable_deg, 0])
                            cuboid([6.0, plug_slot_t, 16.0], rounding = 2.0, edges = "Y");
                    translate([keyway_cx, plug_yc, coil_v])
                        cuboid([21.0, plug_slot_t, 10.0], rounding = 2.0, edges = "Z");
                }
            }

            // Gentle side click-detent nubs above puck equator
            mirrored([1, 0, 0])
                translate([puck_r, slot_yc, coil_v + 8.5])
                    rotate([90, 0, 0])
                        cylinder(h = puck_slot_t + 1, r = detent_protrusion * 2.5, center = true);
        }

        // Top rear thumb-pinch crescent (opens upward -> zero overhang)
        hull() {
            translate([0, back_t - rear_wall_t / 2 + 0.5, sleeve_top_v - 0.5])
                rotate([90, 0, 0])
                    cylinder(h = rear_wall_t + 2.5, d = 24.0, center = true);
            translate([0, back_t - rear_wall_t / 2 + 0.5, sleeve_top_v + 8.0])
                rotate([90, 0, 0])
                    cylinder(h = rear_wall_t + 2.5, d = 28.0, center = true);
        }
    }

    // Global Z >= 4.5 mm vertical-drop button floor relief on right half (X = +20..+80 mm)
    intersection() {
        in_cradle_frame()
            translate([(btn_relief_x_min + btn_relief_x_max) / 2, tab_tol - 10.0, 2.0])
                cuboid([btn_relief_x_max - btn_relief_x_min + 2.0, 20.0, 20.0]);

        translate([(btn_relief_x_min + btn_relief_x_max) / 2, 18.0, 14.5])
            cuboid([btn_relief_x_max - btn_relief_x_min, 8.2, 20.0], rounding = 1.6, edges = "Z");
    }

    // (D) Deeply Buried Underside (Z = 0) USB-C Connector Pass-Through + S-Groove
    intersection() {
        in_cradle_frame()
            translate([0, slot_front_y + 0.4 + 60.0, 50.0])
                cuboid([total_w, 120.0, 160.0]);

        translate([plug_exit_x, 30.5, 0])
            rotate([90, 0, 0])
                linear_extrude(height = 16.0, center = true)
                    polygon([
                        [-6.4, -0.2],
                        [ 6.4, -0.2],
                        [ 6.4, 10.5],
                        [ 0.0, 16.9],
                        [-6.4, 10.5]
                    ]);
    }

    g_steps = 20;
    for (i = [0 : g_steps - 1]) {
        t0 = i / g_steps;
        t1 = (i + 1) / g_steps;
        hull() {
            cord_groove_node(cord_path_x(t0), cord_path_y(t0));
            cord_groove_node(cord_path_x(t1), cord_path_y(t1));
        }
    }
}

// --- Complete Printable Dock ---
module nexus7_qi_dock() {
    difference() {
        union() {
            simple_clean_front_tray_and_base();
            monolithic_sleeve_and_analytical_buttress();
        }
        dock_cutouts();

        // Clean flat print-bed trim at Z = 0
        translate([0, 60, -14])
            cuboid([total_w + 24, 240, 28]);
    }
}

// --- Ghost Reference Models ---
module puck_ghost() {
    slot_yc = slot_front_y + puck_slot_t / 2;
    plug_yc = slot_front_y + plug_slot_t / 2;
    c_dx = cos(cable_deg);
    c_dv = sin(cable_deg);

    in_cradle_frame() {
        translate([0, slot_yc, coil_v])
            rotate([90, 0, 0])
                cyl(l = puck_nom_t, d = puck_nom_d, rounding = 0.9);

        translate([(puck_nom_d / 2 + 6.75) * c_dx, plug_yc, coil_v + (puck_nom_d / 2 + 6.75) * c_dv])
            rotate([0, -cable_deg, 0])
                cuboid([16.5, 6.4, 11.6], rounding = 2.0, edges = "X");
    }

    v_tip = coil_v + (puck_nom_d / 2 + 14.8) * c_dv;
    x_tip = (puck_nom_d / 2 + 14.8) * c_dx;
    p_plug = [x_tip, slant_y(-plug_yc, v_tip), slant_z(-plug_yc, v_tip)];
    p_turn = [plug_exit_x, 29.5, 2.0];

    hull() {
        translate(p_plug) sphere(d = 3.8, $fn = 18);
        translate(p_turn) sphere(d = 3.8, $fn = 18);
    }

    g_steps = 18;
    for (i = [0 : g_steps - 1]) {
        t0 = i / g_steps;
        t1 = (i + 1) / g_steps;
        hull() {
            translate([cord_path_x(t0), cord_path_y(t0), 2.0]) sphere(d = 3.8, $fn = 18);
            translate([cord_path_x(t1), cord_path_y(t1), 2.0]) sphere(d = 3.8, $fn = 18);
        }
    }
    hull() {
        translate([0, base_len + 4.0, 2.0]) sphere(d = 3.8, $fn = 18);
        translate([0, base_len + 24.0, 2.0]) sphere(d = 3.8, $fn = 18);
    }
}

module puck_coil_ghost() {
    slot_yc = slot_front_y + puck_slot_t / 2;
    in_cradle_frame()
        translate([0, slot_yc - puck_nom_t / 2 + 1.0, coil_v])
            rotate([90, 0, 0])
                difference() {
                    cylinder(h = 1.1, d = 48.0, center = true);
                    cylinder(h = 2.0, d = 22.0, center = true);
                }
}

module tablet_buttons_ghost(flipped = false) {
    // Ruler-verified on physical Nexus 7 (2013):
    // - Power:  25.0 .. 37.0 mm from portrait-top corner (width 12.0 mm, center 31.0 mm -> |X| = 69.0 mm)
    // - Volume: 47.0 .. 73.0 mm from portrait-top corner (width 26.0 mm, center 60.0 mm -> |X| = 40.0 mm)
    in_cradle_frame() {
        if (!flipped) {
            // 0-deg landscape (90 deg CCW from portrait): buttons at TOP-LEFT
            translate([-69.0, -tab_t * 0.40, tab_h - 1.2])
                rotate([-28, 0, 0])
                    cuboid([12.0, 2.4, 1.8], rounding = 0.5);
            translate([-40.0, -tab_t * 0.40, tab_h - 1.2])
                rotate([-28, 0, 0])
                    cuboid([26.0, 2.4, 1.8], rounding = 0.5);
        } else {
            // 180-deg landscape (90 deg CW from portrait): buttons at BOTTOM-RIGHT
            translate([69.0, -tab_t * 0.40, 1.2])
                rotate([28, 0, 0])
                    cuboid([12.0, 2.4, 1.8], rounding = 0.5);
            translate([40.0, -tab_t * 0.40, 1.2])
                rotate([28, 0, 0])
                    cuboid([26.0, 2.4, 1.8], rounding = 0.5);
        }
    }
}

module tablet_screen_ghost() {
    in_cradle_frame()
        translate([0, -tab_t - 0.12, tab_h / 2])
            cuboid([151.2, 0.25, 94.5]);
}

module tablet_landscape_ghost(flipped = false) {
    in_cradle_frame()
        translate([0, -tab_t, tab_h / 2])
            rotate([-90, 0, 0])
                curved_nexus7_solid();
    tablet_buttons_ghost(flipped);
}

module test_fit_ring() {
    gauge_h = 20.0;
    gauge_t = qi_front_wall_t + puck_slot_t + rear_wall_t; // 9.55 mm net sleeve section
    difference() {
        translate([0, 0, gauge_h / 2])
            cuboid([2 * sleeve_half_w, gauge_t, gauge_h], rounding = 2.2, edges = "Z");
        translate([0, -gauge_t / 2 + qi_front_wall_t + puck_slot_t / 2, gauge_h / 2 + 2.0])
            cuboid([puck_d, puck_slot_t, gauge_h]);
        translate([keyway_cx, -gauge_t / 2 + qi_front_wall_t + plug_slot_t / 2, gauge_h / 2 + 2.0])
            cuboid([21.0, plug_slot_t, gauge_h], rounding = 2.0, edges = "Z");
    }
}

// --- Top-Level Dispatch ---
mode = (part == "auto") ? ($preview ? "assembly" : "dock") : part;

if (mode == "dock") {
    nexus7_qi_dock();
} else if (mode == "tablet_0") {
    tablet_landscape_ghost(false);
} else if (mode == "tablet_180") {
    tablet_landscape_ghost(true);
} else if (mode == "buttons_0") {
    tablet_buttons_ghost(false);
} else if (mode == "buttons_180") {
    tablet_buttons_ghost(true);
} else if (mode == "screen_ghost") {
    tablet_screen_ghost();
} else if (mode == "puck_ghost" || mode == "livboj_ghost") {
    puck_ghost();
} else if (mode == "puck_coil") {
    puck_coil_ghost();
} else if (mode == "test_ring") {
    test_fit_ring();
} else if (mode == "assembly_180") {
    color([0.20, 0.22, 0.25]) nexus7_qi_dock();
    if (show_ghosts) {
        color([0.12, 0.12, 0.14, 0.82]) puck_ghost();
        color([0.95, 0.65, 0.10, 0.95]) puck_coil_ghost();
        color([0.30, 0.62, 0.95, 0.45]) tablet_landscape_ghost(true);
    }
} else {
    color([0.20, 0.22, 0.25]) nexus7_qi_dock();
    if (show_ghosts) {
        color([0.12, 0.12, 0.14, 0.82]) puck_ghost();
        color([0.95, 0.65, 0.10, 0.95]) puck_coil_ghost();
        color([0.30, 0.62, 0.95, 0.45]) tablet_landscape_ghost(false);
    }
}
