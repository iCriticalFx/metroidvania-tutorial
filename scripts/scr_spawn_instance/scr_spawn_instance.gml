/// @description Função de invocar instãncias no ponteiro do mouse.
/// @param {Constant.VirtualKey,Real} key Ao pressionar qual botão vai invocar as instãncias?
/// @param {string} layer Em qual layer vai ficar a instância?
/// @param {Asset.GMObject} objeto Qual o objeto que vai ser instânciado?
 

function spawn_instance(key, layer, objeto){
    if (keyboard_check_pressed(key) and global.debug) {
	    instance_create_layer(mouse_x, mouse_y, layer, objeto);
    }    
}