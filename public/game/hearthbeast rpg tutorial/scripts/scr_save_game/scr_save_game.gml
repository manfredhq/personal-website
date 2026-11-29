/// scr_save_game();

//make sure the player exists*

if (!instance_exists(obj_player_stats)) {
	exit;
}

//create the save data structure

var save_data = ds_map_create();


with (obj_player_stats) {
	save_data[? "room"] = previous_room;
	save_data[? "spell_att"] = spell_att;
	save_data[? "x"] = lastx;
	save_data[? "y"] = lasty;
	save_data[? "hp"] = hp;
	save_data[? "mana"] = mana;
	save_data[? "max_mana"] = max_mana;
	save_data[? "max_hp"] = max_hp;
	save_data[? "stamina"] = stamina;
	save_data[? "max_stamina"] = max_stamina;
	save_data[? "expr"] = expr;
	save_data[? "max_expr"] = max_expr;
	save_data[? "level"] = level;
	save_data[? "att"] = att;
	save_data[? "weapon1"] = obj_player_stats.weapon1;
	save_data[? "weapon2"] = obj_player_stats.weapon2;
	save_data[? "weapon"] = obj_player_stats.weapon;
	/*if (array_length_1d(inventory) != 0){
		for ( var i = 0; i<= array_length_1d(inventory); i++) {
			var inventory_i = "inventory"+string(i);
			save_data[? inventory_i] = inventory[i];
			w = i;
		}
	}
	save_data[? "i"] = w;*/
}


var save_string = json_encode(save_data);
ds_map_destroy(save_data);

//encryption
save_string = base64_encode(save_string);

var file = file_text_open_write(working_directory + "my_save_game.txt");

file_text_write_string(file, save_string);
file_text_close(file);

show_message("Game saved");