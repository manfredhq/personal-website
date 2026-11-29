/// @description create the loots
// You can write your code in this editor

event_inherited();
//drop the expr
if (obj_player_stats.level <= level+LEVEL_DIFF){
	var expr = instance_create_layer(x, y, "Instances", obj_expr);
	expr.value = expr_worth;


	//drop the health pack
	scr_random_drop_common();
}
if (linked != noone) {
	if (instance_exists(linked)) {
		instance_destroy(linked);
	}
}