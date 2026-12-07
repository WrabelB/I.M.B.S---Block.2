if (!ui_visible()) {
    exit;
}

if (mouse_check_button_pressed(mb_left) && ui_hover()) {
    settings_option_change(key, 1);
}
