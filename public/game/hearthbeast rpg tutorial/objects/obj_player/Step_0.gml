/// @description Insert description here
// You can write your code in this editor
depth = -y;
script_execute(state);

sprite_index = sprite[face, movement];

//check for death
if (obj_player_stats.hp <= 0){
	instance_destroy();
}

