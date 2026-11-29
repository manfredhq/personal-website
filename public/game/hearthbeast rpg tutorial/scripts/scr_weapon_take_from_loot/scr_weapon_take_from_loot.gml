///scr_weapon_take_from_loot(obj_weapon) NOT LOOT WEAPON

var weapon_object = argument0;
/*for (var i=0; i<array_length_1d(obj_player_stats.inventory); i++){
	if (obj_player_stats.inventory[i] == weapon_object){
		return 0;
	}
}*/
instance_create_layer(x, y, "player_instance", weapon_object);
obj_player.weapon = weapon_object;
scr_stats_changing(obj_player.weapon);
//weapon_inventory[array_length_1d(weapon_inventory)+1] = weapon_object;
//scr_weapon_equip(weapon);