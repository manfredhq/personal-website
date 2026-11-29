/// @description Insert description here
// You can write your code in this editor

with (other) {
	instance_destroy();
}

//mana potion
with (obj_player_stats){
	if (mana+3 > max_mana){
		mana = max_mana;
	}
	else{
		hp += 3;
	}
}