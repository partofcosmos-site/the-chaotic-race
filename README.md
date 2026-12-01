# The Ultimate Chaotic Merbl Race

This project is inspired from the project - <a href="https://github.com/karnxx/merbl">https://github.com/karnxx/merbl</a> <br>
I built this project during week 2 - cad week of <a href="https://halflife.hackclub.com">halflife</a> <br>
THE CHAOTIC RACE OF DEATH OR VICTORY. THE RACE TRACK IS SO BAD THAT IT LITERALLY PUSHES YOU TO THE END OF THE WORLD. 😊

## Idea
The merbl will start moving from a slop top. just after it touches the track , it will move into the cyclonic track and then enter a straight path. There after moving in the same height, it will face the stairs path with inclination.Thereafter it will start moving through plinko track and move straight through a moving fan powered by battery. Then it will move again from a straight path and face a reduced height causing it to speed up and then move to a height and then face inclination and at the end drop into the "Avenger Tower".

<img width="2084" height="1563" alt="Rough Diagram of my merbl track" src="https://github.com/user-attachments/assets/0d9c2d55-5e8d-43d2-bb03-aa3a89b802f9" />

## CAD Files & Links
- **Onshape:** [The Ultimate Chaotic Merbl Race (Part Studio 1)](https://cad.onshape.com/documents/1e821205d1b187d7dddbefa6/w/ee499f24eaaf8425701303bf/e/251f54bb8fb11fc8ee4e678b)
- **Files in this repo:** [`the_ultimate_chaotic_merbl_race.step`](./the_ultimate_chaotic_merbl_race.step), [`the_ultimate_chaotic_merbl_race.stl`](./the_ultimate_chaotic_merbl_race.stl), [`the_ultimate_chaotic_merbl_race.obj`](./the_ultimate_chaotic_merbl_race.obj), [`the_ultimate_chaotic_merbl_race.scad`](./the_ultimate_chaotic_merbl_race.scad)
- **Custom Stickers:** [`stickers/chaotic_race_sticker_sheet.png`](./stickers/chaotic_race_sticker_sheet.png)

## Renders

![Isometric view](./renders/01_full_isometric_assembly.png)
![Front view](./renders/02_front_bom_overview.png)
![Top view](./renders/03_top_marble_path.png)
![Rear view](./renders/04_rear_hardware_mounts.png)
![Sticker sheet](./renders/05_custom_sticker_pack.png)

## Track Breakdown (Following My Rough Diagram)
Everything sits on a 220 x 170 mm baseplate with 11 mm channels so 8 mm steel bearing balls roll through without getting stuck:
1. **Spiral lift:** An N20 6V 1:50 gearmotor underneath the tower spins a printed Archimedes screw to carry the marble back to the top. Added viewing slots on the front so you can see the ball climbing.
2. **Cyclonic funnel:** Marble drops off the top ramp into a 58 mm funnel, spins around, and falls through the middle onto the straight track.
3. **Inclined stairs:** 5 angled steps with tall side walls so the ball bounces down instead of jumping off.
4. **Plinko board:** 7 staggered pegs (spaced >12 mm apart for 8 mm balls) funneling into the wind section.
5. **Battery-powered 30mm fan:** Mounted in a side bracket blowing cross-wind across the bridge toward the backstop wall.
6. **Speed drop & Avenger Tower:** The track drops down to speed up the marble, sends it through the Avenger Tower tunnel past a roller micro switch, and loops straight back into the spiral lift intake.

## BOM ($24.15 total, under $30 Tier 1)
See [`BOM.csv`](./BOM.csv) for all part links:
- N20 Micro Metal DC Gearmotor 6V 1:50 — $2.95 ([Adafruit #4638](https://www.adafruit.com/product/4638))
- Miniature 5V DC 30mm Cooling Fan — $2.25 ([Adafruit #3368](https://www.adafruit.com/product/3368))
- 2x AAA Battery Holder w/ Switch — $1.25 ([Adafruit #4191](https://www.adafruit.com/product/4191))
- AAA 1.5V Batteries 4-Pack — $2.15 ([Amazon Basics](https://www.amazon.com/dp/B00NTCH52W))
- 8mm Chrome Steel Bearing Balls (10-pack) — $2.50 ([McMaster-Carr #9528K13](https://www.mcmaster.com/9528K13/))
- eSun PLA+ 1.75mm Filament (200g) — $3.50 ([Amazon](https://www.amazon.com/dp/B01EKEMDA6))
- Micro Switch with Roller Lever — $1.20 ([Adafruit #819](https://www.adafruit.com/product/819))
- Rubber Bumper Feet (4-pack) — $1.50 ([Adafruit #550](https://www.adafruit.com/product/550))
- M2.5 Nylon Screw & Standoff Kit — $2.95 ([Adafruit #3299](https://www.adafruit.com/product/3299))
- Estimated shipping — $3.90
