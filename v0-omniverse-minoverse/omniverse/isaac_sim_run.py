"""Mino v0 — NVIDIA Omniverse / Isaac Sim runner.

Run INSIDE Isaac Sim's Python (Script Editor, or:
  ./python.sh isaac_sim_run.py   from the Isaac Sim install folder).

RTX NOTE: Isaac Sim needs an NVIDIA RTX GPU (RTX 3070+ class, recent driver).
It does NOT run on Kobe's MacBook (no CUDA / no RTX). Options:
  1. A Windows/Linux workstation with an RTX card.
  2. A cloud GPU instance with RTX (rent by the hour; no purchase yet).
  3. Until then: demo.html in this folder is the same scene in Three.js,
     running anywhere, including the Mac and phone.
"""
import os

USD_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                        "mino_v0_minoverse.usda")

# Heat colors by object type; distance shifts near->red, far->blue in the
# live demo. In Isaac Sim, bind these as material emissive colors and drive
# intensity from each actor's distance to /Minoverse/Mino.
HEAT = {
    "pedestrian": (1.0, 0.18, 0.18),   # red
    "bike":       (1.0, 0.54, 0.0),    # orange
    "car":        (1.0, 0.84, 0.04),   # yellow
    "building":   (0.18, 0.48, 1.0),   # blue
    "mino":       (0.22, 1.0, 0.53),   # Phomin green
}


def main():
    try:
        from omni.isaac.core import World
        from omni.isaac.core.utils.stage import open_stage
    except ImportError:
        print("Not inside Isaac Sim. Open this file with Isaac Sim's "
              "python.sh on an RTX machine, or use ../demo.html instead.")
        print("USD scene:", USD_PATH)
        return
    open_stage(USD_PATH)
    world = World(stage_units_in_meters=1.0)
    world.reset()
    # TODO (v0.1): animate /Minoverse/Mino z 34 -> -36, stop at the
    # crosswalk pedestrian, pulse lidar rings, switch Front/Rear cameras.
    print("Mino v0 Minoverse loaded:", USD_PATH)


if __name__ == "__main__":
    main()
