if global.debug{
    show_debug_overlay(true);
}else {
	show_debug_overlay(false);
}

spawn_instance(ord(1), "Inimigos", obj_inimigo_esqueleto);
spawn_instance(ord(2), "Inimigos", obj_inimigo_slime);