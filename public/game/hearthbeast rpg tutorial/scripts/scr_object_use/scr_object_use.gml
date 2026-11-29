///scr_object_use(obj);

var obj = argument0;

if (object_get_name(obj) == object_get_name(obj_health_inventory)){
	obj_player_stats.hp += 2;
	if (obj_player_stats.hp > obj_player_stats.max_hp){
		obj_player_stats.hp = obj_player_stats.max_hp;
	}
}

if (object_get_name(obj) == object_get_name(obj_mana_inventory)){
	obj_player_stats.mana += obj_mana_inventory.value;
	if (obj_player_stats.mana > obj_player_stats.max_mana){
		obj_player_stats.mana = obj_player_stats.max_mana;
	}
}