///scr_enemy_wander_state()
if (obj_player.movement != IDLE){
	scr_check_for_player();
	scr_move_axis();
}