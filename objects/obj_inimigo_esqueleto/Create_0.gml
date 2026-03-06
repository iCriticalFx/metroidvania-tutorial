// Inherit the parent event
event_inherited();

vida_max = 10;
vida_atual = vida_max;

velh_max = 1;
velv_max = 1;

massa = 1;

state_timer = 300;

dist = 30;
dano = noone;
ataque = 1;
posso = true;


controle_esqueleto = function(){ 
    var _chao = place_meeting(x, y + 1, obj_colisao);

    if !_chao{
        velv += GRAVIDADE * massa * global.vel_mult;
    }  
    
    //if mouse_check_button_pressed(mb_left){
        //state = "attack";
    //}
    
    switch (state){
    	case "idle":
            idle(spr_esqueleto_idle);
            scr_ataca_player_melee(obj_player, dist, xscale)
        break;
        case "walk":
            walk(spr_esqueleto_walk, .8);
            scr_ataca_player_melee(obj_player, dist, xscale)
        break;
        case "attack":
            attack(spr_esqueleto_attack, 8, 14, sprite_width/2, sprite_height/2)
        break;
        case "hit":
            hit(spr_esqueleto_hit, 3);
        break;
        case "dead":
            dead(spr_esqueleto_dead);
        break;
    }
} 