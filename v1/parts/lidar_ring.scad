// Mino v1 Smart-8 sensor ring (Kobe, Dec 27 2026)
// 2 main 3D LiDAR (front/rear, top puck + mast) + 6 ToF ring sensors.
// Units mm. Parametric: change counts/angles, re-render.
ring_radius = 300; tof_count = 6; tof_w = 42; tof_h = 28; tof_d = 18;
puck_r = 55; puck_h = 42;
module tof_sensor() cube([tof_d, tof_w, tof_h], center=true);
module lidar_ring() {
  // top LiDAR puck
  translate([0,0,90]) cylinder(h=puck_h, r=puck_r, center=true, $fn=48);
  translate([0,0,55]) cylinder(h=30, r=18, center=true, $fn=24); // mast
  // 6x ToF ring, every 60 degrees
  for (i=[0:tof_count-1]) rotate([0,0,i*360/tof_count])
    translate([ring_radius,0,0]) tof_sensor();
  // front + rear main 3D LiDAR housings
  for (a=[0,180]) rotate([0,0,a]) translate([ring_radius-20,0,45])
    cylinder(h=50, r=38, center=true, $fn=36);
}
lidar_ring();
