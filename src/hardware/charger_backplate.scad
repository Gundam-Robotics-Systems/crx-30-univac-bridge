// UNIVAC IX / Smart Battery Charger — Integrated Aluminum Mounting Backplate
// Material: 5052 or 6061-T6 Aluminum, 4.0 mm thick
// Bolt Pattern: 4x M6 clearance holes (6.6 mm) on 182 mm x 90 mm centers

$fn = 48;

// --- Parametric Dimensions (mm) ---
body_length      = 160.0;
body_width       = 110.0;
plate_thickness  = 4.0;
corner_radius    = 6.0;

// Integrated Mounting Ears
ear_extension    = 18.0;   // Protrusion past body_length on each side
ear_width        = 26.0;
bolt_hole_dia    = 6.6;    // M6 clearance hole
bolt_x_spacing   = 182.0;  // Center-to-center X
bolt_y_spacing   = 84.0;   // Center-to-center Y

// Internal PCB Standoffs (M3)
pcb_x_spacing    = 140.0;
pcb_y_spacing    = 90.0;
standoff_height  = 5.0;
standoff_od      = 7.0;
standoff_id      = 2.5;    // Tap drill for M3 x 0.5

module rounded_rect(l, w, h, r) {
    hull() {
        for (x = [-l/2 + r, l/2 - r])
            for (y = [-w/2 + r, w/2 - r])
                translate([x, y, 0])
                    cylinder(h = h, r = r);
    }
}

module backplate() {
    difference() {
        union() {
            // Main structural aluminum baseplate
            rounded_rect(body_length, body_width, plate_thickness, corner_radius);

            // Four integrated corner mounting ears
            for (sx = [-1, 1]) {
                for (sy = [-1, 1]) {
                    translate([sx * (body_length/2 + ear_extension/2 - corner_radius),
                               sy * (bolt_y_spacing/2),
                               0])
                        rounded_rect(ear_extension + corner_radius*2, ear_width, plate_thickness, 5.0);
                }
            }

            // Internal PCB mounting bosses
            for (px = [-pcb_x_spacing/2, pcb_x_spacing/2]) {
                for (py = [-pcb_y_spacing/2, pcb_y_spacing/2]) {
                    translate([px, py, plate_thickness])
                        cylinder(h = standoff_height, d = standoff_od);
                }
            }
        }

        // 4x M6 Chassis Mounting Holes in Ears
        for (bx = [-bolt_x_spacing/2, bolt_x_spacing/2]) {
            for (by = [-bolt_y_spacing/2, bolt_y_spacing/2]) {
                translate([bx, by, -1])
                    cylinder(h = plate_thickness + 2, d = bolt_hole_dia);
            }
        }

        // 4x M3 PCB Standoff Pilot Holes (Blind or Through)
        for (px = [-pcb_x_spacing/2, pcb_x_spacing/2]) {
            for (py = [-pcb_y_spacing/2, pcb_y_spacing/2]) {
                translate([px, py, 1.0])
                    cylinder(h = plate_thickness + standoff_height + 1, d = standoff_id);
            }
        }
    }
}

backplate();
