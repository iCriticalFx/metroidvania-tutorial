selecao = 0;
marg_val = 32;
marg_total = 32;

pagina = 0;

#region Métodos

desenha_menu = function(menu){
    
    draw_set_font(fnt_menu);
    align(fa_left, fa_top)
    draw_set_halign(0);
    
    var _qtd = array_length(menu);
    var _alt = display_get_gui_height();
    var _larg = display_get_gui_width();
    
    var _espaco_y = string_height("I") + 16;
    var _alt_menu = _espaco_y * _qtd
    
    for (var i = 0; i < _qtd; i++) {
        var _cor = c_white, _marg_x = 0;
    	var _texto = menu[i][0];
        if (menus_selecao[pagina] == i) {
        	_cor = c_red;
            _marg_x = marg_val;
        }
        draw_text_color(20 + _marg_x, (_alt/2) - _alt_menu/2 + (i * _espaco_y), _texto, _cor, _cor , _cor, _cor ,1);
    }
    
    for (var i = 0; i < _qtd; i++) {
    	switch (menu[i][1]) {
        	case menu_acoes.ajustes_menu:
                var _indice = menu[i][3];
                var _txt =    menu[i][4][_indice];
            
                var _esquerda = _indice > 0 ? "<< " : "";
                var _direita = _indice < array_length(menu[i][4]) - 1 ? " >>" : "";
            
                var _cor = c_white;
                if (alterando and menus_selecao[pagina] == i) {
                	_cor = c_red;
                }
                
                draw_text_color(_larg/2, (_alt/2) - _alt_menu/2 + (i * _espaco_y), _esquerda + _txt + _direita, _cor, _cor, _cor, _cor, 1);
            break;
        }
    }
    draw_set_font(-1);
    align(-1, -1);    
    }

controla_menu = function(menu){
    //var key_up_menu(), key_down_menu(), key_left_menu(), key_right_menu() ,key_enter_menu(), key_escape_menu();
    //var _selecao = menus_selecao[pagina]
    static _animar = false;
    
    //key_up_menu() = keyboard_check_pressed(vk_up);
    //key_down_menu() = keyboard_check_pressed(vk_down);
    //key_left_menu() = keyboard_check_pressed(vk_left);
    //key_right_menu() = keyboard_check_pressed(vk_right);
    //key_enter_menu() = keyboard_check_pressed(vk_enter);
    //key_escape_menu() = keyboard_check_pressed(vk_escape);
    
    if (!alterando) {
        if (key_up_menu() or key_down_menu()) {
        	menus_selecao[pagina] += key_down_menu() - key_up_menu()
            
            var _tam = array_length(menu) - 1;
            menus_selecao[pagina] = clamp(menus_selecao[pagina], 0 , _tam);
            
            _animar = true;
        }     	
    }else {
    	_animar = false
        
        if (key_right_menu() or key_left_menu()) {
        	var _limite = array_length(menu[menus_selecao[pagina]][4]) - 1;
            menus[pagina][menus_selecao[pagina]][3] += key_right_menu() - key_left_menu()
            menus[pagina][menus_selecao[pagina]][3] = clamp(menus[pagina][menus_selecao[pagina]][3], 0, _limite)
        }
    }

    if (key_enter_menu()) {
    	switch (menu[menus_selecao[pagina]][1]) {
        	case menu_acoes.roda_metodo:
                menu[menus_selecao[pagina]][2]();
            break;
        	case menu_acoes.carrega_menu:
                pagina = menu[menus_selecao[pagina]][2];
            break;
            case menu_acoes.ajustes_menu:
                alterando = !alterando;
                if (!alterando) {
                    var _arg = menu[menus_selecao[pagina]][3]
                	menu[menus_selecao[pagina]][2](_arg);
                }
            break;
        }
    }
    
    if (_animar) {
        marg_val = marg_total * valor_animation_curve(ac_margem, key_up_menu() xor key_down_menu())	
    }
    
}

inicia_jogo = function (){
    room_goto(rm_level_1)
}
fecha_jogo = function (){
    game_end();
}
//teste = function (){
    //show_message("Dificuldade")
//}
ajusta_tela = function (valor){
    switch (valor) {
    	case 0:
            window_set_fullscreen(true)
        break;
        case 1:
            window_set_fullscreen(false)
            //window_center()
        break;
    }
}
ajusta_dificuldade = function (valor){
    switch (valor) {
    	case 0:
            global.difficulty = DIFFICULTY_EASY
        break;
    	case 1:
            global.difficulty = DIFFICULTY_NORMAL
        break;
    	case 2:
            global.difficulty = DIFFICULTY_HARD
        break;
    }
}

#endregion

menu_principal =    [
                        ["Iniciar", menu_acoes.roda_metodo, inicia_jogo],
                        ["Opções", menu_acoes.carrega_menu, menus_lista.opcoes],
                        ["Sair", menu_acoes.roda_metodo, fecha_jogo]
]
menu_opcoes =    [
                        ["Modo de Exibição", menu_acoes.carrega_menu, menus_lista.tela],
                        ["Dificuldade", menu_acoes.carrega_menu, menus_lista.dificuldade],
                        ["Voltar", menu_acoes.carrega_menu, menus_lista.principal]
]
menu_tela =    [
                        ["Modo de Exibição", menu_acoes.ajustes_menu, ajusta_tela, 0, ["Tela Cheia", "Modo Janela"]],
                        ["Voltar", menu_acoes.carrega_menu, menus_lista.opcoes]
]
menu_dificuldade =    [
                        ["Dificuldade", menu_acoes.ajustes_menu, ajusta_dificuldade, 1, ["Fácil", "Normal", "Difícil"]],
                        ["Voltar", menu_acoes.carrega_menu, menus_lista.opcoes]
]



menus = [menu_principal, menu_opcoes, menu_tela, menu_dificuldade];

menus_selecao = array_create(array_length(menus), 0)

alterando = false;