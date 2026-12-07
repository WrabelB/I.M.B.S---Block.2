// Invisible controller of the Settings room: keeps track of the open tab and the selected row,
// and handles the keyboard and the fade. The UI objects handle the mouse themselves.
// It's on the top layer, so the fade covers everything.

game_ensure_controller(); // in case the game is started straight from this room

// Every tab is a layer in the room, and only the open tab's layer is visible.
// oUITab's tab_index is an index into this array.
tab_layers = ["Video", "Audio", "Language", "Colorblind"];

tab = 0;
row = 0;
rows = []; // the open tab's oOptionRows from top to bottom, refreshed every Step
selected = noone;
fade = 1; // starts black
fade_speed = 0.05;
leaving = false;
mouse_moved = false;
last_mx = mouse_x;
last_my = mouse_y;

collect_rows = function(_tab) {
    var _list = [];
    var _layer = layer_get_id(tab_layers[_tab]);
    with (oOptionRow) {
        if (layer == _layer) {
            array_push(_list, id);
        }
    }
    array_sort(_list, function(_a, _b) {
        return _a.y - _b.y;
    });
    return _list;
};

switch_tab = function(_new_tab) {
    var _tab_count = array_length(tab_layers);
    tab = (_new_tab + _tab_count) mod _tab_count;
    row = 0;

    for (var i = 0; i < _tab_count; i++) {
        var _layer = layer_get_id(tab_layers[i]);
        if (_layer == -1) {
            show_debug_message("oSettingsMenu: there is no layer named '" + tab_layers[i] + "' in the room!");
            continue;
        }
        layer_set_visible(_layer, i == tab);
    }
};

go_continue = function() {
    if (leaving) {
        return;
    }
    settings_save();
    leaving = true; // Step fades out and changes the room
};

// Overrides whatever tab layers were left visible in the Room Editor
switch_tab(0);
