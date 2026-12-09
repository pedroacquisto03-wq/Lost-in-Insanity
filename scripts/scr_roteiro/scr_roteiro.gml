// =====================================================
//  scr_roteiro
// =====================================================

function struct_clonar(_s) {
    var novo  = {};
    var nomes = variable_struct_get_names(_s);
    for (var i = 0; i < array_length(nomes); i++) {
        variable_struct_set(novo, nomes[i], variable_struct_get(_s, nomes[i]));
    }
    return novo;
}

// ---- a comissária: sprites, ataques, dado e tempos (usados nas duas batalhas) ----
var comissaria_base = {
    batalha: true,
    sprite: spr_comissaria_monstro,
    sprite_ataque: spr_comissaria_ataque,
    nome: "n_criatura",
    sprite_jogador: spr_cole_luta,

    dado: 5,
    dano_por_ponto: 1,

    acoes: [
        { nome: "atacar", dano: [5, 9] },
        { nome: "defender", tipo: "defender" }
    ],

    habilidades: [
        { nome: "sk_espinhos",  dano: 6, sangra: [1, 2] },
        { nome: "sk_investida", dano: 9 }
    ],

    espera: [0.8, 2.0],
    janela_parry: 0.4
};

// batalha impossível do avião
var bat_aviao = struct_clonar(comissaria_base);
bat_aviao.rot          = "batalha_aviao";
bat_aviao.fundo        = bg_batalha;
bat_aviao.vida_inimigo = 100;
bat_aviao.vida_jogador = 20;
bat_aviao.impossivel   = true;      // a vida do inimigo nunca diminui
bat_aviao.turnos_max   = 4;         // a luta acaba sozinha depois de 4 rodadas
bat_aviao.vitoria      = "socorro";
bat_aviao.derrota      = "socorro";

// batalha do fim do jogo (demo): mesmo inimigo, mas dá para vencer
var bat_final = struct_clonar(comissaria_base);
bat_final.rot          = "batalha1";
bat_final.vida_inimigo = 25;
bat_final.vida_jogador = 40;
bat_final.vitoria      = "vitoria1";
bat_final.derrota      = "batalha1";
bat_final.musica       = noone;


global.roteiro = [

    // ================= 0. PROPAGANDA (vídeo) =================
    { cartela: noone, video: "propaganda.mp4", tempo: 32, moldura: bg_tv_reportagem },

    // ================= 1. REPORTAGEM DE TV =================
    { rot: "inicio", fundo: bg_jornalista, sprite: spr_jornalista, nome: "n_jornalista",
      texto: "h_j1", musica: snd_msjornal, tv: bg_tv_reportagem, voz: snd_falajornalista1, altar: spr_altar },
    { nome: "n_jornalista", sprite: spr_jornalista_1, texto: "h_j2", tv: bg_tv_reportagem, voz: snd_falajornalista2 },
    { nome: "n_jornalista", texto: "h_j3", tv: bg_tv_reportagem, voz: snd_falajornalista3 },
    { nome: "n_jornalista", sprite: spr_jornalista, texto: "h_j4a", tv: bg_tv_reportagem, voz: snd_falajornalista4 },
    { fundo: bg_cartaz_obito, sprite: noone, nome: "n_jornalista", texto: "h_j4b", tv: noone, altar: noone, voz: snd_falajornalista5 },

    // ================= 2. LIGAÇÃO =================
    { fundo: bg_preto, sprite: noone, nome: "", texto: "h_tel", som: "snd_telefone",
      prop: spr_telefone, prop_quadro: 0, prop_vibra: true, musica: noone },
    { nome: "n_desconhecido", texto: "h_c1", prop_quadro: 1, prop_vibra: false },
    { nome: "n_desconhecido", texto: "h_c2" },
    { nome: "n_desconhecido", texto: "h_c3" },

    // ================= 3. AVIÃO =================
    { fundo: bg_aviao_interior, sprite: spr_comissaria_panico, nome: "n_comissaria", texto: "h_av1",
      prop: noone, musica: snd_msaviao, voz: snd_falacomi1 },
    { nome: "Cole",           texto: "h_av2" },
    { nome: "n_comissaria",   texto: "h_av3", voz: snd_falacomi2 },
    { nome: "Cole",           texto: "h_av4" },
    { nome: "n_comissaria",   texto: "h_av5", voz: snd_falacomi3 },

    { sprite: spr_comissariacarrosangue, nome: "n_narrador", texto: "h_av6" },
    { nome: "n_comissaria",   texto: "h_av7", voz: snd_falacomi4 },
    { nome: "Cole", sprite: spr_comissariacarrosangue, texto: "h_av8" },
    { nome: "n_comissaria",   texto: "h_av9", voz: snd_falacomi5 },

    // ela anda para fora da tela, tossindo
    { nome: "n_narrador",     texto: "h_av10", sai: true, sai_vel: 3, voz: snd_falacomi6 },

    { nome: "n_narrador",     texto: "h_av11" },

    // corredor / cabine dos pilotos
    { sprite: noone, nome: "n_narrador", texto: "h_av12" },
    { sprite: noone, fundo: bg_aviao_banheiro, nome: "Cole", texto: "h_av13" },
    { nome: "n_narrador",     texto: "h_av14", som: "snd_ossos", tremor: 20 },
    { nome: "n_comissaria",   texto: "h_av15", tremor: 15, voz: snd_falacomi7 },
    { nome: "n_narrador",     texto: "h_av16", tremor: 20 },

    // QUICK TIME EVENT: Cole tenta fechar a porta
    { qte: true, toques: 20, tempo: 10, proximo: "aviao_porta",
      qte_imagens: [spr_cutscene2, spr_cutscene3, spr_cutscene1] },

    { rot: "aviao_porta", sprite: spr_comissaria_monstal, nome: "n_comissaria", texto: "h_av17", tremor: 12, voz: snd_falacomi8 },
    { nome: "n_comissaria",   texto: "h_av18", tremor: 12, voz: snd_falacomi9 },
    { nome: "n_narrador",     texto: "h_av19", som: "snd_porta", tremor: 25 },

    // batalha impossível do avião (inimigo definido no topo do arquivo)
    bat_aviao,

    { rot: "socorro", fundo: bg_aviao_interior, sprite: spr_comissaria_monstal, nome: "Cole", texto: "h_av_socorro" },
    { nome: "", texto: "h_queda1", tremor: 60 },
    { nome: "", texto: "h_queda2" },
    { fundo: bg_preto, sprite: noone, nome: "", texto: "h_queda3", som: "snd_queda_aviao", tremor: 90 },

    // ================= 4. PRAIA =================
    { fundo: bg_praia_destrocos, sprite: noone, nome: "", texto: "h_praia1" },
    { nome: "", texto: "h_praia2" },
    { nome: "", texto: "h_praia3", som: "snd_enjoo" },
    { nome: "Cole", texto: "h_praia4" },
    { fundo: bg_costa_estrada, nome: "", texto: "h_ligacao", som: "snd_telefone" },
    { nome: "Faith", texto: "h_f1" },
    { nome: "Cole", texto: "h_cole_f1" },
    { nome: "Faith", texto: "h_f2" },
    { nome: "Cole", texto: "h_cole_f2" },

    // ================= 5. A GUIA =================
    { sprite: spr_guia, nome: "", texto: "h_guia_ap", musica: snd_msguia },
    { nome: "n_guia", texto: "h_g1", voz: snd_falaguia1 },
    { nome: "n_guia", texto: "h_g2", voz: snd_falaguia2 },

    // perguntas (ordem livre; cada uma some depois de escolhida)
    { rot: "hub", escolhas: [
        { texto: "c_quem",      marca: "q_quem",      ir_para: "quem" },
        { texto: "c_onde",      marca: "q_onde",      ir_para: "onde" },
        { texto: "c_aconteceu", marca: "q_aconteceu", ir_para: "aconteceu" }
      ], saida: "apocalipse" },

    // --- Quem é você? ---
    { rot: "quem", nome: "Cole", texto: "h_q1" },
    { nome: "n_guia", texto: "h_q2", voz: snd_falaguia3 },
    { nome: "n_guia", texto: "h_q3", voz: snd_falaguia4 },
    { nome: "Cole", texto: "h_q4" },
    { nome: "n_guia", texto: "h_q5", voz: snd_falaguia5 },
    { nome: "Cole", texto: "h_q6", proximo: "hub" },

    // --- Onde eu estou? ---
    { rot: "onde", nome: "Cole", texto: "h_o1" },
    { nome: "n_guia", texto: "h_o2", voz: snd_falaguia6 },
    { nome: "n_guia", texto: "h_o3", voz: snd_falaguia7 },
    { nome: "Cole", texto: "h_silencio" },
    { nome: "n_guia", texto: "h_o5", voz: snd_falaguia8 },
    { nome: "n_guia", texto: "h_o6", voz: snd_falaguia9 },
    { nome: "Cole", texto: "h_o7" },
    { nome: "n_guia", texto: "h_o8", voz: snd_falaguia10, proximo: "hub" },

    // --- O que aconteceu por aqui? ---
    { rot: "aconteceu", nome: "Cole", texto: "h_a1" },
    { nome: "n_guia", texto: "h_a2", voz: snd_falaguia11, proximo: "hub" },

    // --- depois de todas as perguntas ---
    { rot: "apocalipse", nome: "n_guia", texto: "h_fim1", voz: snd_falaguia12 },
    { nome: "Cole", texto: "h_fim2" },
    { sprite: spr_infectado, nome: "", texto: "h_aproxima" },
    { sprite: spr_guia, nome: "", texto: "h_simbolo", marca: "passiva_simbolo" },
    { nome: "n_guia", texto: "h_inst1" },
    { nome: "n_guia", texto: "h_inst2" },

    // ================= 6. BATALHA DE DEMO =================
    { cartela: "h_demo", tempo: 6 },      // aviso na tela antes da luta
    bat_final,                             // a comissária (definida no topo do arquivo)

    { rot: "vitoria1", sprite: noone, nome: "", texto: "h_continua" }
];

// converte os rótulos (rot) em números de linha
roteiro_resolver(global.roteiro);


// ---------- funções do roteiro ----------

function rot_alvo(_ids, _nome) {
    if (!variable_struct_exists(_ids, _nome)) {
        show_error("Rótulo não encontrado no roteiro: " + _nome, true);
    }
    return _ids[$ _nome];
}

function roteiro_resolver(_rot) {
    var ids = {};
    var total = array_length(_rot);

    for (var i = 0; i < total; i++) {
        if (variable_struct_exists(_rot[i], "rot")) ids[$ _rot[i].rot] = i;
    }

    var campos = ["proximo", "vitoria", "derrota", "saida"];

    for (var i = 0; i < total; i++) {
        var l = _rot[i];

        for (var c = 0; c < array_length(campos); c++) {
            var k = campos[c];
            if (variable_struct_exists(l, k) && is_string(l[$ k])) l[$ k] = rot_alvo(ids, l[$ k]);
        }

        if (variable_struct_exists(l, "escolhas")) {
            for (var j = 0; j < array_length(l.escolhas); j++) {
                var e = l.escolhas[j];
                if (is_string(e.ir_para)) e.ir_para = rot_alvo(ids, e.ir_para);
            }
        }
    }
}

// devolve só as escolhas que ainda não foram escolhidas (as que têm "marca")
function escolhas_validas(_linha) {
    var res = [];
    for (var i = 0; i < array_length(_linha.escolhas); i++) {
        var e = _linha.escolhas[i];
        var ja = variable_struct_exists(e, "marca") && variable_struct_exists(global.flags, e.marca);
        if (!ja) array_push(res, e);
    }
    return res;
}