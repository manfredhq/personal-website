/// @description Collect expr
// You can write your code in this editor

var expr_gain = obj_expr.value;

with (other) {
	instance_destroy();
}

//level up code
with (obj_player_stats){
	expr += expr_gain;
	audio_play_sound(snd_expr, 6, false);
	if (expr  >= max_expr){
		expr -= max_expr;
		max_expr *= 2;
		level += 1;
		hp += 2;
		max_hp += 2;
		stamina += 2;
		max_stamina += 2;
		max_mana += 2;
		mana += 2;
		att += 1;
		if ((level % 2) == 0){
			spell_att += 1;
		}
		
	}
}