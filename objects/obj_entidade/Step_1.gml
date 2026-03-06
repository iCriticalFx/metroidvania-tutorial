if velh != 0{
    xscale = sign(velh);
    image_xscale = xscale;  
} 

image_speed = image_spd / game_get_speed(gamespeed_fps) * global.vel_mult;
