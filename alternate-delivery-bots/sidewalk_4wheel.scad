// Original generic parametric sidewalk bot, 4-wheel. Units: mm. No proprietary copy.
length=640; width=480; body_h=400; clearance=85;
wheel_d=200; wheel_w=66; wheelbase=420; cargo_l=380; cargo_w=320; cargo_h=290;
lid_h=60; $fn=48;
module tapered(l0,w0,l1,w1,h){ hull(){ cube([l0,w0,1],center=true);
  translate([0,0,h]) cube([l1,w1,1],center=true);} }
module wheel(){ rotate([90,0,0]) cylinder(h=wheel_w,d=wheel_d,center=true);
  rotate([90,0,0]) cylinder(h=wheel_w-2,d=wheel_d*0.42,center=true); }
module bot(){
  translate([0,0,clearance+18]) cube([length-70,width-70,36],center=true);
  translate([0,0,clearance+36]) tapered(length-30,width-20,length-110,width-90,body_h);
  translate([0,0,clearance+36+body_h]) tapered(length-90,width-60,length-190,width-150,lid_h);
  translate([0,0,clearance+36+body_h+lid_h+16]) cube([200,40,20],center=true);
  for(s=[-1,1]) for(x=[-wheelbase/2,wheelbase/2])
    translate([x,s*(width/2-wheel_w/2),wheel_d/2]) wheel();
  for(s=[-1,1]) translate([0,s*(width/2-16),150]) cube([wheelbase,22,30],center=true);
  // corner sensor pods + front light bar (original placement)
  for(s=[-1,1]) translate([length/2-55,s*(width/2-62),clearance+body_h-10]) sphere(d=74);
  translate([length/2-14,0,clearance+130]) cube([16,width-160,26],center=true);
  translate([-length/2+45,0,clearance+36+body_h+70]) cylinder(h=140,d=28,center=true);
  translate([-length/2+45,0,clearance+36+body_h+150]) cylinder(h=38,d=86,center=true);
  for(e=[-1,1]) translate([e*(length/2-9),0,170]) cube([18,340,64],center=true); // bumpers
}
bot();
