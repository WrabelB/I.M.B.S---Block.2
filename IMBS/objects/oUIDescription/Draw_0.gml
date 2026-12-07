// Name and description of the selected setting, wrapped to the width of the box
var _key = ui_selected_key();
if (_key == "") {
    exit;
}

var _col = global.ui_col.text;
ui_text(bbox_left, bbox_top + header_size * 0.6, tr("opt_" + _key), header_size, _col);
draw_sprite(sUnderline, 0, bbox_left, bbox_top + header_size * 1.45);
ui_text_wrap(bbox_left, bbox_top + header_size * 2.1, tr("desc_" + _key), text_size, _col, bbox_right - bbox_left);
