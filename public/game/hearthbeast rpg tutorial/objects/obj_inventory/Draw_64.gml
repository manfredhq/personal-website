/// @description draw the inventory
// You can write your code in this editor
for (var i = 0; i<obj_player_stats.inventory_sizey; i++){
	for (var w = 0; w<obj_player_stats.inventory_sizex; w++){
		if (selectedx = w && selectedy = i){
			if (instance_exists(obj_non_consomable_inventory_interact)){
				draw_sprite(spr_inventory_slot_interact, image_index, room_width-(32+(w*48))+52, 32+(i*48));
			} else {
				draw_sprite(spr_inventory_slot_selected, image_index, room_width-(32+(w*48)), 32+(i*48));
			}
		} else {
		draw_sprite(spr_inventory_slot_unselected, false, room_width-(32+(w*48)), 32+(i*48));
		}
		
		//affichage d'un objet dans une case
		if (array_length_1d(obj_player_stats.inventory) > (i*obj_player_stats.inventory_sizex+w)){
			//show_message(string(object_get_name(obj_player_stats.inventory[(i*3+w)])));
			//show_message(string(object_get_name(obj_health_inventory)));
			
			if (object_get_name(obj_player_stats.inventory[(i*obj_player_stats.inventory_sizex+w)]) == object_get_name(obj_health_inventory)){
				//show_message(string(w)+string(i));
				
				draw_sprite(spr_health_inventory, false, room_width-(32+((w)*48)), 32+(i*48));
				draw_set_color(c_black);
				draw_set_font(fnt_number_inv);
				draw_text(room_width-(24+((w)*48)), 28+(i*48), obj_player_stats.inventory[(i*3+w)].number);
				draw_set_font(fnt_base);
				
			}
			if (object_get_name(obj_player_stats.inventory[(i*obj_player_stats.inventory_sizex+w)]) == object_get_name(obj_mana_inventory)){
				//show_message(string(w)+string(i));
				
				draw_sprite(spr_mana_inventory, false, room_width-(32+((w)*48)), 32+(i*48));
				draw_set_color(c_black);
				draw_set_font(fnt_number_inv);
				draw_text(room_width-(24+((w)*48)), 28+(i*48), obj_player_stats.inventory[(i*3+w)].number);
				draw_set_font(fnt_base);
				
			}
			if (object_get_name(obj_player_stats.inventory[(i*obj_player_stats.inventory_sizex+w)]) == object_get_name(obj_weapon_sword_inventory)){
				//show_message(string(w)+string(i));
				
				draw_sprite(spr_sword_inventory, false, room_width-(32+((w)*48)), 32+(i*48));
				if (object_get_name(obj_player.weapon) == obj_weapon_sword){
					//show_message("test");
					draw_set_font(fnt_non_consumable_object);
					draw_text(0, 0, "E");
					draw_set_font(fnt_base);
				}
				
			}
		}
	}
}
draw_set_color(c_white);