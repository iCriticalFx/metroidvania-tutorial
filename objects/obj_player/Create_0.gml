randomize();

var _cam = instance_create_layer(x, y, layer, obj_camera);
_cam.alvo = id;

// Inherit the parent event
event_inherited();

vida_max = 100;
vida_atual = vida_max;

velh_max = 4;
velv_max = 8;
dash_vel = 6;

massa = 1;

combo = 0;
dano = noone;
ataque = 1;
ataque_mult = 1;
ataque_down = false;
posso = true;

invencivel = false;
invencivel_timer = game_get_speed(gamespeed_fps) * 3;
tempo_invencivel = invencivel_timer;

dash_delay = game_get_speed(gamespeed_fps) * 2;
dash_timer = 0
dash_aereo = true;
dash_aereo_timer = 0;

ataque_buffer = game_get_speed(gamespeed_fps);

// [Wall Jump, Air Dash]
global.power_ups = [false, false];

iniciar_ataque = function(_chao){
    if (_chao) {
        state = "ataque";
        velh = 0;
        image_index = 0;	
    }else {
        if (keyboard_check(ord("S"))) {
        	state = "ataque aereo down";
            velh = 0;
            image_index = 0;
        }else {
            state = "ataque aereo";
            image_index = 0;	
        }
    }
}
finaliza_ataque = function(){
    posso = true;
    if dano{
        instance_destroy(dano, false);
        dano = noone;
    }   
}

aplica_gravidade = function(){
    var _chao = place_meeting(x, y + 1, obj_colisao);
    if !_chao{
        if velv < velv_max * 2{
            velv += GRAVIDADE * massa * global.vel_mult;            
        }
    }
}

controla_player = function(){
    
    if (instance_exists(obj_transicao)) exit;
        
    if (invencivel and tempo_invencivel > 0) {
    	tempo_invencivel--;
        image_alpha = max(sin(get_timer()/100000), 0.4);
    }else {
    	invencivel = false;
        image_alpha = 1;
    }
        
    //var key_left(), key_right(), key_jump(), key_attack(), key_dash();
    var _chao = place_meeting(x, y + 1, obj_colisao);
    
    //key_left() = keyboard_check(ord("A"));
    //key_right() = keyboard_check(ord("D"));
    //key_jump() = keyboard_check_pressed(ord("W")) or keyboard_check_pressed(ord("K")) or keyboard_check_pressed(vk_space);
    //key_attack() = keyboard_check_pressed(ord("S")) or keyboard_check_pressed(ord("J")) or mouse_check_button_pressed(mb_left);
    //key_dash() = keyboard_check_pressed(vk_shift) or keyboard_check_pressed(ord("L"));
    
    if (ataque_buffer > 0){
        ataque_buffer -= 1;
    }
    
    velh = (key_right() - key_left()) * velh_max * global.vel_mult;
    
    if (dash_timer > 0) {
    	dash_timer--;
    }
    
    switch (state) {
    	case "parado":
            if (_chao) {
            	dash_aereo = true;
            }
            mid_velh = 0;
            sprite_index = spr_player_idle_1;
            if key_right() xor key_left(){
                state = "movendo";
                image_index = 0;
            }else if key_jump() or !_chao{
                state = "pulando";
                velv = (-velv_max * key_jump());
                image_index = 0;
            }else if key_attack(){
                iniciar_ataque(_chao);
            }else if key_dash() and dash_timer <= 0{
                state = "dash";
                image_index = 0;
            }
        break;
        case "movendo":
            sprite_index = spr_player_run
            if abs(velh) < .1{
                state = "parado";
                velh = 0;
            }else if key_jump() or !_chao{
                state = "pulando";
                velv = (-velv_max * key_jump());
                image_index = 0;
            }else if key_attack(){
                iniciar_ataque(_chao);
            }else if key_dash() and dash_timer <= 0{
                state = "dash";
                image_index = 0;
            }
        break;
        case "pulando":
            if velv > 0{
                sprite_index = spr_player_fall;
            }else{
                sprite_index = spr_player_jump;
                if image_index >= image_number-1{
                    image_index = image_number-1
                }
            }
            
            if (key_attack()) {
            	iniciar_ataque(_chao);
            }
            if _chao{
                state = "parado";
                velh = 0;
            }
            var _wall = place_meeting(x + sign(xscale), y, obj_colisao);
            if (_wall ) {
                if (key_jump() and global.power_ups[0]) {
                	velv = -velv_max;
                    mid_velh = (velh_max * 2) * sign(xscale) * -1;
                 }
            	sprite_index = spr_player_wall;
                if velv > 1{
                    velv = 1;
                }else {
                	aplica_gravidade()
                }
            }else {
                aplica_gravidade();
                mid_velh = lerp(mid_velh, 0, .1)
            }
            
            if (key_dash() and dash_aereo == true and global.power_ups[1]) {
            	state = "dash aereo";
            }
        break;
        case "ataque":
            velh = 0;
            if combo == 0{
                //x += 0.1 * xscale;
                sprite_index = spr_player_attack_1;
            }else if combo == 1{
                //x += 0.3 * xscale;
                sprite_index = spr_player_attack_2;
            }else if combo == 2{
                //x += 0.6 * xscale;
                sprite_index = spr_player_attack_3;
            }
            x += 0.1 * xscale;
            if image_index >= 2 and dano == noone and posso{
                dano = instance_create_layer(x + sprite_width/2, y - sprite_height/2, layer, obj_dano);
                dano.dano = ataque * ataque_mult;
                dano.pai = id;
                posso = false;
            }
            if key_attack() and combo < 2 {
                ataque_buffer = game_get_speed(gamespeed_fps);
            }
            
            if ataque_buffer and combo < 2 and image_index >= image_number-1{
                combo++;
                image_index = 0;
                ataque_mult += .5
                ataque_buffer = 0;
                finaliza_ataque();
            }
            if image_index > image_number-1{
                if !key_attack(){
                    state = "parado";    
                }
                velh = 0;
                combo = 0;
                ataque_mult = 1;
                finaliza_ataque();
            }
            if key_dash() and dash_timer <= 0{
                state = "dash";
                image_index = 0;
                combo = 0;
                ataque_mult = 1;
                finaliza_ataque();
            }
            if velv != 0{
                state = "pulando";
                image_index = 0;
                combo = 0;
                ataque_mult = 1;
                finaliza_ataque()
            }
        
        break;
        case "ataque aereo":
            aplica_gravidade()
           if sprite_index != spr_player_air_attack_1{
                sprite_index = spr_player_air_attack_1;
                image_index = 0;
            } 
            if image_index >= 1 and dano == noone and posso{
                dano = instance_create_layer(x + sprite_width/2 + velh * 2, y - sprite_height/2, layer, obj_dano);
                dano.dano = ataque;
                dano.pai = id;
                posso = false;
            }
            if (image_index >= image_number-1) {
            	state = "pulando";
                finaliza_ataque();
            }
            if (_chao) {
            	state = "parado";
                finaliza_ataque();
            }
        break;
        case "ataque aereo down":
            aplica_gravidade()
            velv += .2
            velh = 0;
            if (!ataque_down) {
                sprite_index = spr_player_air_attack_down_ready
                image_index = 0;
                ataque_down = true;
            }
            
            if (sprite_index == spr_player_air_attack_down_ready) {
            	if (image_index > .07) {
                	sprite_index = spr_player_air_attack_down_loop;
                    image_index = 0;
                }
            }
            if (_chao) {
            	if (sprite_index != spr_player_air_attack_down_end) {
                	sprite_index = spr_player_air_attack_down_end;
                    image_index = 0;
                    screenshake(10, .5, true, 270)
                }else {
                	if (image_index >= image_number-1) {
                    	state = "parado";
                        ataque_down = false;
                        finaliza_ataque();
                    }
                }
            }
            if sprite_index == spr_player_air_attack_down_ready and dano == noone and posso{
                dano = instance_create_layer(x + sprite_width/2 + velh * 2, y - sprite_height/2, layer, obj_dano);
                dano.dano = ataque;
                dano.pai = id;
                dano.morrer = false;
                posso = false;
            }
        break;
        case "dash":
            velh = 0;
            if sprite_index != spr_player_dash{
                sprite_index = spr_player_dash;
                image_index = 0;
            }
            mid_velh = image_xscale * dash_vel;
            if image_index > image_number-1 or !_chao{
                state = "parado";
                mid_velh = 0;
                dash_timer = dash_delay;
            }
        break;
        case "dash aereo": 
            dash_aereo = false;
            velv = 0;
            velh = 0;
            if (sprite_index != spr_player_dash_aereo) {
            	sprite_index = spr_player_dash_aereo
                image_index = 0;
                dash_aereo_timer = game_get_speed(gamespeed_fps) / 4
            }
            dash_aereo_timer--;
            if (dash_aereo_timer <= 0) {
            	state = "parado";
            }
            mid_velh = image_xscale * dash_vel;
        break;
        case "hit":
            velh = 0;
            if sprite_index != spr_player_hit{
                sprite_index = spr_player_hit
                image_index = 0
                screenshake(5, .95)
                
                invencivel = true;
                tempo_invencivel = invencivel_timer;
            }
            
            if vida_atual > 0{
                if image_index >= image_number-1{
                    state = "parado";
                }
            }else{
                if image_index >= image_number-1{
                    state = "dead";
                }
            }
        break;
        case "dead":
            if instance_exists(obj_game_controller){
                with (obj_game_controller) {
                	game_over = true;
                }
            }
            
            velh = 0;
            if sprite_index != spr_player_dead{
                sprite_index = spr_player_dead
                image_index = 0;
            }
            if image_index >= image_number-1{
                image_index = image_number-1
            }
        break;
        default:
            state = "parado";
        break;
    }
}