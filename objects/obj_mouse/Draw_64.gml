if mouse_check_button_pressed(mb_left) or mouse_check_button_pressed(mb_right)
{
	clicado = 1
	alarm[0] = 12
}
if clicado = 1
{
	draw_sprite_ext(spr_cursorclique,1,x,y,0.05,0.05,0,c_white,1)
}
if clicado = 0
{
	draw_sprite_ext(spr_cursor,1,x,y,0.05,0.05,0,c_white,1)
}