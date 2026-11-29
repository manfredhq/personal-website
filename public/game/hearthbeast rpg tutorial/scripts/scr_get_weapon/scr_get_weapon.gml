///scr_check_chest_content(weapon);

var weapon = argument0;

with (obj_player_stats){
	
	if (weapon.type == "weapon"){
		if (obj_player_stats.weapon1 == noone){
			obj_player.weapon1 = weapon;
			obj_player_stats.weapon1 = weapon;
		}
		else if (obj_player_stats.weapon2 == noone){
			obj_player.weapon2 = weapon;
			obj_player_stats.weapon2 = weapon;
		}
		else {
			
		}
	audio_play_sound(snd_expr, 6, false);
	return 0;
		
	
	
}
}
/*show_message("test");
object_set_visible(obj_chest_1, false);
object_set_sprite(obj_chest_1, spr_chest_opened);*/