// Only the background strip of a settings row. The label, arrows, slider etc. are separate
// instances in the room with the same key. The keyboard order follows the strips' y position.

if (!ui_visible() || !ui_hover()) {
    exit;
}

var _menu = ui_menu();
if (_menu == noone) {
    exit;
}

if (_menu.mouse_moved || mouse_check_button_pressed(mb_left)) {
    var _index = array_get_index(_menu.rows, id);
    if (_index >= 0) {
        _menu.row = _index;
    }
}
