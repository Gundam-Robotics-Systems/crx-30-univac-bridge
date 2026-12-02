// King County Metro Custom Charger Backplate — 3/4" Bolt Heavy-Duty Mount
// Material: 6061-T6 Aluminum, 6.35 mm (1/4") thick
// Fastener Spec: 3/4"-10 or 3/4"-16 SAE Grade 8 Bolts (20.6 mm / 13/16" clearance holes)

$fn = 64;

// --- Configuration Toggle ---
use_four_bolts   = false;  // false = 2-bolt centerline ears (compact), true = 4-bolt corner ears

// --- Parametric Dimensions (mm) ---
body_length      = 165.0;
body_width       = 115.0;
plate_thickness  = 6.35;   // 1/4" heavy-duty aluminum plate
corner_radius    = 8.0;

// 3/4" Bolt & Ear Geometry (13/16" hole = 20.64 mm; 3/4" washer OD = 37.3 mm)
bolt_hole_dia    = 20.64;  // 13/16" standard clearance for 3/4" bolt
ear_extension    = 46.0;   // Extends past body to clear 1-1/8" socket + washer
ear_width        = 48.0;   // Supports full 37.3 mm OD hardened washer with edge margin
bolt_x_spacing   = 212.0;  // Center-to-center X between 3/4" bolt centers
bolt_y_spacing   = 82.0;   // Center-to-center Y (used only if use_four_bolts = true)

// Internal PCB Standoffs (M3)
pcb_x_spacing    = 140.0;
pcb_y_spacing    = 90.0;
standoff_height  = 6.0;
standoff_od      = 8.0;
standoff_id      = 2.5;    // Tap drill for M3 x 0.5

module rounded_rect(l, w, h, r) {
    hull() {
        for (x = [-l/2 + r, l/2 - r])
            for (y = [-w/2 + r, w/2 - r])
                translate([x, y, 0])
                    cylinder(h = h, r = r);
    }
}

module metro_backplate() {
    y_positions = use_four_bolts ? [-bolt_y_spacing/2, bolt_y_spacing/2] :;

    difference() {
        union() {
            // Main 1/4" structural aluminum baseplate
            rounded_rect(body_length, body_width, plate_thickness, corner_radius);

            // Heavy-duty 3/4" bolt mounting ears
            for (sx = [-1, 1]) {
                for (by = y_positions) {
                    translate([sx * (body_length/2 + ear_extension/2 - corner_radius),
                               by,
                               0])
                        rounded_rect(ear_extension + corner_radius*2, ear_width, plate_thickness, 8.0);
                }
            }

            // Internal PCB mounting standoffs
            for (px = [-pcb_x_spacing/2, pcb_x_spacing/2]) {
                for (py = [-pcb_y_spacing/2, pcb_y_spacing/2]) {
                    translate([px, py, plate_thickness])
                        cylinder(h = standoff_height, d = standoff_od);
                }
            }
        }

        // 3/4" Bolt Clearance Holes (20.64 mm)
        for (bx = [-bolt_x_spacing/2, bolt_x_spacing/2]) {
            for (by = y_positions) {
                translate([bx, by, -1])
                    cylinder(h = plate_thickness + 2, d = bolt_hole_dia);
            }
        }

        // Internal M3 PCB Standoff Holes
        for (px = [-pcb_x_spacing/2, pcb_x_spacing/2]) {
            for (py = [-pcb_y_spacing/2, pcb_y_spacing/2]) {
                translate([px, py, 1.5])
                    cylinder(h = plate_thickness + standoff_height + 1, d = standoff_id);
            }
        }
    }
}

metro_backplate();
