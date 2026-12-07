timer += delta_time / 1000000; // delta_time is in microseconds

var _skip = timer > skip_lock && (keyboard_check_pressed(vk_anykey) || mouse_check_button_pressed(mb_any));
if (timer >= show_time || _skip) {
    leaving = true;
}

if (leaving) {
    fade = min(1, fade + fade_speed);
    if (fade >= 1) {
        room_goto(Settings);
    }
}
