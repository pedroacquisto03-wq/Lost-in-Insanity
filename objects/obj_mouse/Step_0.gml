window_set_cursor(cr_none)

if mouse_check_button_pressed(mb_left) or mouse_check_button_pressed(mb_right)
{
	audio_play_sound(snd_clique,1,0)
}

x = mouse_x
y = mouse_y