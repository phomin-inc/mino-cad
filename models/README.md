# Mino CAD Models — Manifest (binaries kept local)

Downloaded 2026-12-28. Private repo until patents. Verify license before any public/commercial redistribution.

The downloaded binary models below are **kept local** in `workspace/mino-cad-models/` and are **not in this repo**: they are too large for the GitHub connector text push (binary contents / size). This manifest plus `SOURCES.md` are pushed so the exact local files can be verified by size and sha256, and re-downloaded from the sources in `SOURCES.md`.

Sizes and sha256 below were computed from the local files on 2026-12-28 (SOURCES.md lists approximate sizes; it did not contain sha256 values).

| Local file (in workspace/mino-cad-models/) | What | License | Size (bytes) | sha256 |
|---|---|---|---:|---|
| `delivery-robot/sidewalk-delivery-robot.glb` | Sidewalk delivery robot GLB | CC0 1.0 | 1661444 | `f2baaa4237cfead4ce72522586d0e3007663e551356886c5bbb46c9709f7620e` |
| `delivery-robot/sidewalk-delivery-robot.stl` | Sidewalk delivery robot STL | CC0 1.0 | 937784 | `fe2e2cc499aadb6e4f859c59f17c9d9cd0209979d1a8251290c3ec2b4215cf76` |
| `chassis/base_link.stl` | Clearpath Husky base_link mesh | BSD-3-Clause, © Clearpath Robotics | 408284 | `52107dc0be1fc5a9b16549d1ea03e71a4732cd80dc261a8403f9d671173bd97a` |
| `chassis/top_chassis.stl` | Clearpath Husky top_chassis mesh | BSD-3-Clause, © Clearpath Robotics | 908484 | `b19fc4c116647c179714a9e50d0aa275feb833eeb84de83571a64f5e0ca15ae2` |
| `wheel/husky-wheel.stl` | Clearpath Husky wheel mesh | BSD-3-Clause, © Clearpath Robotics | 1362884 | `c6cdb0f65efac76467db6e27371420ed1275cb2c93ed7a41ed8b41b98a7da671` |
| `lidar/hokuyo_ust10.stl` | Husky Hokuyo UST-10 LiDAR mesh | BSD-3-Clause, © Clearpath Robotics | 105884 | `f6a442fc679a2f228893df6e8fcdc24c53ad9a670515b6be9292ac8ee5961793` |
| `lidar/lidar_mount.stl` | Husky LiDAR mount mesh | BSD-3-Clause, © Clearpath Robotics | 45684 | `2adb38323508694bf5ca4a0b2fa68a15016ab6489a41cfc3075c9dd63910105e` |
| `chassis/waffle_pi_base.stl` | TurtleBot3 Waffle Pi base mesh | Apache-2.0, ROBOTIS | 7878884 | `706230121a287ff953c4c84d344014a147fc27615b0e95221aaf04cb0dca7e42` |
| `lidar/turtlebot-lds-lidar.stl` | TurtleBot3 LDS LiDAR mesh | Apache-2.0, ROBOTIS | 728384 | `98f0bd7046159f83caab9509293112ef13534368535669124b91b5114c3132f6` |
| `wheel/left_tire.stl` | TurtleBot3 left tire mesh | Apache-2.0, ROBOTIS | 1083684 | `578c9452ee51c2f71e5e6723b503d784e58a6ac317fa53ee308e645f204c8d6a` |
| `wheel/right_tire.stl` | TurtleBot3 right tire mesh | Apache-2.0, ROBOTIS | 1083684 | `407aaf271ba7051c6186b220e1dc36b2a6eca688fced66a3347f49747b684596` |
| `compute/jetson_orin_nano_devkit_3d_step_model.zip` | NVIDIA Jetson Orin Nano devkit STEP zip (P3766-P3768SKU4-P3767ENVELOPE.stp inside) | NVIDIA manufacturer CAD — check NVIDIA terms before redistribution; keep private | 12998544 | `9f00ff9b7fc36265842e6463bee6954350c461d4b0cd52c87aef3872baf8fe1c` |

## Sources
- Delivery robot GLB/STL (CC0 1.0): https://mint.gg/free-3d-models/sidewalk-delivery-robot
- Husky meshes (BSD-3-Clause, © Clearpath Robotics): https://github.com/husky/husky
- TurtleBot3 meshes (Apache-2.0, ROBOTIS): https://github.com/ROBOTIS-GIT/turtlebot3
- Jetson STEP zip (NVIDIA manufacturer CAD): https://developer.nvidia.com/downloads/assets/embedded/secure/jetson/orin_nano/docs/jetson_orin_nano_devkit_3d_step_model.zip/

See `SOURCES.md` in this folder for full source notes and honest gaps (ToF/battery/Livox/hub-motor exact CAD not downloaded — parametric placeholders only).
