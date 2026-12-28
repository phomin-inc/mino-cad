// Mino v1 - ORIGINAL parametric delivery bot for Phomin. Units: mm.
// Change parameters, then render a part: openscad -D part="lid" -o lid.stl mino_v1.scad
// part = "assembly" | "chassis" | "cargo_bay" | "lid" | "wheel" | "sensor_mast"
//        | "battery_tray" | "sealed_bag_insert" | "body_shell"
part="assembly"; $fn=56;
// ---- master parameters ----
overall_l=720; overall_w=520; clearance=90;
chassis_l=640; chassis_w=460; chassis_t=40;              // z 90..130
body_z0=130; body_z1=560; body_l0=660; body_w0=480; body_l1=600; body_w1=440;
cargo_l=400; cargo_w=340; cargo_h=300; cargo_floor_z=220; // interior
bag_l=360; bag_w=300; bag_h=260; bowl_d=190;              // sealed-bag insert
lid_l=620; lid_w=460; lid_t=55; lid_z=560;                // z 560..615
wheel_d=220; wheel_w=70; wheelbase=460; track_y=225;      // outer width = 520
battery_l=420; battery_w=300; battery_h=90;               // tray z 130..220
mast_x=240; mast_top_z=740; head_l=140; head_w=92; head_h=70; lidar_d=90;
wall=14; gasket_t=8; fastener_d=5.5; // M5 clearance

module tapered(l0,w0,l1,w1,z0,z1){ hull(){
  translate([0,0,z0]) cube([l0,w0,1],center=true);
  translate([0,0,z1]) cube([l1,w1,1],center=true);} }
module rbox(l,w,h,r=10){ hull() for(x=[-l/2+r,l/2-r]) for(y=[-w/2+r,w/2-r])
  translate([x,y,0]) cylinder(h=h,r=r,center=true); }

module chassis(){
  translate([0,0,clearance+chassis_t/2]) rbox(chassis_l,chassis_w,chassis_t,28);
  for(x=[-wheelbase/2,wheelbase/2]) translate([x,0,clearance+chassis_t/2])
    cube([90,chassis_w+20,34],center=true);                    // axle/motor mounts
  for(x=[-260,-90,90,260]) for(y=[-190,190])
    translate([x,y,clearance+chassis_t/2]) cylinder(h=chassis_t+2,d=fastener_d,center=true);
  translate([overall_l/2-21,0,150]) cube([42,380,64],center=true);  // front bumper
  translate([-overall_l/2+21,0,150]) cube([42,380,64],center=true); // rear bumper
}
module body_shell(){
  difference(){ tapered(body_l0,body_w0,body_l1,body_w1,body_z0,body_z1);
    translate([0,0,cargo_floor_z+cargo_h/2]) cube([cargo_l,cargo_w,cargo_h+80],center=true); }
  translate([0,0,body_z1-gasket_t/2]) cube([lid_l-30,lid_w-30,gasket_t],center=true); // gasket seat
}
module cargo_bay(){
  // insulated liner walls + floor + bowl cradle ring (keeps pho bowl upright)
  translate([0,0,cargo_floor_z+8]) cube([cargo_l,cargo_w,16],center=true);
  for(s=[-1,1]){ translate([0,s*(cargo_w/2-wall/2),cargo_floor_z+cargo_h/2]) cube([cargo_l,wall,cargo_h],center=true);
                 translate([s*(cargo_l/2-wall/2),0,cargo_floor_z+cargo_h/2]) cube([wall,cargo_w,cargo_h],center=true); }
  translate([-70,0,cargo_floor_z+58]) difference(){ cylinder(h=26,d=bowl_d+34,center=true);
                                                     cylinder(h=28,d=bowl_d,center=true); }
  translate([118,0,cargo_floor_z+42]) cube([120,240,52],center=true); // drink / side tray
}
module sealed_bag_insert(){
  // removable food-safe tote that holds a sealed bag; seal strip + carry handles
  tapered(bag_l,bag_w,bag_l-34,bag_w-34,cargo_floor_z+16,cargo_floor_z+16+bag_h);
  translate([0,0,cargo_floor_z+16+bag_h+10]) cube([bag_l-70,44,20],center=true); // seal bar
  for(s=[-1,1]) translate([s*(bag_l/2-8),0,cargo_floor_z+190]) cube([16,120,26],center=true);
}
module lid(){
  translate([0,0,lid_z+lid_t/2]) rbox(lid_l,lid_w,lid_t,34);
  translate([0,0,lid_z-4]) cube([cargo_l+36,cargo_w+36,10],center=true); // gasket
  translate([-lid_l/2+18,0,lid_z+18]) rotate([90,0,0]) cylinder(h=300,d=30,center=true); // hinge
  translate([lid_l/2-34,0,lid_z+lid_t+14]) cube([54,150,24],center=true); // latch/handle
  translate([40,0,lid_z+lid_t+10]) cube([260,64,18],center=true);          // top handle
}
module wheel(){
  rotate([90,0,0]) cylinder(h=wheel_w,d=wheel_d,center=true);
  rotate([90,0,0]) cylinder(h=wheel_w-2,d=wheel_d*0.46,center=true); // hub motor shell
  for(a=[0:72:359]) rotate([0,a,0]) cube([wheel_d*0.78,wheel_w-4,20],center=true);
}
module sensor_mast(){
  translate([mast_x,0,(lid_z+mast_top_z)/2]) cylinder(h=mast_top_z-lid_z,d=36,center=true);
  translate([mast_x,0,mast_top_z-head_h/2]) rbox(head_l,head_w,head_h,16);
  translate([mast_x,0,mast_top_z+20]) cylinder(h=40,d=lidar_d,center=true); // lidar puck, top 780
  for(s=[-1,1]) translate([mast_x+head_l/2+4,s*26,mast_top_z-head_h/2])
    rotate([0,90,0]) cylinder(h=14,d=30,center=true);                        // camera lenses
}
module battery_tray(){
  translate([0,0,130+battery_h/2]) rbox(battery_l,battery_w,battery_h,18);
  translate([0,0,130+battery_h+6]) cube([battery_l-60,54,12],center=true); // retention strap
  for(s=[-1,1]) translate([s*(battery_l/2+22),0,130+34]) cube([36,180,34],center=true); // slide rails
}
module assembly(){
  chassis(); body_shell(); cargo_bay(); sealed_bag_insert(); lid();
  battery_tray(); sensor_mast();
  for(s=[-1,1]) for(x=[-wheelbase/2,wheelbase/2])
    translate([x,s*track_y,wheel_d/2]) wheel();
  translate([overall_l/2-7,0,300]) cube([14,320,30],center=true); // front light bar
}
if(part=="assembly") assembly();
else if(part=="chassis") chassis();
else if(part=="cargo_bay") cargo_bay();
else if(part=="lid") lid();
else if(part=="wheel") wheel();
else if(part=="sensor_mast") sensor_mast();
else if(part=="battery_tray") battery_tray();
else if(part=="sealed_bag_insert") sealed_bag_insert();
else if(part=="body_shell") body_shell();
