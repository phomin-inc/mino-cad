# Mino v0 visual demo spec — "how Mino works"

Purpose: a 60–90 second looping Omniverse/Minoverse scene that teaches a
first-time viewer the whole Phomin loop — order, sealed bag, robot transit,
unlock, handoff — using a friendly passenger-pod point of view. Visual demo
only; the pod is a storytelling prop, not a vehicle design.

## The pod (original, stylized)
- Size 2600×1400 mm, canopy top ≈1870, sensor crown ring to ≈1975.
- Tapered body + glass canopy, 4 wheels Ø560, door-outline side panels,
  front light band, and an original "sensor crown": a ring with 4 small pods.
  The crown is a visual metaphor for awareness, not a real sensor layout.
- Materials (Phomin palette, from Kobe's brand images): dark forest green
  body, neon-green light band and status ring, warm interior, pink accent
  only on the sealed-bag seal so the eye tracks the bag.
- No logos redrawn in 3D; use Kobe's actual bowl/rider icon as a texture
  decal if/when he confirms the final asset.

## Scene
- One city block loop: restaurant storefront, sidewalk, crosswalk, apartment
  door. Soft daylight, light fog, ground reflections off (performance first).
- Two Mino actors: the passenger pod (hero) and one v1 delivery bot
  (import `../v1/stl/mino_v1_assembly.stl`, scale 1 unit = 1 mm → 0.001).
- Props: sealed bag with pink seal bar, pho bowl icon card, phone in a
  customer's hand, dotted route line on the ground.

## Animation beats (loop, ~75 s)
| Time | Beat | What viewer learns |
|---|---|---|
| 0–8 s | Phone order; route line draws restaurant → home | Ordering is one tap |
| 8–18 s | Inside restaurant: bag sealed, seal bar closes, bag into v1 bot; lid locks, status ring turns neon green | Food is sealed + locked |
| 18–38 s | Bot travels sidewalk; sensor rings pulse; it pauses for a pedestrian, yields at crosswalk | It sees and yields |
| 38–48 s | Pod POV cut: passenger watches the same street; overlay shows bot ETA and "seal intact" | Same system, passenger view |
| 48–62 s | Bot arrives; customer code on phone; lid unlocks only then; bag lifted out, seal unbroken | Only you can open it |
| 62–75 s | Bot returns; pod drives off; end card: "Pho in minutes." | Loop closes |

## Sensor visualization (honest, not magic)
- Ground rings = lidar range; soft cones = camera view; both fade at their
  real-ish limits. Pedestrian gets a simple bounding outline when detected.
- No X-ray vision, no seeing through walls: if the bot cannot see it, the
  visualization does not show it. This keeps the demo credible.

## UI overlays
- Minimal: order status chip, ETA, "Seal intact ✓", unlock prompt.
- Big type, high contrast, readable on a phone capture of the scene.

## USD prim layout (suggested)
```
/World
  /Environment  (block, storefront, sidewalk, crosswalk, door)
  /MinoPod      (body, canopy, wheels x4, sensor_crown, light_band)
  /MinoBotV1    (imported v1 mesh, lid as separate prim for open animation)
  /SealedBag    (bag, seal_bar)
  /RouteLine    (animated dotted curve)
  /SensorViz    (rings, cones, pedestrian outline)
  /Cameras      (hero orbit, pod POV, bot follow, top-down map)
  /UI           (status chip, ETA, seal badge)
```
Keep lid, bag, and seal bar as separate prims so beats 2 and 5 animate cleanly.

## Build order
1. Block + route line + v1 bot driving the loop (grey-box).
2. Sealed-bag/lid beats and status-ring colour language.
3. Pod + POV camera + sensor visualization.
4. Materials/lighting polish, UI overlays, capture vertical + horizontal cuts.

## Guardrails
- Label captures "concept visualization" wherever published.
- Do not imitate any existing passenger AV's shape, sensor placement, or UI.
- The demo must never imply passenger service exists; Mino today is delivery.
