/// @description Quando uma instância de objeto colidir na linha o objeto que tiver essa função recebe o estado de ataque.
/// @param {Asset.GMObject} objeto Determina o objeto que vai se colidido.
/// @param {real} distancia Determina o distância da linha
/// @param {real} xscale Determina a direção da linha com a xscale.

function scr_ataca_player_melee(objeto, distancia, xscale){
    var _player = collision_line(x, y - sprite_height/2, x + (distancia * xscale), y - sprite_height/2, objeto, 0 ,1);
    if _player{
        state = "attack";
    }
}