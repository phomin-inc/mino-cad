# Alternate delivery bots (generic, parametric)

Three original size-class studies to compare against Mino v1. Same conventions:
mm, Z-up, +X forward. Parameters sit at the top of each `.scad` file; edit and
re-render, or edit the matching function in `generate_stl.py`.

| Variant | Overall L×W×H (mm) | Wheels | Cargo (mm) | Best at | Watch out |
|---|---|---|---|---|---|
| Sidewalk 6-wheel | 780×560×~811 (mast) | 6× Ø180×64, rocker arms | 420×360×300 | Curbs, broken pavement, stability | More motors/parts, wider turning scrub |
| Sidewalk 4-wheel | 640×480×~690 (lidar) | 4× Ø200×66 | 380×320×290 | Simplicity, tight sidewalks, cost | Less curb climbing, tippier on slopes |
| Road pod | 1850×950×1170 | 4× Ø420×140 | 900×700×650 | Bigger orders, bike-lane/private-road routes | Not a sidewalk bot; needs road rules, lights, brakes, registration review |

## Reading the variants
- **6-wheel** spreads load and keeps a wheel on the ground over curbs via the
  two angled rocker arms per side. It is the "never gets stuck" option, paid
  for in drivetrain count.
- **4-wheel** is the minimal honest bot: one tapered cargo body, corner sensor
  pods, rear lidar. Closest cousin to Mino v1.
- **Road pod** scales the same tapered-body language up: enclosed cargo canopy,
  fender bars, sensor deck. Concept only — a real version is a vehicle project
  (braking, lighting, crash, insurance), not a bigger sidewalk bot.

Files: `sidewalk_6wheel.scad`, `sidewalk_4wheel.scad`, `road_pod.scad`,
`generate_stl.py`, `stl/*.stl`.
