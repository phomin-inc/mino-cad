# Mino CAD Models — Sources
Downloaded 2026-12-28. Private repo until patents. Verify license before any public/commercial redistribution.

| File | What | Source | License |
|---|---|---|---|
| delivery-robot/sidewalk-delivery-robot.glb/.stl | Sidewalk delivery robot, 18,754 tris | https://mint.gg/free-3d-models/sidewalk-delivery-robot | CC0 1.0 |
| chassis/base_link.stl, top_chassis.stl, wheel/husky-wheel.stl, lidar/hokuyo_ust10.stl, lidar_mount.stl | Clearpath Husky chassis/wheel/sensor meshes | https://github.com/husky/husky | BSD-3-Clause, © Clearpath Robotics |
| chassis/waffle_pi_base.stl, lidar/turtlebot-lds-lidar.stl, wheel/left_tire.stl, right_tire.stl | TurtleBot3 base/LDS LiDAR/tires | https://github.com/ROBOTIS-GIT/turtlebot3 | Apache-2.0, ROBOTIS |
| compute/jetson_orin_nano_devkit_3d_step_model.zip (P3766-P3768SKU4-P3767ENVELOPE.stp, 74MB inside) | NVIDIA Jetson Orin Nano devkit STEP envelope | https://developer.nvidia.com/downloads/assets/embedded/secure/jetson/orin_nano/docs/jetson_orin_nano_devkit_3d_step_model.zip/ | NVIDIA manufacturer CAD — check NVIDIA terms before redistribution; keep private |

## Not downloaded (honest gaps)
- ToF sensor (Benewake TFmini Plus) and battery pack: no verified open-license CAD found in this pass — use parametric generators in mino-cad v1/ instead. Do not fake.
- Livox Mid-360S / hub motor exact CAD: manufacturer models not openly licensed found — parametric placeholders only.

Sizes verified locally Dec 28: GLB 1.6MB, delivery STL 916K, Husky chassis 399K+888K, wheel 1.3M, TurtleBot base 7.6M, LDS 712K, tires 1.1M each, Jetson zip 13M.
Binaries stay local (workspace/mino-cad-models/) — too large for GitHub connector text push; this manifest + map pushed to repo.
