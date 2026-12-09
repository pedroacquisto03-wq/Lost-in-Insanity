window_set_fullscreen(1)

titulo_jogo = "Nome do Jogo";
tela = "principal";

config_carregar();

if (!audio_is_playing(snd_menu)) audio_play_sound(snd_menu, 1, true);

cam_zoom = 1.08;   // zoom fixo: 1.08 = 8% maior (a folga das bordas é a que permite o movimento)
cam_x    = 0;      // deslocamento atual (suavizado)
cam_y    = 0;
cam_suav = 0.06;   // suavidade: menor = mais lento e macio
foco_alvo = 0;     // 0 = TV em foco, 1 = mural em foco
foco_mix  = 0;     // mistura suave entre as duas imagens