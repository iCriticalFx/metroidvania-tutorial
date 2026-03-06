draw_self()
if global.debug{
    draw_set_valign(fa_middle);
    draw_set_halign(fa_center);
    draw_text(x, y - sprite_height, "vida "+string(vida_atual));
    draw_text(x, y - sprite_height - 15, "estado "+string(state));
    draw_text(x, y - sprite_height - 30, "delay "+string(delay));
    draw_set_valign(-1);
    draw_set_halign(-1);
    
    draw_line(x, y - sprite_height/2, x + (dist * xscale), y - sprite_height/2); 
    
    
    //draw_text(15, 30, "velv "+string(velv))
    //draw_text(15, 45, "xscale "+string(xscale))
    //draw_text(15, 60, "combo "+string(combo))
    //draw_text(15, 75, "img nmb "+string(image_index))
    //draw_text(15, 90, "combo "+string(combo))


}