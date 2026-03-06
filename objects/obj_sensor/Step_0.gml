var _player = place_meeting(x, y, obj_player);

if (_player and key_door()) {
    var _transicao = instance_create_layer(0, 0, layer, obj_transicao);
    _transicao.destino = destino;
    _transicao.destino_x = destino_x;
    _transicao.destino_y = destino_y;
}