/// @description Draw the stats
// You can write your code in this editor

draw_text(32, 16, "HP "+string(hp)+"/"+string(max_hp));
draw_text(32, 32, "stamina "+string(stamina)+"/"+string(max_stamina));
draw_text(32, 48, "mana "+string(mana)+"/"+string(max_mana));
draw_text(32, 64, "Level: "+string(level));
draw_text(32, 80, "xp: "+ string(expr) + "/" + string(max_expr));
draw_text(32, 96, "charactere attack: "+string(obj_player_stats.att));
draw_text(32, 112, "charactere spell attack: "+string(obj_player_stats.spell_att));
if (instance_exists(obj_player)){ 
	if (obj_player_stats.weapon1 != noone){
		draw_text(32, 128, "weapon 1 : "+string((obj_player_stats.weapon1.name) + " bonus damage:" + string(obj_player_stats.weapon1.att)));
	}
	else{
		draw_text(32, 128, "weapon 1 : aucun");
	}
	if (obj_player_stats.weapon2 != noone){
		draw_text(32, 144, "weapon 2 : "+string((obj_player_stats.weapon2.name) + " bonus damage:" + string(obj_player_stats.weapon2.att)));
	}
	else{
		draw_text(32, 144, "weapon 2 : aucun");
	}
	if (obj_player_stats.weapon == noone){
		draw_text(32, 160, "weapon equipped : aucun");
	}
	else{
		if(obj_player_stats.weapon == obj_weapon_sword){
			draw_text(32, 160, "weapon equipped : sword");
		}
		if(obj_player_stats.weapon == obj_weapon_axe){
			draw_text(32, 160, "weapon equipped : axe");
		}
	}
}
/*Debuging purpose
if (instance_exists(obj_player)) {
	draw_text(32, 64, "face: "+string(obj_player.face));
}*/