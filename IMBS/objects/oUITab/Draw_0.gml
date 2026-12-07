// sTab frames: 0 = normal, 1 = hover, 2 = open tab
var _menu = ui_menu();
var _active = (_menu != noone && _menu.tab == tab_index);
var _hover = ui_hover();

var _frame = _active ? 2 : (_hover ? 1 : 0);
var _lift = _active ? -8 : (_hover ? -4 : 0);

draw_sprite_ext(sprite_index, _frame, x, y + _lift, image_xscale, image_yscale, 0, c_white, 1);
ui_text(ui_box_cx(), ui_box_cy() + _lift, tr(text_key), 30, global.ui_col.text, fa_center);
