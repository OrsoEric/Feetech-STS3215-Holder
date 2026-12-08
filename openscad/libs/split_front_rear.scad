
module split_front_rear(cut_x = 0, front = true, size = 1000)
{

    intersection()
	{
        children();

        if (front==false)
            translate([-1*size+cut_x, -size/2, -size/2])
            cube([size, size, size]);
        else
            translate([0.0*size+cut_x, -size/2, -size/2])
			cube([size, size, size]);
    }

           
}


if (false)
{
	
	translate([100,0,0])
	split_front_rear(cut_x = 0, front=true)
		translate([-50,0,0])
		cube([100, 100, 100]);
	
	translate([-100,0,0])
	split_front_rear(cut_x = 0, front=false)
		translate([-50,0,0])
		cube([100, 100, 100]);
}
