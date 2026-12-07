// tab_index is the position of this tab's layer in oSettingsMenu's tab_layers
if (mouse_check_button_pressed(mb_left) && ui_hover()) {
    var _menu = ui_menu();
    if (_menu != noone) {
        _menu.switch_tab(tab_index);
    }
}
