///scr_check_for_player()
if (instance_exists(obj_player)) {
    var dis = point_distance(x, y, obj_player.x, obj_player.y);
    if (dis < sight && type == "cac") {
        state = scr_enemy_chase_state;
		var dir = point_direction(x, y, obj_player.x, obj_player.y)
        xaxis = lengthdir_x(1, dir);
        yaxis = lengthdir_y(1, dir);
	} else if (dis < sight && type == "ranged" && alarm[2]<0) {
		var dir = point_direction(x, y, obj_player.x, obj_player.y)
		var proj = instance_create_layer(x, y, "Instances", projectile);
		var xforce = lengthdir_x(proj.spd, dir);
		var yforce = lengthdir_y(proj.spd, dir);
		proj.creator = id;
		proj.damage = damage;
	
		with (proj) {
			physics_apply_impulse(x, y, xforce, yforce);
		}
		alarm[2] = 90;
    } else {
        scr_enemy_choose_next_state();
    }
} else {
    scr_enemy_choose_next_state();
}