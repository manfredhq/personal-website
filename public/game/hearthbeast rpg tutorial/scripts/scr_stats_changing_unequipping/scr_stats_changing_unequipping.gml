//scr_stats_changing_unequipping(obj_weapon);

var weapon = argument0;
if (weapon == obj_weapon_sword){
	obj_player_stats.att -= 1;
	obj_player_stats.spell_att -= 0;
}
if (weapon == obj_weapon_axe){
	obj_player_stats.att -= 2;
	obj_player_stats.spell_att -= 0;
}
