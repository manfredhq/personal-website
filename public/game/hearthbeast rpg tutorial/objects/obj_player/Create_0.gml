/// @description Insert description here
// You can write your code in this editor
if (instance_number(obj_player) > 1){
	instance_destroy();
}
event_inherited();

hp = 3;

weapon = noone;
weapon1 = noone;
weapon2 = noone;
attacked = false;
spd = 2;
hspd = 0;
vspd = 0;
len = 0;
xaxis = 0;
yaxis = 0;
dir = 0;

image_speed = 0;

state = scr_move_state;

face = RIGHT;
movement = MOVE;

phy_bullet = true;

//create the sprite array
sprite[RIGHT, MOVE] = spr_player_left;
//pour du 8 directions:
//sprite[RIGHT_UP, MOVE] = spr_player_right_up;
sprite[UP, MOVE] = spr_player_up;
sprite[LEFT, MOVE] = spr_player_right ;
sprite[DOWN, MOVE] = spr_player_down;


sprite[RIGHT, ATTACK] = spr_player_attack_left;
//pour du 8 directions:
//sprite[RIGHT_UP, ATTACK] = spr_player_attack_right_up;
sprite[UP, ATTACK] = spr_player_attack_up;
sprite[LEFT, ATTACK] = spr_player_attack_right;
sprite[DOWN, ATTACK] = spr_player_attack_down;

sprite[RIGHT, IDLE] = spr_player_idle_left;
sprite[UP, IDLE] = spr_player_idle_up;
sprite[DOWN, IDLE] = spr_player_idle_down;
sprite[LEFT, IDLE] = spr_player_idle_right;

instance_create_layer(0,0,"Instances",obj_player_stats);