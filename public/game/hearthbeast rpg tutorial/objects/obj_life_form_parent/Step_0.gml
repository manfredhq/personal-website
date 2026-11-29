/// @description depth control
// You can write your code in this editor

depth = -y;

if(hp <= 0){
	instance_destroy();
}

if (state != noone){
	script_execute(state);
}