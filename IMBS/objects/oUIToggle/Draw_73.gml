// sToggle frames: 0 = off, 1 = on, 2 = disabled
var _enabled = settings_option_enabled(key);
var _on = global.settings[$ key] && _enabled;
var _frame = !_enabled ? 2 : (_on ? 1 : 0);

draw_sprite_ext(sprite_index, _frame, x, y, image_xscale, image_yscale, 0, c_white, 1);

var _col = _on ? c_white : (_enabled ? global.ui_col.text : global.ui_col.text_dim);
ui_text((bbox_left + bbox_right) / 2, (bbox_top + bbox_bottom) / 2, settings_option_text(key), 28, _col, fa_center, fa_middle, _on ? 2 : 0);
