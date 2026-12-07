var _menu = ui_menu();
var _selected = (_menu != noone && _menu.selected == id);
draw_sprite_ext(sprite_index, _selected ? 1 : 0, x, y, image_xscale, image_yscale, 0, c_white, 1);
