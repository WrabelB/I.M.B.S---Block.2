// sMeter frames: 0 = empty, 1 = full, 2 = full while its row is selected
draw_sprite_ext(sprite_index, 0, x, y, image_xscale, image_yscale, 0, c_white, 1);

// Only the bottom part of the full bar is drawn, as high as the volume
var _level = global.settings[$ key] / SETTINGS_RANGE_MAX;
if (_level > 0) {
    var _w = sprite_get_width(sprite_index);
    var _h = sprite_get_height(sprite_index);
    var _cut_top = round(_h * (1 - _level));
    var _frame = (ui_selected_key() == key) ? 2 : 1;
    draw_sprite_part_ext(sprite_index, _frame, 0, _cut_top, _w, _h - _cut_top,
                         x, y + _cut_top * image_yscale, image_xscale, image_yscale, c_white, 1);
}

ui_text(x + sprite_width / 2, y + sprite_height + 35, tr(label_key), 22, global.ui_col.text, fa_center);
