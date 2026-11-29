/// @description Insert description here
// You can write your code in this editor

var selx = obj_inventory.selectedx;
var sely = obj_inventory.selectedy;

draw_set_color(c_gray);
draw_rectangle(room_width-(32+((selx)*48))-24, 32+(sely*48)+64, room_width-(32+((selx)*48))+24, 48, false);
draw_set_color(c_white);	
draw_set_font(fnt_non_consumable_object);
draw_text(room_width-(32+((selx)*48))-17, 32+(sely*48)+18, "equip");
draw_text(room_width-(32+((selx)*48))-24, 32+(sely*48)+42, "unequip");
draw_set_font(fnt_base);
if (select == 0 && alarm[1] < room_speed/6){
	draw_rectangle(room_width-(32+((selx)*48))-24, 32+(sely*48)+16, room_width-(32+((selx)*48))+24, 70, true);
	if (alarm[1] < 0) {
		alarm[1] = room_speed/2;
	}
} else if (select == 1 && alarm[1] < room_speed/6) {
	draw_rectangle(room_width-(32+((selx)*48))-24, 32+(sely*48)+40, room_width-(32+((selx)*48))+24, 96, true);
	if (alarm[1] < 0) {
		alarm[1] = room_speed/2;
	}
} 
if (select == 0 && obj_input.input_dash) {
	//show_message(string(object_get_name(obj_player_stats.inventory[(sely*obj_player_stats.inventory_sizex)+selx])));
	//scr_weapon_take_from_loot(obj_weapon_sword);
	if (object_get_name(obj_player_stats.inventory[(sely*obj_player_stats.inventory_sizex)+selx]) == "obj_weapon_sword_inventory"){
		//show_message("test select weapon");
		scr_weapon_take_from_loot(obj_weapon_sword);	
	}
	
}
if (select == 1 && obj_input.input_dash) {
	scr_unequip_weapon();
}



if (obj_input.input_up_inventory && alarm[0] < 0 && instance_exists(obj_non_consomable_inventory_interact)){
	if (select <= -1) {
		select = 1;
	} else {
		select ++;
	}
	alarm[0] = 30;
}
if (obj_input.input_down_inventory && alarm[0] < 0 && instance_exists(obj_non_consomable_inventory_interact)){
	if (select >= 1) {
		select = 0;
	} else {
		select --;
	}
	alarm[0] = 30;
}