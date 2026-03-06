if (abs(velh) <= velh_max) {
	velh += mid_velh;
}else {
	velh = 0;
}

var _velh = sign(velh);
var _velv = sign(velv);

repeat(abs(velh))
{
	if(place_meeting(x + _velh, y, obj_colisao))
	{
		velh = 0;
		break;
	}		
	x += _velh
}

repeat(abs(velv))
{
	if(place_meeting(x, y + _velv, obj_colisao))
	{
		velv = 0;
		break;
	}		
	y += _velv
}
//move_and_collide(velh, velv, obj_colisao);