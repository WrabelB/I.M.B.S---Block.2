#region Constants

#macro SETTINGS_FILE "settings.ini"
#macro SETTINGS_SECTION "settings"
#macro SETTINGS_RANGE_MIN 0
#macro SETTINGS_RANGE_MAX 10

// The order matters: the shader gets this number as u_type
enum CB_TYPE {
    NONE,
    PROTAN,
    DEUTAN,
    TRITAN
}

// Text keys of the CB_TYPE values, in the same order
global.cb_names = ["cb_none", "cb_protan", "cb_deutan", "cb_tritan"];

// Window sizes for windowed mode (fullscreen always uses the monitor's resolution)
global.resolutions = [
    [1280, 720],
    [1366, 768],
    [1600, 900],
    [1920, 1080],
    [2560, 1440]
];

// Filled by settings_load() when oGame starts
global.settings = undefined;

#endregion

#region Defaults

// Every setting and its default value. Adding a new one here is enough for it to be saved and loaded.
// The type decides how its row works: bool = toggle, number = slider or list.
function settings_defaults() {
    return {
        fullscreen: false,
        resolution: settings_default_resolution(), // index into global.resolutions
        vsync: true,
        brightness: 5, // 5 = neutral

        vol_master: 8,
        vol_music: 7,
        vol_sfx: 8,

        language: "en",

        cb_type: CB_TYPE.NONE,
        cb_severity: 10, // 10 = full colour blindness
        cb_correct: true,
        cb_simulate: false, // shows the game the way a colour-blind player sees it
		
		dyslexic_font: false // dyslexic font setting here for On or Off
    };
}

// The biggest window size that still fits on the monitor (with room for the title bar)
function settings_default_resolution() {
    var _best = 0;
    for (var i = 0; i < array_length(global.resolutions); i++) {
        var _r = global.resolutions[i];
        if (_r[0] < display_get_width() && _r[1] < display_get_height()) {
            _best = i;
        }
    }
    return _best;
}

#endregion

#region Save / load

// Starts from the defaults and overwrites them with whatever is saved in the ini file
function settings_load() {
    var _s = settings_defaults();

    ini_open(SETTINGS_FILE);
    var _keys = variable_struct_get_names(_s);
    for (var i = 0; i < array_length(_keys); i++) {
        var _key = _keys[i];
        var _default = _s[$ _key];

        if (is_string(_default)) {
            _s[$ _key] = ini_read_string(SETTINGS_SECTION, _key, _default);
        } else if (is_bool(_default)) {
            // ini files can't store booleans, so they are saved as 1 / 0
            _s[$ _key] = ini_read_real(SETTINGS_SECTION, _key, _default ? 1 : 0) >= 0.5;
        } else {
            _s[$ _key] = ini_read_real(SETTINGS_SECTION, _key, _default);
        }
    }
    ini_close();

    // The ini file can be edited by hand, so keep every value in its valid range
    var _sliders = ["brightness", "vol_master", "vol_music", "vol_sfx", "cb_severity"];
    for (var i = 0; i < array_length(_sliders); i++) {
        _s[$ _sliders[i]] = clamp(round(_s[$ _sliders[i]]), SETTINGS_RANGE_MIN, SETTINGS_RANGE_MAX);
    }
    _s.resolution = clamp(round(_s.resolution), 0, array_length(global.resolutions) - 1);
    _s.cb_type = clamp(round(_s.cb_type), 0, array_length(global.cb_names) - 1);
    if (!array_contains(global.lang_list, _s.language)) {
        _s.language = global.lang_list[0];
    }

    global.settings = _s;
}

function settings_save() {
    ini_open(SETTINGS_FILE);
    var _keys = variable_struct_get_names(global.settings);
    for (var i = 0; i < array_length(_keys); i++) {
        var _key = _keys[i];
        var _value = global.settings[$ _key];

        if (is_string(_value)) {
            ini_write_string(SETTINGS_SECTION, _key, _value);
        } else if (is_bool(_value)) {
            ini_write_real(SETTINGS_SECTION, _key, _value ? 1 : 0);
        } else {
            ini_write_real(SETTINGS_SECTION, _key, _value);
        }
    }
    ini_close();
}

function settings_reset() {
    global.settings = settings_defaults();
    settings_apply_all();
}

#endregion

#region Applying

function settings_apply_all() {
    settings_apply_window();
    settings_apply_vsync();
    settings_apply_audio();
	ui_apply_font();
}

// Called after a single setting has changed.
// Brightness and the cb_ settings aren't here because oGame reads them every frame.
function settings_apply_key(_key) {
    switch (_key) {
        case "fullscreen":
        case "resolution":
            settings_apply_window();
            break;

        case "vsync":
            settings_apply_vsync();
            break;

        case "vol_master":
        case "vol_music":
        case "vol_sfx":
            settings_apply_audio();
            break;
		case "dyslexic_font": // Dyslexic font added as a case
			ui_apply_font();
			break;
    }
}

function settings_apply_window() {
    if (window_get_fullscreen() != global.settings.fullscreen) {
        window_set_fullscreen(global.settings.fullscreen);
    }

    // Leaving fullscreen only finishes at the end of the frame, so the window is
    // resized one frame later, and centred one frame after that
    if (!global.settings.fullscreen) {
        call_later(1, time_source_units_frames, function() {
            if (global.settings.fullscreen) {
                return;
            }
            var _r = global.resolutions[global.settings.resolution];
            window_set_size(_r[0], _r[1]);

            call_later(1, time_source_units_frames, function() {
                window_center();
            });
        });
    }
}

function settings_apply_vsync() {
    display_reset(0, global.settings.vsync); // 0 = no anti-aliasing
}

function settings_apply_audio() {
    audio_master_gain(global.settings.vol_master / SETTINGS_RANGE_MAX);

    // TODO: music and effects volume need audio groups (Tools -> Audio Groups).
    // Once they exist, uncomment these:
    // audio_group_set_gain(audiogroup_music, settings_gain_music(), 0);
    // audio_group_set_gain(audiogroup_sfx, settings_gain_sfx(), 0);
}

// 0..1, e.g. audio_sound_gain(music, settings_gain_music(), 0)
function settings_gain_music() {
    return global.settings.vol_music / SETTINGS_RANGE_MAX;
}

function settings_gain_sfx() {
    return global.settings.vol_sfx / SETTINGS_RANGE_MAX;
}

// Brightness slider -> shader gamma: 0 -> 0.6, 5 -> 1.0 (neutral), 10 -> 1.4
function settings_gamma() {
    return 1 + (global.settings.brightness - 5) * 0.08;
}

// If the shader wouldn't change anything, oGame skips it
function settings_filter_active() {
    var _s = global.settings;
    if (_s.brightness != 5) {
        return true;
    }
    return _s.cb_type != CB_TYPE.NONE && _s.cb_severity > 0 && (_s.cb_correct || _s.cb_simulate);
}

function game_ensure_controller() {
    if (!instance_exists(oGame)) {
        instance_create_depth(0, 0, 0, oGame);
    }
}

#endregion

#region Settings rows

// The values a list setting pages through, or undefined if it isn't a list
function settings_list_values(_key) {
    switch (_key) {
        case "resolution":
            // indexes into global.resolutions
            var _indexes = [];
            for (var i = 0; i < array_length(global.resolutions); i++) {
                _indexes[i] = i;
            }
            return _indexes;

        case "language":
            return global.lang_list;

        case "cb_type":
            return [CB_TYPE.NONE, CB_TYPE.PROTAN, CB_TYPE.DEUTAN, CB_TYPE.TRITAN];
    }
    return undefined;
}

// "bool" = toggle, "list" = the arrows page through values, "range" = 0..10 slider
function settings_option_kind(_key) {
    if (is_bool(global.settings[$ _key])) {
        return "bool";
    }
    if (!is_undefined(settings_list_values(_key))) {
        return "list";
    }
    return "range";
}

// A disabled row is drawn grey and can't be changed
function settings_option_enabled(_key) {
    switch (_key) {
        case "resolution":
            return !global.settings.fullscreen;

        case "cb_severity":
        case "cb_correct":
        case "cb_simulate":
            return global.settings.cb_type != CB_TYPE.NONE;
    }
    return true;
}

// The value as the player sees it, e.g. "1920 x 1080", "On", "English", "7"
function settings_option_text(_key) {
    var _value = global.settings[$ _key];
    switch (_key) {
        case "resolution":
            var _r = global.resolutions[_value];
            return string(_r[0]) + " x " + string(_r[1]);

        case "language":
            return global.lang_names[$ _value];

        case "cb_type":
            return tr(global.cb_names[_value]);
    }

    if (is_bool(_value)) {
        return _value ? tr("val_on") : tr("val_off");
    }
    return string(_value);
}

function settings_option_set(_key, _value) {
    if (!settings_option_enabled(_key)) {
        return;
    }
    if (global.settings[$ _key] == _value) {
        return;
    }

    global.settings[$ _key] = _value;
    settings_apply_key(_key);
}

// One step left (_dir = -1) or right (_dir = 1), from the arrows and the keyboard.
// Lists wrap around at the ends, sliders stop at 0 and 10.
function settings_option_change(_key, _dir) {
    var _value = global.settings[$ _key];

    switch (settings_option_kind(_key)) {
        case "bool":
            _value = !_value;
            break;

        case "range":
            _value = clamp(_value + _dir, SETTINGS_RANGE_MIN, SETTINGS_RANGE_MAX);
            break;

        case "list":
            var _values = settings_list_values(_key);
            var _count = array_length(_values);
            var _index = max(0, array_get_index(_values, _value));
            _value = _values[(_index + _dir + _count) mod _count];
            break;
    }

    settings_option_set(_key, _value);
}

#endregion
