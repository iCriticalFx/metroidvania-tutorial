if (!modo_direcional) {
    view_xport[0] = random_range(-shake, shake);
    view_yport[0] = random_range(-shake, shake);

    shake *= duracao

    if shake <= .2{
        instance_destroy();
    }	
}else {
    if (!voltar) {
        var _x = lengthdir_x(shake, direcao);
    	var _y = lengthdir_y(shake, direcao);
        view_xport[0] = _x
        view_yport[0] = _y
        voltar = true;
    }else {
    	view_xport[0] = lerp(view_xport[0], 0, duracao)
    	view_yport[0] = lerp(view_yport[0], 0, duracao)
        var _xport = abs(view_xport[0]);    
        var _yport = abs(view_yport[0]);    
        if (_xport <= 1 and _yport <= 1) {
        	instance_destroy();
        }
    }
}