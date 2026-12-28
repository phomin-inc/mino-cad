// Mino v1 heated cargo bay (Kobe, Dec 27 2026): sealed bags only,
// never open bowls. Heater plate under insulated liner, lid seals steam in.
// Units mm.
bay_l=460; bay_w=360; bay_h=380; wall=14; heater_t=10;
module heated_cargo() {
  difference() {
    cube([bay_l,bay_w,bay_h], center=true);
    translate([0,0,wall]) cube([bay_l-2*wall,bay_w-2*wall,bay_h], center=true);
  }
  translate([0,0,-bay_h/2+wall+heater_t/2])
    cube([bay_l-2*wall-10,bay_w-2*wall-10,heater_t], center=true); // heater plate
}
heated_cargo();
