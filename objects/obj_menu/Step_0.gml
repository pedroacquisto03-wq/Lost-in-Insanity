var gw = display_get_gui_width();
var gh = display_get_gui_height();

// posição do mouse de -1 (borda esquerda/topo) a 1 (borda direita/baixo)
var nx = clamp((device_mouse_x_to_gui(0) / gw - 0.5) * 2, -1, 1);
var ny = clamp((device_mouse_y_to_gui(0) / gh - 0.5) * 2, -1, 1);

// curva: quase nada no centro, forte perto das bordas
nx = sign(nx) * power(abs(nx), 2);
ny = sign(ny) * power(abs(ny), 2);

// folga máxima que o zoom permite sem mostrar o fim da imagem
var max_x = gw * (cam_zoom - 1) / 2;
var max_y = gh * (cam_zoom - 1) / 2;

// a imagem anda no sentido oposto, como se a câmera fosse atrás do mouse
cam_x = lerp(cam_x, -nx * max_x, cam_suav);
cam_y = lerp(cam_y, -ny * max_y, cam_suav);

// ---- foco da arte + cliques na TV e no texto "OPÇÕES" ----
if (tela == "principal") {
    var fgw = display_get_gui_width();
    var fgh = display_get_gui_height();
    var f_w = sprite_get_width(spr_menu_tv);
    var f_h = sprite_get_height(spr_menu_tv);

    // a arte é desenhada cobrindo a tela (mesma conta do Draw GUI)
    var f_esc = max(fgw / f_w, fgh / f_h);
    var f_ox  = (fgw - f_w * f_esc) / 2;
    var f_oy  = (fgh - f_h * f_esc) / 2;

    // posição do mouse DENTRO da arte, de 0 a 1 (ui_mouse já desfaz o zoom do menu)
    var u = (ui_mouse_x() - f_ox) / (f_w * f_esc);
    var v = (ui_mouse_y() - f_oy) / (f_h * f_esc);

    // áreas clicáveis, em frações da arte
    var sobre_mural = point_in_rectangle(u, v, 0.575, 0.108, 0.988, 0.604);   // mural inteiro (foco)
    var sobre_tv    = point_in_rectangle(u, v, 0.190, 0.250, 0.470, 0.790);   // tela da TV
    var sobre_opc   = point_in_rectangle(u, v, 0.690, 0.250, 0.890, 0.475);   // texto "OPÇÕES"

    // foco
    if (sobre_mural)   foco_alvo = 1;
    else if (u < 0.55) foco_alvo = 0;
    foco_mix = lerp(foco_mix, foco_alvo, 0.12);

    // mãozinha sobre o que é clicável
    window_set_cursor((sobre_tv || sobre_opc) ? cr_handpoint : cr_default);

    // cliques
    if (mouse_check_button_pressed(mb_left)) {
        if (sobre_tv) {
            window_set_cursor(cr_default);
            room_goto(Jogo);              // nome REAL da sua sala de jogo
        } else if (sobre_opc) {
            window_set_cursor(cr_default);
            tela = "opcoes";
        }
    }
} else {
    window_set_cursor(cr_default);        // nas opções, cursor normal
}

// ESC na tela inicial fecha o jogo (já que o botão "Sair" saiu)
if (tela == "principal" && keyboard_check_pressed(vk_escape)) game_end();

   