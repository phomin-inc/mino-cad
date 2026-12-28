// Original generic parametric sidewalk bot, 6-wheel. Public-size-class inspiration only;
// no proprietary design, logo, or trade dress copied. Units: mm.
length=780; width=560; body_h=430; clearance=80;
wheel_d=180; wheel_w=64; cargo_l=420; cargo_w=360; cargo_h=300;
lid_h=55; mast_h=150; $fn=48;
module tapered(l0,w0,l1,w1,h){ hull(){ cube([l0,w0,1],center=true);
  translate([0,0,h]) cube([l1,w1,1],center=true);} }
module wheel(){ rotate([90,0,0]) cylinder(h=wheel_w,d=wheel_d,center=true);
  rotate([90,0,0]) cylinder(h=wheel_w-2,d=wheel_d*0.45,center=true); }
module bot(){
  // chassis + tapered cargo body
  translate([0,0,clearance+20]) cube([length-90,width-80,40],center=true);
  translate([0,0,clearance+40]) tapered(length-40,width-30,length-130,width-100,body_h);
  // lid + seal lip + handle
  translate([0,0,clearance+40+body_h+lid_h/2]) cube([length-110,width-80,lid_h],center=true);
  translate([0,0,clearance+40+body_h+lid_h+18]) cube([240,42,22],center=true);
  // cargo opening hint (visual recess plate)
  translate([0,0,clearance+40+body_h+4]) cube([cargo_l,cargo_w,8],center=true);
  // 3 wheels/side + rocker arms (generic linkage suggestion)
  for(s=[-1,1]) for(x=[-260,0,260])
    translate([x,s*(width/2-wheel_w/2),wheel_d/2]) wheel();
  for(s=[-1,1]){ translate([-130,s*(width/2-18),150]) rotate([0,18,0]) cube([330,24,34],center=true);
                 translate([ 130,s*(width/2-18),150]) rotate([0,-18,0]) cube([330,24,34],center=true); }
  // sensor mast + head + status light bar
  translate([length/2-95,0,clearance+40+body_h+lid_h+mast_h/2]) cylinder(h=mast_h,d=34,center=true);
  translate([length/2-95,0,clearance+40+body_h+lid_h+mast_h+28]) cube([130,92,56],center=true);
  translate([length/2-18,0,clearance+150]) cube([18,width-150,28],center=true);
  for(e=[-1,1]) translate([e*(length/2-9),0,180]) cube([18,380,70],center=true); // bumpers
}
bot();
