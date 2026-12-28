# Mino v0 — Omniverse / Minoverse visual demo

A **visual-only** passenger pod + scene spec for telling the Mino story in
NVIDIA Omniverse / the Minoverse: how Mino works, seen from inside and outside,
before any passenger hardware exists. It borrows only the *idea* people already
understand — "a self-driving pod comes to you" — and none of any company's
vehicle design, branding, or sensor layout.

- `demo.html` — live Three.js 3D surroundings: heat-colored objects by
  type + distance, front/rear passenger views, lidar rings, labels
- `omniverse/` — **NVIDIA Omniverse / Isaac Sim**: `mino_v0_minoverse.usda`
  USD scene, `isaac_sim_run.py`, guide + RTX note (needs RTX GPU, not the Mac)
- `mino_v0_visual_demo_spec.md` — full spec: scene, pod, animation beats,
  sensor visualization, UI overlays, USD prim layout, materials
- `mino_v0_passenger_pod.scad` / `generate_stl.py` / `stl/` — stylized pod mesh
  (2600×1400×~1975 mm) to drop into the scene as a placeholder
