	//	LIBRARIES

include <libs/shape_rounded_rectangle.scad>
include <libs/shape_cylinder.scad>

	//	CASE DIMENSIONS

//Rounding of the corners
g_r_rounding = 2.0;
//Thickness of the walls across dimensions
//The Length  side is the one long W
g_tl_wall = 1.0;
//The width side is the one long L
g_tw_wall = 0.0;
g_th_wall = 1.0;

//Margins across all dimensions
g_ml_fit = 0.3;
g_mw_fit = 0.3;
g_mh_fit = 0.3;






	//	SERVO DIMENSIONS

//The long dimension is up, I consider it as dropping
g_l_servo_sts3125 = 35.0;
g_w_servo_sts3125 = 24.73;
g_h_servo_sts3125 = 45.2;


	//	SERVO SCREW HOLES
	//I do center of the cross of the four screw
	//so I have offset to center of the cross, and pitch in lenght and width
	//This way I decouple pitch from offset

g_d_sts3125_screw_hole = 2.0;

g_pl_sts3125_front_screw_hole = 21;
g_pw_sts3125_front_screw_hole = 20.5;
g_ol_sts3125_front_screw_hole = 18.0 + g_pl_sts3125_front_screw_hole/2;
g_ow_sts3125_front_screw_hole = 0.0;

	// SERVO DISK MOUNT
//Distance from center shaft to bottom
g_dl_bot_disk = 10.0;
//Diameter of the servo disk
g_d_disk = 20.0;

	// FRONT SCREW RAILS

g_l_sts3125_rail_front = g_pl_sts3125_front_screw_hole + 2 * g_d_sts3125_screw_hole;
g_w_sts3125_rail_front = g_d_sts3125_screw_hole *2;
g_h_sts3125_rail_front = 5.0;


module peg
(
	i_d = i_d,
	i_h = i_h,
	i_e = i_e,
)
{
	rotate([0,90,180])
	shape_cylinder
	(
		i_d = i_d,
		i_h = i_h,
		i_e = i_e
	);
}

/*
translate([50,0,0])
peg();
*/

module servo_holder
(
	//Wall
	i_tl_wall = g_tl_wall,
    i_tw_wall = g_tw_wall,
    i_th_wall = g_th_wall,
	//Rouding
	i_r_rounding = g_r_rounding,
	//Servo Dimensions
	i_l_servo = g_l_servo_sts3125,
    i_w_servo = g_w_servo_sts3125,
    i_h_servo = g_h_servo_sts3125,
	//Case margins
	i_ml_fit = g_ml_fit,
	i_mw_fit = g_mw_fit,
	i_mh_fit = g_mh_fit,
		//Servo Wheel
	//Distance from center shaft to bottom
	i_dl_bot_disk = g_dl_bot_disk,
	//Diameter of the servo disk
	i_d_disk = g_d_disk,

		//Scre Hole
	
	i_d_screw_hole = g_d_sts3125_screw_hole,

	i_pl_screw_hole = g_pl_sts3125_front_screw_hole,
    i_pw_screw_hole = g_pw_sts3125_front_screw_hole,
    i_ol_screw_hole = g_ol_sts3125_front_screw_hole,
	i_ow_screw_hole = g_ow_sts3125_front_screw_hole,
)
{
	n_precision = 0.01;

	//The holder is designed to drop the servo from above
	//W H base going up

	difference()
	{
		//Sum
		union()
		{
			//Bottom of the holder
			shape_rounded_rectangle
			(
				//Add two wall thickness and two margins to servo dimensions
				i_l_servo + 2*i_tl_wall + 2*i_ml_fit,
				i_w_servo + 2*i_tw_wall + 2*i_mw_fit,
				//Height of the servo plus length and margin
				i_h_servo + 1*i_th_wall + 1*i_mh_fit,
				i_r_rounding,
				n_precision
			);

		}
		//Difference
		union()
		{
			translate([0,0,i_th_wall+0*i_mh_fit])
			//Extrude the inside, I need to add the margins
			shape_rounded_rectangle
			(
				i_l_servo + 2*i_ml_fit,
				i_w_servo + 2*i_mw_fit,
				i_h_servo + 1*i_mh_fit,
				i_r_rounding,
				n_precision
			);

			//Extrude the window for the front round bracket
			//Translate to the side
			translate([i_l_servo/2+i_ml_fit,0,i_dl_bot_disk+i_th_wall+i_mh_fit])
			//Put the wheel straight up
			rotate([0,90,0])
			shape_cylinder
			(
				i_d = i_d_disk,
				i_h = i_tl_wall+i_ml_fit,
				i_e = n_precision
			);

				//Front Hole
			for (ol = [-i_pl_screw_hole/2,i_pl_screw_hole/2])
			for (ow = [-i_pw_screw_hole/2,i_pw_screw_hole/2])
			{
				translate
				([
					i_l_servo/2+i_tl_wall+i_ml_fit,
					ow+i_ow_screw_hole,
					ol+i_ol_screw_hole+i_th_wall+i_mh_fit
				])
				//Put the wheel straight up
				peg
				(
					i_d = i_d_screw_hole,
					i_h = 10*i_tl_wall+i_ml_fit,
					i_e = n_precision,
				);
			}


		}
	} //End Difference

}

translate([0.35,0,g_th_wall+g_mh_fit])
color("purple")
import("model/servo-motor_sts3215-v10.stl");

servo_holder
(

);
