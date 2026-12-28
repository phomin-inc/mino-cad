# Mino CAD — original parametric delivery bot

![How Mino Lands on V1 — from order to sealed heated delivery](docs/how-mino-lands-v1.svg)


Original concept CAD for **Mino**, Phomin's delivery bot. Every shape here was
drawn from scratch as simple parametric primitives (tapered boxes, cylinders,
rounded plates). Dimensions are in the same public size class as sidewalk /
small road delivery robots generally; **no proprietary design, logo, trade
dress, or patented mechanism was copied**. Do not use these files to imitate
another company's product.

Units are **millimetres** everywhere. STL files are binary, Z-up, ground at Z=0,
front of bot toward +X, width across Y.

## Layout
| Folder | What it is |
|---|---|
| `alternate-delivery-bots/` | Three generic variants: sidewalk 6-wheel, sidewalk 4-wheel, road pod |
| `v0-omniverse-minoverse/` | Visual-only passenger-pod demo spec for Omniverse / Minoverse storytelling |
| `v1/` | Complete first Mino design: chassis, cargo bay, sealed-bag insert, lid, wheels, sensor mast, battery tray, dimensions, BOM, assembly guide |
| `v2/` | Optimized evolution of v1 (same cargo, smaller/lighter/faster to service) |

## Regenerate STLs
OpenSCAD was not available in the build environment, so each folder ships a
standalone Python generator (standard library only) and the STLs it produced:

```bash
python3 alternate-delivery-bots/generate_stl.py
python3 v1/generate_stl.py            # assembly + every part
python3 v2/generate_stl.py
python3 v0-omniverse-minoverse/generate_stl.py
```

With OpenSCAD installed, the `.scad` files are the parametric source of truth:

```bash
openscad -o v1/stl/mino_v1_assembly.stl v1/mino_v1.scad
openscad -D part='"lid"' -o v1/stl/mino_v1_lid.stl v1/mino_v1.scad
openscad -o alternate-delivery-bots/stl/sidewalk_6wheel.stl alternate-delivery-bots/sidewalk_6wheel.scad
```

Note: the Python generator approximates rounded plates and the bowl-cradle ring
with boxes/cylinders, so its STLs are for layout, scale checks, and visuals.
Use OpenSCAD output (or a real CAD kernel) before cutting/printing final parts.

## Status / safety
Concept / prototype CAD only. Nothing here is road-, sidewalk-, food-safety-,
or battery-certified. Targets (mass, speed, range) are design goals to test,
not measured performance. Use only certified battery packs with a BMS; do not
build DIY lithium packs. Check local sidewalk/robot rules before any public run.
