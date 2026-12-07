if (!ui_visible()) {
    dragging = false;
    exit;
}

// The drag lasts while the button is held, even if the mouse leaves the slider
if (mouse_check_button_pressed(mb_left) && ui_hover()) {
    dragging = true;
}
if (!mouse_check_button(mb_left)) {
    dragging = false;
}

if (dragging) {
    // 10 segments: anywhere on the first one gives 1, on the last one 10, left of the slider 0
    var _steps = SETTINGS_RANGE_MAX - SETTINGS_RANGE_MIN;
    var _position = (mouse_x - bbox_left) / (bbox_right - bbox_left);
    settings_option_set(key, SETTINGS_RANGE_MIN + clamp(ceil(_position * _steps), 0, _steps));
}
