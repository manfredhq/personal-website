///scr_check_chest_content(object_content);

var content = argument0;

with (obj_player_stats){
	
	if (content.type == "weapon"){
		if (obj_player.weapon1 == noone){
			obj_player.weapon2 = content;
			obj_player_stats.weapon2 = content;
		}
		else {
			obj_player_stats.weapon1 = content;
		}
	audio_play_sound(snd_expr, 6, false);
	return 0;
		
	
	
}
}
/*show_message("test");
object_set_visible(obj_chest_1, false);
object_set_sprite(obj_chest_1, spr_chest_opened);*/