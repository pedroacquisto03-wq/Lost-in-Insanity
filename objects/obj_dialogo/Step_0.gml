// =====================================================
//  PAUSA: a dublagem e o vídeo pausam e retomam junto com o jogo
// =====================================================
if (pausado != pausado_ant) {
    pausado_ant = pausado;

    if (video_aberto) {
        if (pausado) video_pause();
        else video_resume();
    }
    if (voz_id != -1) {
        if (pausado) audio_pause_sound(voz_id);
        else audio_resume_sound(voz_id);
    }
}

if (fim) exit;

if (keyboard_check_pressed(vk_f1)) debug_caixa = !debug_caixa;   // F1 mostra as áreas de texto

// ESC: fecha o painel do inimigo, ou pausa / despausa o jogo
if (keyboard_check_pressed(vk_escape)) {
    if (pausado) {
        pausado = false;
    } else if (hud_inimigo) {
        hud_inimigo = false;      // o ESC fecha primeiro o painel do inimigo
    } else {
        pausado = true;
		cam_x = 0;
		cam_y = 0;
        // para os efeitos de impacto, que ficariam tremendo durante a pausa
        tremor = 0;
        piscar = 0;
        tela_tremor = 0;
        tremor_j = 0;
        slash_ativo = false;
    }
}
if (pausado) {
    var pgw = display_get_gui_width();
    var pgh = display_get_gui_height();

    // mouse de -1 a 1; quase nada no centro, forte perto das bordas
    var pnx = clamp((mouse_gui_x() / pgw - 0.5) * 2, -1, 1);
    var pny = clamp((mouse_gui_y() / pgh - 0.5) * 2, -1, 1);
    pnx = sign(pnx) * power(abs(pnx), 2);
    pny = sign(pny) * power(abs(pny), 2);

    cam_x = lerp(cam_x, -pnx * pgw * (cam_zoom - 1) / 2, cam_suav);
    cam_y = lerp(cam_y, -pny * pgh * (cam_zoom - 1) / 2, cam_suav);

    exit;   // o jogo fica congelado enquanto estiver pausado
}

// fade-in da tela e dos sons ao começar o jogo
if (fade_ativo) {
    fade_tempo++;
    fade_alpha = 1 - clamp(fade_tempo / fade_dur, 0, 1);
    audio_master_gain(global.volume * (1 - fade_alpha));   // sons sobem junto com a tela

    if (fade_tempo >= fade_dur) {
        fade_ativo = false;
        fade_alpha = 0;
        audio_master_gain(global.volume);                  // volume normal do menu de opções
    }
}

// fim do roteiro: volta ao menu inicial
if (indice >= array_length(global.roteiro)) {
    indice = array_length(global.roteiro) - 1;
    fim = true;
    room_goto(rm_menu);
    exit;
}

var linha = global.roteiro[indice];

// =====================================================
//  O QUE APARECE NA TELA
//  (cena_texto guarda a CHAVE da tradução; o Draw GUI traduz com t())
// =====================================================
if (variable_struct_exists(linha, "fundo"))  cena_fundo  = linha.fundo;
if (variable_struct_exists(linha, "sprite")) cena_sprite = linha.sprite;
if (variable_struct_exists(linha, "nome")) {
    cena_nome_chave = linha.nome;     // chave original, ex.: "Cole"
    cena_nome = t(linha.nome);        // nome já traduzido, usado na tela e na batalha
}
if (variable_struct_exists(linha, "texto"))  cena_texto  = linha.texto;
if (variable_struct_exists(linha, "prop"))        cena_prop   = linha.prop;
if (variable_struct_exists(linha, "prop_quadro")) prop_quadro = linha.prop_quadro;
if (variable_struct_exists(linha, "prop_vibra"))  prop_vibra  = linha.prop_vibra;
if (variable_struct_exists(linha, "tv")) cena_tv = linha.tv;
if (variable_struct_exists(linha, "altar")) cena_altar = linha.altar;

// =====================================================
//  AO ENTRAR EM UMA LINHA NOVA (executa uma vez)
// =====================================================
if (indice != ultimo_indice) {
    ultimo_indice = indice;

    // para a dublagem da fala anterior, se ainda estiver tocando
    if (voz_id != -1) {
        audio_stop_sound(voz_id);
        voz_id = -1;
    }

    // dublagem: o mesmo áudio toca em qualquer idioma
    if (variable_struct_exists(linha, "voz")) {
        voz_id = audio_play_sound(linha.voz, 10, false);
    }

    // som e tremor de tela
    if (variable_struct_exists(linha, "som")) {
        var snd = asset_get_index(linha.som);
        if (audio_exists(snd)) audio_play_sound(snd, 1, false);
    }
    if (variable_struct_exists(linha, "tremor")) tela_tremor = linha.tremor;

    // vulto (fantasma) que atravessa a tela
    if (variable_struct_exists(linha, "vulto")) {
        vulto_spr = linha.vulto;
        vulto_dir = variable_struct_exists(linha, "vulto_dir") ? linha.vulto_dir : 1;
        var vulto_seg = variable_struct_exists(linha, "vulto_seg") ? linha.vulto_seg : 5;
        vulto_dur = vulto_seg * game_get_speed(gamespeed_fps);
        vulto_tempo = 0;
        vulto_ativo = true;
    }

    // personagem saindo de cena andando
    if (variable_struct_exists(linha, "sai")) {
        sai_ativo = true;
        sai_tempo = 0;
        sai_dir = variable_struct_exists(linha, "sai_dir")
                ? linha.sai_dir
                : ((npc_x > display_get_gui_width() / 2) ? 1 : -1);
        sai_vel = variable_struct_exists(linha, "sai_vel") ? linha.sai_vel : 3;
    } else if (variable_struct_exists(linha, "sprite") && sai_ativo) {
        // entrou outro personagem antes de ela terminar de sair: cancela
        sai_ativo = false;
        npc_x = npc_x_normal;
        sai_bob = 0;
        sai_ang = 0;
        sai_tosse = 0;
    }

    // música de fundo (continua até outra linha trocar; noone = silêncio)
    if (variable_struct_exists(linha, "musica")) {
        if (musica_id != -1) {
            audio_stop_sound(musica_id);
            musica_id = -1;
        }
        if (linha.musica != noone) {
            musica_id = audio_play_sound(linha.musica, 1, true);
            audio_sound_gain(musica_id, 0, 0);
            audio_sound_gain(musica_id, musica_vol, 1500);   // entra com fade de 1,5 s
        }
    }

    cartela_tempo = 0;   // reinicia o tempo da cartela
}

// =====================================================
//  EFEITOS DO PERSONAGEM (posição, escala, cor)
// =====================================================
var respondendo = variable_struct_exists(linha, "escolhas");
var em_batalha  = variable_struct_exists(linha, "batalha");

if (!em_batalha) hud_inimigo = false;
hud_anim = lerp(hud_anim, hud_inimigo ? 1 : 0, 0.2);
ui_off_x = lerp(ui_off_x, em_batalha ? 280 : 0, 0.1);

// escala menor durante a batalha (o lerp de `escala` faz a transição suave)
escala_base = em_batalha ? escala_batalha : escala_normal;

// posição X
var alvo_x = em_batalha ? (display_get_gui_width() / 2 + 450) : npc_x_normal;
if (!sai_ativo) npc_x = lerp(npc_x, alvo_x, 0.1);

// posição Y: base da tela normalmente, meio da tela durante a batalha
var gh_s = display_get_gui_height() + 80;
if (npc_y < 0) npc_y = gh_s;   // inicializa na primeira vez

var alvo_y = gh_s;
if (em_batalha && cena_sprite != noone) {
    alvo_y = gh_s / 2 + sprite_get_height(cena_sprite) * escala_batalha / 2 - 75;
}
npc_y = lerp(npc_y, alvo_y, 0.1);

// personagem saindo de cena andando
if (sai_ativo && cena_sprite != noone) {
    sai_tempo++;
    npc_x += sai_dir * sai_vel;                                      // anda em velocidade constante

    sai_bob   = -abs(sin(sai_tempo * 0.22)) * 10;                    // passinhos
    sai_ang   = sin(sai_tempo * 0.22) * 3;                           // balança de lado a lado
    sai_tosse = ((sai_tempo mod 55) < 8) ? random_range(-3, 3) : 0;  // tosse de vez em quando

    // saiu totalmente da tela?
    var borda_e = npc_x - sprite_get_xoffset(cena_sprite) * escala;
    var borda_d = borda_e + sprite_get_width(cena_sprite) * escala;
    var saiu = (sai_dir > 0) ? (borda_e > display_get_gui_width()) : (borda_d < 0);

    if (saiu) {
        sai_ativo = false;
        cena_sprite = noone;       // remove o personagem
        npc_x = npc_x_normal;      // prepara a posição para o próximo
        sai_bob = 0;
        sai_ang = 0;
        sai_tosse = 0;
    }
} else if (sai_ativo) {
    sai_ativo = false;
}

if (tela_tremor > 0) tela_tremor--;
if (tremor_j > 0) tremor_j--;

escala    = lerp(escala,    respondendo ? escala_base * 0.9 : escala_base, 0.15);
tom_cinza = lerp(tom_cinza, respondendo ? 1 : 0, 0.15);

// =====================================================
//  CARTELA (propaganda): bloco independente, abre e fecha sozinho
// =====================================================
if (variable_struct_exists(linha, "cartela") && !fade_ativo) {

    falando = false;
    anim_index = 3;
    cartela_tempo++;

    // abre o vídeo no primeiro quadro
    if (variable_struct_exists(linha, "video") && cartela_tempo == 1) {
        video_terminou = false;
        video_open(linha.video);
        video_enable_loop(false);
        video_set_volume(global.volume);
        video_aberto = true;
    }

    var cartela_dur = linha.tempo * game_get_speed(gamespeed_fps);
    var pode_pular  = variable_struct_exists(linha, "pular") ? linha.pular : true;
    var pulou = pode_pular && cartela_tempo > 20
                && (mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_space));

    if (video_terminou || cartela_tempo >= cartela_dur || pulou) {
        if (video_aberto) {
            video_close();
            video_aberto = false;
        }
        video_terminou = false;

        if (variable_struct_exists(linha, "proximo")) indice = linha.proximo;
        else indice++;
        texto_visivel = 0;
    }

    exit;   // enquanto a propaganda toca, o resto do Step não roda
}

// =====================================================
//  FALA
// =====================================================
if (fade_ativo) {
    // espera o fade-in terminar antes de mostrar o texto
    falando = false;
    texto_visivel = 0;
    anim_index = 3;

} else if (variable_struct_exists(linha, "texto")) {

    var total = string_length(t(linha.texto));
    var digitando = (texto_visivel < total);

    // só o NPC anima enquanto fala; quando é o Cole falando, o NPC fica parado
    falando = digitando && (cena_nome_chave != "Cole") && (cena_nome_chave != "");

    if (digitando) {
        texto_visivel = min(texto_visivel + velocidade, total);
        anim_index = falando ? 5 : 3;
    } else {
        anim_index = 3;
    }

    if (mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_space)) {
        if (digitando) {
            texto_visivel = total; // completa o texto
        } else {
            // marca da história (ex.: a passiva da Guia)
            if (variable_struct_exists(linha, "marca")) global.flags[$ linha.marca] = true;

            if (variable_struct_exists(linha, "proximo")) indice = linha.proximo;
            else indice++;
            texto_visivel = 0;
            anim_index = 3;
        }
    }

// =====================================================
//  ESCOLHAS DE DIÁLOGO
// =====================================================
} else if (variable_struct_exists(linha, "escolhas")) {

    falando = false;
    anim_index = 1;

    var ops = escolhas_validas(linha);
    var n = array_length(ops);

    if (n == 0) {
        // todas as opções já foram escolhidas: a história segue
        indice = linha.saida;
        texto_visivel = 0;
    } else {
        var mx = mouse_gui_x();
        var my = mouse_gui_y();

        for (var i = 0; i < n; i++) {
            var r = botao_rect(i, n);
            var clicou = mouse_check_button_pressed(mb_left)
                         && point_in_rectangle(mx, my, r.x1, r.y1, r.x2, r.y2);
            var tecla = keyboard_check_pressed(ord("1") + i);

            if (clicou || tecla) {
                if (variable_struct_exists(ops[i], "marca")) global.flags[$ ops[i].marca] = true;
                indice = ops[i].ir_para;
                texto_visivel = 0;
                break;
            }
        }
    }

// =====================================================
//  QUICK TIME EVENT
// =====================================================
} else if (variable_struct_exists(linha, "qte")) {

    falando = false;
    anim_index = 1;

    qte_timer++;
       qte_timer++;
    if (mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_space)) {
        qte_toques++;
        tela_tremor = max(tela_tremor, 8);
        qte_punch = 1;                          
    }
    qte_punch = lerp(qte_punch, 0, 0.2);       

    var qte_limite = linha.tempo * game_get_speed(gamespeed_fps);

    if (qte_toques >= linha.toques || qte_timer >= qte_limite) {
        global.flags.qte_ok = (qte_toques >= linha.toques);   // guarda se deu certo
        qte_timer = 0;
        qte_toques = 0;
        indice = linha.proximo;
        texto_visivel = 0;
    }

// =====================================================
//  BATALHA
// =====================================================
} else if (variable_struct_exists(linha, "batalha")) {

    falando = false;
    anim_index = 0;

    var lados = variable_struct_exists(linha, "dado") ? linha.dado : 6;
    var dpp        = variable_struct_exists(linha, "dano_por_ponto") ? linha.dano_por_ponto : 1;
    var vel_jogo   = game_get_speed(gamespeed_fps);
    var impossivel = variable_struct_exists(linha, "impossivel") && linha.impossivel;

    // prepara a batalha na primeira vez que chega nesta linha
    if (!bat_ativa) {
		vida_j_vis = linha.vida_jogador;
        bat_ativa = true;
        vic_alp = 0;
        hud_inimigo = false;
        bat = {
            vida_i: linha.vida_inimigo,  vida_i_max: linha.vida_inimigo,
            vida_j: linha.vida_jogador,  vida_j_max: linha.vida_jogador,
            vida_i_vis: linha.vida_inimigo,

            vez: "jogador",
            estado: "escolha",
            msg: t("sua_vez"),
            timer: 0,
            turno: 0,            // rodadas completas
            guarda: false,       // em guarda (próximo golpe causa metade do dano)

            acao: 0,
            dado_j: 0,  dado_i: 0,
            dado_j_vis: 1,  dado_i_vis: 1,
            dado_mostra: false,
            dados_final: false,
            diff: 0,
            dano_contra: 0,

            skill: 0,
            parry_res: "",
            parry_espera: 0,
            janela: 0,

            sangra_dano: 0,
            sangra_turnos: 0
        };
		if (variable_struct_exists(linha, "sprite_jogador")) spr_jog_idle = linha.sprite_jogador;
jog_toca("idle");
    }

    bat.vida_i_vis = lerp(bat.vida_i_vis, bat.vida_i, 0.08);
    if (abs(bat.vida_i - bat.vida_i_vis) < 0.1) bat.vida_i_vis = bat.vida_i;
	vida_j_vis = lerp(vida_j_vis, bat.vida_j, 0.08);
	if (abs(bat.vida_j - vida_j_vis) < 0.1) vida_j_vis = bat.vida_j;

    var avancar = mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_space);

    switch (bat.estado) {

        // ---------- escolhe a ação ----------
        case "escolha":
            var mxb = mouse_gui_x();
            var myb = mouse_gui_y();

            // clique no inimigo abre ou fecha o painel de informações
            if (mouse_check_button_pressed(mb_left) && cena_sprite != noone) {
                var ex1 = npc_x - sprite_get_xoffset(cena_sprite) * escala;
                var ey1 = npc_y - sprite_get_yoffset(cena_sprite) * escala;
                var ex2 = ex1 + sprite_get_width(cena_sprite) * escala;
                var ey2 = ey1 + sprite_get_height(cena_sprite) * escala;

                if (point_in_rectangle(mxb, myb, ex1, ey1, ex2, ey2)) hud_inimigo = !hud_inimigo;
            }
            if (keyboard_check_pressed(vk_escape)) hud_inimigo = false;

            var nac = array_length(linha.acoes);
            for (var ib = 0; ib < nac; ib++) {
                var rb = botao_rect_bat(ib, nac);
                var cliqueb = mouse_check_button_pressed(mb_left)
                              && point_in_rectangle(mxb, myb, rb.x1, rb.y1, rb.x2, rb.y2);

                if (cliqueb || keyboard_check_pressed(ord("1") + ib)) {
                    hud_inimigo = false;
                    bat.acao = ib;
                    var ac_esc = linha.acoes[ib];

                    if (variable_struct_exists(ac_esc, "tipo") && ac_esc.tipo == "defender") {
                        // DEFENDER: sem duelo; o próximo golpe do inimigo causa metade do dano
                        bat.guarda = true;
						jog_toca("defesa");
                        bat.msg = t("guarda_msg");
                        bat.estado = "resultado";
                    } else {
                        bat.dado_mostra = true;
                        bat.dados_final = false;
                        bat.estado = "rolando";
                        bat.timer = 0;
                        bat.msg = t("rolando");
                    }
                    break;
                }
            }
        break;

        // ---------- os dois rolam o dado ----------
        case "rolando":
            bat.timer++;
            if (bat.timer mod 3 == 0) {
                bat.dado_j_vis = irandom_range(1, lados);
                bat.dado_i_vis = irandom_range(1, lados);
            }

            if (bat.timer >= 45) {
                bat.dado_j = irandom_range(1, lados);
                bat.dado_i = irandom_range(1, lados);
                bat.dado_j_vis = bat.dado_j;
                bat.dado_i_vis = bat.dado_i;
                bat.dados_final = true;
                bat.diff = bat.dado_i - bat.dado_j;

                var ac = linha.acoes[bat.acao];

                if (bat.dado_j > bat.dado_i) {
                    var dano_j = irandom_range(ac.dano[0], ac.dano[1]);
                    bat.vida_i = max(0, bat.vida_i - dano_j);
                    bat.msg = tf("duelo_ganhou", [bat.dado_j, bat.dado_i, dano_j, cena_nome]);
					jog_toca("ataque");
                    fx_dano_inimigo(dano_j >= ac.dano[1]);
                    bat.estado = "resultado";
                } else {
                    bat.dano_contra = ceil(max(1, bat.diff) * dpp);
                    bat.msg = tf("duelo_perdeu", [bat.dado_j, bat.dado_i, bat.dano_contra, cena_nome]);
                    bat.estado = "reacao";
                }
            }
        break;

        // ---------- perdeu o duelo: insistir, defender ou desviar ----------
        case "reacao":
            var mxr = mouse_gui_x();
            var myr = mouse_gui_y();

            for (var ir = 0; ir < 3; ir++) {
                var rr = botao_rect_bat(ir, 3);
                var cliquer = mouse_check_button_pressed(mb_left)
                              && point_in_rectangle(mxr, myr, rr.x1, rr.y1, rr.x2, rr.y2);

                if (cliquer || keyboard_check_pressed(ord("1") + ir)) {
                    var ac2 = linha.acoes[bat.acao];

                    if (ir == 0) {
						inim_dash();
					  jog_toca("ataque");
                      var chance_erro = clamp(bat.diff * 15, 15, 75);   // diff 1 = 15%, diff 5 = 75%

                        if (irandom(99) < chance_erro) {
							inim_dash();
                            bat.vida_j = max(0, bat.vida_j - bat.dano_contra);
                            bat.msg = tf("insistir_errou", [chance_erro, bat.dano_contra]);
                            fx_dano_jogador(false);
                        } else {
                            var dano_ins = irandom_range(ac2.dano[0], ac2.dano[1]);
                            bat.vida_i = max(0, bat.vida_i - dano_ins);
                            bat.msg = tf("insistir_acertou", [dano_ins]);
                            fx_dano_inimigo(dano_ins >= ac2.dano[1]);
                        }
                        bat.estado = "resultado";

                    } else if (ir == 1) {
						jog_toca("defesa");
                        var dano_def = ceil(bat.dano_contra / 2);
                        bat.vida_j = max(0, bat.vida_j - dano_def);
                        bat.msg = tf("defender_msg", [dano_def]);
                        fx_dano_jogador(false);
                        bat.estado = "resultado";

                    } else {
                        bat.estado = "desvio";
                        bat.timer = 0;
                        bat.dados_final = false;
                        bat.msg = t("desviar_rolando");
                    }
                    break;
                }
            }
        break;

        // ---------- desvio: novo dado ----------
        case "desvio":
		
            bat.timer++;
            if (bat.timer mod 3 == 0) bat.dado_j_vis = irandom_range(1, lados);

            if (bat.timer >= 40) {
				inim_dash();
                bat.dado_j = irandom_range(1, lados);
                bat.dado_j_vis = bat.dado_j;
                bat.dados_final = true;

                if (bat.dado_j >= bat.dado_i) {
					jog_toca("defesa");
                    bat.msg = tf("desvio_ok", [bat.dado_j, bat.dado_i]);
                } else {
                    bat.vida_j = max(0, bat.vida_j - bat.dano_contra);
                    bat.msg = tf("desvio_falhou", [bat.dado_j, bat.dado_i, bat.dano_contra]);
                    fx_dano_jogador(false);
                }
                bat.estado = "resultado";
            }
        break;

        // ---------- lê o resultado e passa a vez ----------
        case "resultado":
            if (avancar) {
                bat.dado_mostra = false;
                bat.dados_final = false;

                if (bat.vida_i <= 0) {
                    bat.estado = "fim";
                    bat.msg = t("venceu");

                } else if (bat.vida_j <= 0) {
                    bat.estado = "fim";
                    bat.msg = t("perdeu");

                } else if (bat.vez == "jogador") {
                    // vez do inimigo
                    bat.vez = "inimigo";
                    bat.skill = irandom(array_length(linha.habilidades) - 1);
                    var sk_prox = linha.habilidades[bat.skill];

                    bat.timer = 0;
                    bat.parry_espera = irandom_range(round(linha.espera[0] * vel_jogo),
                                                     round(linha.espera[1] * vel_jogo));
                    bat.janela = round(linha.janela_parry * vel_jogo);
                    bat.estado = "parry_espera";
                    bat.msg = tf("inimigo_prepara", [cena_nome, t(sk_prox.nome)]);

                } else {
                    // fim da rodada
                    bat.turno++;

                    if (impossivel && variable_struct_exists(linha, "turnos_max")
                        && bat.turno >= linha.turnos_max) {
                        // batalha impossível: acaba depois de alguns turnos
                        bat.vez = "jogador";
                        bat.estado = "fim";
                        bat.msg = t("batalha_impossivel");
                    } else {
                        // vez do jogador (aplica o sangramento, se houver)
                        bat.vez = "jogador";
                        bat.estado = "escolha";
                        bat.msg = t("sua_vez");

                        if (bat.sangra_turnos > 0) {
                            bat.vida_j = max(0, bat.vida_j - bat.sangra_dano);
                            bat.sangra_turnos--;
                            fx_dano_jogador(false);
                            bat.msg = tf("sangrou", [bat.sangra_dano]) + " " + t("sua_vez");

                            if (bat.vida_j <= 0) {
                                bat.estado = "fim";
                                bat.msg = t("perdeu");
                            }
                        }
                    }
                }
            }
        break;
        // ---------- inimigo prepara o ataque: não aperte ainda ----------
        case "parry_espera":
            bat.timer++;

            if (avancar && bat.timer > 15) {
                bat.parry_res = "cedo";
            } else if (bat.timer >= bat.parry_espera) {
                bat.estado = "parry_janela";
                bat.timer = 0;
                bat.msg = t("parry_agora");
            }
        break;

        // ---------- janela do parry ----------
        case "parry_janela":
            bat.timer++;

            if (avancar) {
                bat.parry_res = "ok";
            } else if (bat.timer >= bat.janela) {
                bat.parry_res = "tarde";
            }
        break;

        // ---------- volta para o roteiro ----------
        case "fim":
            if (avancar) {
                indice = (bat.vida_i <= 0) ? linha.vitoria : linha.derrota;
                bat_ativa = false;
                texto_visivel = 0;
            }
        break;
    }

    // batalha impossível: o inimigo não perde vida
    if (impossivel && bat.vida_i < bat.vida_i_max) {
        bat.vida_i = bat.vida_i_max;
        bat.msg += " " + t("sem_efeito");
    }

    // ---------- resolve o ataque do inimigo ----------
    if (bat.parry_res != "") {
		inim_dash();
        var sk_atk = linha.habilidades[bat.skill];

        if (bat.parry_res == "ok") {
			jog_toca("defesa");
            bat.msg = tf("atk_parry", [cena_nome, t(sk_atk.nome)]);
        } else {
            // em guarda, o dano cai pela metade
            var dano_atk = sk_atk.dano;
            if (bat.guarda) dano_atk = ceil(dano_atk / 2);

            bat.vida_j = max(0, bat.vida_j - dano_atk);
            fx_dano_jogador(dano_atk >= 10);

            bat.msg = tf((bat.parry_res == "cedo") ? "atk_cedo" : "atk_tarde",
                         [cena_nome, t(sk_atk.nome), dano_atk]);

            if (variable_struct_exists(sk_atk, "sangra")) {
                bat.sangra_dano = sk_atk.sangra[0];
                bat.sangra_turnos = sk_atk.sangra[1];
                bat.msg += " " + tf("msg_sangrando", [sk_atk.sangra[0], sk_atk.sangra[1]]);
            }
        }

        bat.guarda = false;      // a guarda vale só para um golpe
        bat.parry_res = "";
        bat.estado = "resultado";
    }

}   // <<< fecha a cadeia inteira (fade / fala / escolhas / qte / batalha)

// =====================================================
//  EFEITOS (rodam sempre)
// =====================================================
// ---- animação do protagonista ----
var spr_atual = (jog_anim == "ataque") ? spr_jog_ataque
              : ((jog_anim == "defesa") ? spr_jog_defesa : spr_jog_idle);
var n_quadros = sprite_get_number(spr_atual);

jog_frame += jog_fps / game_get_speed(gamespeed_fps);

if (jog_anim == "idle") {
    jog_frame = jog_frame mod n_quadros;      // idle repete
} else if (jog_frame >= n_quadros) {
    jog_toca("idle");                         // ataque/defesa tocam uma vez e voltam
}

// ---- câmera dinâmica: zoom de duração fixa ----
var gcx = display_get_gui_width() / 2;
var gcy = display_get_gui_height() / 2;

// o inimigo está atacando em qualquer um destes momentos
var inimigo_ataca = false;
if (bat_ativa) {
    inimigo_ataca = (bat.estado == "parry_espera" || bat.estado == "parry_janela"
                  || bat.estado == "reacao"       || bat.estado == "desvio"
                  || (bat.estado == "resultado" && bat.vez == "inimigo"));
}

// só no INÍCIO do ataque do inimigo a câmera vai até ele
if (inimigo_ataca && !inimigo_ataca_ant) {
    cam_foco  = "inimigo";
    cam_tempo = cam_duracao;
}
inimigo_ataca_ant = inimigo_ataca;

if (cam_tempo > 0) cam_tempo--;

var alvo_zoom = 1;
var alvo_fx   = gcx;
var alvo_fy   = gcy;

if (em_batalha && cam_tempo > 0) {
    if (cam_foco == "jogador") {
        alvo_zoom = (jog_anim == "defesa") ? bat_zoom_defesa : bat_zoom_ataque;
        alvo_fx   = jog_x;
        alvo_fy   = jog_foco_y;

    } else if (cam_foco == "inimigo" && cena_sprite != noone) {
        alvo_zoom = bat_zoom_inimigo;
        alvo_fx   = npc_x + dash_off;
        alvo_fy   = npc_y - sprite_get_height(cena_sprite) * escala / 2;
    }
}
// ---- sprite de ataque do inimigo ----
var inim_atacando = false;
if (bat_ativa) {
    inim_atacando = (bat.estado == "parry_janela" || bat.estado == "reacao"
                  || bat.estado == "desvio"
                  || (bat.estado == "resultado" && bat.vez == "inimigo"));
}

if (inim_atacando) {
    if (inim_atk_tempo <= 0) inim_atk_tempo = 45;     // o ataque começa: toca do começo
    inim_atk_tempo = max(inim_atk_tempo, 1);          // mantém enquanto durar o golpe
} else {
    inim_atk_tempo = max(0, inim_atk_tempo - 1);      // depois, volta ao normal em ~0,7 s
}
// ---- dash do inimigo ----
if (dash_t >= 0) {
    dash_t++;
    var dp = dash_t / dash_dur;
    var dk;

    if (dp < 0.35) {
        dk = 1 - power(1 - dp / 0.35, 3);          // ida rápida, freando no fim
    } else if (dp < 0.5) {
        dk = 1;                                     // segura no impacto
    } else {
        dk = 1 - power((dp - 0.5) / 0.5, 2);        // volta
    }

    // no instante do impacto: o protagonista e a tela estremecem
    if (dash_t == floor(dash_dur * 0.35)) {
        tremor_j   = max(tremor_j, 10);
        tela_tremor = max(tela_tremor, 10);
    }

    if (dp >= 1) {
        dash_t = -1;
        dk = 0;
    }

    dash_off = dk * ((jog_x + dash_gap) - npc_x);
} else {
    dash_off = 0;
}
// a câmera desliza até o alvo; quando o tempo acaba, volta ao centro
bat_zoom = lerp(bat_zoom, alvo_zoom, cam_vel);
cam_fx   = lerp(cam_fx,   alvo_fx,   cam_vel);
cam_fy   = lerp(cam_fy,   alvo_fy,   cam_vel);

var alvo_balanco = falando ? sin(current_time / 180) * 5 : 0;
balanco_angulo = lerp(balanco_angulo, alvo_balanco, 0.1);

if (tremor > 0) tremor--;
if (piscar > 0) piscar--;

if (vulto_ativo) {
    vulto_tempo++;
    if (vulto_tempo >= vulto_dur) vulto_ativo = false;
}

if (slash_ativo) {
    slash_timer++;
    if (slash_timer >= slash_dur) slash_ativo = false;
}
