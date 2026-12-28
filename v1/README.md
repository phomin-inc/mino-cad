# Mino v1 — complete first design

A sidewalk delivery bot built around one job: **carry a sealed bag with a hot
pho bowl upright, warm, and provably unopened** from restaurant to customer.

- `mino_v1.scad` — parametric source; `part=` selector renders assembly or one part
- `parts/*.scad` — one wrapper per part (chassis, body_shell, cargo_bay,
  sealed_bag_insert, lid, wheel, sensor_mast, battery_tray)
- `generate_stl.py` + `stl/` — STLs without OpenSCAD (assembly + each part)
- `dimensions.md` — every key dimension and target
- `BOM.md` / `bom.csv` — bill of materials (generic specs, quantities, est. mass)
- `assembly_guide.md` — build order, wiring blocks, calibration, test checklist
- `mino_v1_dimensions.svg` — side/top dimension sketch

Headline size: **720 × 520 × 780 mm** (L×W×H incl. lidar), cargo interior
400×340×300 mm, payload target 12 kg, empty-mass target ≈38 kg.
