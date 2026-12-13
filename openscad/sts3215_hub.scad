include <libs/shape_truncated_cone_rounded.scad>
include <libs/shape_cylinder.scad>

include <sts3215_constants.scad>

module sts3215_hub_positive
(
	i_h_hub = g_h_sts3215_hub,
	i_d_hub_top = g_d_sts3215_hub,
	i_d_hub_bot_delta = 3,
	i_r_edge_rounding = 0.5,
	i_e_precision = 0.01,
)
{
	l_r_delta = i_d_hub_bot_delta;

	rotate([0,90,0])
	truncated_cone_top_rounded
	(
		i_r_bot = i_d_hub_top/2+l_r_delta,
		i_r_top_delta = -l_r_delta,
		i_h = i_h_hub,
		i_r_edge_rounding = i_r_edge_rounding,
		i_e_precision = i_e_precision,
	);

}

module sts3215_hub_negative
(
	i_l_hole_top = g_h_sts3215_hub,
	i_l_hole_length = 20,
	i_d_hole = g_d_sts3215_hub_screw_hole,
	i_e_precision = 0.01,
)
{
	l_r_delta = 0;

	for (op = [-g_p_sts3215_hub_screw_hole/2,g_p_sts3215_hub_screw_hole/2])
	{
		translate([i_l_hole_top,0,op])
		rotate([0,-90,0])
		shape_cylinder
		(
			i_d = i_d_hole,
			i_h = i_l_hole_length,
			i_e = i_e_precision
		);

		translate([i_l_hole_top,op,0])
		rotate([0,-90,0])
		shape_cylinder
		(
			i_d = i_d_hole,
			i_h = i_l_hole_length,
			i_e = i_e_precision
		);
	}
}

module sts3215_hub
(
	i_h_hub = g_h_sts3215_hub,
	i_d_hub_top = g_d_sts3215_hub,
	i_d_hub_delta = 2,
	i_d_hole = g_d_sts3215_hub_screw_hole,
	i_l_hole_lenght = 20,
	i_r_edge_rounding = 0.5,
	i_e_precision = 0.01,
)
{
	difference()
	{
		sts3215_hub_positive
		(
			i_h_hub = g_h_sts3215_hub,
			i_d_hub_top = i_d_hub_top,
			i_d_hub_bot_delta = i_d_hub_delta,
			i_r_edge_rounding = i_r_edge_rounding,
			i_e_precision = 0.01,
		);

		sts3215_hub_negative
		(
			i_l_hole_top = g_h_sts3215_hub,
			i_l_hole_length = i_l_hole_lenght,
			i_e_precision = 0.01,
		);
	}
}

if (false)
sts3215_hub();

//sts3215_hub_negative();




