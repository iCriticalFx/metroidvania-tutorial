/// @description Aplica um efeito de tremor na tela para aumentar a sensação de impacto.
/// @param {real} intensidade - Define a força do tremor.
/// @param {real} duracao - Determina por quanto tempo o tremor ocorre.
/// @param {bool} [modo_direcional] - Determina se vai ser modo direcional.
/// @param {real} [direcao] - Determina a direção do tremor.

function screenshake(intensidade, duracao, modo_direcional, direcao){
    var _screenshake = instance_create_layer(x, y, layer, obj_screenshake);
    _screenshake.shake =  intensidade;
    _screenshake.duracao = duracao;
    _screenshake.modo_direcional = modo_direcional;
    _screenshake.direcao = direcao;
}