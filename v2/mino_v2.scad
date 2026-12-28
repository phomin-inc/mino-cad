// Mino v2 - optimized evolution of v1. Same cargo interior, smaller/lighter shell.
// Units: mm. part selector works like v1.
part="assembly"; $fn=56;
overall_l=690; overall_w=500; clearance=100;
chassis_l=610; chassis_w=440; chassis_t=30;
body_z0=130; body_z1=545; body_l0=630; body_w0=460; body_l1=575; body_w1=420;
cargo_l=400; cargo_w=340; cargo_h=300; cargo_floor_z=215;   // unchanged payload
bag_l=360; bag_w=300; bag_h=260; bowl_d=190;
lid_l=592; lid_w=438; lid_t=42; lid_z=545;                  // split-insulated lid
wheel_d=240; wheel_w=60; wheelbase=450; track_y=220;        // larger, narrower
battery_l=400; battery_w=280; battery_h=82;                 // side-swap pack
mast_x=228; mast_top_z=690; head_l=124; head_w=84; head_h=60; lidar_d=80;
wall=10; gasket_t=6; fastener_d=5.5;
module tapered(l0,w0,l1,w1,z0,z1){ hull(){
  translate([0,0,z0]) cube([l0,w0,1],center=true);
  translate([0,0,z1]) cube([l1,w1,1],center=true);} }
module rbox(l,w,h,r=10){ hull() for(x=[-l/2+r,l/2-r]) for(y=[-w/2+r,w/2-r])
  translate([x,y,0]) cylinder(h=h,r=r,center=true); }
module chassis(){ translate([0,0,clearance+chassis_t/2]) rbox(chassis_l,chassis_w,chassis_t,30);
  for(x=[-wheelbase/2,wheelbase/2]) translate([x,0,clearance+15]) cube([84,chassis_w+16,30],center=true);
  translate([overall_l/2-18,0,150]) cube([36,350,56],center=true);
  translate([-overall_l/2+18,0,150]) cube([36,350,56],center=true); }
module body_shell(){ difference(){ tapered(body_l0,body_w0,body_l1,body_w1,body_z0,body_z1);
  translate([0,0,cargo_floor_z+cargo_h/2]) cube([cargo_l,cargo_w,cargo_h+80],center=true); } }
module cargo_bay(){ translate([0,0,cargo_floor_z+7]) cube([cargo_l,cargo_w,14],center=true);
  for(s=[-1,1]){ translate([0,s*(cargo_w/2-wall/2),cargo_floor_z+cargo_h/2]) cube([cargo_l,wall,cargo_h],center=true);
                 translate([s*(cargo_l/2-wall/2),0,cargo_floor_z+cargo_h/2]) cube([wall,cargo_w,cargo_h],center=true); }
  translate([-70,0,cargo_floor_z+58]) difference(){ cylinder(h=24,d=bowl_d+30,center=true);
                                                     cylinder(h=26,d=bowl_d,center=true); } }
module sealed_bag_insert(){ tapered(bag_l,bag_w,bag_l-34,bag_w-34,cargo_floor_z+14,cargo_floor_z+14+bag_h);
  translate([0,0,cargo_floor_z+14+bag_h+9]) cube([bag_l-70,40,18],center=true); }
module lid(){ translate([0,0,lid_z+lid_t/2]) rbox(lid_l,lid_w,lid_t,32);
  translate([0,0,lid_z-3]) cube([cargo_l+32,cargo_w+32,8],center=true);
  translate([-lid_l/2+16,0,lid_z+15]) rotate([90,0,0]) cylinder(h=280,d=26,center=true);
  translate([30,0,lid_z+lid_t+9]) cube([230,56,16],center=true); }
module wheel(){ rotate([90,0,0]) cylinder(h=wheel_w,d=wheel_d,center=true);
  rotate([90,0,0]) cylinder(h=wheel_w-2,d=wheel_d*0.44,center=true);
  for(a=[0:72:359]) rotate([0,a,0]) cube([wheel_d*0.78,wheel_w-4,18],center=true); }
module sensor_mast(){ translate([mast_x,0,(lid_z+mast_top_z)/2]) cylinder(h=mast_top_z-lid_z,d=30,center=true);
  translate([mast_x,0,mast_top_z-head_h/2]) rbox(head_l,head_w,head_h,14);
  translate([mast_x,0,mast_top_z+16]) cylinder(h=34,d=lidar_d,center=true); }
module battery_tray(){ translate([0,0,130+battery_h/2]) rbox(battery_l,battery_w,battery_h,16);
  translate([0,overall_w/2-34,130+30]) cube([300,26,44],center=true); } // side-swap door hint
module assembly(){ chassis(); body_shell(); cargo_bay(); sealed_bag_insert(); lid();
  battery_tray(); sensor_mast();
  for(s=[-1,1]) for(x=[-wheelbase/2,wheelbase/2]) translate([x,s*track_y,wheel_d/2]) wheel();
  translate([overall_l/2-7,0,290]) cube([14,300,28],center=true); }
if(part=="assembly") assembly();
else if(part=="chassis") chassis();
else if(part=="cargo_bay") cargo_bay();
else if(part=="lid") lid();
else if(part=="wheel") wheel();
else if(part=="sensor_mast") sensor_mast();
else if(part=="battery_tray") battery_tray();
else if(part=="sealed_bag_insert") sealed_bag_insert();
else if(part=="body_shell") body_shell();
