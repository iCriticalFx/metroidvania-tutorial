// Inherit the parent event
event_inherited();

delay = 0;

/// @description Estado de ficar parado.
/// @param {Asset.GMSprite} sprite Qual vai ser o sprite de ficar parado ?
idle = function(sprite){
    mid_velh = 0;
    velh = 0;
    if sprite_index != sprite{
        sprite_index = sprite;
        image_index = 0;
    }
    if irandom(state_timer) == 1{
        state = choose("walk", "idle", "walk");
    }    
}

/// @description Estado de andar.
/// @param {Asset.GMSprite} sprite Qual vai ser o sprite de andar ?
/// @param {real} velocidade Qual vai ser a velocidade ?
walk = function(sprite, velocidade){
    if sprite_index != sprite{
        sprite_index = sprite;
        image_index = 0;
        mid_velh = choose(velocidade, -velocidade);
    }
    if irandom(state_timer) == 1{
        state = choose("idle", "walk", "idle");
    }    
}

/// @description Estado de ataque.
/// @param {Asset.GMSprite} sprite Qual sprite vai dar o ataque ?
/// @param {real} dano_start O frame que o dano vai ser criado.
/// @param {real} dano_end O frame que o dano vai terminar.
/// @param {real} dist_x A distancia que vai ser criado o dano no eixo x.
/// @param {real} dist_y A distancia que vai ser criado o dano no eixo y.
/// @param {real} [xscale_dano] A escala do dano no eixo X.
/// @param {real} [yscale_dano] A escala do dano no eixo Y.
/// @param {string} [proximo_estado] Para qual estado vai ir ao terminar o estado atual?
attack = function(sprite, dano_start, dano_end, dist_x, dist_y, xscale_dano = 1, yscale_dano = 1, proximo_estado = "idle"){
    velh = 0;
    if sprite_index != sprite{
        sprite_index = sprite;
        image_index = 0;
        posso = true;
        dano = noone;
    }
    if image_index > image_number-1{
        state = proximo_estado;
    }
    if image_index >= dano_start and dano == noone and image_index < dano_end and posso{
        dano = instance_create_layer(x + dist_x ,y - dist_y, layer, obj_dano)
        dano.dano = ataque;
        dano.pai = id;
        dano.image_xscale = xscale_dano
        dano.image_yscale = yscale_dano
        posso = false;
    }
    if dano != noone and image_index >= dano_end{
        instance_destroy(dano, false)
        dano = noone;
    }    
}

/// @description Estado de levar dano.
/// @param {Asset.GMSprite} sprite Qual sprite vai dar o ataque ?
/// @param {real} frame_dead Vai trocar para o estado de morto em qual frame ?
hit = function(sprite, frame_dead){
    delay = game_get_speed(gamespeed_fps) * 2   
    velh = 0;
    if sprite_index != sprite{
        sprite_index = sprite;
        image_index = 0;
    }
    if vida_atual > 0{
        if image_index > image_number-1{
                state = "idle";
            }
        }else{
            if image_index >= frame_dead{
                state = "dead";
            }
        }    
}

/// @description Estado de morrer.
/// @param {Asset.GMSprite} sprite Qual vai ser o sprite de morte ?
/// @param {real} [alpha] Qual vai ser a duração do alpha da imagem ? Padrão: .0050
dead = function(sprite, alpha = .0050){
    velh = 0;
    if sprite_index != sprite{
        sprite_index = sprite
        image_index = 0;
    }
    if image_index > image_number-1{
        image_speed = 0;
        image_alpha -= .005
        if image_alpha <= alpha{
            instance_destroy();
        }
    }    
}