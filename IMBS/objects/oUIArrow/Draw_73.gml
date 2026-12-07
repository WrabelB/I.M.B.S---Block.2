// sArrowButton frames: 0 = normal, 1 = hover, 2 = disabled
var _enabled = settings_option_enabled(key);
var _hover = _enabled && ui_hover();
var _frame = !_enabled ? 2 : (_hover ? 1 : 0);

draw_sprite_ext(sprite_index, _frame, x, y - (_hover ? 3 : 0), image_xscale, image_yscale, 0, c_white, 1);
