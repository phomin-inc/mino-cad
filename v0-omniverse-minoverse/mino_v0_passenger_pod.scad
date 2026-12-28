// Mino v0 - VISUAL DEMO passenger pod for Omniverse / Minoverse only.
// Not a road vehicle, not copied from any passenger AV. Units: mm, stylized scale.
length=2600; width=1400; body_h=1050; clearance=180;
wheel_d=560; wheel_w=190; wheelbase=1750; canopy_h=520; $fn=56;
module tapered(l0,w0,l1,w1,z0,z1){ hull(){
  translate([0,0,z0]) cube([l0,w0,1],center=true);
  translate([0,0,z1]) cube([l1,w1,1],center=true);} }
module wheel(){ rotate([90,0,0]) cylinder(h=wheel_w,d=wheel_d,center=true);
  rotate([90,0,0]) cylinder(h=wheel_w-2,d=wheel_d*0.5,center=true); }
module pod(){
  translate([0,0,clearance+60]) cube([length-220,width-180,120],center=true);
  tapered(length-120,width-80,length-420,width-300,clearance+120,clearance+120+body_h);
  tapered(1650,1080,1250,820,clearance+120+body_h,clearance+120+body_h+canopy_h); // glass canopy
  for(s=[-1,1]) for(x=[-wheelbase/2,wheelbase/2])
    translate([x,s*(width/2-wheel_w/2),wheel_d/2]) wheel();
  // original sensor crown: ring + 4 small pods (visual storytelling, not a real sensor layout)
  translate([420,0,clearance+120+body_h+canopy_h+70]) cylinder(h=70,d=520,center=true);
  for(a=[45,135,225,315]) translate([420+330*cos(a),330*sin(a),clearance+120+body_h+canopy_h+50])
    sphere(d=110);
  translate([length/2-30,0,clearance+430]) cube([26,820,70],center=true); // light band
  for(s=[-1,1]) translate([-120,s*(width/2-24),clearance+760]) cube([980,20,520],center=true); // door outline panels
  for(e=[-1,1]) translate([e*(length/2-13),0,430]) cube([26,900,150],center=true); // bumpers
}
pod();
