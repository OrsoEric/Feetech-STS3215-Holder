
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