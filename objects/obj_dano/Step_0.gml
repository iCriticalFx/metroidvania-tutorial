var _outro;
var _outro_lista = ds_list_create();
var _quantidade = instance_place_list(x, y, obj_entidade, _outro_lista, 0);

for (var i = 0; i < _quantidade; i++) {
	var _atual = _outro_lista[| i];
    if (_atual.invencivel) {
    	continue;
    }
    if object_get_parent(_atual.object_index) != object_get_parent(pai.object_index){
        var _pos = ds_list_find_index(aplicar_dano, _atual);
        if _pos == -1{
            ds_list_add(aplicar_dano, _atual);
        }
    }
}

var _tamanho = ds_list_size(aplicar_dano)
for (var i = 0; i < _tamanho; i++) {
	_outro = aplicar_dano[| i].id;
    if _outro.vida_atual > 0{
        if (_outro.delay <= 0) {
            _outro.state = "hit";
            _outro.image_index = 0;	
        }
        _outro.vida_atual -= dano;
        if object_get_parent(_outro.object_index) == obj_inimigo_pai{
            screenshake(3, .95);
            if (_outro.vida_atual <= 0) {
            	_outro.state = "dead";
            }
        }
    }
}
ds_list_destroy(aplicar_dano);
ds_list_destroy(_outro_lista);

if (morrer) {
    instance_destroy();	
}else {
	y = pai.y - pai.sprite_height/4
    
    if (_quantidade) {
    	instance_destroy();
    }
}



/*
if _outro{
    if _outro.id != pai > 0{
        var _pai = object_get_parent(_outro.object_index);
        if _pai != object_get_parent(pai.object_index){
            
            
            if _outro.vida_atual > 0{
                _outro.state = "hit";
                _outro.image_index = 0;
                _outro.vida_atual -= dano;
                instance_destroy();
            }
        }
    }
}