///scr_random_drop_common();

if(scr_chance(.2)){
	instance_create_layer(x+random_range(-10, 10), y+random_range(-10, 10), "Instances", obj_health_loot);
}
if(scr_chance(.2)){
	instance_create_layer(x+random_range(-10, 10), y+random_range(-10, 10), "Instances", obj_mana_loot);
}
if(scr_chance(.02)){
	instance_create_layer(x+random_range(-10, 10), y+random_range(-10, 10), "Instances", obj_weapon_sword_loot);
}
if(scr_chance(.8)){
	instance_create_layer(x+random_range(-10, 10), y+random_range(-10, 10), "Instances", obj_weapon_axe_loot);
}
	