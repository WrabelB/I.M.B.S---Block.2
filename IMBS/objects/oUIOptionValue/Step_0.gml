if (!ui_visible()) {
    exit;
}

// Clicking the value of a list setting (resolution, language...) pages forward
if (mouse_check_button_pressed(mb_left) && ui_hover() && settings_option_kind(key) == "list") {
    settings_option_change(key, 1);
}
