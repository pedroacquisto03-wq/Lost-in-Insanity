// =====================================================
//  scr_ui
// =====================================================
draw_set_font(Font1)
// ---------- mouse no GUI, desfazendo o zoom/deslocamento do menu ----------
function ui_mouse_x() {
    var mx = device_mouse_x_to_gui(0);
    if (!variable_global_exists("ui_zoom")) return mx;
    var cx = display_get_gui_width() / 2;
    return (mx - cx - global.ui_dx) / global.ui_zoom + cx;
}

function ui_mouse_y() {
    var my = device_mouse_y_to_gui(0);
    if (!variable_global_exists("ui_zoom")) return my;
    var cy = display_get_gui_height() / 2;
    return (my - cy - global.ui_dy) / global.ui_zoom + cy;
}


// =====================================================
//  BOTÃO DO MENU
//  ui_botao(x, y, largura, texto, desativado) -> true quando clicado
//  (x, y) = canto superior esquerdo. Para usar o centro, mude `centrado` para true.
// =====================================================
function ui_botao(_x, _y, _w, _texto, _desativado) {
    var centrado = false;

    var mx = ui_mouse_x();
    var my = ui_mouse_y();

    // altura proporcional ao sprite original (653x105)
    var h  = sprite_get_height(spr_botaoesco) * (_w / sprite_get_width(spr_botaoesco));
    var x1 = centrado ? _x - _w / 2 : _x;
    var y1 = centrado ? _y - h / 2  : _y;

    var hover = point_in_rectangle(mx, my, x1, y1, x1 + _w, y1 + h);

    // quadro 0 normal, quadro 1 com o mouse em cima
    draw_set_alpha(1);
    draw_set_color(_desativado ? c_gray : c_white);
    draw_sprite_stretched(spr_botaoesco, (hover && !_desativado) ? 1 : 0, x1, y1, _w, h);

    // texto centralizado, reduzido para caber no botão (sem usar matrix_set)
    var sc = min(1.2, (_w * 0.8) / max(1, string_width(_texto)));
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_text_transformed(x1 + _w / 2, y1 + h / 2, _texto, sc, sc, 0);

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);

    return (hover && !_desativado && mouse_check_button_pressed(mb_left));
}


// =====================================================
//  TELA DE OPÇÕES sobre a imagem bg_opcoes (referência 1366x768)
//  Desenha, trata os cliques e devolve true ao clicar em "Voltar".
// =====================================================
function ui_opcoes() {
    var gw = display_get_gui_width();
    var gh = display_get_gui_height();
    var ex = gw / 1366;
    var ey = gh / 768;
    var mx = ui_mouse_x();
    var my = ui_mouse_y();
    var clique = mouse_check_button_pressed(mb_left);
    var voltou = false;

    if (!variable_global_exists("vol_arrasta")) global.vol_arrasta = false;

    // ---------- fundo ----------
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_sprite_stretched(bg_opcoes, 0, 0, 0, gw, gh);

    var cor_texto = make_color_rgb(30, 30, 45);

    // ---------- VOLUME (barra na folha do jornal) ----------
    var sx1 = 500 * ex;
    var sx2 = 866 * ex;
    var sy  = 313 * ey;
    var sh  = 16  * ey;

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(cor_texto);
    draw_text_transformed(gw / 2, 262 * ey, t("volume"), 1.3 * ex, 1.3 * ey, 0);

    var area_barra = point_in_rectangle(mx, my, sx1 - 14 * ex, sy - 16 * ey, sx2 + 14 * ex, sy + sh + 16 * ey);
    if (clique && area_barra) global.vol_arrasta = true;

    if (global.vol_arrasta) {
        if (mouse_check_button(mb_left)) {
            global.volume = clamp((mx - sx1) / (sx2 - sx1), 0, 1);
            audio_master_gain(global.volume);
        } else {
            global.vol_arrasta = false;
            config_salvar();                       // salva só ao soltar o mouse
        }
    }

    draw_set_color(make_color_rgb(60, 60, 75));
    draw_rectangle(sx1, sy, sx2, sy + sh, false);
    draw_set_color(make_color_rgb(205, 70, 45));
    draw_rectangle(sx1, sy, sx1 + (sx2 - sx1) * global.volume, sy + sh, false);

    var kx = sx1 + (sx2 - sx1) * global.volume;
    draw_set_color(c_white);
    draw_circle(kx, sy + sh / 2, 14 * ex, false);
    draw_set_color(cor_texto);
    draw_circle(kx, sy + sh / 2, 14 * ex, true);

    draw_text_transformed(gw / 2, 348 * ey, string(round(global.volume * 100)) + "%", 1.1 * ex, 1.1 * ey, 0);

    // ---------- IDIOMA (bandeiras da imagem) ----------
    // lang: 0 = português, 1 = inglês, 2 = espanhol, 3 = alemão
    var bandeiras = [
        { x1: 463, y1: 405, x2: 528, y2: 448, lang: 0 },   // Brasil
        { x1: 691, y1: 407, x2: 771, y2: 458, lang: 1 },   // EUA
        { x1: 800, y1: 411, x2: 891, y2: 459, lang: 2 },   // México
        { x1: 569, y1: 407, x2: 642, y2: 453, lang: 3 }    // Alemanha
    ];

    for (var i = 0; i < array_length(bandeiras); i++) {
        var b = bandeiras[i];
        var x1 = b.x1 * ex;  var y1 = b.y1 * ey;
        var x2 = b.x2 * ex;  var y2 = b.y2 * ey;

        var sobre = point_in_rectangle(mx, my, x1, y1, x2, y2);
        var ativa = (global.lang == b.lang);

        if (!ativa && !sobre) {
            draw_set_color(c_black);
            draw_set_alpha(0.45);
            draw_rectangle(x1, y1, x2, y2, false);
            draw_set_alpha(1);
        }

        if (ativa) {
            draw_set_color(c_yellow);
            for (var e = 0; e < 3; e++) draw_rectangle(x1 - e, y1 - e, x2 + e, y2 + e, true);
        }

        if (sobre && clique && !global.vol_arrasta) {
            global.lang = b.lang;
            config_salvar();
        }

        if (keyboard_check(vk_f1)) {              // F1 mostra as áreas clicáveis
            draw_set_color(c_fuchsia);
            draw_rectangle(x1, y1, x2, y2, true);
        }
    }

    // ---------- VOLTAR ----------
    var vx1 = 920 * ex;  var vy1 = 650 * ey;
    var vx2 = 1140 * ex; var vy2 = 710 * ey;
    var sobre_v = point_in_rectangle(mx, my, vx1, vy1, vx2, vy2);

    draw_set_alpha(0.75);
    draw_set_color(sobre_v ? make_color_rgb(205, 70, 45) : c_black);
    draw_rectangle(vx1, vy1, vx2, vy2, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_rectangle(vx1, vy1, vx2, vy2, true);
    draw_text_transformed((vx1 + vx2) / 2, (vy1 + vy2) / 2, t("voltar"), 1.2 * ex, 1.2 * ey, 0);

    if (sobre_v && clique && !global.vol_arrasta) voltou = true;

    if (keyboard_check(vk_f1)) {
        draw_set_color(c_fuchsia);
        draw_rectangle(sx1, sy - 16 * ey, sx2, sy + sh + 16 * ey, true);
        draw_rectangle(vx1, vy1, vx2, vy2, true);
    }

    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);

    return voltou;
}


// =====================================================
//  DADO (6 lados): girando ou mostrando o resultado
//  desenha_dado(x_centro, y_centro, largura, valor, rolando)
// =====================================================
function desenha_dado(_x, _y, _tam, _valor, _rolando) {
    var spr, quadro;

    if (_rolando) {
        spr    = spr_dadorodando;
        quadro = current_time div 70;              // animação em loop
    } else {
        spr    = spr_dadoresultado;
        quadro = clamp(_valor, 1, 6) - 1;          // valor 1..6 -> quadro 0..5
    }

    var esc = _tam / sprite_get_width(spr);
    var px = _x - (sprite_get_width(spr)  / 2 - sprite_get_xoffset(spr)) * esc;
    var py = _y - (sprite_get_height(spr) / 2 - sprite_get_yoffset(spr)) * esc;

    draw_sprite_ext(spr, quadro, px, py, esc, esc, 0, c_white, 1);
}



// =====================================================
// texto com várias linhas: quebra dentro da largura e diminui a letra até caber na altura
function texto_na_caixa(_completo, _visivel, _x, _y, _w, _h) {
    var sep = 28;
    var esc = 1;

    while (esc > 0.55 && string_height_ext(_completo, sep, _w / esc) * esc > _h) {
        esc -= 0.05;
    }

    // a escala é aplicada por matriz, então a largura final fica exatamente em _w
    var m_ant = matrix_get(matrix_world);
    var m = matrix_multiply(matrix_build(0, 0, 0, 0, 0, 0, esc, esc, 1),
                            matrix_build(_x, _y, 0, 0, 0, 0, 1, 1, 1));
    matrix_set(matrix_world, matrix_multiply(m, m_ant));

    draw_text_ext(0, 0, string_copy(_completo, 1, floor(_visivel)), sep, _w / esc);

    matrix_set(matrix_world, m_ant);
}

// texto de uma linha só (nomes, dicas): diminui a letra até caber na largura
function linha_na_caixa(_texto, _x, _y, _w) {
    var esc = 1;
    while (esc > 0.5 && string_width(_texto) * esc > _w) esc -= 0.05;
    draw_text_transformed(_x, _y, _texto, esc, esc, 0);
}