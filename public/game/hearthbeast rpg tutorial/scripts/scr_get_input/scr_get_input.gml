///src_get_input
input_left = keyboard_check(ord("Q"));
input_up = keyboard_check(ord("Z"));
input_down = keyboard_check(ord("S"));
input_right = keyboard_check(ord("D"));
input_dash = keyboard_check_pressed(vk_lshift);
input_attack = keyboard_check_pressed(ord("X"));
input_pause = keyboard_check_pressed(vk_escape);
input_spell = keyboard_check_pressed(ord("A"));
input_inventory = keyboard_check_pressed(ord("E"));
input_left_inventory = keyboard_check_pressed(vk_left);
input_right_inventory = keyboard_check_pressed(vk_right);
input_up_inventory = keyboard_check_pressed(vk_up);
input_down_inventory = keyboard_check_pressed(vk_down);

// get the axis
xaxis = (input_right - input_left);
yaxis = (input_down - input_up);


//check for gamepad input
if (gamepad_is_connected(0)){
	gamepad_set_axis_deadzone(0, .45);
	xaxis = gamepad_axis_value(0, gp_axislh);
	yaxis = gamepad_axis_value(0, gp_axislv);
	input_dash = gamepad_button_check_pressed(0, gp_face1);
	input_attack = gamepad_button_check_pressed(0, gp_face3);
	input_spell = gamepad_button_check_pressed(0, gp_face2);
	input_pause = gamepad_button_check_pressed(0, gp_start);
	input_inventory = gamepad_button_check_pressed(0, gp_face4)
	
	
}