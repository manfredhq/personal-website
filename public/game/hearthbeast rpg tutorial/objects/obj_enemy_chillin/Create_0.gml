event_inherited();
name = "chillin";
linked = noone;
level = 2;
hp = 5;
image_speed = .2;
spd = .75;
expr_worth = 2;
state = scr_enemy_idle_state;
alarm[0] = room_speed*irandom_range(2, 5);
sight = 64;
xaxis = 0;
yaxis = 0;

movement = IDLE;
face = RIGHT;

//create the sprite array
sprite[RIGHT, MOVE] = spr_chinlin_run_right;
//pour du 8 directions:
//sprite[RIGHT_UP, MOVE] = spr_player_right_up;
sprite[UP, MOVE] = spr_chinlin_run_up;
sprite[LEFT, MOVE] = spr_chinlin_run_right;
sprite[DOWN, MOVE] = spr_chinlin_run_down;

sprite[RIGHT, ATTACK] = spr_chinlin_run_right;
//pour du 8 directions:
//sprite[RIGHT_UP, ATTACK] = spr_player_attack_right_up;
sprite[UP, ATTACK] = spr_chinlin_run_up;
sprite[LEFT, ATTACK] = spr_chinlin_run_right;
sprite[DOWN, ATTACK] = spr_chinlin_run_down;

sprite[RIGHT, IDLE] = spr_chinlin_stand_right;
sprite[UP, IDLE] = spr_chinlin_stand_up;
sprite[LEFT, IDLE] = spr_chinlin_stand_right;
sprite[DOWN, IDLE] = spr_chinlin_stand_down;