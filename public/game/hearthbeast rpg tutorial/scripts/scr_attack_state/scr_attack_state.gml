///scr_attack_state

image_speed = 1;
movement = ATTACK;
if (obj_player_stats.weapon != noone){
	switch (sprite_index){
		case spr_player_down:
			sprite_index = spr_player_attack_down;
			break;
		
		case spr_player_up:
			sprite_index = spr_player_attack_up;
			break;
		
		case spr_player_right:
			sprite_index = spr_player_attack_right;
			break;
		
		case spr_player_left:
			sprite_index = spr_player_attack_left;
			break;
	}
} else {
	switch (sprite_index){
		case spr_player_down:
			sprite_index = spr_player_attack_down_hand;
			break;
		
		case spr_player_up:
			sprite_index = spr_player_attack_up_hand;
			break;
		
		case spr_player_right:
			sprite_index = spr_player_attack_right_hand;
			break;
		
		case spr_player_left:
			sprite_index = spr_player_attack_left_hand;
			break;
	}
}

if (scr_animation_hit_frame(2) && weapon != noone) {
	var attack_animation = instance_create_layer(x, y, "player_instance", weapon);
	attack_animation.dir = face * 90;
	attack_animation.image_angle =(face * 90 + 45);
}

if (scr_animation_hit_frame(3) && attacked == false) {
	var xx = 0;
	var yy = 0;
	
	switch (face){
		case DOWN:
			xx = x;
			yy = y+12;
			break;
		
		case UP:
			xx = x;
			yy = y-10;
			break;
		
		case LEFT:
			xx = x-10;
			yy = y+2;
			break;
		
		case RIGHT:
			xx = x+10;
			yy = y+2;
			break;
	}
	
	var damage = instance_create_layer(xx,yy, "player_instance", obj_damage);
	audio_play_sound(snd_sword_attack, 6, false);
	//quand on a un sprite personaliser qui colle exactement a l'animation
	//damage.sprite_index = spr_name;
	damage.creator = id;
	if (obj_player_stats.weapon == noone){
		damage.damage = obj_player_stats.att;
	}
	else {
		damage.damage = obj_player_stats.att + obj_player_stats.weapon.att;
	}
	attacked = true;
}