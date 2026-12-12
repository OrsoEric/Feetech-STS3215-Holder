	//	LIBRARIES

include <libs/shape_rounded_rectangle.scad>
include <libs/shape_cylinder.scad>

//g_x_show_servo = true;
g_x_show_servo = false;

include <sts3215_constants.scad>

module split_front_rear(cut_x = 0, front = true, size = 1000)
{
    intersection()
	{
        children();

        if (front)
            translate([cut_x, -size, -size])
                cube([size, 2*size, 2*size]);
        else
            translate([-size, -size, -size])
                cube([size + cut_x, 2*size, 2*size]);
    }
}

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

module assembly_flange
(
	//Case size
	i_l,
	i_d_case,
	//hole
	i_d_hole,
	//nut case
	i_d_nut = 0,
	i_l_nut = 0,
	i_n_precision,
)
{
	translate([ - 0.5 * i_l, 0, 0])	
	difference()
	{
		//Add
		union()
		{
			//Half diameter base
			cube
			([
				i_l,
				i_d_case/2,
				i_d_case,

			]);
			
			//Hemisphere dome
			translate
			([
				0,
				+ 0.5 * i_d_case,
				+ 0.5 * i_d_case,
			])
			rotate([0,90,0])	
			shape_cylinder
			(
				i_d = i_d_case,
				i_h = i_l,
				i_e = i_n_precision
			);
			

		}
		//Sub
		union()
		{
			//through hole
			translate
			([
				0,
				+ 0.5 * i_d_case,
				+ 0.5 * i_d_case,
			])
			rotate([0,90,0])	
			shape_cylinder
			(
				i_d = i_d_hole,
				i_h = i_l,
				i_e = i_n_precision
			);
			if ((i_d_nut >0) && (i_l_nut))
			{
				//Front Nut
				translate
				([
					1 * i_l,
					+ 0.5 * i_d_case,
					+ 0.5 * i_d_case,
				])
				rotate([0,90,180])	
				shape_cylinder
				(
					i_d = i_d_nut,
					i_h = i_l_nut,
					i_e = i_n_precision
				);

				//Rear Nut
				translate
				([
					0 * i_l,
					+ 0.5 * i_d_case,
					+ 0.5 * i_d_case,
				])
				rotate([0,90,0])	
				shape_cylinder
				(
					i_d = i_d_nut,
					i_h = i_l_nut,
					i_e = i_n_precision
				);
			}
		}

	}	//Difference assembly
}	//assembly_flange()

module servo_holder
(
	//Wall
	i_tl_wall = g_tl_wall,
    i_tw_wall = g_tw_wall,
    i_th_wall = g_th_wall,
	//Rouding
	i_r_rounding = g_r_rounding,
	//Servo Dimensions
	i_l_servo = g_l_servo_sts3215,
    i_w_servo = g_w_servo_sts3215,
    i_h_servo = g_h_servo_sts3215,
	i_l_screw_front_detent = g_l_sts3215_screw_front_detent,
	i_l_screw_rear_detent = g_l_sts3215_screw_rear_detent,
	//Case margins
	i_ml_fit = g_ml_fit,
	i_mw_fit = g_mw_fit,
	i_mh_fit = g_mh_fit,
		
		//	Servo Wheel
	//Distance from center shaft to bottom
	i_dl_bot_disk = g_dl_bot_disk,
	//Diameter of the servo disk
	i_d_disk = g_d_disk,

		//	Screw Hole
	
	i_d_screw_hole = g_d_sts3215_screw_hole,

		//	Screw Hole Front

	i_pl_screw_hole_front = g_pl_sts3215_front_screw_hole,
    i_pw_screw_hole_front = g_pw_sts3215_front_screw_hole,
    i_ol_screw_hole_front = g_ol_sts3215_front_screw_hole,

		//	Screw Hole Rear

	i_pl_screw_hole_rear = g_pl_sts3215_rear_screw_hole,
    i_pw_screw_hole_rear = g_pw_sts3215_rear_screw_hole,
    i_ol_screw_hole_rear = g_ol_sts3215_rear_screw_hole,

		// Rear Connector
	//Height offset of the connector
    i_oh_rear_connector = g_oh_sts3215_rear_connector,
    //Dimensions of the connector, L i
    i_l_rear_connector = g_l_sts3215_rear_connector,
    i_w_rear_connector = g_w_sts3215_rear_connector,
    //Add margin to the hole
	i_ml_rear_connector = g_ml_sts3215_rear_connector,
    i_mw_rear_connector = g_mw_sts3215_rear_connector,


		//	FRONT SCREW RAILS
	// W H Front plane
	i_l_rail_front = g_l_sts3215_rail_front,
	i_w_rail_front = g_w_sts3215_rail_front,

		//	REAR SCREW RAILS
	// W H Front plane
	i_l_rail_rear = g_l_sts3215_rail_rear,
	i_w_rail_rear = g_w_sts3215_rail_rear,

		//	ASSEMBLY FLANGE
	//i_w_flange_nut = 4.0+0.3,
	i_w_flange_nut = 0.0,
	i_w_flange_hole = 2.5+0.3,
	i_w_flange_case = 4.0,
)
{
	n_precision = 0.01;

	//The holder is designed to drop the servo from above
	//W H base going up

	//I create an hollow case, so that the extrusion doesn'0t interfere with added features
	module case()
	{
		difference()
		{
			//Sum
			union()
			{
				//Outer dimensions
				shape_rounded_rectangle
				(
					//Add two wall thickness and two margins to servo dimensions
					i_l_servo + 2*i_tl_wall + 2*i_ml_fit,
					i_w_servo + 2*i_tw_wall + 2*i_mw_fit,
					//Height of the servo plus length and margin
					i_h_servo + 2*i_th_wall + 2*i_mh_fit,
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
			}
		}
	}


	difference()
	{
		//Sum
		union()
		{
			//add the hollow case
			case();

				//----------------------------------------
				//	FRONT SCREW RAILS
				//----------------------------------------
			//I split the rail in two and put it over the front holes
			for (ow = [-i_pw_screw_hole_front/2,i_pw_screw_hole_front/2])
			translate
			([
				//Align with front plate
				i_l_servo/2+i_tl_wall+i_ml_fit,
				//W axis split
				ow,
				//Put at the center cross of the screw holes
				i_ol_screw_hole_front+i_th_wall+i_mh_fit
			])
			//Rotate vertically
			rotate([0,90,180])
			shape_rounded_rectangle
			(
				
				//Length of the rail across H dimension
				i_l_rail_front,
				//Width of the rail across W dimension
				i_w_rail_front,
				//thickness is the wall plus detent. I leave one fit.
				i_tl_wall + i_l_screw_front_detent,
				//rounding has to be proportionate to the screw hole
				i_d_screw_hole/2,
				n_precision
			);	

				//----------------------------------------
				//	REAR SCREW RAILS
				//----------------------------------------
			//I split the rail in two and put it over the front holes
			for (oh = [-i_pl_screw_hole_rear/2,i_pl_screw_hole_rear/2])
			translate
			([
				//Align with front plate
				-0.5 * i_l_servo - 1 * i_tl_wall - 1 * i_ml_fit,
				//W axis split
				0,
				//Put at the center cross of the screw holes
				oh + i_ol_screw_hole_rear+i_th_wall+i_mh_fit
			])
			//Rotate vertically
			rotate([0,90,0])
			shape_rounded_rectangle
			(
				
				//Length of the rail across H dimension
				i_l_rail_rear,
				//Width of the rail across W dimension
				i_w_rail_rear,
				//thickness is the wall plus detent. I leave one fit.
				i_tl_wall + i_l_screw_rear_detent,
				//rounding has to be proportionate to the screw hole
				i_d_screw_hole/2,
				n_precision
			);	

				//----------------------------------------
				//	SIDE THROUGH FLANGE ASSEMBLY
				//----------------------------------------

			
			for (oh = [0,i_h_servo + 2*i_th_wall + 2*i_mh_fit-i_w_flange_case])
			{
				//Right Flanges
				translate
				([
					//Align with front plate
					0,
					//W axis split
					0.5 * i_w_servo + i_tw_wall + i_mw_fit -0.5,
					//Put at the center cross of the screw holes
					oh
				])
				assembly_flange
				(
					i_l_servo + 2*i_tl_wall + 2*i_ml_fit,
					i_w_flange_case,
					i_w_flange_hole,
					i_w_flange_nut,
					2.5,
					n_precision,
				);
				//Left Flanges
				translate
				([
					//Align with front plate
					0,
					//W axis split
					-0.5 * i_w_servo - i_tw_wall - i_mw_fit +0.5,
					//Put at the center cross of the screw holes
					oh
				])
				rotate([0,0,180])
				assembly_flange
				(
					i_l_servo + 2*i_tl_wall + 2*i_ml_fit,
					i_w_flange_case,
					i_w_flange_hole,
					i_w_flange_nut,
					2.5,
					n_precision,
				);

			}


		}
		//Difference
		union()
		{
				//----------------------------------------
				//	Front Wheel
				//----------------------------------------
			//Extrude the window for the front round bracket
			//Translate to the side
			translate
			([
				//align to front WH face
				i_l_servo/2+0*i_ml_fit,
				0,
				//center on the axel H
				i_dl_bot_disk+i_th_wall+i_mh_fit
			])
			//Put the wheel straight up
			rotate([0,90,0])
			shape_cylinder
			(
				i_d = i_d_disk,
				i_h = i_tl_wall+i_ml_fit,
				i_e = n_precision
			);			

				//----------------------------------------
				//	Rear Wheel
				//----------------------------------------
			//Extrude the window for the front round bracket
			//Translate to the side
			translate
			([
				//align to front WH face
				-i_l_servo/2 - 1 * i_tl_wall - 1 * i_ml_fit,
				0,
				//center on the axel H
				i_dl_bot_disk+i_th_wall+i_mh_fit
			])
			//Put the wheel straight up
			rotate([0,90,0])
			shape_cylinder
			(
				i_d = i_d_disk,
				i_h = i_tl_wall+i_ml_fit+i_l_screw_rear_detent,
				i_e = n_precision
			);		

				//----------------------------------------
				//	Front Screw Holes
				//----------------------------------------
			for (ol = [-i_pl_screw_hole_front/2,i_pl_screw_hole_front/2])
			for (ow = [-i_pw_screw_hole_front/2,i_pw_screw_hole_front/2])
			{
				translate
				([
					//align with front plate
					i_l_servo/2+i_tl_wall+i_ml_fit,
					//Split rail and add a global offset. I think this is useless
					ow,
					//H plane. Split vertically and add the bottom plate, bottom fit, and center screw
					ol+i_ol_screw_hole_front+i_th_wall+i_mh_fit
				])
				//Put the wheel straight up
				peg
				(
					i_d = i_d_screw_hole,
					//Lenght of the hole is wall plus detent. Add the fit margin for good measure
					i_h = i_tl_wall+i_ml_fit+i_l_screw_front_detent,
					i_e = n_precision,
				);
			}

				//----------------------------------------
				//	Rear Screw Holes
				//----------------------------------------
			for (ol = [-i_pl_screw_hole_rear/2,i_pl_screw_hole_rear/2])
			for (ow = [-i_pw_screw_hole_rear/2,i_pw_screw_hole_rear/2])
			{
				translate
				([
					//align with front plate
					- 0.5 * i_l_servo + i_l_screw_rear_detent,
					//Split rail and add a global offset. I think this is useless
					ow,
					//H plane. Split vertically and add the bottom plate, bottom fit, and center screw
					i_th_wall+i_mh_fit + ol + i_ol_screw_hole_rear
				])
				//Put it straight up
				peg
				(
					i_d = i_d_screw_hole,
					//Lenght of the hole is wall plus detent. Add the fit margin for good measure
					i_h = i_tl_wall+i_ml_fit+i_l_screw_rear_detent,
					i_e = n_precision,
				);
			}

				//----------------------------------------
				//	Rear Connector hole
				//----------------------------------------
			translate
			([
				//Move it to the back wall aligned with the back wall. 
				-i_l_servo*0.5-i_tl_wall-i_ml_fit,
				0,
				//Move it up to the hole. account for bottom wall
				i_oh_rear_connector+i_th_wall+i_mh_fit
			])
			//Rotate vertically
			rotate([0,90,0])
			shape_rounded_rectangle
			(
				i_l_rear_connector + i_ml_rear_connector,
				i_w_rear_connector + i_mw_rear_connector,
				i_tl_wall + i_ml_fit,
				i_r_rounding,
				n_precision
			);	


		}
	} //End Difference

}

if (g_x_show_servo)
translate([0.35,0,g_th_wall+g_mh_fit])
color("purple")
import("model/servo-motor_sts3215-v10.stl");

//if (false)
servo_holder();

if (false)
{
	g_x_explode = 20.0;

	translate([g_x_explode/2,0,0])
	split_front_rear(cut_x = 0, front=true)
		servo_holder();

	translate([-g_x_explode/2,0,0])
	split_front_rear(cut_x = 0, front=false)
		servo_holder();
}
