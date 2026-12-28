// Original generic parametric road / bike-lane pod (concept only, not road-certified).
// Units: mm. Size class only; no proprietary design copied.
length=1850; width=950; body_h=720; clearance=170;
wheel_d=420; wheel_w=140; wheelbase=1250; cargo_l=900; cargo_w=700; cargo_h=650;
canopy_h=210; $fn=56;
module tapered(l0,w0,l1,w1,h){ hull(){ cube([l0,w0,1],center=true);
  translate([0,0,h]) cube([l1,w1,1],center=true);} }
module wheel(){ rotate([90,0,0]) cylinder(h=wheel_w,d=wheel_d,center=true);
  rotate([90,0,0]) cylinder(h=wheel_w-2,d=wheel_d*0.48,center=true); }
module bot(){
  translate([0,0,clearance+35]) cube([length-160,width-120,70],center=true);
  translate([0,0,clearance+70]) tapered(length-80,width-40,length-300,width-190,body_h);
  translate([-80,0,clearance+70+body_h]) tapered(1120,720,820,540,canopy_h); // cargo canopy
  translate([length/2-260,0,clearance+70+body_h+55]) cube([330,560,110],center=true); // sensor deck
  for(s=[-1,1]) for(x=[-wheelbase/2,wheelbase/2]){
    translate([x,s*(width/2-wheel_w/2),wheel_d/2]) wheel();
    translate([x,s*(width/2-14),wheel_d+42]) cube([560,28,64],center=true); // fender bar
  }
  translate([length/2-20,0,clearance+240]) cube([24,width-260,54],center=true); // light bar
  translate([length/2-260,0,clearance+70+body_h+150]) cylinder(h=90,d=150,center=true); // lidar puck
  for(s=[-1,1]) translate([-length/2+30,s*(width/2-130),clearance+300]) cube([24,90,120],center=true);
  for(e=[-1,1]) translate([e*(length/2-12),0,330]) cube([24,640,110],center=true); // bumpers
}
bot();
