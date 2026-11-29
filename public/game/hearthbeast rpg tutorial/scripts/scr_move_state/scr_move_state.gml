///scr_move_state
if (instance_exists(obj_dialog) or instance_exists(obj_inventory) or instance_exists(obj_non_consomable_inventory_interact)){
	movement = IDLE;
} else {
	movement = MOVE;
}

if (obj_input.input_dash) {
	var xdir = lengthdir_x(8, face*90);
	var ydir = lengthdir_y(8, face*90);
	var speaker = instance_place(x+xdir, y+ydir, obj_speaker);
	if (speaker != noone) {
		//talk to it
		with (speaker) {
			if(!instance_exists(dialog)){
				dialog = instance_create_layer(x+xoffset, y+yoffset, "text_box_instances", obj_dialog);
				dialog.text = text;
			} else {
				dialog.text_page ++;
				dialog.text_count = 0;
				if (dialog.text_page > array_length_1d(dialog.text)-1 or dialog.text[dialog.text_page] == noone) {
					if (self.content != noone){
						scr_check_chest_content(self.content);
					}
					self.content = noone;
					self.text[0] = "There is nothing";
					self.text[1] = noone;
					if ( self.name == "lever" && self.activated == false && instance_nearest(obj_player.x, obj_player.y, obj_lever) == inst_1A786401) {
						instance_destroy(inst_10D203EC);
						self.activated = true;
					}
					if ( self.name == "lever" && self.activated == false && instance_nearest(obj_player.x, obj_player.y, obj_lever) == inst_13D41890) {
						instance_destroy(inst_6E0C6D5D);
						self.activated = true;
					}
					if ( self.name == "lever" && self.activated == false && instance_nearest(obj_player.x, obj_player.y, obj_lever) == lever_3) {
						instance_destroy(lever_wall_3);
						instance_destroy(lever_wall_3bis);
						self.activated = true;
					}
					if ( self.name == "lever" && self.activated == false && instance_nearest(obj_player.x, obj_player.y, obj_lever) == lever_4) {
						instance_destroy(lever_wall_4);
						self.activated = true;
					}
					if ( self.name == "lever" && self.activated == false && instance_nearest(obj_player.x, obj_player.y, obj_lever) == lever_5) {
						instance_destroy(lever_wall_5);
						self.activated = true;
					}
					with (dialog) {
						instance_destroy();
					}
				}
				
			}
		}	
	} else if (instance_exists(obj_inventory)) {
		var selectx = obj_inventory.selectedx;
		var selecty = obj_inventory.selectedy;
		var slot = selecty*obj_player_stats.inventory_sizex + selectx;
		if (array_length_1d(obj_player_stats.inventory) >= slot && array_length_1d(obj_player_stats.inventory) != 0) {
			if (object_exists(obj_player_stats.inventory[slot]) && obj_player_stats.inventory[slot].consomable == true){
				scr_object_use(obj_player_stats.inventory[slot]);
				obj_player_stats.inventory[slot].number --;
				if(obj_player_stats.inventory[slot].number <= 0){
					obj_player_stats.inventory[slot] = 0;
				}
			} else if (object_exists(obj_player_stats.inventory[slot]) && obj_player_stats.inventory[slot].consomable == false) {
				if (!instance_exists(obj_non_consomable_inventory_interact)){
					instance_create_layer(obj_inventory.selectedx, obj_inventory.selectedy, "text_box_instances_2", obj_non_consomable_inventory_interact)
				} else {
					with (obj_non_consomable_inventory_interact) {
						instance_destroy();
					}
					
				}
			}
			
		}
	} else if (obj_player_stats.stamina >= 5) {
		//dash
		state = scr_dash_state;
		alarm[0] = room_speed/6 ;
		obj_player_stats.stamina -= DASH_COST;
		obj_player_stats.alarm[0] = room_speed * 2;
	}
}
if (movement == IDLE) {
	return 0;
}
if (obj_input.input_attack) {
	image_index = 0;
	state = scr_attack_state;
}

if (obj_input.input_spell && obj_player_stats.mana >= MANA_COST) {
	var p = instance_create_layer(x, y, "Instances", obj_projectile);
	obj_player_stats.mana -= MANA_COST;
	var xforce = lengthdir_x(p.spd, face*90);
	var yforce = lengthdir_y(p.spd, face*90);
	p.creator = id;
	p.damage = obj_player_stats.spell_att;
	
	with (p) {
		physics_apply_impulse(x, y, xforce, yforce);
	}
}

//get direction
dir = point_direction(0, 0, obj_input.xaxis, obj_input.yaxis);

// get the length
if (obj_input.xaxis == 0 &&  obj_input.yaxis == 0){
	len = 0;
} else {
	len = spd;	
	scr_get_face(dir);
}

// get the hspd and vspd
hspd = lengthdir_x(len, dir);
vspd = lengthdir_y(len, dir);

//move
phy_position_x += hspd;
phy_position_y += vspd;

//control the sprite
image_speed = .2;
if(len == 0){
	image_index = 0;
}

