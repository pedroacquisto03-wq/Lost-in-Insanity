tempo++;

switch (fase) {
    case 0:
        alpha = clamp(tempo / dur_entra, 0, 1);
        if (tempo >= dur_entra) { fase = 1; tempo = 0; }
    break;

    case 1:
        alpha = 1;
        if (tempo >= dur_fica) { fase = 2; tempo = 0; }
    break;

    case 2:
        alpha = 1 - clamp(tempo / dur_sai, 0, 1);
        if (tempo >= dur_sai + espera_apos) {
            room_goto(Menu);
        }
    break;
}

// clicar ou apertar espaço/enter pula direto para o fade de saída
if (fase < 2 && (mouse_check_button_pressed(mb_left)
                 || keyboard_check_pressed(vk_space)
                 || keyboard_check_pressed(vk_enter))) {
    fase = 2;
    tempo = 0;
}