if (fim) exit;

draw_set_alpha(1);
draw_set_color(c_white);

// =====================================================
//  MATRIZES: tremor da tela + zoom da câmera da batalha
// =====================================================
var tela_dx = (tela_tremor > 0) ? random_range(-1, 1) * tela_tremor * 0.4 : 0;
var tela_dy = (tela_tremor > 0) ? random_range(-1, 1) * tela_tremor * 0.4 : 0;
matrix_set(matrix_world, matrix_build(tela_dx, tela_dy, 0, 0, 0, 0, 1, 1, 1));
var m_tremor = matrix_get(matrix_world);

if (bat_zoom > 1.001) {
    var zgw = display_get_gui_width();
    var zgh = display_get_gui_height();

    // o foco não pode passar do ponto em que a borda da cena apareceria
    var zfx = clamp(cam_fx, zgw / (2 * bat_zoom), zgw - zgw / (2 * bat_zoom));
    var zfy = clamp(cam_fy, zgh / (2 * bat_zoom), zgh - zgh / (2 * bat_zoom));

    // leva o ponto de foco ao centro da tela, com o zoom
    var zm = matrix_multiply(
                 matrix_multiply(matrix_build(-zfx, -zfy, 0, 0, 0, 0, 1, 1, 1),
                                 matrix_build(0, 0, 0, 0, 0, 0, bat_zoom, bat_zoom, 1)),
                 matrix_build(zgw / 2, zgh / 2, 0, 0, 0, 0, 1, 1, 1));

    matrix_set(matrix_world, matrix_multiply(zm, m_tremor));
}

var linha = global.roteiro[indice];
var gw = display_get_gui_width();
var gh = display_get_gui_height();
draw_set_font(Font1);

// =====================================================
//  CENA
// =====================================================
if (cena_tv == noone) {

    // ---------- 1) fundo ----------
    if (cena_fundo != noone) draw_sprite_stretched(cena_fundo, 0, 0, 0, gw, gh);

    // ---------- 2) objeto de cena (ex.: telefone) ----------
    if (cena_prop != noone) {
        var prop_w = sprite_get_width(cena_prop);
        var prop_h = sprite_get_height(cena_prop);

        var vib_x = (prop_vibra && !pausado) ? random_range(-5, 5) : 0;
        var vib_y = (prop_vibra && !pausado) ? random_range(-5, 5) : 0;

        var prop_px = gw / 2 - prop_w / 2 + sprite_get_xoffset(cena_prop) + vib_x;
        var prop_py = gh / 2 - prop_h / 2 + sprite_get_yoffset(cena_prop) + prop_dy + vib_y;

        draw_sprite(cena_prop, prop_quadro, prop_px, prop_py);
    }


    // ---------- 4) personagem (origem do sprite em Bottom Center) ----------
    var cor = merge_color(c_white, make_color_rgb(120, 120, 120), tom_cinza);
    var tremor_x  = (tremor > 0) ? random_range(-1, 1) * tremor * 0.5 : 0;
    var alpha_npc = (piscar > 0 && (piscar mod 6) < 3) ? 0.25 : 1;

        if (cena_sprite != noone) {

        // sprite de ataque durante o golpe do inimigo (só em batalhas que definem sprite_ataque)
        var spr_npc = cena_sprite;
        var quadro_npc = floor(anim_index);

        if (bat_ativa && inim_atk_tempo > 0 && variable_struct_exists(linha, "sprite_ataque")) {
            spr_npc = linha.sprite_ataque;
            // toca a animação uma vez, 6 frames de jogo por quadro
            quadro_npc = min(sprite_get_number(spr_npc) - 1, floor((45 - inim_atk_tempo) / 6));
        }

        draw_sprite_ext(spr_npc, quadro_npc,
                npc_x + dash_off + tremor_x + sai_tosse, npc_y + sai_bob,
                escala, escala, balanco_angulo + sai_ang, cor, alpha_npc);

        // ... aqui continua o efeito de slash, igual ao que já estava ...
    }

        // efeito de slash por cima do NPC
        if (slash_ativo) {
            var sp = slash_timer / slash_dur;
            var cx = npc_x;
            var cy = npc_y - sprite_get_height(cena_sprite) * escala * 0.5;

            var ax = cx - 150, ay = cy - 150;
            var bx = cx + 150, by = cy + 150;

            var cabeca = min(1, sp * 2.5);
            var cauda  = max(0, (sp - 0.3) / 0.7);

            var hx = lerp(ax, bx, cabeca);
            var hy = lerp(ay, by, cabeca);
            var tail_x = lerp(ax, bx, cauda);
            var tail_y = lerp(ay, by, cauda);

            draw_line_width_color(tail_x, tail_y, hx, hy, 18,
                                  make_color_rgb(255, 80, 80), make_color_rgb(255, 80, 80));
            draw_line_width_color(tail_x, tail_y, hx, hy, 7, c_white, c_white);
        }


} else {

    // ---------- CENA DENTRO DA TV (reportagem) ----------
    var tex = gw / tv_ref_w;
    var tey = gh / tv_ref_h;
    var ttx = tv_tela_x * tex;
    var tty = tv_tela_y * tey;
    var tsw = round(tv_tela_w * tex);
    var tsh = round(tv_tela_h * tey);

    if (!surface_exists(surf_tv)) surf_tv = surface_create(tsw, tsh);

    // a superfície não pode herdar tremor/zoom
    var m_tv = matrix_get(matrix_world);
    matrix_set(matrix_world, matrix_build_identity());

    surface_set_target(surf_tv);
    draw_clear(c_black);

    if (cena_fundo != noone) draw_sprite_stretched(cena_fundo, 0, 0, 0, tsw, tsh);

    if (cena_sprite != noone) {
        var tsc = (tsh * 0.95) / sprite_get_height(cena_sprite);
        var tpx = tsw / 2 - (sprite_get_width(cena_sprite) / 2 - sprite_get_xoffset(cena_sprite)) * tsc;
        var tpy = tsh    - (sprite_get_height(cena_sprite) - sprite_get_yoffset(cena_sprite)) * tsc;
        draw_sprite_ext(cena_sprite, floor(anim_index), tpx, tpy, tsc, tsc, balanco_angulo, c_white, 1);
    }
	    // altar na frente do personagem, alinhado ao fundo da tela da TV
    if (cena_altar != noone) {
        var alt_esc = tsw / sprite_get_width(cena_altar);
        var alt_h   = sprite_get_height(cena_altar) * alt_esc;
        draw_sprite_ext(cena_altar, 0, 0, tsh - alt_h, alt_esc, alt_esc, 0, c_white, 1);
    }
    surface_reset_target();

    matrix_set(matrix_world, m_tv);

    // surface + moldura por cima
    draw_surface(surf_tv, ttx, tty);
    draw_sprite_stretched(cena_tv, 0, 0, 0, gw, gh);
}

// =====================================================
//  PROTAGONISTA NA BATALHA
// =====================================================
var tj = (tremor_j > 0) ? random_range(-1, 1) * tremor_j * 0.5 : 0;

if (variable_struct_exists(linha, "batalha") && bat_ativa) {
    var spr_j = (jog_anim == "ataque") ? spr_jog_ataque
              : ((jog_anim == "defesa") ? spr_jog_defesa : spr_jog_idle);

    draw_sprite_ext(spr_j, floor(jog_frame), jog_x + tj, npc_y,
                    escala_jogador, escala_jogador, 0, c_white, 1);
}

// =====================================================
//  CAIXA DE DIÁLOGO
// =====================================================
var caixa_x = gw / 2 / 2;
var caixa_h = 215;
var caixa_y = gh - caixa_h - 20;
var caixa_w = 679;

draw_sprite_stretched(spr_caixadedialogo, 0, caixa_x, caixa_y, caixa_w, caixa_h);

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
linha_na_caixa(cena_nome, caixa_x + 35, caixa_y + nome_dy + 8, nome_w);

// =====================================================
//  FALA / ESCOLHAS
// =====================================================
if (variable_struct_exists(linha, "texto")) {

    if (debug_caixa) {
        draw_set_color(c_lime);   // área do texto
        draw_rectangle(caixa_x, caixa_y + txt_dy,
                       caixa_x + txt_w, caixa_y + txt_dy + txt_h, true);
        draw_set_color(c_aqua);   // área do nome
        draw_rectangle(caixa_x + nome_dx, caixa_y + nome_dy,
                       caixa_x + nome_dx + nome_w, caixa_y + nome_dy + 30, true);
        draw_set_color(c_white);
    }

    texto_na_caixa(t(cena_texto), texto_visivel,
                   caixa_x + 30, caixa_y + txt_dy + 15, txt_w, txt_h);

} else if (variable_struct_exists(linha, "escolhas")) {

    // mantém a fala da NPC visível na caixa
    texto_na_caixa(t(cena_texto), 9999,
                   caixa_x + 30, caixa_y + txt_dy + 15, txt_w, txt_h);

    var mx = mouse_gui_x();
    var my = mouse_gui_y();
    var ops = escolhas_validas(linha);
    var n = array_length(ops);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

        for (var i = 0; i < n; i++) {
        var r = botao_rect(i, n);
        var hover = point_in_rectangle(mx, my, r.x1, r.y1, r.x2, r.y2);

        // sprite escalado para a largura do retângulo, mantendo a proporção
        var esc_b = (r.x2 - r.x1) / sprite_get_width(spr_botaoesco);

        // index 0 normal, index 1 com o mouse por cima
        draw_sprite_ext(spr_botaoesco, hover ? 1 : 0,
                        r.x1 + sprite_get_xoffset(spr_botaoesco) * esc_b,
                        r.y1 + sprite_get_yoffset(spr_botaoesco) * esc_b,
                        esc_b, esc_b, 0,
                        hover ? c_ltgray : c_white, 1);

        draw_set_color(c_white);
        draw_text((r.x1 + r.x2) / 2 + 45 * esc_b, (r.y1 + r.y2) / 2,
                  string(i + 1) + ". " + t(ops[i].texto));
    }
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

// =====================================================
//  QUICK TIME EVENT
// =====================================================
if (variable_struct_exists(linha, "qte")) {

    var qgw = display_get_gui_width();
    var qgh = display_get_gui_height();

    var prog  = clamp(qte_toques / linha.toques, 0, 1);
    var lim   = linha.tempo * game_get_speed(gamespeed_fps);
    var resta = clamp(1 - qte_timer / lim, 0, 1);
	
	    // ---------- CENA: tela preta + imagens que surgem a cada clique ----------
    if (variable_struct_exists(linha, "qte_imagens")) {

        // tela preta cobrindo cena, personagem e caixa de diálogo
        draw_set_alpha(1);
        draw_set_color(c_black);
        draw_rectangle(0, 0, qgw, qgh, false);
        draw_set_color(c_white);

        var q_n = array_length(linha.qte_imagens);

        for (var qi = 0; qi < q_n; qi++) {
            var q_spr = linha.qte_imagens[qi];

            // cada imagem começa a aparecer em um ponto do progresso e entra com fade
            var q_ini = (qi / q_n) * 0.8;
            var q_a   = clamp((prog - q_ini) / 0.15, 0, 1);
            if (q_a <= 0) continue;

            // mantém a proporção, encaixando na altura da tela (sobram faixas pretas nos lados)
            var q_esc = qgh / sprite_get_height(q_spr);
            var q_w   = sprite_get_width(q_spr) * q_esc;

            // pequeno tremor a cada clique
            var q_x = qgw / 2 - q_w / 2 + random_range(-1, 1) * qte_punch * 6;
            var q_y = random_range(-1, 1) * qte_punch * 6;

            draw_sprite_ext(q_spr, 0, q_x, q_y, q_esc, q_esc, 0, c_white, q_a);
        }
    }

    draw_set_alpha(1);
    draw_set_color(c_white);

    // ---------- AVISO piscando e tremendo ----------
    var aw   = qgw * 0.20;
    var aesc = aw / sprite_get_width(spr_qte_alerta);
    var ax   = qgw / 2 - aw / 2 + random_range(-3, 3);
    var ay   = qgh * 0.18 + random_range(-3, 3);
    var apisca = 0.65 + 0.35 * sin(current_time / 90);
    draw_sprite_ext(spr_qte_alerta, 0, ax, ay, aesc, aesc, 0, c_white, apisca);

    // ---------- JANELA system message (pula a cada clique) ----------
    var mw    = qgw * 0.62;
    var mbase = mw / sprite_get_width(spr_qte_mensagem);
    var mesc  = mbase * (1 + 0.04 * qte_punch);
    var mww   = sprite_get_width(spr_qte_mensagem)  * mesc;
    var mhh   = sprite_get_height(spr_qte_mensagem) * mesc;
    var mx0   = qgw / 2 - mww / 2;
    var my0   = qgh * 0.62 - (mhh - sprite_get_height(spr_qte_mensagem) * mbase) / 2;

    draw_sprite_ext(spr_qte_mensagem, 0, mx0, my0, mesc, mesc, 0, c_white, 1);

    // ---------- BARRA dentro do campo branco da janela ----------
    var tx1 = mx0 + mww * 0.211;
    var tx2 = mx0 + mww * 0.950;
    var ty1 = my0 + mhh * 0.392;
    var ty2 = my0 + mhh * 0.872;

    var pad = 8 * mesc / mbase;
    var qbx = tx1 + pad;
    var qby = ty1 + pad;
    var bsx = ((tx2 - tx1) - pad * 2) / sprite_get_width(spr_qte_barra);
    var bsy = ((ty2 - ty1) - pad * 2) / sprite_get_height(spr_qte_barra);

    // barra vazia (escurecida)
    draw_sprite_ext(spr_qte_barra, 0, qbx, qby, bsx, bsy, 0, c_dkgray, 0.6);

    // parte cheia: só a fatia da esquerda
    if (prog > 0) {
        draw_sprite_part_ext(spr_qte_barra, 0, 0, 0,
                             sprite_get_width(spr_qte_barra) * prog, sprite_get_height(spr_qte_barra),
                             qbx, qby, bsx, bsy, c_white, 1);
    }

    // tempo restante: linha fina vermelha embaixo da janela
    draw_set_color(c_red);
    draw_rectangle(mx0, my0 + mhh + 8, mx0 + mww * resta, my0 + mhh + 14, false);

    draw_set_color(c_white);
}

// =====================================================
//  BATALHA
// =====================================================
if (variable_struct_exists(linha, "batalha") && bat_ativa) {

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);

    var lados = variable_struct_exists(linha, "dado") ? linha.dado : 6;

// ---------- vida do jogador (moldura + barra de dentro) ----------
var hx = 40;
var hy = 30;

// largura que a moldura deve ter na tela (em pixels, de 1366x768)
var larg_moldura = 380;
var esc_m = larg_moldura / sprite_get_width(spr_vida_jog_moldura);

// ajuste da barra de dentro (mexa só nestes 4 números)
var barra_off_x  = 0;        // desloca a barra p/ direita (+) ou esquerda (-)
var barra_off_y  = 0;        // desloca p/ baixo (+) ou cima (-)
var barra_larg_x = 1.08;
var barra_alt_y  = 1;        // altura (1 = normal)

var fr_vida = clamp(vida_j_vis / bat.vida_j_max, 0, 1);

var bw = sprite_get_width(spr_vida_jog_barra);
var bh = sprite_get_height(spr_vida_jog_barra);
var hb_h = sprite_get_height(spr_vida_jog_moldura) * esc_m;   // altura da moldura

// 1) barra de dentro (por baixo da moldura)
draw_sprite_part_ext(spr_vida_jog_barra, 0,
    0, 0, bw * fr_vida, bh,
    hx + barra_off_x, hy + barra_off_y,
    esc_m * barra_larg_x, esc_m * barra_alt_y,
    c_white, 1);

// 2) moldura por cima
draw_sprite_ext(spr_vida_jog_moldura, 0, hx, hy, esc_m, esc_m, 0, c_white, 1);

// 3) status embaixo da moldura
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

var hb_baixo = hy + hb_h + 8;

if (bat.sangra_turnos > 0) {
    draw_set_color(c_red);
    draw_sprite(spr_debuffveneno_1, 1, hx, hb_baixo);
    draw_text(hx + 90, hb_baixo - 2, tf("hud_sangrando", [bat.sangra_turnos]));
    draw_set_color(c_white);
    hb_baixo += 30;
}
if (bat.guarda) {
    draw_set_color(c_aqua);
    draw_text(hx, hb_baixo, t("hud_guarda"));
    draw_set_color(c_white);
}

    // ---------- barra de vida em V embaixo do inimigo ----------
    var sw = sprite_get_width(spr_vida_cheia);
    var sh = sprite_get_height(spr_vida_cheia);
    var vb_esc = vbar_larg / sw;
    var vb_x = npc_x - (sw * vb_esc) / 2 - 18;
    var vb_y = npc_y + vbar_dy - 50;

    var pct = clamp(bat.vida_i_vis / bat.vida_i_max, 0, 1);

    draw_sprite_part_ext(spr_vida_fundo, 0, 0, 0, sw, sh,
                         vb_x, vb_y, vb_esc, vb_esc, c_white, 1);

    if (pct > 0) {

        var pvx = sw * vbar_pivo_x;
        var pvy = sh * vbar_pivo_y;
        var ang_ini = point_direction(pvx, pvy, 0, 0) - vbar_margem;
        var ang_fim = point_direction(pvx, pvy, sw, 0) + vbar_margem;
        var varredura = ang_fim - ang_ini;
        if (varredura <= 0) varredura += 360;

        // a superfície não pode herdar tremor/zoom
        var m_s = matrix_get(matrix_world);
        matrix_set(matrix_world, matrix_build_identity());

        if (!surface_exists(surf_vida)) surf_vida = surface_create(sw, sh);

        surface_set_target(surf_vida);
        draw_clear_alpha(c_black, 0);
        draw_sprite(spr_vida_cheia, 0,
                    sprite_get_xoffset(spr_vida_cheia),
                    sprite_get_yoffset(spr_vida_cheia));

        if (pct < 0.997) {
            var a0 = ang_ini + pct * varredura;
            var a1 = ang_ini + varredura + 3;
            var raio = sqrt(sw * sw + sh * sh) * 1.2;
            var passos = max(2, ceil((a1 - a0) / 6));

            gpu_set_blendmode_ext(bm_zero, bm_inv_src_alpha);
            draw_primitive_begin(pr_trianglefan);
            draw_vertex_color(pvx, pvy, c_white, 1);
            for (var k = 0; k <= passos; k++) {
                var a = lerp(a0, a1, k / passos);
                draw_vertex_color(pvx + lengthdir_x(raio, a),
                                  pvy + lengthdir_y(raio, a), c_white, 1);
            }
            draw_primitive_end();
            gpu_set_blendmode(bm_normal);
        }

        surface_reset_target();
        matrix_set(matrix_world, m_s);

        draw_surface_ext(surf_vida, vb_x, vb_y, vb_esc, vb_esc, 0, c_white, 1);
    }

    // vida do inimigo em números, embaixo do V
    draw_set_halign(fa_center);
    draw_text(npc_x - 18, vb_y + sh * vb_esc + 6, string(bat.vida_i) + " / " + string(bat.vida_i_max));
    draw_set_halign(fa_left);

    // ---------- mensagem na caixa de diálogo ----------
    draw_set_color(c_white);
    texto_na_caixa(bat.msg, 9999, caixa_x + 30, caixa_y + txt_dy + 15, txt_w, txt_h);

    // ---------- dados sobre a cabeça de cada um ----------
    if (bat.dado_mostra) {
        var spr_dj = (jog_anim == "ataque") ? spr_jog_ataque
                   : ((jog_anim == "defesa") ? spr_jog_defesa : spr_jog_idle);

        // dado do jogador: sobre a cabeça do Cole
        var topo_jog = npc_y - sprite_get_yoffset(spr_dj) * escala_jogador;
        desenha_dado(jog_x, topo_jog - 70, 120, bat.dado_j_vis, !bat.dados_final);

        // dado do inimigo: sobre a cabeça do inimigo
        var topo_inimigo = npc_y - sprite_get_yoffset(cena_sprite) * escala;
        desenha_dado(npc_x, topo_inimigo - 70, 120, bat.dado_i_vis, !bat.dados_final);
    }

    // ---------- botões: ações (sua vez) ou reações (perdeu o duelo) ----------
    if (bat.estado == "escolha" || bat.estado == "reacao") {

        var mxb = mouse_gui_x();
        var myb = mouse_gui_y();
        var rotulos = [];

        if (bat.estado == "escolha") {
            for (var ia = 0; ia < array_length(linha.acoes); ia++) {
                array_push(rotulos, t(linha.acoes[ia].nome));
            }
            linha_na_caixa(t("dica_inimigo"), caixa_x + 30, caixa_y + 150, txt_w);
        } else {
            // mesma fórmula do Step (clamp(diff * 15, 15, 75))
            var ch_ins = 100 - clamp(bat.diff * 15, 15, 75);
            var ch_des = clamp(round(100 * (lados - bat.dado_i + 1) / lados), 0, 100);
            rotulos = [
                tf("reag_insistir", [ch_ins]),
                tf("reag_defender", [ceil(bat.dano_contra / 2)]),
                tf("reag_desviar",  [ch_des])
            ];
        }

        var nbt = array_length(rotulos);

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);

        for (var ib = 0; ib < nbt; ib++) {
            var rb = botao_rect_bat(ib, nbt);
            var hoverb = point_in_rectangle(mxb, myb, rb.x1, rb.y1, rb.x2, rb.y2);
            var esc = bat_btn_w / sprite_get_width(spr_botaoesco);

            draw_sprite_ext(spr_botaoesco, hoverb ? 1 : 0,
                            rb.x1 + sprite_get_xoffset(spr_botaoesco) * esc,
                            rb.y1 + sprite_get_yoffset(spr_botaoesco) * esc,
                            esc, esc, 0,
                            hoverb ? c_ltgray : c_white, 1);

            draw_set_color(c_white);
            draw_text((rb.x1 + rb.x2) / 2, (rb.y1 + rb.y2) / 2 + bat_txt_dy,
                      string(ib + 1) + ". " + rotulos[ib]);
        }

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }

    // ---------- aviso visual do parry ----------
    if (bat.estado == "parry_janela") {
        var restante = 100 * (1 - bat.timer / bat.janela);

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(c_red);
        draw_text_transformed(gw / 2, gh / 2 - 130, "!", 6, 6, 0);

        draw_healthbar(gw / 2 - 150, gh / 2 - 60, gw / 2 + 150, gh / 2 - 40,
                       restante, c_black, c_red, c_red, 0, true, true);

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_color(c_white);
    }

    // ---------- painel de informações do inimigo ----------
    draw_set_font(Font1_1);
    if (hud_anim > 0.01) {
        var ns = array_length(linha.habilidades);
        var hp_w = 560;
        var hp_h = 190 + ns * 54;
        var hp_x = gw - 40 - hp_w + (1 - hud_anim) * 60;
        var hp_y = 80;

        draw_sprite_stretched_ext(spr_uibatalha, 0, hp_x, hp_y, hp_w, hp_h, c_white, hud_anim);

        draw_set_alpha(hud_anim);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_color(c_white);

        draw_text(hp_x + 125, hp_y + 40, cena_nome);
        draw_text(hp_x + 110, hp_y + 80, tf("hud_saude", [bat.vida_i, bat.vida_i_max]));
        draw_text(hp_x + 110, hp_y + 112, t("hud_habilidades"));

        for (var f = 0; f < ns; f++) {
            var sk_h = linha.habilidades[f];
            var yy = hp_y + 142 + f * 54;

            draw_set_color(c_white);
            linha_na_caixa(tf("hud_skill", [t(sk_h.nome), sk_h.dano]), hp_x + 126, yy, hp_w - 170);

            if (variable_struct_exists(sk_h, "sangra")) {
                draw_set_color(c_red);
                linha_na_caixa(tf("hud_skill_sangra", [sk_h.sangra[0], sk_h.sangra[1]]),
                               hp_x + 126, yy + 24, hp_w - 170);
            }
        }

        draw_set_color(c_ltgray);
        linha_na_caixa(t("hud_fechar"), hp_x + 110, hp_y + hp_h - 55, hp_w - 150);

        draw_set_alpha(1);
        draw_set_color(c_white);
    }
    draw_set_font(Font1);

    // ---------- vitória e dica para continuar ----------
    if (bat.estado == "resultado" || bat.estado == "fim") {
        if (bat.vida_i <= 0) {
            vic_alp = min(vic_alp + 0.1, 1);
            draw_sprite_ext(spr_uivitoria, 1, gw / 2, gh / 2, 1, 1, vic_rot, c_white, vic_alp);
        }
        draw_set_color(c_ltgray);
        linha_na_caixa(t("continuar"), caixa_x + 30, caixa_y + 150, txt_w);
    }

    draw_set_color(c_white);
}

// =====================================================
//  FIM DA CENA: a partir daqui nada recebe zoom nem tremor
// =====================================================
draw_set_color(c_white);
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
matrix_set(matrix_world, matrix_build_identity());

// =====================================================
//  PROPAGANDA: vídeo dentro da TV
// =====================================================
var lin_p = global.roteiro[min(indice, array_length(global.roteiro) - 1)];

if (variable_struct_exists(lin_p, "cartela") && variable_struct_exists(lin_p, "video")) {

    // fundo preto atrás de tudo
    draw_set_color(c_black);
    draw_rectangle(0, 0, gw, gh, false);
    draw_set_color(c_white);

    // área da tela da TV, convertida da referência 1366x768
    var pex = gw / tv_ref_w;
    var pey = gh / tv_ref_h;
    var ptx = tv_tela_x * pex;
    var pty = tv_tela_y * pey;
    var ptw = tv_tela_w * pex;
    var pth = tv_tela_h * pey;

    // vídeo ESTICADO dentro do buraco, nunca em tela cheia
    if (video_aberto) {
        var vd = video_draw();
        if (vd[0] == 0) {
            draw_surface_stretched(vd[1], ptx, pty, ptw, pth);
        }
    }

    // moldura da TV por cima (o centro dela é transparente)
    if (variable_struct_exists(lin_p, "moldura")) {
        draw_sprite_stretched(lin_p.moldura, 0, 0, 0, gw, gh);
    }
}
// =====================================================
//  CARTELA DE TEXTO (aviso sobre tela preta)
// =====================================================
if (variable_struct_exists(lin_p, "cartela") && is_string(lin_p.cartela)) {

    var ct_dur = lin_p.tempo * game_get_speed(gamespeed_fps);
    // o texto entra e sai com fade (30 frames cada)
    var ct_a = min(clamp(cartela_tempo / 30, 0, 1), clamp((ct_dur - cartela_tempo) / 30, 0, 1));

    draw_set_alpha(1);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gw, gh, false);

    draw_set_alpha(ct_a);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text_ext(gw / 2, gh / 2, t(lin_p.cartela), 40, gw * 0.7);

    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
// ---------- fade-in: cortina preta que vai sumindo ----------
if (fade_alpha > 0) {
    draw_set_alpha(fade_alpha);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gw, gh, false);
    draw_set_alpha(1);
    draw_set_color(c_white);
}

// =====================================================
//  MENU DE OPÇÕES (pausa), com a câmera que segue o mouse
// =====================================================
if (pausado) {
    var pgw = display_get_gui_width();
    var pgh = display_get_gui_height();
    var pcx = pgw / 2;
    var pcy = pgh / 2;

    // avisa o scr_ui da transformação (para converter o mouse)
    global.ui_zoom = cam_zoom;
    global.ui_dx   = cam_x;
    global.ui_dy   = cam_y;

    var pm = matrix_multiply(
                 matrix_multiply(matrix_build(-pcx, -pcy, 0, 0, 0, 0, 1, 1, 1),
                                 matrix_build(0, 0, 0, 0, 0, 0, cam_zoom, cam_zoom, 1)),
                 matrix_build(pcx + cam_x, pcy + cam_y, 0, 0, 0, 0, 1, 1, 1));
    matrix_set(matrix_world, pm);

    var sair_pausa = ui_opcoes();

    // volta tudo ao normal
    matrix_set(matrix_world, matrix_build_identity());
    global.ui_zoom = 1;
    global.ui_dx   = 0;
    global.ui_dy   = 0;

    if (sair_pausa) pausado = false;
}