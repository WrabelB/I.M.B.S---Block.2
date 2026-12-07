// Points right. Mirrored in the room (Scale X = -1) it points left and pages backwards.

if (!ui_visible()) {
    exit;
}

if (mouse_check_button_pressed(mb_left) && ui_hover()) {
    settings_option_change(key, sign(image_xscale));
}
