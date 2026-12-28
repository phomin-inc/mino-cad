# Mino v2 optimizations vs v1

All deltas are design targets to verify on the bench/route, not measured claims.

| Area | v1 | v2 | Why / expected gain | Prove it by |
|---|---|---|---|---|
| Overall size | 720×520×780 | 690×500×723 | Easier doorways, less sidewalk blocked | Tape measure; doorway pass test |
| Empty mass | ≈39 kg est. | ≈33 kg target (−15%) | Longer runtime, easier lifting over obstacles | Scale, same BOM method |
| Chassis | 640×460×40 plate | 610×440×30 + mount bars | Plate was over-built; bars carry wheel loads | Deflection test at 12 kg payload |
| Shell walls | 14 mm liner/insulation | 10 mm + better foam | Same thermal target, more margin inside | 30-min hot-water test, both versions |
| Lid | 620×460×55 | 592×438×42, split-insulated | Lighter lift, less hinge wear | Lid cycle test 500 opens |
| Wheels | Ø220×70 | Ø240×60 | Rolls joints/curbs easier, narrower scrub | 40 mm step + turning-current log |
| Clearance | 90 | 100 | Fewer belly strikes on driveway aprons | Apron course, strike count |
| Battery | top-access tray 420×300×90 | side-swap pack 400×280×82 + side door | Swap without opening cargo/lid; hot-swap at restaurant | Timed swap, target <60 s |
| Sensor mast | head top 740, lidar to 780 | head top 690, lidar to 723 | Lower profile, less sway, still sees over lid | Lidar occlusion plot; sway on ramp |
| Service | panels riveted | quarter-turn panel fasteners (spec) | Motor/controller swap without drilling | Timed motor swap |
| Sealing | single gasket | gasket + labyrinth lip (spec) | Rain margin without thicker lid | Hose test, longer duration |
| Cable routing | surface runs | internal channel in shell (spec) | No snag/chafe, cleaner wash-down | Inspection after 50 km |

## What deliberately did NOT change
- Cargo interior and sealed-bag insert dimensions — restaurant packing flow,
  bowl cradle, and seal check carry over untouched.
- Four hub-motor wheels and e-stop architecture — proven in v1 testing first.
- Payload target 12 kg and speed cap ≤6 km/h.

## Risks introduced
- Thinner insulation may miss the thermal target in winter: keep v1 liner as
  a drop-in winter kit.
- Larger wheels raise centre of mass slightly: re-run the 8° tilt/spill test.
- Side battery door is a new water path: hose-test that side specifically.
