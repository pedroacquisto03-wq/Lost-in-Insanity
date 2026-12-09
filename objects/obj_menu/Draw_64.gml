// =====================================================
//  DRAW GUI do obj_menu
// =====================================================
var gw = display_get_gui_width();
var gh = display_get_gui_height();
var cx = gw / 2;
var cy = gh / 2;

// --- avisa o scr_ui da transformação atual (usada para converter o mouse) ---
global.ui_zoom = cam_zoom;
global.ui_dx   = cam_x;
global.ui_dy   = cam_y;

// --- matriz da câmera: zoom em volta do centro + deslocamento ---
var m = matrix_multiply(
            matrix_multiply(matrix_build(-cx, -cy, 0, 0, 0, 0, 1, 1, 1),
                            matrix_build(0, 0, 0, 0, 0, 0, cam_zoom, cam_zoom, 1)),
            matrix_build(cx + cam_x, cy + cam_y, 0, 0, 0, 0, 1, 1, 1));

matrix_set(matrix_world, m);

draw_set_alpha(1);
draw_set_color(c_white);

// =====================================================
//  TELA PRINCIPAL
// =====================================================
if (tela == "principal") {

    var f_w   = sprite_get_width(spr_menu_tv);
    var f_h   = sprite_get_height(spr_menu_tv);
    var f_esc = max(gw / f_w, gh / f_h);
    var f_ox  = (gw - f_w * f_esc) / 2;
    var f_oy  = (gh - f_h * f_esc) / 2;

    // foco calculado aqui mesmo
    var fu = (ui_mouse_x() - f_ox) / (f_w * f_esc);
    var fv = (ui_mouse_y() - f_oy) / (f_h * f_esc);

    if (point_in_rectangle(fu, fv, 0.575, 0.108, 0.988, 0.604)) foco_alvo = 1;
    else if (fu < 0.55) foco_alvo = 0;

    foco_mix = lerp(foco_mix, foco_alvo, 0.12);

    draw_sprite_ext(spr_menu_tv,    0, f_ox, f_oy, f_esc, f_esc, 0, c_white, 1);
    draw_sprite_ext(spr_menu_mural, 0, f_ox, f_oy, f_esc, f_esc, 0, c_white, foco_mix);
}

// =====================================================
//  TELA DE OPÇÕES (a imagem de fundo é desenhada dentro do ui_opcoes)
// =====================================================
else if (tela == "opcoes") {

    matrix_set(matrix_world, m);
    if (ui_opcoes()) {
        tela = "principal";
    }

    // ESC também volta
    if (keyboard_check_pressed(vk_escape)) tela = "principal";
}
// =====================================================
//  FIM: volta a matriz ao normal e o estado padrão do desenho
// =====================================================
matrix_set(matrix_world, matrix_build_identity());
draw_set_color(c_white);
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);