// Inherit the parent event
event_inherited();

if (delay > 0) {
	delay--
}

if (place_meeting(x + mid_velh, y, obj_colisao)) {
            	mid_velh *= -1;
}
if (place_meeting(x + velh, y, obj_colisao)) {
            	velh *= -1;
}