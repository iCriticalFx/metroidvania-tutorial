/// @description Definir fácilmente os alinhamentos de textos
/// @param {Constant.HAlign} horizontal Alinhar horizontalmente. fa_left, fa_center, fa_right
/// @param {Constant.VAlign} vertical Alinhar verticalmente. fa_top, fa_middle,  fa_bottom
function align(horizontal, vertical){
    draw_set_halign(horizontal);
    draw_set_valign(vertical);
}