draw_self();

if (game_over) {
	var _x1 = camera_get_view_x(view_camera[0]);
    var _w = camera_get_view_width(view_camera[0]);
    var _x2 = _x1 + _w;
    var _meio_w = _x1 + _w/2;
    var _y1 = camera_get_view_y(view_camera[0]);
    var _h = camera_get_view_height(view_camera[0]);
    var _y2 = _y1 + _h;
    var _meio_h = _y1 + _h/2;
    
    var _qtd = _h * .15
    
    alpha_bars = lerp(alpha_bars, 1, .05)
    
    draw_set_alpha(alpha_bars - .3);
    draw_rectangle_color(_x1, _y1, _x2, _y2, c_black, c_black, c_black, c_black, false);
    draw_set_alpha(1);
    draw_rectangle_color(_x1, _y1, _x2, _y1 + _qtd * alpha_bars, c_black, c_black, c_black, c_black, false);
    draw_rectangle_color(_x1, _y2, _x2, _y2 - _qtd * alpha_bars, c_black, c_black, c_black, c_black, false);
    
    if (alpha_bars >= .85) {
        alpha_game_over = lerp(alpha_game_over, 1, .03)
        draw_set_font(fnt_gameover);
        draw_set_valign(fa_middle);
        draw_set_halign(fa_center);
        draw_text_color(_meio_w + 1, _meio_h - 1, "G a m e - O v e r", c_red, c_red, c_red, c_red, alpha_game_over);
        draw_text_color(_meio_w, _meio_h, "G a m e - O v e r", c_white, c_white, c_white, c_white, alpha_game_over);
        draw_set_font(-1);
        
        draw_set_font(fnt_restart);
        draw_text_color(_meio_w, _meio_h + 50, "Press ENTER to restart", c_white, c_white, c_white, c_white, alpha_game_over);
        draw_set_font(-1);
        draw_set_valign(-1);
        draw_set_halign(-1);
    }
}else {
	alpha_bars = 0;
    alpha_game_over = 0;
}
