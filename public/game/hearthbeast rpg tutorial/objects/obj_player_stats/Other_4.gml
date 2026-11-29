/// @description remember the players start position
// You can write your code in this editor

if (room = rm_pause or room = rm_game_over){
	exit;
}

switch (room_start_action) {
	case RETURN:
		break;
		
	case NEW_ROOM:
	default:
		if (instance_exists(obj_player)){
			player_xstart = obj_player.x;
			player_ystart = obj_player.y;
		}
		obj_player.face = RIGHT;
		break;
		
	case LOAD:
		scr_load_game();
		break;
}

room_persistent = false;
room_start_action = NEW_ROOM;