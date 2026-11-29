//scr_load_game();

var file = file_text_open_read(working_directory+"my_save_game.txt");
var save_string = file_text_read_string(file);
file_text_close(file);

save_string = base64_decode(save_string);
var save_data = json_decode(save_string);

var save_room = save_data[? "room"];
if (room != save_room) {
	room_goto(save_room);
}

with (obj_player_stats) {
	player_xstart = save_data[? "x"];
	player_ystart = save_data[? "y"];
	if (instance_exists(obj_player)){
		obj_player.x = player_xstart;
		obj_player.y = player_ystart;
		obj_player.phy_position_x = player_xstart;
		obj_player.phy_position_y = player_ystart;
	} else {
		instance_create_layer(player_xstart, player_ystart, "player_instance", obj_player);
		
		obj_player.sprite[LEFT, MOVE] = spr_player_left;
		obj_player.sprite[RIGHT, MOVE] = spr_player_right ;
		
		obj_player.sprite[LEFT, ATTACK] = spr_player_attack_left;
		obj_player.sprite[RIGHT, ATTACK] = spr_player_attack_right;

	}
	hp = save_data[? "hp"];
	mana = save_data[? "mana"];
	max_hp = save_data[? "max_hp"];
	max_mana = save_data[? "max_mana"];
	stamina = save_data[? "stamina"];
	max_stamina = save_data[? "max_stamina"];
	expr = save_data[? "expr"];
	max_expr = save_data[? "max_expr"];
	level = save_data[? "level"];
	att = save_data[? "att"];
	spell_att = save_data[? "spell_att"];
	obj_player.weapon1  =  save_data[? "weapon1"];
	obj_player.weapon2  = save_data[? "weapon2"];
	obj_player.weapon  = save_data[? "weapon"];
	obj_player_stats.weapon1  =  save_data[? "weapon1"];
	obj_player_stats.weapon2  = save_data[? "weapon2"];
	obj_player_stats.weapon  = save_data[? "weapon"];
}
ds_map_destroy(save_data);