var gw = display_get_gui_width();
var gh = display_get_gui_height();

// fundo preto
draw_set_alpha(1);
draw_set_color(c_black);
draw_rectangle(0, 0, gw, gh, false);
draw_set_color(c_white);

// logo no meio da tela, com no máximo 60% da largura e 60% da altura
var sw = sprite_get_width(spr_logo);
var sh = sprite_get_height(spr_logo);
var esc = min(1, (gw * 0.6) / sw, (gh * 0.6) / sh);

var px = gw / 2 - (sw / 2 - sprite_get_xoffset(spr_logo)) * esc;
var py = gh / 2 - (sh / 2 - sprite_get_yoffset(spr_logo)) * esc;

draw_sprite_ext(spr_logo, 0, px, py, esc, esc, 0, c_white, alpha);