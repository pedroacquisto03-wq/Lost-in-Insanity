indice = 0;
texto_visivel = 0;
velocidade = 0.5;

anim_index = 0;
anim_velocidade = 0.1;
falando = false;
fim = false;

// o que está na tela
cena_fundo = noone;
cena_sprite = noone;
cena_nome = "";
cena_texto = "";

// botões de escolha
bnt_esc = .2
btn_w = 653;
btn_h = 105;
btn_gap = 15;

botao_rect = function(i, total) {
    var gw = display_get_gui_width();
    var gh = display_get_gui_height();
    var altura_total = total * btn_h + (total - 1) * btn_gap;
    var x1 = (gw - btn_w) / 2 + 250;
    var y1 = (gh - altura_total) / 2 - 80 + i * (btn_h + btn_gap) + 100;
    return { x1: x1, y1: y1, x2: x1 + btn_w, y2: y1 + btn_h };
};

balanco = 0;
balanco_angulo = 0;
escala_normal  = 0.65;    // tamanho fora da batalha
escala_batalha = 0.25;   // tamanho durante a batalha (menor)
escala_base    = escala_normal;
escala         = escala_base;

npc_x_normal =380;      // posição X fora da batalha (antes era 220)
npc_x = npc_x_normal;
npc_y = -1;   // posição Y atual do NPC (é ajustada no Step)

ui_off_x = 0;

tom_cinza = 0;

tremor = 0;          // frames restantes de tremor
piscar = 0;          // frames restantes de piscada
slash_ativo = false;
slash_timer = 0;
slash_dur = 20;      // duração do slash em frames

tela_tremor = 0;   // frames restantes de tremor da tela
tremor_j = 0;      // frames restantes de tremor do jogador (barra de vida)

bat_ativa = false;
bat = {};

bat_btn_x = 40;
bat_btn_w = 320;
bat_btn_h = sprite_get_height(spr_botaoesco) * bat_btn_w / sprite_get_width(spr_botaoesco);
bat_txt_dy = -32;   // ajuste fino do texto (negativo sobe, positivo desce)

botao_rect_bat = function(i, total) {
    var gh = display_get_gui_height();
    var altura_total = total * bat_btn_h + (total - 1) * btn_gap;
    var y1 = (gh - altura_total) / 2 - btn_sobe + i * (bat_btn_h + btn_gap);
    return { x1: bat_btn_x, y1: y1, x2: bat_btn_x + bat_btn_w, y2: y1 + bat_btn_h };
};

btn_sobe = 40;   // quanto os botões sobem em relação ao centro da tela

botao_rect = function(i, total) {
    var gw = display_get_gui_width();
    var gh = display_get_gui_height();
    var altura_total = total * btn_h + (total - 1) * btn_gap;
    var x1 = gw - btn_w - 40
    var y1 = (gh - altura_total) / 2 - btn_sobe + i * (btn_h + btn_gap);
    return { x1: x1, y1: y1, x2: x1 + btn_w, y2: y1 + btn_h };
};

botao_rect_bat = function(i, total) {
    var gh = display_get_gui_height();
    var altura_total = total * btn_h + (total - 1) * btn_gap;
    var y1 = (gh - altura_total) / 2 - 80 + i * (btn_h + btn_gap);
    return { x1: bat_btn_x, y1: y1, x2: bat_btn_x + bat_btn_w, y2: y1 + btn_h };
};

vic_alp = 0
vic_rot = 0

hud_inimigo = false;   // painel de informações aberto?
hud_anim = 0;          // 0 a 1, animação de abrir e fechar

vbar_larg = 140;   // largura da barra de vida na tela, em pixels
vbar_dy = 10;      // distância abaixo dos pés do NPC (negativo sobe)
surf_vida = -1;        // surface usada para recortar o V laranja
vbar_pivo_x = 0.5;     // ponto de onde a fatia gira (0 a 1 da largura do sprite)
vbar_pivo_y = 0.35;    // (0 a 1 da altura do sprite)
vbar_margem = 12;   // graus extras nas duas pontas, para cobrir as bordas do V

pausado = false;

global.flags = {};        // marcas da história (perguntas já feitas, passiva etc.)
ultimo_indice = -1;       // para disparar som e tremor uma vez por linha
cena_nome_chave = "";     // chave original do nome (ex.: "Cole")
qte_timer = 0;
qte_toques = 0;

// áreas dentro da caixa de diálogo (medidas a partir do canto superior esquerdo da caixa)
txt_dx  = 276;   // onde o texto começa (da esquerda)
txt_dy  = 55;    // onde o texto começa (de cima)
txt_w   = 608;   // largura disponível para o texto
txt_h   = 130;   // altura disponível para o texto
nome_dx = 276;   // onde o nome começa
nome_dy = 12;
nome_w  = 120;   // largura disponível para o nome
debug_caixa = false;

cena_prop = noone;    // objeto de cena atual (ex.: spr_telefone)
prop_quadro = 0;
prop_vibra = false;
prop_dy = 0;          // ajuste vertical do objeto (negativo sobe)

vulto_ativo = false;
vulto_spr = noone;
vulto_dir = 1;
vulto_tempo = 0;
vulto_dur = 1;

sai_ativo = false;
sai_dir = 1;
sai_vel = 3;
sai_tempo = 0;
sai_bob = 0;      // sobe e desce dos passos
sai_ang = 0;      // balanço de lado a lado
sai_tosse = 0;    // tremidinha de tosse

voz_id = -1;          // instância da dublagem que está tocando
pausado_ant = false;  // para pausar e retomar a dublagem junto com o jogo

musica_id = -1;      // instância da música que está tocando
musica_vol = 0.4;    // volume da música (menor que o da dublagem, para a voz aparecer)

// fade-in ao começar o jogo
fade_dur = 6 * game_get_speed(gamespeed_fps);   // duração do fade-in: 2 segundos
fade_tempo = 0;
fade_alpha = 1;                                  // 1 = tela toda preta
fade_ativo = true;
audio_master_gain(0);                            // começa em silêncio

// protagonista na batalha
jog_x = 560;               // posição X dele (o inimigo fica em gw/2 + 250)
escala_jogador = 0.35;     // escala dele na batalha

// efeitos de impacto usados pela batalha
fx_dano_inimigo = function(forte) {
    tremor = forte ? 40 : 25;
    piscar = tremor;
    tela_tremor = forte ? 25 : 14;
    slash_ativo = true;
    slash_timer = 0;
};

fx_dano_jogador = function(forte) {
    tela_tremor = forte ? 30 : 20;
    tremor_j = forte ? 35 : 25;
};

cartela_tempo = 0

video_aberto = false;
video_terminou = false;

// vão da tela da TV (medidas na imagem de 1366x768)
tv_ref_w  = 1366;
tv_ref_h  = 768;
tv_tela_x = 379;
tv_tela_y = 82;
tv_tela_w = 606;
tv_tela_h = 376;

cena_tv = noone;   // sprite da moldura quando a cena está dentro da TV
surf_tv = -1;      // superfície onde o conteúdo da TV é desenhado

// câmera da tela de pausa
cam_zoom = 1.08;
cam_x    = 0;
cam_y    = 0;
cam_suav = 0.06;

qte_punch = 0;   // pulinho da janela a cada clique

// ---- animação do protagonista na batalha ----
jog_anim       = "idle";             // "idle", "ataque" ou "defesa"
jog_frame      = 0;
jog_fps        = 30;                 // velocidade da animação (quadros por segundo)
spr_jog_idle   = spr_cole_luta;
spr_jog_ataque = spr_cole_ataque;
spr_jog_defesa = spr_cole_defesa;

// duração do zoom (em segundos) antes de a câmera voltar
cam_duracao = 1.0 * game_get_speed(gamespeed_fps);
cam_tempo   = 0;          // frames restantes do zoom atual
cam_foco    = "";         // "jogador" ou "inimigo"
inimigo_ataca_ant = false;

jog_toca = function(_anim) {
    jog_anim  = _anim;
    jog_frame = 0;

    // ataque/defesa disparam o zoom no protagonista
    if (_anim != "idle") {
        cam_foco  = "jogador";
        cam_tempo = cam_duracao;
    }
};

// ---- zoom da câmera durante as animações ----
bat_zoom     = 1;
bat_zoom_max = 1.3;                  // força do zoom (1.2 suave, 1.4 forte)
jog_foco_y   = display_get_gui_height() * 0.55;   // altura do corpo, para onde o zoom aponta

// ---- câmera dinâmica da batalha ----
bat_zoom        = 1;
bat_zoom_ataque = 1.35;    // zoom quando o jogador ataca
bat_zoom_defesa = 1.2;     // zoom quando o jogador defende
bat_zoom_inimigo = 1.2;    // zoom quando o inimigo prepara o ataque
cam_vel         = 0.10;    // velocidade da câmera (maior = mais rápida)
cam_segura      = 0;       // frames que a câmera espera antes de voltar
cam_fx          = display_get_gui_width() / 2;    // ponto que a câmera está focando
cam_fy          = display_get_gui_height() / 2;
jog_foco_y      = display_get_gui_height() * 0.55; // altura do corpo do protagonista
cam_inim_segura = 0;    // frames que a câmera continua no inimigo depois do ataque
// foco da câmera já limitado (o mesmo usado no Draw GUI)
cam_foco_x = function() {
    var w = display_get_gui_width();
    return clamp(cam_fx, w / (2 * bat_zoom), w - w / (2 * bat_zoom));
};
cam_foco_y = function() {
    var h = display_get_gui_height();
    return clamp(cam_fy, h / (2 * bat_zoom), h - h / (2 * bat_zoom));
};

// posição do mouse DENTRO da cena com zoom (sem zoom, é o mouse normal)
mouse_gui_x = function() {
    return (device_mouse_x_to_gui(0) - display_get_gui_width() / 2) / bat_zoom + cam_foco_x();
};
mouse_gui_y = function() {
    return (device_mouse_y_to_gui(0) - display_get_gui_height() / 2) / bat_zoom + cam_foco_y();
};
inim_atk_tempo = 0;    // frames restantes do sprite de ataque do inimigo

// ---- dash do inimigo ao atacar ----
dash_t   = -1;           // -1 = parado; 0.. = frames do dash em andamento
dash_dur = 36;           // duração total em frames (ida + impacto + volta)
dash_gap = 220;          // distância em que ele para na frente do protagonista
dash_off = 0;            // deslocamento atual (usado no Draw GUI)

inim_dash = function() {
    if (dash_t < 0) dash_t = 0;      // começa um dash, se não houver um em andamento
};
vida_j_vis = 100;     // vida do jogador exibida (desce suavemente)
cena_altar = noone;    // sprite do altar na frente do personagem