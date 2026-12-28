// Mino v2 retracting gates (Kobe, Dec 27 2026)
// Taller cuboid. Top gate rolls inward, right-side gate rolls downward,
// simultaneously. Closed gates lock touching = full cuboid.
// Food taken diagonally from Mino's right side. Units mm.
body_l=720; body_w=540; body_h=980; gate_t=16; slat_h=60;
module top_gate(open=0) // rolls inward (-X travel when open)
  translate([-open*body_l*0.7,0,body_h/2-gate_t/2])
    cube([body_l*0.85,body_w*0.8,gate_t], center=true);
module right_gate(open=0) // rolls downward, slatted
  for (i=[0:8]) translate([0,body_w/2-gate_t/2,body_h/2-40-i*slat_h-open*500])
    cube([body_l*0.85,gate_t,slat_h-6], center=true);
module gates(open=0) { top_gate(open); right_gate(open); }
gates(0); // closed/locked; gates(1) = open for diagonal take
