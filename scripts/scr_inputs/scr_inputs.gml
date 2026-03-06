function key_left(){
    return keyboard_check(ord("A"));
}
function key_right(){
    return keyboard_check(ord("D"));
}
function key_jump(){
    return keyboard_check_pressed(ord("W")) or
           keyboard_check_pressed(ord("K")) or
           keyboard_check_pressed(vk_space);
}
function key_attack(){
    return keyboard_check_pressed(ord("S")) or
           keyboard_check_pressed(ord("J")) or
           mouse_check_button_pressed(mb_left);
}
function key_dash(){
    return keyboard_check_pressed(vk_shift) or
           keyboard_check_pressed(ord("L"));
}
function key_door(){
    return keyboard_check_released(ord("E"));
}

function key_up_menu(){
    return keyboard_check_pressed(vk_up);
}
function key_down_menu(){
    return keyboard_check_pressed(vk_down);
}
function key_left_menu(){
    return keyboard_check_pressed(vk_left);
}
function key_right_menu(){
    return keyboard_check_pressed(vk_right);
}
function key_enter_menu(){
    return keyboard_check_pressed(vk_enter);
}
function key_escape_menu(){
    return keyboard_check_pressed(vk_escape);
}
