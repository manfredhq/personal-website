/// @description Collect weapon sword
// You can write your code in this editor

with (other) {
	instance_destroy();
}


with (obj_player_stats){
	for (var i=0; i<array_length_1d(inventory); i++){
		if (object_get_name(inventory[i]) == object_get_name(obj_weapon_sword_inventory)){
			audio_play_sound(snd_expr, 6, false);
			return 0;
		}
		if (inventory[i] == 0){
			inventory[i] = obj_weapon_sword_inventory;
			audio_play_sound(snd_expr, 6, false);
			return 0;
		}
	} 
	inventory[array_length_1d(inventory)] = obj_weapon_sword_inventory;
	audio_play_sound(snd_expr, 6, false);
}
