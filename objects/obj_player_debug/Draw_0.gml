draw_self()

var _mywidht = display_get_width()
var _myheight = display_get_height()

var _vx = camera_get_view_x(view_camera[0]);
var _vy = camera_get_view_y(view_camera[0]);

if global.debug{
    draw_set_valign(fa_middle);
    draw_set_halign(fa_center);
    draw_text(x, y - sprite_height - 15, state)
    draw_text(x, y - sprite_height - 45, image_index)
    if state == "ataque"{
        draw_text(x, y - sprite_height - 30, "combo "+string(combo))
    }
    draw_text(x, y - sprite_height, "vida "+string(vida_atual))
    draw_set_valign(-1);
    draw_set_halign(-1);
    
    draw_text(_vx + 15,_vy + 15, "velh "+string(velh))
    draw_text(_vx + 15,_vy + 30, "velv "+string(velv))
    draw_text(_vx + 15,_vy + 45, "xscale "+string(xscale))
    draw_text(_vx + 15,_vy + 60, "Buffer invencível "+string(tempo_invencivel))
    //if instance_exists(obj_dano){
        //draw_text(_vx + 15,_vy + 75, "dano "+string(dano.dano))
    //}
    //draw_text(_vx + 15,_vy + 90, "vida "+string(vida_atual))


}