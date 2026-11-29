/// @description move in the inventory
// You can write your code in this editor
if (obj_input.input_left_inventory && alarm[0] < 0 && !instance_exists(obj_non_consomable_inventory_interact)){
	if (selectedx >= obj_player_stats.inventory_sizex-1) {
		selectedx = 0;
	} else {
		selectedx ++;
	}
	alarm[0] = 30;
}
if (obj_input.input_right_inventory && alarm[0] < 0  && !instance_exists(obj_non_consomable_inventory_interact)){
	if (selectedx <= 0) {
		selectedx = obj_player_stats.inventory_sizex-1;
	} else {
		selectedx --;
	}
	alarm[0] = 30;
}
if (obj_input.input_up_inventory && alarm[0] < 0 && !instance_exists(obj_non_consomable_inventory_interact)){
	if (selectedy >= obj_player_stats.inventory_sizey-1) {
		selectedy = 0;
	} else {
		selectedy ++;
	}
	alarm[0] = 30;
}
if (obj_input.input_down_inventory && alarm[0] < 0 && !instance_exists(obj_non_consomable_inventory_interact)){
	if (selectedy <= 0) {
		selectedy = obj_player_stats.inventory_sizey-1;
	} else {
		selectedy --;
	}
	alarm[0] = 30;
}

