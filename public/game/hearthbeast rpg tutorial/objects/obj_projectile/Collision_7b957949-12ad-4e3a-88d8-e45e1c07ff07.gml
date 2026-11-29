/// @description Collide with life form
// You can write your code in this editor


if (other.id != creator) {
	other.hp-= damage;
	// WHEN ALL LIFE FORM HAVE AN ATT VALUE
	//other.hp-= creator.att;
	
	//apply the knockback
	var dir = point_direction(0, 0, phy_speed_x, phy_speed_y);
	var xforce = lengthdir_x(knockback,dir);
	var yforce = lengthdir_y(knockback,dir);
	//execute le code dans les accolade comme si c'était l'objet dans les parenthese qui le possede
	with (other){
		physics_apply_impulse(x, y, xforce, yforce);
	}
	
	alarm[0] = 2;
}