if room == Menu
{
	if keyboard_check(vk_anykey) or mouse_check_button(mb_left)
	{
		room_goto(Jogo)
	}
}

if keyboard_check(ord("R"))
{ room_restart()}