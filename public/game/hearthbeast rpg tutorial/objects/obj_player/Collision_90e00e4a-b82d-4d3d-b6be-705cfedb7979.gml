/// @description Insérez la description ici
// Vous pouvez écrire votre code dans cet éditeur
if (other.type == obj_wall){
	instance_create_layer(other.xlinked, other.ylinked, "Instances", other.type);
}
if (other.mob_link != noone){
	other.mob_link.state = scr_enemy_idle_state;
}
instance_destroy(other);