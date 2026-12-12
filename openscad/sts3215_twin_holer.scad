include <sts3215_holder.scad>

include <sts3215_hub.scad>

include <libs/split_front_rear.scad>

g_x_show_sts3215_twin_servo = false;
g_x_show_sts3215_twin_holder = true;
//g_x_show_servo = false;

//if (g_x_show_servo)


module sts3215_twin_holder
(

	i_x_hub_left = true,
	i_x_hub_right = true,
	n_precision = 0.01,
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
			//Instance the left hub

			if (i_x_hub_left)
			{
				translate([0,-l_w_side,l_h_disk])
				rotate([0,0,-90])
				sts3215_hub_positive
				(
					i_h_hub = g_h_sts3215_hub,
					i_d_hub_top = g_d_sts3215_hub,
					i_d_hub_bot_delta = 2,
					i_r_edge_rounding = 1.0,
					i_e_precision = n_precision,
				);

			}

			//Instance for the right hub
			if (i_x_hub_right)
			{
				translate([0,l_w_side,l_h_disk])
				rotate([0,90,90])
				shape_cylinder
				(
					i_d = g_d_sts3215_peg,
					i_h = g_h_sts3215_peg,
					i_e = n_precision
				);

			}
		}
		union()
		{

			if (i_x_hub_left)
			{
				//Drill through all the way to screw in the screws
				translate([0,-l_w_side,l_h_disk])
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
