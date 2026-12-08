$fn = 42;

body_d = 29.5;
body_tol = 0.2;
body_w = 24.72;
body_h = 32;

shell_t = 1.5;

origin_x = 5.1;
origin_z = 9.7;

screw_pitch_y = 20.5;
screw_pitch_x_top = 24.45;
screw_pitch_x_bot = 20.80;
screw_off_x_top = 45.22 - 24.45 - 18.41;
screw_off_x_bot = 6.11;
screw_hole_dia = 1.5;

color("purple")
import("model/servo-motor_sts3215-v10.stl");


module servo_holder()
{
	rotate([0,90,0])
    translate([-origin_x, 0, origin_z])
	difference()
	{
		translate([shell_t/2 + 0.01, 0, 0])
		cube([body_d + body_tol/2 + shell_t, body_w + body_tol + 2*shell_t, body_h + body_tol + 2*shell_t], center=true);
		cube([body_d+body_tol/2, body_w+body_tol, body_h+body_tol], center=true);
		
		translate([body_d/2 + body_tol/4, 0, 0]) {
			translate([-35, 0, 0]) cylinder(100, d=22);
		
			for (sy = [1, -1]) scale([1, sy, 1]) {
				translate([-screw_off_x_top, -screw_pitch_y/2, 0]) cylinder(100, screw_hole_dia);
				translate([-screw_off_x_top-screw_pitch_x_top, -screw_pitch_y/2, 0]) cylinder(100, screw_hole_dia);
			}
			
			translate([-50 -0.8, 0, -50]) cube([100, 13.9+1, 100], center=true);
		
			translate([-7.5 - 5.6, 0, 50]) cube([15, 19, 100], center=true);
			translate([-4.6/2 - 18.5, 0, 50]) cube([4.6+1, 20, 100], center=true);
			mirror([0, 0, 1]) {
				translate([-45.22 + 10.11, 0, 0]) cylinder(h=100, d=22);
				for (sy = [1, -1]) scale([1, sy, 1]) {
					translate([-screw_off_x_bot, -screw_pitch_y/2, 0]) cylinder(100, screw_hole_dia);
					translate([-screw_off_x_bot-screw_pitch_x_bot, -screw_pitch_y/2, 0]) 	
					cylinder(100, screw_hole_dia);
				}
			}
		}
	}
    
}


servo_holder();

