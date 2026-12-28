# Mino v1 bill of materials

Generic specifications only — no proprietary part numbers. Masses are
engineering estimates for the ≈38 kg empty target; weigh real parts and update.
Buy battery, motors, and electronics as certified/finished units.

| # | Item | Spec (generic) | Qty | Est. mass kg |
|---|---|---|---|---|
| 1 | Chassis plate | aluminium sheet/plate 640×460×40 (or welded tube + plate) | 1 | 5.5 |
| 2 | Body shell panels | HDPE or ABS sheet, thermoformed/riveted, tapered 660×480→600×440 | 1 set | 4.5 |
| 3 | Cargo liner + insulation | food-safe liner, closed-cell foam insulation 14 mm walls | 1 set | 1.8 |
| 4 | Sealed-bag insert | removable food-safe tote 360×300×260 + seal bar + handles | 2 (1 spare) | 1.2 |
| 5 | Bowl cradle + drink tray | moulded/printed ring Ø190, tray 120×240 | 1 set | 0.5 |
| 6 | Lid + hinge + latch + gasket | shell 620×460×55, stainless hinge, over-centre latch, silicone gasket | 1 set | 2.6 |
| 7 | Wheels with hub motors | Ø220×70 pneumatic or foam-filled, hub motor ≈250 W class, encoder | 4 | 8.0 |
| 8 | Motor controllers | matched to hub motors, current-limited, e-stop input | 2–4 | 1.0 |
| 9 | Battery pack | certified 48 V ≈20 Ah Li-ion pack with BMS, sealed enclosure | 1 (+1 spare) | 6.5 |
| 10 | Battery tray + rails + strap | 420×300×90 tray, slide rails, retention strap | 1 set | 1.0 |
| 11 | Sensor mast + head | aluminium tube Ø36, head enclosure 140×92×70 | 1 | 0.8 |
| 12 | Lidar | 360° 2D or compact 3D lidar, Ø≈90 puck | 1 | 0.4 |
| 13 | Cameras | wide-angle, front pair in mast head + rear view | 3 | 0.3 |
| 14 | Ultrasonic / ToF rangers | short-range obstacle + curb detection | 6 | 0.2 |
| 15 | IMU + GNSS | 9-axis IMU; GNSS with antenna on lid | 1+1 | 0.2 |
| 16 | Compute | embedded Linux board + storage, watchdog | 1 | 0.4 |
| 17 | E-stop + status lights + buzzer | mushroom e-stop, front/rear light bars, audible alert | 1 set | 0.5 |
| 18 | Lid lock + tamper switch | solenoid/mechanical lock, lid-open sensor, seal check input | 1 set | 0.3 |
| 19 | Wiring, connectors, fuses | automotive-grade, fused battery lead, waterproof connectors | 1 set | 1.2 |
| 20 | Fasteners | M5/M6 stainless, threadlocker, rivets for panels | 1 set | 0.8 |
| 21 | Bumpers + mudguards | front/rear bumper bars, wheel guards | 1 set | 1.3 |
| | **Estimated empty total** | | | **≈39.0** |

Trim to target by lightening shell panels first (item 2) — never by shrinking
the battery enclosure, brakes, or e-stop. See `bom.csv` for a spreadsheet copy.
