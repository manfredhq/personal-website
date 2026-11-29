/// @description Collect health
// You can write your code in this editor


with (other) {
	instance_destroy();
}

//hp restore
with (obj_player_stats){
	if (hp+3 > max_hp){
		hp = max_hp;
	}
	else{
		hp += 3;
	}
}