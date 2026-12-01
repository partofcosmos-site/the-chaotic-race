# The Ultimate Chaotic Merbl Race (v3.0)

Made for Week 2 (CAD Week) of [Hack Club Half-Life](https://halflife.hackclub.com), loosely inspired by [karnxx/merbl](https://github.com/karnxx/merbl).

> THE CHAOTIC RACE OF DEATH OR VICTORY. A custom 3D-printed motorized marble run made from scratch for 8mm steel bearing balls, customised to be the most annoyinggg track possible.

I got tired of staring at one flat blue CAD blob in v2.0, so v3.0 splits every obstacle into its own bright colour zone, adds viewing windows on the lift tower, puts a proper Avengers Tower with an embossed "A" and checkered finish arch at the end, and includes a printable die-cut vinyl sticker pack you can stick straight onto the frame.

- **Onshape CAD:** [The Ultimate Chaotic Merbl Race on Onshape](https://cad.onshape.com/documents/1e821205d1b187d7dddbefa6/w/ee499f24eaaf8425701303bf/e/251f54bb8fb11fc8ee4e678b)
- **OpenSCAD source:** [`the_ultimate_chaotic_merbl_race.scad`](./the_ultimate_chaotic_merbl_race.scad)
- **CAD & print files:** [`the_ultimate_chaotic_merbl_race.step`](./the_ultimate_chaotic_merbl_race.step) | [`the_ultimate_chaotic_merbl_race.stl`](./the_ultimate_chaotic_merbl_race.stl) | [`the_ultimate_chaotic_merbl_race.obj`](./the_ultimate_chaotic_merbl_race.obj)
- **Printable sticker sheet:** [`stickers/chaotic_race_sticker_sheet.png`](./stickers/chaotic_race_sticker_sheet.png)

## Renders & Sticker Pack

### Full Isometric View
![Full Isometric Assembly of The Ultimate Chaotic Merbl Race v3.0](./renders/01_full_isometric_assembly.png)

### Front View & Hardware Layout
![Front View with N20 Motor, 30mm Fan, Battery Bay and Micro Switch](./renders/02_front_bom_overview.png)

### Top-Down Track Path
![Top-Down 8mm Steel Marble Loop](./renders/03_top_marble_path.png)

### Rear Supports & Hardware Pockets
![Rear Isometric View Showing Supports and Pockets](./renders/04_rear_hardware_mounts.png)

### Printable Die-Cut Vinyl Sticker Pack
![Printable Vinyl Sticker Pack for The Ultimate Chaotic Merbl Race](./renders/05_custom_sticker_pack.png)

## How the Track Works

The whole thing sits on a `220 x 170 x 18 mm` matte charcoal baseplate (with a cyan rim and an embossed "CHAOTIC RACE" badge on the front) so it fits on a normal `220 x 220` or Bambu P1S print bed in one go. Every track channel is `11 mm` wide inside so an `8 mm` steel ball has `1.5 mm` of wiggle room on each side and never gets jammed, with at least a `7 deg` slope everywhere and real supports down to the base so nothing floats in mid-air like my early Onshape attempts.

1. **Archimedes Spiral Lift (`Z = 22 mm -> 126 mm`, Cyber Violet + Neon Orange):** An N20 6V 1:50 gearmotor hides underneath the lift tower at `(32, 32)` and spins a 3D-printed orange screw rotor. There's a little vertical guide rib inside the tube so the marble actually climbs instead of just spinning in circles, plus three vertical viewing slots on the front so you can watch it go up.
2. **Launch Ramp & Vortex Funnel (`Z = 124 mm -> 94 mm`, Vortex Teal + Hot Magenta):** The ball rolls out the top window and shoots into the side of a `58 mm` funnel with turbine fins on the outside and a hot pink rim. It spins around a few times before dropping straight down the middle hole.
3. **5-Step Chaotic Stairs (`Z = 94 mm -> 70 mm`, Hazard Yellow + Carbon + Crimson):** Five angled steps (each drops `4 mm`) with tall crimson walls so the marble bounces around noisily without flying off the edge.
4. **Angled Plinko Pegboard (`Z = 70 mm -> 48 mm`, Acid Lime + Hot Magenta + Gold):** A wide sloped board with seven staggered `4 mm` pegs topped with gold caps. The spacing is at least `12 mm` between pegs so the `8 mm` ball always makes it through, just never down the same lane twice.
5. **30mm Fan Wind Bridge (`Z = 48 mm -> 38 mm`, Cobalt Blue + Neon Orange):** A 5V `30 mm` cooling fan bolts right into the side shroud and blasts air sideways across the bridge, shoving the marble into the tall orange backstop wall.
6. **Avengers Tower Finish & Micro Switch (`Z = 38 mm -> 22 mm`, Metallic Silver + Cyan):** The ball speeds through the bottom tunnel of the Avengers Tower (complete with cyan window strips, a helipad, an embossed "A", and a checkered finish bar), hits the roller-lever micro switch on the way out, and rolls straight back into the bottom of the spiral lift to start all over again.

## Where All the Hardware Goes

Everything from the BOM has its own pocket and M2.5 screw holes built straight into the print, plus `4 x 4 mm` wire channels carved into the top of the baseplate so wires stay tucked out of the way:

| Part | Where it mounts | What it does |
| :--- | :--- | :--- |
| **2x AAA Battery Holder w/ Switch** | `54 x 26 x 14 mm` bay at front-right `(169, 25)` with a front cutout for the slide switch | Powers the whole track at 3V |
| **N20 6V 1:50 DC Gearmotor** | Vertical `12.6 x 10.6 mm` slot right under the lift tower `(32, 32)` + 2 M2.5 holes | Spins the 3D-printed spiral lift screw |
| **5V 30mm Cooling Fan** | `30.6 x 10.6 x 30.6 mm` shroud with a `27 mm` airflow hole + 4 M2.5 holes | Wired in parallel with the motor to blow cross-wind across the bridge |
| **Micro Switch w/ Roller Lever** | `13.2 x 6.2 x 7 mm` pocket + 2 M2.5 holes at the Avengers Tower exit `(61, 41.5)` | Roller sticks into the track to click whenever a marble finishes a lap |
| **4x Rubber Bumper Feet** | Four `10.5 x 2.5 mm` pockets under the corners | Keeps the track from buzzing and sliding across the desk |

## Bill of Materials (BOM)

| Part | Qty | Unit Price (USD) | Total (USD) | Link |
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
| Estimated Shipping | 1 | $3.90 | $3.90 | - |
| **Total** | | | **$24.15** | *(under the $30 Tier 1 limit)* |

## Printing & Stickers Notes

- **Filament & settings:** eSun PLA+ (1.75 mm), `0.20 mm` layer height, `15-20%` gyroid infill, 3 walls.
- **Size:** `220 x 170 x 136 mm` (prints flat on a standard `220 x 220` or `256 x 256` bed).
- **Separate rotor:** Print the Archimedes screw rotor on its own and slide it onto the N20 motor shaft from the top of the lift tower.
- **Stickers:** Print [`stickers/chaotic_race_sticker_sheet.png`](./stickers/chaotic_race_sticker_sheet.png) at 100% scale on glossy vinyl sticker paper, cut along the dashed lines, and stick them onto the front baseplate, fan shroud, Plinko rail, vortex funnel, and Avengers Tower gate.
