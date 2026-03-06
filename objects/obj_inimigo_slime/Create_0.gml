// Inherit the parent event
event_inherited();

max_velh = 1;
max_velv = 1;

vida_max = 4;
vida_atual = vida_max;

massa = 1.2;

state_timer = 300;

dist = 22;
dano = noone;
ataque = 1;
posso = true;

image_spd = 40;

controle_slime = function(){
    var _chao = place_meeting(x, y + 1, obj_colisao)
    
    if (!_chao) {
    	velv += GRAVIDADE * massa * global.vel_mult
    }
    switch (state){
    	case "idle":
            idle(spr_slime_idle);
            scr_ataca_player_melee(obj_player, dist, xscale)
        break;
        case "walk":
            walk(spr_slime_walk, .4);
            scr_ataca_player_melee(obj_player, dist, xscale)
        break;
        case "attack":
            attack(spr_slime_attack, 2, 5, sprite_width/3, sprite_height/2)

        break;
        case "hit":
            hit(spr_slime_hit, 3);
        break;
        case "dead":
            dead(spr_slime_dead);
        break;
    }    
}