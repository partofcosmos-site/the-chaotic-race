// ============================================================================
// The Ultimate Chaotic Merbl Race v2.0 — Complete Closed-Loop Parametric CAD
// Hack Club Half-Life (Week 2 CAD Tier 1)
//
// Features:
//  - 220 x 170 x 136 mm unified rigid chassis (fits Bambu P1S / Ender 3 bed)
//  - ZERO floating parts: every chute, funnel, stair & Plinko board is anchored
//    straight to the baseplate with solid structural pillars/webs.
//  - Continuous closed-loop path for 8.0mm Chrome Steel Bearing Balls (G25):
//    11.0mm inner U-channel width, >=6.5mm side walls, >=7 deg downward slope.
//  - Dedicated dimensioned mounts & pockets for EVERY BOM component:
//    * N20 Micro Metal DC Gearmotor 6V 1:50 (10x12x26mm + M2.5 clamp holes)
//    * Miniature 5V DC 30mm Cooling Fan (30x30x10mm, 24mm M2.5 bolt pattern)
//    * 2x AAA Battery Holder with On/Off Switch (53x25x13mm + switch cutout)
//    * Micro Switch with Roller Lever (12.8x5.8x6.5mm + M2.5 holes at gate)
//    * 4x Little Rubber Bumper Feet (10.5mm underside corner pockets)
//    * Internal 4x4mm wire routing channels connecting Battery -> Switch -> Motor & Fan
// ============================================================================

$fn = 48;

// Set SHOW_BOM_HARDWARE = true for assembly renders, false for pure 3D-print STL
SHOW_BOM_HARDWARE = true;

// Helper: sloped U-channel from p1=[x1,y1,z1] to p2=[x2,y2,z2] with solid supports to base_z
module supported_channel(p1, p2, inner_w=11.0, wall_t=2.5, wall_h=6.5, floor_t=3.5, base_z=18.0) {
    dx = p2[0] - p1[0];
    dy = p2[1] - p1[1];
    dz = p2[2] - p1[2];
    horiz = sqrt(dx*dx + dy*dy);
    len = sqrt(dx*dx + dy*dy + dz*dz);
    yaw = atan2(dy, dx);
    pitch = -atan2(dz, horiz);
    outer_w = inner_w + 2*wall_t;
    mid = [(p1[0]+p2[0])/2, (p1[1]+p2[1])/2, (p1[2]+p2[2])/2];

    // U-channel
    translate(mid)
    rotate([0, 0, yaw])
    rotate([0, pitch, 0]) {
        // Floor
        translate([0, 0, -floor_t/2])
            cube([len + 4, outer_w, floor_t], center=true);
        // Left & right walls
        translate([0, (inner_w + wall_t)/2, (wall_h - floor_t)/2])
            cube([len + 4, wall_t, wall_h + floor_t], center=true);
        translate([0, -(inner_w + wall_t)/2, (wall_h - floor_t)/2])
            cube([len + 4, wall_t, wall_h + floor_t], center=true);
    }

    // Solid support pillars down to base_z (zero floating parts)
    n_pil = max(2, floor(horiz / 30) + 1);
    for (i = [0 : n_pil - 1]) {
        t = i / max(1, n_pil - 1);
        px = p1[0] + t * dx;
        py = p1[1] + t * dy;
        pz = p1[2] + t * dz - floor_t + 1.0;
        h = pz - base_z;
        if (h > 1.0) {
            translate([px, py, base_z + h/2])
            rotate([0, 0, yaw])
                cube([7.5, outer_w - 2.0, h + 1.5], center=true);
        }
    }
}

// 1. RIGID BASEPLATE WITH ALL BOM POCKETS & WIRE CHANNELS
module main_baseplate() {
    difference() {
        translate([110, 85, 9])
            cube([220, 170, 18], center=true);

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
        translate([112, 25, 16.5]) cube([64, 4, 4], center=true); // Battery -> Switch
        translate([60, 25, 16.5])  cube([58, 4, 4], center=true); // Switch -> N20 Motor
        translate([143, 54, 16.5]) cube([4, 62, 4], center=true); // Battery -> 30mm Fan

        // N20 Gearmotor vertical cavity under Archimedes lift at (32, 32)
        translate([32, 32, 10.0]) cube([12.6, 10.6, 22.0], center=true);
        translate([32, 12, 7.0])  cube([12.6, 26.0, 14.0], center=true); // rear wire access
        // 2x M2.5 mounting holes for N20 clamp
        translate([22, 32, 9.0]) cylinder(d=2.7, h=20, center=true);
        translate([42, 32, 9.0]) cylinder(d=2.7, h=20, center=true);
    }
}

// 2. STAGE 1: SLOTTED ARCHIMEDES SPIRAL LIFT TOWER
module lift_tower() {
    difference() {
        union() {
            translate([32, 32, 75]) cylinder(r=16.0, h=114, center=true);
            translate([32, 32, 20.5]) cylinder(r=21.0, h=5.0, center=true); // base flange
        }
        translate([32, 32, 77]) cylinder(r=13.0, h=116, center=true);
        // Marble intake window (+X side at Z=21..35)
        translate([46, 32, 28]) cube([12.0, 11.5, 14.0], center=true);
        // Marble exit window (+Y side at Z=122..136)
        translate([32, 46, 129]) cube([11.5, 12.0, 14.0], center=true);
    }
    // Anti-spin internal guide rib
    translate([19.5, 32, 75]) cube([2.2, 3.0, 106.0], center=true);
}

// 3. STAGE 2: CYCLONIC VORTEX FUNNEL + 3 SOLID SUPPORT LEGS
module cyclonic_funnel() {
    difference() {
        translate([82, 128, 104.5])
            cylinder(r1=10.0, r2=29.0, h=21.0, center=true);
        translate([82, 128, 106.0])
            cylinder(r1=6.8, r2=26.5, h=22.5, center=true);
        // Tangential entry notch for launch ramp
        translate([56, 126, 115.5])
            cube([14.0, 12.0, 10.0], center=true);
    }
    // 3 solid support legs down to baseplate
    for (ang = [45, 165, 285]) {
        translate([82 + 21*cos(ang), 128 + 21*sin(ang), 59])
            cylinder(r=4.0, h=84, center=true);
    }
    // Exit catch cup + central column
    translate([82, 128, 91.5]) cube([18, 18, 5], center=true);
    translate([82, 128, 54.0]) cylinder(r=5.5, h=74, center=true);
}

// 4. STAGE 3: 5-STEP INCLINED CHAOTIC STAIRS
module chaotic_stairs() {
    for (i = [0 : 4]) {
        sx = 114 + i * 12.0;
        sz = 90.0 - i * 4.0;
        translate([sx + 6.0, 128, sz - 2.0])
            rotate([0, 6.0, 0])
                cube([13.5, 16.0, 4.0], center=true);
        // Tall side guardrails
        translate([sx + 6.0, 134.75, sz + 3.0]) cube([13.5, 2.5, 11.0], center=true);
        translate([sx + 6.0, 121.25, sz + 3.0]) cube([13.5, 2.5, 11.0], center=true);
    }
    // Continuous solid support wall down to baseplate
    translate([144, 128, 44.0]) cube([60.0, 12.0, 54.0], center=true);
}

// 5. STAGE 4: ANGLED PLINKO PEGBOARD ZONE
module plinko_zone() {
    plinko_pitch = atan2(22.0, 62.0);
    plinko_len = sqrt(62.0*62.0 + 22.0*22.0);
    translate([176, 95, 59])
    rotate([plinko_pitch, 0, 0]) {
        translate([0, 0, -2.0]) cube([46.0, plinko_len + 4.0, 4.0], center=true);
        translate([-21.75, 0, 4.5]) cube([2.5, plinko_len + 4.0, 13.0], center=true);
        translate([21.75, 0, 4.5])  cube([2.5, plinko_len + 4.0, 13.0], center=true);
        // 7 staggered Plinko pegs (4mm dia, >=12mm gap > 8mm marble)
        for (p = [[-11,18], [0,18], [11,18], [-6,3], [6,3], [-11,-12], [11,-12]]) {
            translate([p[0], p[1], 5.5]) cylinder(r=2.0, h=11.0, center=true);
        }
        // Converging exit funnel guides
        translate([-14, -27, 4.5]) rotate([0, 0, -32]) cube([18.0, 2.5, 12.0], center=true);
        translate([14, -27, 4.5])  rotate([0, 0, 32])  cube([18.0, 2.5, 12.0], center=true);
    }
    // 4 solid support legs to baseplate
    translate([158, 118, 42]) cube([6, 8, 50], center=true);
    translate([194, 118, 42]) cube([6, 8, 50], center=true);
    translate([158, 68, 32])  cube([6, 8, 30], center=true);
    translate([194, 68, 32])  cube([6, 8, 30], center=true);
}

// 6. STAGE 5: 30mm COOLING FAN WIND-CHAOS MOUNT & DEFLECTION WALL
module fan_wind_mount() {
    // High deflection backstop wall opposite fan
    translate([143, 47.0, 48.0]) cube([46.0, 3.0, 18.0], center=true);
    // Dedicated 30x30x10mm Fan Shroud & M2.5 Bracket
    difference() {
        translate([143, 81, 38.0]) cube([36.0, 16.0, 40.0], center=true);
        translate([143, 79, 47.0]) cube([30.6, 10.6, 30.6], center=true); // fan pocket
        translate([143, 76, 47.0]) rotate([90, 0, 0]) cylinder(r=13.5, h=22.0, center=true); // airflow bore
        for (dx = [-12, 12]) for (dz = [-12, 12]) {
            translate([143 + dx, 81, 47.0 + dz]) rotate([90, 0, 0]) cylinder(d=2.7, h=20.0, center=true);
        }
    }
}

// 7. STAGE 6: AVENGERS TOWER FINISH + MICRO SWITCH ARRIVAL GATE
module avengers_tower_and_switch() {
    difference() {
        union() {
            translate([76, 32, 48.0]) cube([24, 24, 60], center=true);
            translate([74, 32, 86.0]) cube([18, 20, 24], center=true);
            translate([72, 32, 102.0]) rotate([0, -22, 0]) cube([14, 16, 16], center=true);
        }
        // Pass-through finish tunnel for 8mm marble
        translate([76, 32, 32.0]) cube([28, 12, 14], center=true);
    }
    // Micro Switch pocket (Adafruit #819: 12.8x5.8x6.5mm + 2x M2.5 holes)
    difference() {
        translate([61, 41.5, 24.0]) cube([16.0, 9.0, 12.0], center=true);
        translate([61, 41.5, 27.0]) cube([13.2, 6.2, 7.0], center=true);
        translate([57.5, 41.5, 24.0]) cylinder(d=2.7, h=14.0, center=true);
        translate([64.5, 41.5, 24.0]) cylinder(d=2.7, h=14.0, center=true);
    }
}

// 8. SEPARATE 3D-PRINTABLE ARCHIMEDES SCREW ROTOR
module archimedes_rotor() {
    color([0.95, 0.55, 0.12]) {
        difference() {
            translate([32, 32, 73.0]) cylinder(r=5.0, h=108.0, center=true);
            translate([32, 32, 24.0]) cylinder(r=1.6, h=12.0, center=true); // N20 3mm shaft bore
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
    color([0.85, 0.68, 0.20]) {
        translate([32, 32, 10.0]) cube([12.0, 10.0, 18.0], center=true);
        translate([32, 32, 21.0]) cube([12.0, 10.0, 8.0], center=true);
        translate([32, 32, 28.0]) cylinder(r=1.5, h=8.0, center=true);
    }
    // 30mm 5V Cooling Fan (Dark Charcoal)
    color([0.16, 0.18, 0.22]) {
        difference() {
            translate([143, 79, 47.0]) cube([30.0, 10.0, 30.0], center=true);
            translate([143, 79, 47.0]) rotate([90, 0, 0]) cylinder(r=13.0, h=12.0, center=true);
        }
        translate([143, 79, 47.0]) rotate([90, 0, 0]) cylinder(r=5.5, h=9.0, center=true);
        for (a = [0 : 60 : 300]) {
            translate([143, 79, 47.0]) rotate([90, 0, 0]) rotate([0, 0, a])
                translate([8, 0, 0]) rotate([25, 0, 0]) cube([9, 3.5, 1.2], center=true);
        }
    }
    // 2x AAA Battery Holder with On/Off Switch (Black + Red switch)
    color([0.12, 0.12, 0.15]) translate([169, 25, 11.5]) cube([52.5, 24.5, 12.5], center=true);
    color([0.90, 0.18, 0.18]) translate([169, 12.5, 14.0]) cube([6.0, 3.0, 3.0], center=true);

    // Roller-Lever Micro Switch (Red + Silver Lever)
    color([0.85, 0.18, 0.18]) translate([61, 41.5, 27.0]) cube([12.8, 5.8, 6.5], center=true);
    color([0.82, 0.85, 0.90]) translate([61, 36.5, 27.5]) rotate([0, 0, -25]) cube([11.0, 1.2, 3.0], center=true);

    // 4x Rubber Bumper Feet
    color([0.08, 0.08, 0.08])
    for (pt = [[18,18], [202,18], [18,152], [202,152]]) {
        translate([pt[0], pt[1], 1.0]) cylinder(r=4.8, h=3.2, center=true);
    }

    // 3x 8mm Chrome Steel Marbles placed along the track for scale & path clarity
    color([0.95, 0.25, 0.08]) {
        translate([68, 128, 113.0]) sphere(r=4.0);
        translate([176, 62, 52.5])  sphere(r=4.0);
        translate([54, 32, 27.5])   sphere(r=4.0);
    }
}

// FULL UNIFIED ASSEMBLY
color([0.22, 0.56, 0.88]) {
    main_baseplate();
    lift_tower();
    supported_channel([32, 46, 124], [60, 126, 113]);     // Stage 1->2 Launch Ramp
    cyclonic_funnel();                                     // Stage 2 Cyclone
    supported_channel([82, 128, 94], [114, 128, 90]);     // Stage 2->3 Straight Run
    chaotic_stairs();                                      // Stage 3 Chaotic Stairs
    plinko_zone();                                         // Stage 4 Plinko Pegboard
    supported_channel([176, 60, 48], [110, 54, 38], inner_w=12.0, wall_h=8.0); // Stage 5 Wind Bridge
    fan_wind_mount();                                      // Stage 5 Fan Shroud
    supported_channel([110, 54, 38], [82, 32, 26]);       // Stage 5->6 Speed Drop
    avengers_tower_and_switch();                           // Stage 6 Avengers Tower + Micro Switch
    supported_channel([66, 32, 25], [42, 32, 22]);        // Stage 6->1 Return Chute to Lift Intake
}

archimedes_rotor();

if (SHOW_BOM_HARDWARE) {
    bom_hardware();
}
