///scr_unequip_weapon();

if (obj_player.weapon != noone){
	if (object_get_name(obj_player.weapon) == obj_weapon_sword){
		obj_weapon_sword_inventory.equipped = false;
	}
	//show_message(object_get_name(obj_player.weapon));
	scr_stats_changing_unequipping(obj_player.weapon);
	obj_player.weapon = noone;
	
}