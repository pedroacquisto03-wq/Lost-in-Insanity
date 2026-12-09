fase      = 0;      // 0 = aparecendo, 1 = parada, 2 = sumindo
tempo     = 0;
alpha     = 0;

fps_jogo  = game_get_speed(gamespeed_fps);
dur_entra = 1.0 * fps_jogo;   // segundos para a logo aparecer
dur_fica  = 2.0 * fps_jogo;   // segundos com a logo parada
dur_sai   = 1.0 * fps_jogo;   // segundos para sumir

espera_apos = 0.5 * fps_jogo; // pausa em preto antes do menu

window_set_fullscreen(1)