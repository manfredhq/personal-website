/// @description Initialize he player stats
// You can write your code in this editor

weapon = obj_player.weapon;
inventory = noone;
max_mana = 10;
mana = max_mana;
lastx = 96;
lasty = 640;
weapon_equip = 1;
weapon = noone;
weapon1 = noone;
weapon2 = noone;
inventory_sizex = 3;
inventory_sizey = 3;
hp = 5;
spell_att = 1;
max_hp = hp;
stamina = 10;
max_stamina = stamina;
expr = 0;
max_expr = 3;
level = 1;
att = 1;
draw_set_colour(c_white);

// get the player's xstart and ystart
if (instance_exists(obj_player)) {
	player_xstart = obj_player.x;
	player_ystart = obj_player.y;
} else {
	player_xstart = 0;
	player_ystart = 0;
}

//save the player room
previous_room = room;

room_start_action = NEW_ROOM;