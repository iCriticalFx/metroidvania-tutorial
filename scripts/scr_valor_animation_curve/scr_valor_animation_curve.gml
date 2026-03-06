/// @param {Asset.GMAnimCurve} animation_curve description
/// @param {bool} animar description
/// @param {real} [canal] description

function valor_animation_curve(animation_curve, animar = false, canal = 0){
    static _pos = 0, _val = 0;
    
    _pos += delta_time/1000000
    if (animar) {
    	_pos = 0;
    }
    
    var _canal = animcurve_get_channel(animation_curve, canal);
    _val = animcurve_channel_evaluate(_canal, _pos);
    
    return _val;
}

