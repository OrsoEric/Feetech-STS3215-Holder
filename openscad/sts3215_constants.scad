	//	CASE DIMENSIONS

//Rounding of the corners
g_r_rounding = 2.0;
//Thickness of the walls across dimensions
//The Length  side is the one long W
g_tl_wall = 1.0;
//The width side is the one long L
g_tw_wall = 2.0;
g_th_wall = 2.0;

//Margins across all dimensions
g_ml_fit = 0.3;
g_mw_fit = 0.3;
g_mh_fit = 0.3;

	//	SERVO DIMENSIONS

//The long dimension is up, I consider it as dropping
g_l_servo_sts3215 = 35.0;
g_w_servo_sts3215 = 24.73;
g_h_servo_sts3215 = 45.2;
//Detent where the front screw are located from the front plate
g_l_sts3215_screw_front_detent = 2.0;
g_l_sts3215_screw_rear_detent = 1.5;

	//	FRONT SCREW HOLES
	//I do center of the cross of the four screw
	//so I have offset to center of the cross, and pitch in lenght and width
	//This way I decouple pitch from offset

g_d_sts3215_screw_hole = 2.0+0.4;

g_pl_sts3215_front_screw_hole = 21;
g_pw_sts3215_front_screw_hole = 20.5;
g_ol_sts3215_front_screw_hole = 18.0 + g_pl_sts3215_front_screw_hole/2;

	//	REAR SCREW HOLES
	//I do center of the cross of the four screw
	//so I have offset to center of the cross, and pitch in lenght and width
	//This way I decouple pitch from offset

g_pl_sts3215_rear_screw_hole = 24.5;
g_pw_sts3215_rear_screw_hole = 20.5;
g_ol_sts3215_rear_screw_hole = 18.0 + g_pl_sts3215_rear_screw_hole/2;


	// SERVO DISK MOUNT
//Distance from center shaft to bottom
g_dl_bot_disk = 10.0;
//Diameter of the servo disk
g_d_disk = 21.0;

	//	SERVO CONNECTOR
	//	Along the W H Rear plane
//Height offset of the connector
g_oh_sts3215_rear_connector = 24.0;
//Dimensions of the connector, L is the long side and is along W axis
g_l_sts3215_rear_connector = 4.5;
g_w_sts3215_rear_connector = 21.0;
//Add margin to the hole
g_ml_sts3215_rear_connector = 1.0;
g_mw_sts3215_rear_connector = 1.0;

	//	FRONT SCREW RAILS
	// W H Front plane
//length of the rail (long side)
g_l_sts3215_rail_front = g_pl_sts3215_front_screw_hole + 2 * g_d_sts3215_screw_hole;
//width of the rail (short side)
g_w_sts3215_rail_front = g_d_sts3215_screw_hole * 2;

	//	REAR SCREW RAILS
	// W H Rear plane
	//The rails are horizontal on the rear
//width of the rail (short side)
g_l_sts3215_rail_rear = g_d_sts3215_screw_hole * 2;
//length of the rail (long side)
g_w_sts3215_rail_rear = g_pw_sts3215_rear_screw_hole + 2 * g_d_sts3215_screw_hole;

	// HUB POWERED
//The way the hub is connected is by screwing an hub to the twin holder
//Then you attach a servo on the other side.
//There is a pass through hole to scre in the screw throught he whole assembly

//Height of the hub
g_h_sts3215_hub = 3.0;
//Hub disk width
g_d_sts3215_hub = 20.0;
//Hole diameter
g_d_sts3215_hub_screw_hole = 3.0+0.8;
//Hole Nut Diameter
g_d_sts3215_hub_nut_hole = 5.0+0.8;
//Pitch between hub holes
g_p_sts3215_hub_screw_hole = 14.0;

//Screw Shaft Length for the nut and shaft
g_l_sts3215_hub_screw_shaft = 3.0;
g_l_sts3215_hub_screw_head = 2.0;

	// HUB BEARING
	//I need a hub because I need a nut in the inner wall

//Height of the hub
g_h_sts3215_hub_bearing = 3.0;
//Height to center of the bearing hub
g_oh_sts3215_hub_bearing = 10.0;
//I have a conical feature
g_d_sts3215_hub_bearing_base = 10.0;
g_d_sts3215_hub_bearing_top = 6.5;
//Hole Nut Diameter
g_d_sts3215_hub_bearing_nut_hole = 5.5+0.4;
//Pitch between hub holes
g_p_sts3215_hub_bearing_screw_hole = 3.0 + 0.4;







