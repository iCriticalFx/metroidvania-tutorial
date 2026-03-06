// Inherit the parent event
event_inherited();

randomize();

vida_max = 2 * global.difficulty;
vida_atual = vida_max;

velh_max = 4;
velv_max = 2;

massa = 1.6;

state_timer = 80;



taunt_delay = game_get_speed(gamespeed_fps) * irandom_range(1, 2);
taunt_timer = 60
taunt_finished = false;

patrol_delay = game_get_speed(gamespeed_fps) * 10;
patrol_timer = 60;

patrol_indisponivel_delay = game_get_speed(gamespeed_fps) * 6;
patrol_indisponivel_timer = patrol_indisponivel_delay;
patrol_indisponivel = false;

distancia_frente = 200;
distancia_costa = 150;
distancia_perseguicao = 300;
ataque = 1 * global.difficulty;

alternador = -1;

//Substate
minotauro_ataque = irandom(2) // 0, 1, 2

controle_boss_minotauro = function(){
    var _chao = place_meeting(x, y + 1, obj_colisao)
    if (!_chao) {
    	velv += GRAVIDADE * massa * global.vel_mult;
    }
    
    /// @description Retorna um valor sequencialmente tipo: -1 e 1.
    alternar = function(valor) {
        alternador *= valor;
        return alternador;
    }
    
    if (patrol_indisponivel) {
        patrol_indisponivel_timer--;
        if (patrol_indisponivel_timer <= 0){
            patrol_indisponivel_timer = patrol_indisponivel_delay
            patrol_indisponivel = false;
            distancia_frente = 200;
            distancia_costa = 150;
        }
    }
    
    switch (state) {
    	case "idle": 
            velh = 0;
            if (sprite_index != spr_boss_minotauro_idle) {
            	sprite_index = spr_boss_minotauro_idle
                image_index = 0; 
            }
            if (instance_exists(obj_player)) {
            	//var _dist = point_distance(x, y, obj_player.x, obj_player.y);
                var _dist_1 = collision_line(x, y - sprite_height/2, x + (distancia_frente * xscale), y - sprite_height/2, obj_player, 0, 1)
                var _dist_2 = collision_line(x, y - sprite_height/2, x - (distancia_costa * xscale), y - sprite_height/2, obj_player, 0, 1)
                if (_dist_1 < distancia_frente xor _dist_2 < distancia_costa) {
                	state = "walk";
                    patrol_indisponivel = true;
                }else if (irandom(state_timer) == 1 and patrol_indisponivel == false){
                    state = choose("idle", "idle", "idle", "patrol");
                    //state = choose("idle", "patrol");
                }
            }
        break;
        case "patrol":
            patrol_timer--
            if (sprite_index != spr_boss_minotauro_walk) {
            	sprite_index = spr_boss_minotauro_walk
                image_index = 0;
                
                velh = alternar(-1)
            }
            if (instance_exists(obj_player)) {
            	//var _dist = point_distance(x, y, obj_player.x, obj_player.y);
                var _dist_1 = collision_line(x, y - sprite_height/2, x + (distancia_frente * xscale), y - sprite_height/2, obj_player, 0, 1)
                var _dist_2 = collision_line(x, y - sprite_height/2, x - (distancia_costa * xscale), y - sprite_height/2, obj_player, 0, 1)
                if (_dist_1 < distancia_frente xor _dist_2 < distancia_costa) {
                	state = "walk";
                    patrol_indisponivel = true;
                }
            }        
        
            if (patrol_timer <= 0) {
                //patrol_delay = game_get_speed(gamespeed_fps) * 1;
                patrol_timer = patrol_delay;
                state = "idle";       	
            }
            
            
        break;
        case "walk":
            if (sprite_index != spr_boss_minotauro_taunt_2 and !taunt_finished) {
            	sprite_index = spr_boss_minotauro_taunt_2
                image_index = 0;
            }
            if (sprite_index == spr_boss_minotauro_taunt_2 and image_index >= image_number - 1 and !taunt_finished) {
                sprite_index = spr_boss_minotauro_walk;
                taunt_finished = true;
            }else if(sprite_index != spr_boss_minotauro_walk and taunt_finished) {
            	sprite_index = spr_boss_minotauro_walk
                image_index = 0;
            }
            if (instance_exists(obj_player)) {
                var _dist = point_distance(x, y, obj_player.x, obj_player.y);
            	var _dir = point_direction(x, y, obj_player.x, obj_player.y);
                if (sprite_index == spr_boss_minotauro_taunt_2){
                    velh = 0;
                    }else 
                    if (_dist > distancia_perseguicao) {
                        state = "idle"
                        //taunt_finished = false;
                    }else if (_dist > 40) {
                        distancia_costa = 300
                        distancia_frente = 400
                        velh = lengthdir_x(velh_max, _dir);
                    }else{
                    	velh = 0;
                        state = "attack";
                        //taunt_finished = false;
                        minotauro_ataque = irandom(2);
                    }
                }
        break;
        case "attack":
            switch (minotauro_ataque) {
            	case 0:
                    attack(spr_boss_minotauro_attack_1, 2, 6, sprite_width/2, sprite_height/1.8, 2, 2, "taunt")
                break;
            	case 1:
                    attack(spr_boss_minotauro_attack_2, 2, 4, sprite_width/4, sprite_height/1.8, 3.5, 1, "taunt")
                break;
            	case 2:
                    attack(spr_boss_minotauro_attack_3, 4, 7, 0, sprite_height/1.8, 5, 1, "taunt")
                break;
            }
        break;
        case "hit":
            hit(spr_boss_minotauro_hit_2, 3);
        break;
        case "taunt":
            taunt_timer--;
            if (sprite_index != spr_boss_minotauro_taunt_1) {
            	sprite_index = spr_boss_minotauro_taunt_1;
                image_index = 0;
            }
        
            if (taunt_timer <= 0) {
                taunt_delay = game_get_speed(gamespeed_fps) * irandom_range(1, 2);
                taunt_timer = taunt_delay
            	state = "walk";
            }
        break;
        case "dead":
            dead(spr_boss_minotauro_dead, .09);
            screenshake(5, .95)
        break;
        default:
            state = "idle";
        break;     
    }
    show_debug_message(patrol_indisponivel_timer);
}