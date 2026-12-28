# Mino v1 dimensions (mm unless noted)

Coordinate system: origin at ground centre, +X forward, +Y left, +Z up.

| Item | Value | Notes |
|---|---|---|
| Overall length | 720 | bumper to bumper |
| Overall width | 520 | outer wheel faces |
| Overall height | 780 | top of lidar puck |
| Body height (lid top) | 615 | lid z 560–615 |
| Ground clearance | 90 | under chassis plate |
| Chassis plate | 640×460×40 | z 90–130, corner radius 28 |
| Body shell | 660×480 → 600×440 | tapered, z 130–560 |
| Cargo interior | 400×340×300 | floor z 220, opening under lid |
| Sealed-bag insert | 360×300×260 | removable tote inside cargo bay |
| Bowl cradle | Ø190 ring | holds pho bowl upright; drink tray 120×240 beside it |
| Lid | 620×460×55 | rear hinge, front latch, silicone gasket |
| Wheels | 4× Ø220×70 | wheelbase 460, track centres y=±225 |
| Battery tray | 420×300×90 | z 130–220, under cargo, slide rails |
| Sensor mast | x=+240, head 140×92×70 | lidar Ø90×40, camera pair in head |
| Front light bar | 320 wide | z≈300 |

## Design targets (to verify by test, not claims)
| Target | Value |
|---|---|
| Payload | 12 kg (e.g. 2 pho orders + drinks) |
| Empty mass | ≈38 kg (see BOM estimate) |
| Sidewalk speed | ≤6 km/h, slower near people |
| Slope | 8° ramp without bowl spill (test with water first) |
| Curb | 40 mm step at walking pace, or route around |
| Thermal | soup ≥60 °C after 30 min at 10 °C ambient (test) |
| Runtime | 4 h mixed route per pack (test; size pack from data) |
| Weather | rain-shedding lid/gasket; no immersion |

## Why these numbers
- 520 mm wide fits a standard doorway and leaves room on a 1.2 m sidewalk.
- Cargo floor at z=220 keeps the bowl low (stability) while the battery sits
  below it as ballast — centre of mass stays inside the wheelbase.
- Ø220 wheels roll over sidewalk joints that stop Ø150 casters, without
  raising the cargo floor.
- Mast puts lidar/cameras at 740–780 mm: above the lid, below adult eye height,
  clear of the cargo opening swing.
