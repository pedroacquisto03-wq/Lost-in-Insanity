if (surface_exists(surf_vida)) surface_free(surf_vida);
if (musica_id != -1) audio_stop_sound(musica_id);
if (voz_id != -1) audio_stop_sound(voz_id);
if (video_aberto) video_close();
if (surface_exists(surf_tv)) surface_free(surf_tv);
global.ui_zoom = 1;
global.ui_dx   = 0;
global.ui_dy   = 0;