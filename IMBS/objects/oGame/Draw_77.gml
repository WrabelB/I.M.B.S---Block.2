// Post Draw draws straight to the screen (Draw End would still draw onto the application surface).
// Draw GUI comes after this, so a HUD drawn there won't be affected by the shader.

var _s = global.settings;

// Where the game image goes in the window. application_get_position() can return an empty
// rectangle, in that case it's calculated here (fit to the window, keep the aspect ratio).
var _pos = application_get_position();
if (_pos[2] <= _pos[0] || _pos[3] <= _pos[1]) {
    var _win_w = window_get_width();
    var _win_h = window_get_height();
    var _surf_w = surface_get_width(application_surface);
    var _surf_h = surface_get_height(application_surface);
    var _scale = min(_win_w / _surf_w, _win_h / _surf_h);
    var _left = (_win_w - _surf_w * _scale) / 2;
    var _top = (_win_h - _surf_h * _scale) / 2;
    _pos = [_left, _top, _left + _surf_w * _scale, _top + _surf_h * _scale];
}

var _use_shader = settings_filter_active() && shader_is_compiled(shColorblind);
if (_use_shader) {
    shader_set(shColorblind);
    shader_set_uniform_f(u_type, _s.cb_type);
    shader_set_uniform_f(u_severity, _s.cb_severity / SETTINGS_RANGE_MAX);
    shader_set_uniform_f(u_correct, _s.cb_correct ? 1 : 0);
    shader_set_uniform_f(u_simulate, _s.cb_simulate ? 1 : 0);
    shader_set_uniform_f(u_gamma, settings_gamma());
}

draw_clear(c_black); // black bars if the window's aspect ratio is different
gpu_set_blendenable(false);
draw_surface_stretched(application_surface, _pos[0], _pos[1], _pos[2] - _pos[0], _pos[3] - _pos[1]);
gpu_set_blendenable(true);

if (_use_shader) {
    shader_reset();
}
