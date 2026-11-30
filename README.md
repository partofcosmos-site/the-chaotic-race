# The Ultimate Chaotic Merbl Race (v2.0)

Built for **Week 2 — CAD Week** of [Hack Club Half-Life](https://halflife.hackclub.com), inspired by [karnxx/merbl](https://github.com/karnxx/merbl).

> **THE CHAOTIC RACE OF DEATH OR VICTORY.** A compact, 3D-printable (`220 × 170 × 136 mm`), motorized closed-loop marble run engineered from scratch for **8 mm chrome steel bearing balls**, featuring a motorized Archimedes spiral lift, cyclonic vortex funnel, chaotic staircase, Plinko pegboard, 30 mm battery-powered cross-wind fan hazard, and an Avengers Tower finish gate with a physical roller micro switch.

- **Editable Onshape CAD Source:** [Open in Onshape — The Ultimate Chaotic Merbl Race](https://cad.onshape.com/documents/1e821205d1b187d7dddbefa6/w/ee499f24eaaf8425701303bf/e/251f54bb8fb11fc8ee4e678b)
- **Parametric OpenSCAD Source:** [`the_ultimate_chaotic_merbl_race.scad`](./the_ultimate_chaotic_merbl_race.scad)
- **Exported CAD & Printable Files:** [`the_ultimate_chaotic_merbl_race.step`](./the_ultimate_chaotic_merbl_race.step) · [`the_ultimate_chaotic_merbl_race.stl`](./the_ultimate_chaotic_merbl_race.stl) · [`the_ultimate_chaotic_merbl_race.obj`](./the_ultimate_chaotic_merbl_race.obj)

---

## Full Project Renders

### 1. Full Isometric CAD Assembly
![Full Isometric Assembly of The Ultimate Chaotic Merbl Race v2.0](./renders/01_full_isometric_assembly.png)

### 2. BOM Hardware Integration & Mounts
![BOM Hardware Integration — N20 Motor, 30mm Fan, 2x AAA Battery Bay & Micro Switch](./renders/02_front_bom_overview.png)

### 3. Top-Down Closed-Loop Marble Path
![Top-Down Closed-Loop 8mm Steel Marble Path](./renders/03_top_marble_path.png)

### 4. Structural Supports & Rear Hardware Pockets
![Rear Isometric View — Structural Supports & Hardware Pockets](./renders/04_rear_hardware_mounts.png)

---

## How It Works (Closed-Loop 6-Stage Marble Path)

Every track segment uses an **11 mm inner U-channel** (`1.5 mm` clearance per side for **8 mm steel balls**), `6.5 mm+` guardrails, and a **continuous downward slope (≥ 7°)** with solid support columns anchored directly into the `220 × 170 × 18 mm` baseplate (zero floating parts):

1. **Stage 1 — Motorized Archimedes Spiral Lift (`Z = 22 mm → 126 mm`):** An **N20 6V 1:50 micro metal gearmotor** sits inside a vertical chassis cavity directly beneath the lift tower (`X = 32, Y = 32`) and drives a 3D-printed helical Archimedes screw rotor (`Ø3.2 mm` shaft bore). An internal vertical guide rib stops the 8 mm ball from spinning in place, lifting it smoothly to the top exit window.
2. **Stage 2 — Launch Chute & Cyclonic Vortex Funnel (`Z = 124 mm → 94 mm`):** Marbles exit the top of the lift onto an inclined chute feeding tangentially into a `Ø58 mm` conical vortex bowl supported by three full-height legs, then drop through the center exit into the main run.
3. **Stage 3 — Straight Run & 5-Step Inclined Chaotic Stairs (`Z = 94 mm → 70 mm`):** A walled straight channel feeds five `6°`-tilted stair steps (`4 mm` drop each) with tall `11 mm` guardrails so the steel ball bounces unpredictably without jumping the track.
4. **Stage 4 — Angled Plinko Pegboard (`Z = 70 mm → 48 mm`):** A `46 mm` wide, `19.5°` sloped ramp with seven staggered `Ø4 mm` pegs (`≥ 12 mm` gap between pegs so 8 mm balls never jam) funnels into a narrow exit channel.
5. **Stage 5 — 30 mm Cooling Fan Wind-Chaos Bridge (`Z = 48 mm → 38 mm`):** A **5V 30 mm cooling fan** bolted into a dedicated M2.5 shroud blasts cross-wind perpendicularly across the bridge against a raised deflection backstop wall.
6. **Stage 6 — Speed-Drop, Avengers Tower & Micro Switch Arrival Gate (`Z = 38 mm → 22 mm`):** The marble accelerates through the stepped **Avengers Tower** finish tunnel, physically triggering the **roller-lever micro switch** mounted on the exit wall before rolling down the final return chute straight back into the N20 Archimedes lift intake.

---

## How Everything Fits Together & Wires Up

All electronic and mechanical BOM components have dedicated, dimensioned pockets and M2.5 mounting holes built into the CAD chassis:

| Component | CAD Mounting Location & Dimensions | Wiring / Mechanical Role |
| :--- | :--- | :--- |
| **2× AAA Battery Holder w/ Switch** | Recessed `54 × 26 × 14 mm` bay at front-right (`X = 169, Y = 25`) with front slide-switch access cutout | Main `3V` power source; wires run through the `4 × 4 mm` recessed baseplate channels |
| **N20 6V 1:50 DC Gearmotor** | Vertical `12.6 × 10.6 mm` pocket beneath lift tower (`X = 32, Y = 32`) + 2× M2.5 clamp holes & rear wire slot | Direct-drives the 3D-printed Archimedes spiral rotor (`3 mm` shaft bore) |
| **Miniature 5V 30 mm Cooling Fan** | Dedicated `30.6 × 10.6 × 30.6 mm` shroud with `Ø27 mm` airflow bore & 4× M2.5 holes (`24 × 24 mm` pattern) | Wired in parallel with the N20 motor via the battery holder's On/Off switch |
| **Micro Switch w/ Roller Lever** | Dedicated `13.2 × 6.2 × 7 mm` pocket + 2× M2.5 holes at Avengers Tower exit (`X = 61, Y = 41.5`) | Roller lever protrudes into the finish chute to detect marble arrival / act as a lap or momentary trigger |
| **4× Rubber Bumper Feet** | 4 recessed `Ø10.5 × 2.5 mm` underside corner pockets | Anti-skid vibration damping during motor + fan operation |

---

## Bill of Materials (BOM)

| Part | Qty | Unit Price (USD) | Total (USD) | Buying Link |
| :--- | :---: | :---: | :---: | :--- |
| N20 Micro Metal DC Gearmotor 6V 1:50 Ratio | 1 | $2.95 | $2.95 | [Adafruit #4638](https://www.adafruit.com/product/4638) |
| Miniature 5V DC 30mm Cooling Fan | 1 | $2.25 | $2.25 | [Adafruit #3368](https://www.adafruit.com/product/3368) |
| 2x AAA Battery Holder with On/Off Switch | 1 | $1.25 | $1.25 | [Adafruit #4191](https://www.adafruit.com/product/4191) |
| AAA 1.5V Alkaline Batteries 4-Pack | 1 | $2.15 | $2.15 | [Amazon Basics](https://www.amazon.com/dp/B00NTCH52W) |
| 8mm Chrome Steel Bearing Balls G25 10-Pack | 1 | $2.50 | $2.50 | [McMaster-Carr #9528K13](https://www.mcmaster.com/9528K13/) |
| eSun PLA+ 1.75mm 3D Printing Filament (200g) | 1 | $3.50 | $3.50 | [Amazon](https://www.amazon.com/dp/B01EKEMDA6) |
| Micro Switch with Roller Lever | 1 | $1.20 | $1.20 | [Adafruit #819](https://www.adafruit.com/product/819) |
| Little Rubber Bumper Feet 4-Pack | 1 | $1.50 | $1.50 | [Adafruit #550](https://www.adafruit.com/product/550) |
| Black Nylon Machine Screw & Standoff Kit M2.5 | 1 | $2.95 | $2.95 | [Adafruit #3299](https://www.adafruit.com/product/3299) |
| Estimated Total Shipping | 1 | $3.90 | $3.90 | — |
| **Total** | | | **$24.15** | *(within $30 Tier 1 budget)* |

---

## 3D Printing Notes
* **Material:** eSun PLA+ (1.75 mm), `0.20 mm` layer height, `15–20%` gyroid infill, `3` perimeters.
* **Build Volume Required:** `220 × 170 × 136 mm` (fits standard `256 × 256 mm` Bambu P1S / `220 × 220 mm` beds in one piece).
* **Separate Printed Part:** The Archimedes screw rotor slips onto the N20 motor shaft from the top of the lift tower before powering on.
