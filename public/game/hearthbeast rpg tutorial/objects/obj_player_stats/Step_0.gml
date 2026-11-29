/// @description control the stats
// You can write your code in this editor

if (hp<0){
	hp = 0;
}

if (room == rm_pause) {
	alarm[0] ++;
}
//stamina regen
if (stamina < max_stamina && alarm[0] == -1 && room != rm_pause){
	stamina ++;
}



// Pause the game
if (obj_input.input_pause) {
	if (room != rm_pause) {
		if (instance_exists(obj_player)) {
			obj_player.persistent = false;
		}
		room_persistent = true;
		previous_room = room;
		weapon = obj_player.weapon;
		room_goto(rm_pause);
	} else {
		room_goto(previous_room);
	}
	obj_input.input_pause = false;
	
}

if (obj_input.input_inventory && room != rm_pause) {
	if (obj_player_stats.weapon != noone){
		show_message("test3");
		if (obj_player_stats.weapon == obj_player_stats.weapon2.sprite_version){
			obj_player_stats.weapon = obj_player_stats.weapon1;
			obj_player.weapon = obj_player.weapon2.sprite_version;
			show_message("test");
		}
		else if (obj_player_stats.weapon == obj_player_stats.weapon1.sprite_version){
			obj_player_stats.weapon = obj_player_stats.weapon2;
			obj_player.weapon = obj_player.weapon1.sprite_version;
			show_message("test2");
		}
	}
	else if (obj_player_stats.weapon == noone){
		if (obj_player_stats.weapon == noone && obj_player_stats.weapon1 != noone){
			obj_player.weapon = obj_player.weapon1.sprite_version;
			obj_player_stats.weapon = obj_player.weapon;
			show_message("test5");
		}
		else if (obj_player_stats.weapon == noone && obj_player_stats.weapon2 != noone){
			obj_player.weapon = obj_player.weapon2.sprite_version;
			obj_player_stats.weapon = obj_player.weapon;
			show_message("test4");
		}
	}
	show_message("hey");
}
