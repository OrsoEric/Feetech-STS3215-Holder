include <sts3215_holder.scad>

include <libs/split_front_rear.scad>

//g_x_show_servo = true;
g_x_show_servo = false;

if (g_x_show_servo)
translate([0.35,0,g_th_wall+g_mh_fit])
color("purple")
import("model/servo-motor_sts3215-v10.stl");

g_x_explode = 10.0;

g_x_cut = 5.0;

translate([g_x_explode/2,0,0])
split_front_rear(cut_x = -g_x_cut, front=true)
    servo_holder();

translate([-g_x_explode/2,0,0])
split_front_rear(cut_x = g_x_cut, front=false)
    servo_holder();