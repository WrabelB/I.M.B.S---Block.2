// Shared helpers for the settings screen's UI objects.
// Most of them use the calling instance's variables (x, y, bbox_*, layer...),
// so call them from the object's own events.

#region Colours

global.ui_col = {
    text: make_colour_rgb(43, 33, 60),
    text_dim: make_colour_rgb(165, 155, 170), // disabled rows
    outline: make_colour_rgb(38, 28, 58),
    accent: make_colour_rgb(255, 196, 40)
};

// Size of the drop shadow on the bottom right of the box sprites (sTab, sButton...).
// It's left out when centring text in a box.
#macro UI_SHADOW_X 6
#macro UI_SHADOW_Y 9

#endregion

#region Menu state

function ui_menu() {
    return instance_find(oSettingsMenu, 0);
}

// Key of the selected row, or "" if there is none
function ui_selected_key() {
    var _menu = ui_menu();
    if (_menu == noone || !instance_exists(_menu.selected)) {
        return "";
    }
    return _menu.selected.key;
}

#endregion

#region Instance helpers

// Hidden layers aren't drawn, but their Step events still run,
// so every Step that handles clicks checks this first
function ui_visible() {
    return layer_get_visible(layer);
}

function ui_hover() {
    return point_in_rectangle(mouse_x, mouse_y, bbox_left, bbox_top, bbox_right, bbox_bottom);
}

// Centre of the box without its shadow
function ui_box_cx() {
    return x + (sprite_width - UI_SHADOW_X) / 2;
}

function ui_box_cy() {
    return y + (sprite_height - UI_SHADOW_Y) / 2;
}

#endregion

#region Buttons

// Shared by oUIButton and oUIButtonGo
function ui_button_step() {
    if (!mouse_check_button_pressed(mb_left) || !ui_hover()) {
        return;
    }

    switch (action) {
        case "continue":
            var _menu = ui_menu();
            if (_menu != noone) {
                _menu.go_continue();
            }
            break;

        case "defaults":
            settings_reset();
            break;
    }
}

function ui_button_draw() {
    var _hover = ui_hover();
    var _lift = _hover ? -4 : 0;

    draw_sprite_ext(sprite_index, _hover ? 1 : 0, x, y + _lift, image_xscale, image_yscale, 0, c_white, 1);
    ui_text(ui_box_cx(), ui_box_cy() + _lift, tr(text_key), text_size, text_colour, fa_center, fa_middle, outline);
}

#endregion

#region Text

global.ui_font = -1;




// Function which checks if the setting is turned on for dyslecic font. If it is, then it changes the font 
// to dyslexic. If its not, it keeps the font default. (Else . . .)
function ui_apply_font(){
	if(global.settings.dyslexic_font)
	{
		global.ui_font = fnt_dyslexic;
	}else{
		global.ui_font = (asset_get_type("fnt_ui") == asset_font) ? asset_get_index("fnt_ui") : -1;
	}
}


// _size is roughly the height of the capital letters in pixels.
// _outline > 0 gives the text a dark outline and a drop shadow that thick.
function ui_text(_x, _y, _str, _size, _col, _halign = fa_left, _valign = fa_middle, _outline = 0, _alpha = 1) {
    var _scale = __ui_text_setup(_size, _halign, _valign);
    if (global.ui_font == -1) {
        _str = ui_ascii(_str);
    }
    draw_set_alpha(_alpha);

    if (_outline > 0) {
        draw_set_colour(global.ui_col.outline);
        draw_text_transformed(_x + _outline, _y + _outline * 1.6, _str, _scale, _scale, 0);

        // the outline is the same text drawn 8 times around the original
        for (var _angle = 0; _angle < 360; _angle += 45) {
            draw_text_transformed(_x + lengthdir_x(_outline, _angle), _y + lengthdir_y(_outline, _angle), _str, _scale, _scale, 0);
        }
    }

    draw_set_colour(_col);
    draw_text_transformed(_x, _y, _str, _scale, _scale, 0);
    ui_reset();
}

// Draws the text inside the instance's sprite box, vertically centred.
// Moving or stretching the box in the Room Editor moves the text with it.
function ui_text_in_box(_str, _size, _col, _halign = fa_center, _outline = 0, _alpha = 1) {
    var _x = (bbox_left + bbox_right) / 2;
    if (_halign == fa_left) {
        _x = bbox_left;
    }
    if (_halign == fa_right) {
        _x = bbox_right;
    }
    ui_text(_x, (bbox_top + bbox_bottom) / 2, _str, _size, _col, _halign, fa_middle, _outline, _alpha);
}

function ui_text_wrap(_x, _y, _str, _size, _col, _width) {
    var _scale = __ui_text_setup(_size, fa_left, fa_top);
    if (global.ui_font == -1) {
        _str = ui_ascii(_str);
    }
    draw_set_colour(_col);
    // the wrap width is applied before scaling, hence the division
    draw_text_ext_transformed(_x, _y, _str, -1, _width / _scale, _scale, _scale, 0);
    ui_reset();
}

// Sets the font and alignment, and returns the scale that makes an "M" _size pixels tall
function __ui_text_setup(_size, _halign, _valign) {
    draw_set_font(global.ui_font);
    draw_set_halign(_halign);
    draw_set_valign(_valign);
    return _size / max(1, string_height("M"));
}

// The built-in font has no accented letters
function ui_ascii(_str) {
    static _pairs = [
        ["á", "a"], ["é", "e"], ["í", "i"], ["ó", "o"], ["ö", "o"], ["ő", "o"], ["ú", "u"], ["ü", "u"], ["ű", "u"],
        ["Á", "A"], ["É", "E"], ["Í", "I"], ["Ó", "O"], ["Ö", "O"], ["Ő", "O"], ["Ú", "U"], ["Ü", "U"], ["Ű", "U"]
    ];
    for (var i = 0; i < array_length(_pairs); i++) {
        _str = string_replace_all(_str, _pairs[i][0], _pairs[i][1]);
    }
    return _str;
}

#endregion

#region Other drawing

// Black overlay for fading between rooms (0 = none, 1 = fully black)
function ui_draw_fade(_alpha) {
    if (_alpha <= 0) {
        return;
    }
    draw_set_colour(c_black);
    draw_set_alpha(_alpha);
    draw_rectangle(0, 0, room_width, room_height, false);
    ui_reset();
}

// Resets the draw state so it doesn't leak into whatever draws next
function ui_reset() {
    draw_set_alpha(1);
    draw_set_colour(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_font(-1);
}

#endregion
