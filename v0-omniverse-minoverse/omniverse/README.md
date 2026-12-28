# NVIDIA Omniverse / Isaac Sim — Mino v0 Minoverse

Kobe's correction, built in: like Waymo's passenger screen, this is a **3D
visual of live surroundings** — the street around Mino, every object
**heat-colored by type and distance** (red pedestrian = stop, orange bike,
yellow car, blue building/parked, green Mino/path; near glows red, far fades
blue), with **front-seat and rear-seat views**, lidar rings, and labels.
Original Phomin scene — the *idea* of a live-surroundings screen, none of any
company's design, branding, or sensor layout.

## Files
- `mino_v0_minoverse.usda` — Omniverse USD scene (text USDA): street,
  crosswalk, heat-blue buildings, Mino (body, cabin, lidar puck, sealed-bag
  box), front/rear seat cameras, heat actors (car/pedestrian/bike/parked),
  restaurant pickup + customer dropoff markers, sun.
- `isaac_sim_run.py` — Isaac Sim runner stub + heat-color table; opens the
  USD stage. Animation (drive, crosswalk stop, lidar pulse, camera switch)
  is the v0.1 TODO inside it.
- `../demo.html` — the same scene live in Three.js, no install: front+rear
  split view, orbit, moving cars/bikes/pedestrians, heat by distance,
  lidar rings, labels, stop-for-pedestrian beat.

## How to run
1. **Anywhere now:** open `../demo.html` in a browser.
2. **Omniverse:** install NVIDIA Omniverse / Isaac Sim, open
   `mino_v0_minoverse.usda`, or run `isaac_sim_run.py` with Isaac Sim's
   `python.sh`.

## RTX note (important)
Isaac Sim requires an **NVIDIA RTX GPU** (RTX 3070-class or better, recent
driver) on Windows/Linux. It will **not** run on Kobe's MacBook — no CUDA,
no RTX. Don't buy hardware yet: use `demo.html` now, and when the simulation
needs real physics/sensors, rent a cloud RTX instance by the hour or use an
RTX workstation. The USD scene travels unchanged to that machine.
