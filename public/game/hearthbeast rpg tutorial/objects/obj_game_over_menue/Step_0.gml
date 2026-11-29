/// @description Control the menu
// You can write your code in this editor

if (alarm[0] <= 0) {
	 if (sign(obj_input.yaxis) > 0) {
		if (menu_index < array_length_1d(option)-1) {
			menu_index ++;
		} else {
			menu_index = 0;
		}
		alarm[0] = room_speed/6;
	}
	
	if (sign(obj_input.yaxis) < 0) {
		if (menu_index > 0){
			menu_index --;
		} else {
			menu_index = array_length_1d(option)-1;
		}
		alarm[0] = room_speed/6;
	}
	
	if (obj_input.input_dash) {
		switch (menu_index) {
			case 0:
				game_restart();
				break;
				
			case 1:
				obj_player_stats.room_start_action = LOAD;
				room_goto(obj_player_stats.previous_room);
				break;
				
			case 2:
				game_end();
				break;
				
			default:
				break;
		}
		obj_input.input_dash = false;

	}
}