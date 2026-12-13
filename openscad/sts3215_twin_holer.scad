//----------------------------------------
//	PRIMITIVES
//----------------------------------------

include <libs/split_front_rear.scad>

//----------------------------------------
//	STS3215 
//----------------------------------------

include <sts3215_holder.scad>

include <sts3215_hub.scad>

//----------------------------------------
//	GEOMETRY
//----------------------------------------

g_x_show_sts3215_twin_servo = false;
g_x_show_sts3215_twin_holder = true;
//g_x_show_servo = false;

//if (g_x_show_servo)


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

//----------------------------------------
//	STS3215 TWIN HOLDER
//----------------------------------------

module sts3215_twin_holder
(

	i_x_hub_left = true,
	i_x_hub_right = true,
	n_precision = 0.01,

		//	ASSEMBLY FLANGE
	//i_w_flange_nut = 4.0+0.3,
	i_w_flange_nut = 0.0,
	i_w_flange_hole = 2.5+0.5,
	i_w_flange_case = 4.0,
)
{
	//Servo holder pitch
	l_w_half_pitch = 0.5 * g_w_servo_sts3215 + 0.5 * g_tw_wall + 1.0 * g_mw_fit;
	//Hub
	l_w_side = 1.0 * g_w_servo_sts3215 + 1.5 * g_tw_wall + 2.0 * g_mw_fit;
	l_h_disk = g_dl_bot_disk + g_th_wall + g_mh_fit;

	difference()
	{

		union()
		{

			//Instance the servo holders
			for (ow = [-l_w_half_pitch,l_w_half_pitch])
			{

				if (g_x_show_sts3215_twin_servo)
				{
					translate([0.35,ow, g_th_wall + g_mh_fit])
					color("purple")
					import("model/servo-motor_sts3215-v10.stl");
				}
					
				translate([0,ow,0])
				servo_holder();
			}
			
				//----------------------------------------
				//	LEFT HUB
				//----------------------------------------

			if (i_x_hub_left)
			{
				translate([0,-l_w_side+0.1/2,l_h_disk])
				rotate([0,0,-90])
				sts3215_hub_positive
				(
					i_h_hub = g_h_sts3215_hub+0.1,
					i_d_hub_top = g_d_sts3215_hub,
					i_d_hub_bot_delta = 2,
					i_r_edge_rounding = 1.0,
					i_e_precision = n_precision,
				);

			}

				//----------------------------------------
				//	TOP FLANGE ASSEMBLY
				//----------------------------------------

			translate
			([
				//Align with front plate
				0,
				//W axis split
				1.0 * g_w_servo_sts3215 + 1.5 * g_tw_wall + 2.0 * g_mw_fit,
				//Put at the center cross of the screw holes
				1.0 * g_h_servo_sts3215 + 2.0 * g_tw_wall + 2.0 * g_mw_fit + 0.0
			])
			rotate([90,0,0])
			assembly_flange
			(
				//Case size
				i_l = g_l_servo_sts3215 + 2*g_tl_wall + 2*g_ml_fit,
				i_d_case = 4,
				//hole
				i_d_hole = 2.5+0.3,
				//nut case
				i_d_nut = 0,
				i_l_nut = 0,
				i_n_precision = n_precision,
			);


			translate
			([
				//Align with front plate
				0,
				//W axis split
				-1.0 * g_w_servo_sts3215 - 1.5 * g_tw_wall - 2.0 * g_mw_fit,
				//Put at the center cross of the screw holes
				1.0 * g_h_servo_sts3215 + 2.0 * g_tw_wall + 2.0 * g_mw_fit + 0.0
			])
			rotate([90,0,180])
			assembly_flange
			(
				//Case size
				i_l = g_l_servo_sts3215 + 2.0 *g_tl_wall + 2.0 *g_ml_fit,
				i_d_case = 4.0,
				//hole
				i_d_hole = 2.5+0.3,
				//nut case
				i_d_nut = 0,
				i_l_nut = 0,
				i_n_precision = n_precision,
			);

				//----------------------------------------
				//	BOTTOM HROUGH FLANGE ASSEMBLY
				//----------------------------------------

			//Right Flanges
			translate
			([
				//Align with front plate
				0,
				//W axis split
				-1.0 * g_w_servo_sts3215 - 1.5 * g_tw_wall - 2.0 * g_mw_fit ,
				//Put at the center cross of the screw holes
				0.0 * g_h_servo_sts3215 + 0.0
			])
			rotate([-90,0,0])
			assembly_flange
			(
				//Case size
				i_l = g_l_servo_sts3215 + 2.0 * g_tl_wall + 2.0 * g_ml_fit,
				i_d_case = 4,
				//hole
				i_d_hole = 2.5+0.3,
				//nut case
				i_d_nut = 0,
				i_l_nut = 0,
				i_n_precision = n_precision,
			);
		
			//Right Flanges
			translate
			([
				//Align with front plate
				0,
				//W axis split
				+1.0 * g_w_servo_sts3215 + 1.5 * g_tw_wall + 2.0 * g_mw_fit ,
				//Put at the center cross of the screw holes
				0.0 * g_h_servo_sts3215 + 0.0
			])
			rotate([-90,0,180])
			assembly_flange
			(
				//Case size
				i_l = g_l_servo_sts3215 + 2*g_tl_wall + 2*g_ml_fit,
				i_d_case = 4,
				//hole
				i_d_hole = 2.5+0.3,
				//nut case
				i_d_nut = 0,
				i_l_nut = 0,
				i_n_precision = n_precision,
			);


			//----------------------------------------
			//	RIGHT BEARING
			//----------------------------------------
			// BEaring M3 D8 H4

			color("purple")
			translate
			([
				0,
				//Align with right plate
				+1.0 * g_w_servo_sts3215 + 1.5 * g_tw_wall + 2.0 * g_mw_fit,
				//Put at the center cross of the screw holes
				g_oh_sts3215_hub_bearing + g_th_wall + 0.0 * g_mh_fit
			])
			rotate([-90,0,0])
			truncated_cone_top_rounded
			(
				i_r_bot = 0.5 * g_d_sts3215_hub_bearing_base,
				i_r_top_delta = 0.5*(g_d_sts3215_hub_bearing_top-g_d_sts3215_hub_bearing_base),
				i_h = g_h_sts3215_hub_bearing,
				i_r_edge_rounding = 1,
				i_e_precision = n_precision,
			);


		}
		union()
		{

			//----------------------------------------
			//	Drill through for hub
			//----------------------------------------

			if (i_x_hub_left)
			{
				//Drill through all the way to screw in the screws
				translate([0,-l_w_side-g_h_sts3215_hub,l_h_disk])
				rotate([0,0,-90])
				sts3215_hub_negative
				(
					i_l_hole_top = g_h_sts3215_hub,
					i_l_hole_length = 100,
					i_e_precision = n_precision,
				);

				//Partially drill through the nut
				translate([0,-l_w_side,l_h_disk])
				rotate([0,0,-90])
				sts3215_hub_negative
				(
					i_l_hole_top = g_h_sts3215_hub-g_l_sts3215_hub_screw_shaft,
					i_l_hole_length = 10,
					i_d_hole = g_d_sts3215_hub_nut_hole,
					i_e_precision = n_precision,
				);

			}

			//----------------------------------------
			//	Drill through for bearing
			//----------------------------------------

			//Shaft
			translate
			([
				0,
				//Align with right plate
				+1.0 * g_w_servo_sts3215 + 1.5 * g_tw_wall + 2.0 * g_mw_fit + g_h_sts3215_hub_bearing,
				//Put at the center cross of the screw holes
				g_oh_sts3215_hub_bearing + g_th_wall + 0.5*g_mh_fit
			])
			rotate([90,0,0])
			shape_cylinder
			(
				i_d = g_p_sts3215_hub_bearing_screw_hole,
				i_h = 8,
				i_e = n_precision
			);

			//Nut
			translate
			([
				0,
				//Align with right plate
				+1.0 * g_w_servo_sts3215 + 1.5 * g_tw_wall + 2.0 * g_mw_fit + 0.0 *  g_h_sts3215_hub_bearing+0.5,
				//Put at the center cross of the screw holes
				g_oh_sts3215_hub_bearing + g_th_wall + 0.5*g_mh_fit
			])
			rotate([90,0,0])
			shape_cylinder
			(
				i_d = g_d_sts3215_hub_bearing_nut_hole,
				i_h = 8,
				i_e = n_precision
			);

		}
	}
}




if (g_x_show_sts3215_twin_holder)
{
	g_x_explode = 20.0;

	g_x_cut = -15.0;

	translate([g_x_explode/2,0,0])
	split_front_rear(cut_x = g_x_cut, front=true)
		sts3215_twin_holder();

	translate([-g_x_explode/2,0,0])
	split_front_rear(cut_x = g_x_cut, front=false)
		sts3215_twin_holder();
}
