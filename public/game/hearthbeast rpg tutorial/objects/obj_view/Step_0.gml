/// @description move 10% toward the player
// You can write your code in this editor
if (instance_exists(obj_player)){
	x += (obj_player.x - x) * .1;
	y += (obj_player.y - y) * .1;
}