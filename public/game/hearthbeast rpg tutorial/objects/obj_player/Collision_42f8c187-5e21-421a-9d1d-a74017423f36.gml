/// @description go throught the door
// You can write your code in this editor
obj_player_stats.previous_room = room;


if (other.linked == noone ){
	if (room_exists(other.new_room)){
		room_goto(other.new_room);
		x = other.new_x;
		y = other.new_y;
	}
}
if (other.linked != noone) {
	if (other.linked.activated == false) {
		if(!instance_exists(other.dialog)){
				other.dialog = instance_create_layer(x+other.xoffset, y+other.yoffset, "text_box_instances", obj_dialog);
				other.dialog.text = other.text;
			} 
		other.alarm[0] = 120;
		
	}
	else {
		if (room_exists(other.new_room)){
			room_goto(other.new_room);
			x = other.new_x;
			y = other.new_y;
		}
	}
}

if (other.lastx != noone && other.lasty != noone){
	obj_player_stats.lastx = other.lastx;
	obj_player_stats.lasty = other.lasty;
}

	
