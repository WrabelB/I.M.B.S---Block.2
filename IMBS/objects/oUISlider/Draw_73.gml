// sSlider frames: 0 = empty, 1 = full, 2 = full but disabled
draw_sprite_ext(sprite_index, 0, x, y, image_xscale, image_yscale, 0, c_white, 1);

// The full frame goes over the empty one, cut off at the current value
var _level = (global.settings[$ key] - SETTINGS_RANGE_MIN) / (SETTINGS_RANGE_MAX - SETTINGS_RANGE_MIN);
if (_level > 0) {
    var _frame = settings_option_enabled(key) ? 1 : 2;
    var _w = sprite_get_width(sprite_index) * _level;
    var _h = sprite_get_height(sprite_index);
    draw_sprite_part_ext(sprite_index, _frame, 0, 0, _w, _h, x, y, image_xscale, image_yscale, c_white, 1);
}
