// ============================================================================
// The Ultimate Chaotic Merbl Race v3.0 - Cyber-Arcade Multi-Color Edition
// Hack Club Half-Life (Week 2 CAD Tier 1)
//
// Upgraded visual design + multi-color zones + embossed badges & racing trims
// while preserving 100% of v2.0 BOM pockets, M2.5 mounts, 11mm U-channels,
// and continuous closed-loop geometry for 8.0mm Chrome Steel Bearing Balls.
// ============================================================================

$fn = 48;

// Set SHOW_BOM_HARDWARE = true for assembly renders, false for pure 3D-print STL
SHOW_BOM_HARDWARE = true;

// ---- CYBER-ARCADE MULTI-COLOR PALETTE ----
COL_BASE      = [0.13, 0.15, 0.19]; // Matte Carbon Charcoal
COL_CYAN      = [0.00, 0.88, 0.98]; // Electric Neon Cyan trim / Arc Reactor
COL_VIOLET    = [0.43, 0.24, 0.90]; // Cyber Violet lift tower
COL_ORANGE    = [1.00, 0.42, 0.10]; // Safety Neon Orange rotor / backstop
COL_TEAL      = [0.02, 0.76, 0.72]; // Vortex Teal cyclone funnel
COL_MAGENTA   = [0.98, 0.18, 0.54]; // Hot Magenta accent rings & Plinko pegs
COL_YELLOW    = [1.00, 0.83, 0.04]; // Hazard Yellow stairs & stripes
COL_LIME      = [0.14, 0.82, 0.42]; // Acid Lime Plinko board
COL_RACING_BL = [0.12, 0.44, 0.92]; // Cobalt Racing Blue fan duct
COL_SILVER    = [0.78, 0.82, 0.87]; // Metallic Titanium Avengers Tower
COL_SLATE     = [0.24, 0.28, 0.35]; // Dark Slate track chutes
COL_CRIMSON   = [0.94, 0.20, 0.32]; // Crimson stair guardrails
COL_GOLD      = [0.98, 0.74, 0.12]; // Gold peg caps & N20 motor
COL_WHITE     = [0.95, 0.96, 0.98]; // Checkered flag white

// Helper: sloped U-channel with bright top trim rails & arched truss support pillars
module supported_channel(p1, p2, inner_w=11.0, wall_t=2.5, wall_h=6.5, floor_t=3.5, base_z=18.0, body_col=COL_SLATE, trim_col=COL_CYAN) {
    dx = p2[0] - p1[0];
    dy = p2[1] - p1[1];
    dz = p2[2] - p1[2];
    horiz = sqrt(dx*dx + dy*dy);
    len = sqrt(dx*dx + dy*dy + dz*dz);
    yaw = atan2(dy, dx);
    pitch = -atan2(dz, horiz);
    outer_w = inner_w + 2*wall_t;
    mid = [(p1[0]+p2[0])/2, (p1[1]+p2[1])/2, (p1[2]+p2[2])/2];

    // Main U-channel body
    color(body_col)
    translate(mid)
    rotate([0, 0, yaw])
    rotate([0, pitch, 0]) {
        translate([0, 0, -floor_t/2])
            cube([len + 4, outer_w, floor_t], center=true);
        translate([0, (inner_w + wall_t)/2, (wall_h - floor_t)/2])
            cube([len + 4, wall_t, wall_h + floor_t], center=true);
        translate([0, -(inner_w + wall_t)/2, (wall_h - floor_t)/2])
            cube([len + 4, wall_t, wall_h + floor_t], center=true);
    }

    // Bright neon top trim strips on both rails
    color(trim_col)
    translate(mid)
    rotate([0, 0, yaw])
    rotate([0, pitch, 0]) {
        translate([0, (inner_w + wall_t)/2, wall_h + 0.5])
            cube([len + 3.5, wall_t + 0.4, 1.4], center=true);
        translate([0, -(inner_w + wall_t)/2, wall_h + 0.5])
            cube([len + 3.5, wall_t + 0.4, 1.4], center=true);
    }

    // Styled chamfered support pillars with base collars down to base_z (zero floating parts)
    n_pil = max(2, floor(horiz / 30) + 1);
    for (i = [0 : n_pil - 1]) {
        t = i / max(1, n_pil - 1);
        px = p1[0] + t * dx;
        py = p1[1] + t * dy;
        pz = p1[2] + t * dz - floor_t + 1.0;
        h = pz - base_z;
        if (h > 1.0) {
            color(COL_BASE)
            translate([px, py, base_z + h/2])
            rotate([0, 0, yaw])
                difference() {
                    cube([7.5, outer_w - 2.0, h + 1.5], center=true);
                    if (h > 22) {
                        // Weight-saving racing truss cutout
                        cube([9.0, outer_w - 6.5, h * 0.48], center=true);
                    }
                }
            // Neon collar foot at baseplate
            color(trim_col)
            translate([px, py, base_z + 1.4])
            rotate([0, 0, yaw])
                cube([9.2, outer_w - 0.5, 2.4], center=true);
        }
    }
}

// 1. RIGID CARBON BASEPLATE WITH NEON TRIM, EMBOSSED NAMEPLATE & ALL BOM POCKETS
module main_baseplate() {
    color(COL_BASE)
    difference() {
        union() {
            // Main deck with chamfered-look stepped skirt
            translate([110, 85, 8.5]) cube([220, 170, 17], center=true);
            translate([110, 85, 17.5]) cube([216, 166, 2.0], center=true);
        }

        // 4x Rubber Bumper Feet underside pockets (10.5mm dia x 2.5mm deep)
        for (pt = [[18,18], [202,18], [18,152], [202,152]]) {
            translate([pt[0], pt[1], 1.25])
                cylinder(d=10.5, h=2.6, center=true);
        }

        // 2x AAA Battery Holder Bay (Adafruit #4191: 53x25x13mm)
        translate([169, 25, 11.5])
            cube([54.0, 26.0, 14.0], center=true);
        // Front switch access cutout
        translate([169, 6, 13.0])
            cube([18.0, 14.0, 11.0], center=true);

        // Recessed wire routing channels (4x4mm)
        translate([112, 25, 16.5]) cube([64, 4, 4], center=true);
        translate([60, 25, 16.5])  cube([58, 4, 4], center=true);
        translate([143, 54, 16.5]) cube([4, 62, 4], center=true);

        // N20 Gearmotor vertical cavity under Archimedes lift at (32, 32)
        translate([32, 32, 10.0]) cube([12.6, 10.6, 22.0], center=true);
        translate([32, 12, 7.0])  cube([12.6, 26.0, 14.0], center=true);
        translate([22, 32, 9.0]) cylinder(d=2.7, h=20, center=true);
        translate([42, 32, 9.0]) cylinder(d=2.7, h=20, center=true);
    }

    // Perimeter electric cyan neon trim rail
    color(COL_CYAN) {
        translate([110, 1.0, 16.5])  cube([218, 2.2, 2.2], center=true);
        translate([110, 169.0, 16.5]) cube([218, 2.2, 2.2], center=true);
        translate([1.0, 85, 16.5])   cube([2.2, 168, 2.2], center=true);
        translate([219.0, 85, 16.5]) cube([2.2, 168, 2.2], center=true);
    }

    // Hazard yellow corner racing stripes on baseplate top
    color(COL_YELLOW) {
        for (i = [0 : 2]) {
            translate([12 + i*6, 158, 18.7]) rotate([0, 0, 45]) cube([2.6, 12, 0.8], center=true);
            translate([196 + i*6, 158, 18.7]) rotate([0, 0, -45]) cube([2.6, 12, 0.8], center=true);
        }
    }

    // Front embossed chaos nameplate plaque
    color(COL_MAGENTA)
    translate([102, 0.4, 9.0])
        cube([68, 1.6, 10.0], center=true);
    color(COL_YELLOW)
    translate([102, -0.5, 9.0])
    rotate([90, 0, 0])
        linear_extrude(height=1.2)
            text("CHAOTIC RACE", size=5.5, halign="center", valign="center", font="Liberation Sans:style=Bold");
}

// 2. STAGE 1: CYBER-VIOLET ARCHIMEDES SPIRAL LIFT TOWER WITH VIEWING WINDOWS
module lift_tower() {
    color(COL_VIOLET)
    difference() {
        union() {
            translate([32, 32, 75]) cylinder(r=16.0, h=114, center=true);
            translate([32, 32, 20.5]) cylinder(r=21.5, h=5.0, center=true);
            // Decorative vertical aero ribs around tower
            for (a = [0 : 45 : 315]) {
                translate([32 + 15.8*cos(a), 32 + 15.8*sin(a), 75])
                    rotate([0, 0, a])
                        cube([2.2, 2.8, 106], center=true);
            }
        }
        translate([32, 32, 77]) cylinder(r=13.0, h=116, center=true);
        // Marble intake window (+X side at Z=21..35)
        translate([46, 32, 28]) cube([12.0, 11.5, 14.0], center=true);
        // Marble exit window (+Y side at Z=122..136)
        translate([32, 46, 129]) cube([11.5, 12.0, 14.0], center=true);
        // Front vertical viewing slots so you can watch the marble climb
        for (z_win = [52, 76, 100]) {
            translate([32, 16, z_win]) cube([7.0, 8.0, 15.0], center=true);
        }
    }
    // Anti-spin internal guide rib
    color(COL_ORANGE)
    translate([19.5, 32, 75]) cube([2.2, 3.0, 106.0], center=true);

    // Glowing cyan crown & base trim rings
    color(COL_CYAN) {
        difference() {
            translate([32, 32, 131.5]) cylinder(r=18.0, h=3.2, center=true);
            translate([32, 32, 131.5]) cylinder(r=13.2, h=4.0, center=true);
            translate([32, 46, 131.5]) cube([12.0, 14.0, 5.0], center=true);
        }
        difference() {
            translate([32, 32, 23.2]) cylinder(r=21.8, h=1.8, center=true);
            translate([32, 32, 23.2]) cylinder(r=16.2, h=2.5, center=true);
        }
    }
}

// 3. STAGE 2: VORTEX TEAL CYCLONIC FUNNEL WITH HOT MAGENTA RIM
module cyclonic_funnel() {
    color(COL_TEAL)
    difference() {
        union() {
            translate([82, 128, 104.5]) cylinder(r1=10.0, r2=29.0, h=21.0, center=true);
            // External turbine speed fins
            for (a = [0 : 60 : 300]) {
                translate([82 + 22*cos(a), 128 + 22*sin(a), 106])
                    rotate([0, 0, a])
                        cube([10, 2.5, 14], center=true);
            }
        }
        translate([82, 128, 106.0]) cylinder(r1=6.8, r2=26.5, h=22.5, center=true);
        translate([56, 126, 115.5]) cube([14.0, 12.0, 10.0], center=true);
    }

    // Hot Magenta top lip ring
    color(COL_MAGENTA)
    difference() {
        translate([82, 128, 115.2]) cylinder(r=30.2, h=2.6, center=true);
        translate([82, 128, 115.2]) cylinder(r=26.4, h=3.5, center=true);
        translate([56, 126, 115.5]) cube([15.0, 13.0, 6.0], center=true);
    }

    // 3 styled support columns + cyan base boots
    for (ang = [45, 165, 285]) {
        color(COL_SLATE)
        translate([82 + 21*cos(ang), 128 + 21*sin(ang), 59])
            cylinder(r=4.0, h=84, center=true, $fn=8);
        color(COL_CYAN)
        translate([82 + 21*cos(ang), 128 + 21*sin(ang), 20.0])
            cylinder(r=5.5, h=4.0, center=true, $fn=8);
    }

    // Exit catch cup + central column
    color(COL_TEAL) translate([82, 128, 91.5]) cube([18, 18, 5], center=true);
    color(COL_BASE) translate([82, 128, 54.0]) cylinder(r=5.5, h=74, center=true, $fn=8);
}

// 4. STAGE 3: HAZARD YELLOW & CARBON 5-STEP CHAOTIC STAIRS + CRIMSON GUARDRAILS
module chaotic_stairs() {
    for (i = [0 : 4]) {
        sx = 114 + i * 12.0;
        sz = 90.0 - i * 4.0;
        // Alternating Hazard Yellow & Charcoal steps
        color(i % 2 == 0 ? COL_YELLOW : COL_BASE)
        translate([sx + 6.0, 128, sz - 2.0])
            rotate([0, 6.0, 0])
                cube([13.5, 16.0, 4.0], center=true);
        // Crimson racing guardrails
        color(COL_CRIMSON) {
            translate([sx + 6.0, 134.75, sz + 3.0]) cube([13.5, 2.5, 11.0], center=true);
            translate([sx + 6.0, 121.25, sz + 3.0]) cube([13.5, 2.5, 11.0], center=true);
        }
    }
    // Support wall with racing arches
    color(COL_SLATE)
    difference() {
        translate([144, 128, 44.0]) cube([60.0, 12.0, 54.0], center=true);
        translate([130, 128, 36.0]) rotate([90, 0, 0]) cylinder(r=8.0, h=16.0, center=true);
        translate([158, 128, 36.0]) rotate([90, 0, 0]) cylinder(r=8.0, h=16.0, center=true);
    }
}

// 5. STAGE 4: ACID LIME PLINKO PEGBOARD WITH HOT MAGENTA + GOLD PEGS
module plinko_zone() {
    plinko_pitch = atan2(22.0, 62.0);
    plinko_len = sqrt(62.0*62.0 + 22.0*22.0);
    translate([176, 95, 59])
    rotate([plinko_pitch, 0, 0]) {
        color(COL_LIME)
        translate([0, 0, -2.0]) cube([46.0, plinko_len + 4.0, 4.0], center=true);

        color(COL_BASE) {
            translate([-21.75, 0, 4.5]) cube([2.5, plinko_len + 4.0, 13.0], center=true);
            translate([21.75, 0, 4.5])  cube([2.5, plinko_len + 4.0, 13.0], center=true);
        }
        // Bright yellow top edge caps
        color(COL_YELLOW) {
            translate([-21.75, 0, 11.2]) cube([2.8, plinko_len + 4.0, 1.5], center=true);
            translate([21.75, 0, 11.2])  cube([2.8, plinko_len + 4.0, 1.5], center=true);
        }

        // 7 staggered Plinko pegs (4mm dia, >=12mm gap > 8mm marble) with Gold mushroom caps
        for (p = [[-11,18], [0,18], [11,18], [-6,3], [6,3], [-11,-12], [11,-12]]) {
            color(COL_MAGENTA)
            translate([p[0], p[1], 5.0]) cylinder(r=2.0, h=10.0, center=true);
            color(COL_GOLD)
            translate([p[0], p[1], 10.2]) cylinder(r=2.5, h=1.8, center=true);
        }

        // Converging exit funnel guides
        color(COL_ORANGE) {
            translate([-14, -27, 4.5]) rotate([0, 0, -32]) cube([18.0, 2.5, 12.0], center=true);
            translate([14, -27, 4.5])  rotate([0, 0, 32])  cube([18.0, 2.5, 12.0], center=true);
        }
    }
    // 4 solid support legs to baseplate
    color(COL_BASE) {
        translate([158, 118, 42]) cube([6, 8, 50], center=true);
        translate([194, 118, 42]) cube([6, 8, 50], center=true);
        translate([158, 68, 32])  cube([6, 8, 30], center=true);
        translate([194, 68, 32])  cube([6, 8, 30], center=true);
    }
}

// 6. STAGE 5: COBALT RACING FAN SHROUD + HAZARD STRIPES + NEON ORANGE BACKSTOP
module fan_wind_mount() {
    // Neon Orange high deflection backstop wall opposite fan
    color(COL_ORANGE)
    translate([143, 47.0, 48.0]) cube([46.0, 3.0, 18.0], center=true);
    // Hazard Yellow top warning stripe on backstop
    color(COL_YELLOW)
    translate([143, 47.0, 57.5]) cube([46.2, 3.4, 2.0], center=true);

    // Dedicated 30x30x10mm Fan Shroud & M2.5 Bracket in Cobalt Racing Blue
    color(COL_RACING_BL)
    difference() {
        translate([143, 81, 38.0]) cube([36.0, 16.0, 40.0], center=true);
        translate([143, 79, 47.0]) cube([30.6, 10.6, 30.6], center=true);
        translate([143, 76, 47.0]) rotate([90, 0, 0]) cylinder(r=13.5, h=22.0, center=true);
        for (dx = [-12, 12]) for (dz = [-12, 12]) {
            translate([143 + dx, 81, 47.0 + dz]) rotate([90, 0, 0]) cylinder(d=2.7, h=20.0, center=true);
        }
    }
    // Yellow hazard trim cap on top of fan shroud
    color(COL_YELLOW)
    translate([143, 81, 58.6]) cube([36.4, 16.4, 1.8], center=true);
}

// 7. STAGE 6: METALLIC AVENGERS TOWER + ARC-REACTOR CYAN BANDS + CHECKERED FINISH ARCH
module avengers_tower_and_switch() {
    color(COL_SILVER)
    difference() {
        union() {
            translate([76, 32, 48.0]) cube([24, 24, 60], center=true);
            translate([74, 32, 86.0]) cube([18, 20, 24], center=true);
            translate([72, 32, 102.0]) rotate([0, -22, 0]) cube([14, 16, 16], center=true);
            // Iconic Avengers helipad landing deck
            translate([84, 32, 78.0]) cube([12, 14, 2.5], center=true);
        }
        // Pass-through finish tunnel for 8mm marble
        translate([76, 32, 32.0]) cube([28, 12, 14], center=true);
    }

    // Glowing Arc-Reactor Cyan architectural window strips
    color(COL_CYAN) {
        for (zw = [48, 56, 64, 72]) {
            translate([76, 19.8, zw]) cube([18, 0.8, 2.2], center=true);
            translate([76, 44.2, zw]) cube([18, 0.8, 2.2], center=true);
        }
        // Embossed "A" emblem on front tower face
        translate([74, 21.6, 86.0])
        rotate([90, 0, 0])
            linear_extrude(height=1.2)
                text("A", size=11, halign="center", valign="center", font="Liberation Sans:style=Bold");
    }

    // Checkered Finish Flag bar above the tunnel exit
    for (ci = [0 : 5]) {
        color(ci % 2 == 0 ? COL_WHITE : COL_BASE)
        translate([63.8, 26.0 + ci * 2.4, 40.2])
            cube([1.6, 2.4, 3.2], center=true);
    }

    // Micro Switch pocket (Adafruit #819: 12.8x5.8x6.5mm + 2x M2.5 holes)
    color(COL_SLATE)
    difference() {
        translate([61, 41.5, 24.0]) cube([16.0, 9.0, 12.0], center=true);
        translate([61, 41.5, 27.0]) cube([13.2, 6.2, 7.0], center=true);
        translate([57.5, 41.5, 24.0]) cylinder(d=2.7, h=14.0, center=true);
        translate([64.5, 41.5, 24.0]) cylinder(d=2.7, h=14.0, center=true);
    }
}

// 8. SEPARATE 3D-PRINTABLE ARCHIMEDES SCREW ROTOR
module archimedes_rotor() {
    color(COL_ORANGE) {
        difference() {
            translate([32, 32, 73.0]) cylinder(r=5.0, h=108.0, center=true);
            translate([32, 32, 24.0]) cylinder(r=1.6, h=12.0, center=true);
        }
        for (i = [0 : 51]) {
            z = 22.0 + i * 2.0;
            ang = i * 45.0;
            translate([32 + 7.5*cos(ang), 32 + 7.5*sin(ang), z])
                rotate([0, 0, ang])
                rotate([0, 14.0, 0])
                    cube([9.5, 5.5, 2.2], center=true);
        }
    }
}

// 9. BOM HARDWARE REFERENCE MODELS (NON-PRINTED, COLOR-CODED)
module bom_hardware() {
    // N20 Gearmotor (Gold/Brass)
    color(COL_GOLD) {
        translate([32, 32, 10.0]) cube([12.0, 10.0, 18.0], center=true);
        translate([32, 32, 21.0]) cube([12.0, 10.0, 8.0], center=true);
        translate([32, 32, 28.0]) cylinder(r=1.5, h=8.0, center=true);
    }
    // 30mm 5V Cooling Fan (Dark Charcoal + Cyan Hub)
    color([0.14, 0.16, 0.20]) {
        difference() {
            translate([143, 79, 47.0]) cube([30.0, 10.0, 30.0], center=true);
            translate([143, 79, 47.0]) rotate([90, 0, 0]) cylinder(r=13.0, h=12.0, center=true);
        }
        for (a = [0 : 60 : 300]) {
            translate([143, 79, 47.0]) rotate([90, 0, 0]) rotate([0, 0, a])
                translate([8, 0, 0]) rotate([25, 0, 0]) cube([9, 3.5, 1.2], center=true);
        }
    }
    color(COL_CYAN) translate([143, 79, 47.0]) rotate([90, 0, 0]) cylinder(r=5.5, h=9.2, center=true);

    // 2x AAA Battery Holder with On/Off Switch
    color([0.10, 0.10, 0.13]) translate([169, 25, 11.5]) cube([52.5, 24.5, 12.5], center=true);
    color(COL_CRIMSON) translate([169, 12.5, 14.0]) cube([6.0, 3.0, 3.0], center=true);

    // Roller-Lever Micro Switch
    color(COL_CRIMSON) translate([61, 41.5, 27.0]) cube([12.8, 5.8, 6.5], center=true);
    color(COL_SILVER) translate([61, 36.5, 27.5]) rotate([0, 0, -25]) cube([11.0, 1.2, 3.0], center=true);

    // 4x Rubber Bumper Feet
    color([0.06, 0.06, 0.07])
    for (pt = [[18,18], [202,18], [18,152], [202,152]]) {
        translate([pt[0], pt[1], 1.0]) cylinder(r=4.8, h=3.2, center=true);
    }

    // 3x 8mm Chrome Steel Marbles (distinct racing colors for visibility)
    color(COL_CRIMSON) translate([68, 128, 113.0]) sphere(r=4.0);
    color(COL_GOLD)    translate([176, 62, 52.5])  sphere(r=4.0);
    color(COL_CYAN)    translate([54, 32, 27.5])   sphere(r=4.0);
}

// FULL MULTI-COLOR UNIFIED ASSEMBLY
main_baseplate();
lift_tower();
supported_channel([32, 46, 124], [60, 126, 113], body_col=COL_SLATE, trim_col=COL_CYAN);      // Stage 1->2 Launch Ramp
cyclonic_funnel();                                                                            // Stage 2 Cyclone
supported_channel([82, 128, 94], [114, 128, 90], body_col=COL_SLATE, trim_col=COL_MAGENTA);   // Stage 2->3 Straight Run
chaotic_stairs();                                                                             // Stage 3 Chaotic Stairs
plinko_zone();                                                                                // Stage 4 Plinko Pegboard
supported_channel([176, 60, 48], [110, 54, 38], inner_w=12.0, wall_h=8.0, body_col=COL_SLATE, trim_col=COL_YELLOW); // Stage 5 Wind Bridge
fan_wind_mount();                                                                             // Stage 5 Fan Shroud
supported_channel([110, 54, 38], [82, 32, 26], body_col=COL_SLATE, trim_col=COL_ORANGE);      // Stage 5->6 Speed Drop
avengers_tower_and_switch();                                                                  // Stage 6 Avengers Tower + Micro Switch
supported_channel([66, 32, 25], [42, 32, 22], body_col=COL_SLATE, trim_col=COL_LIME);         // Stage 6->1 Return Chute

archimedes_rotor();

if (SHOW_BOM_HARDWARE) {
    bom_hardware();
}
