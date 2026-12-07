if (leaving) {
    fade = min(1, fade + fade_speed);
    if (fade >= 1) {
        room_goto(GameRoom);
    }
    exit;
}
fade = max(0, fade - fade_speed);

// oOptionRow only takes the selection over if the mouse has actually moved
mouse_moved = (mouse_x != last_mx || mouse_y != last_my);
last_mx = mouse_x;
last_my = mouse_y;

if (keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_tab)) {
    switch_tab(tab + 1);
}

if (keyboard_check_pressed(ord("Q"))) {
    switch_tab(tab - 1);
}

rows = collect_rows(tab);
var _count = array_length(rows);

if (_count == 0) {
    selected = noone;
} else {
    row = clamp(row, 0, _count - 1);

    if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))) {
        row = (row - 1 + _count) mod _count;
    }
    if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) {
        row = (row + 1) mod _count;
    }
    selected = rows[row];

    if (keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"))) {
        settings_option_change(selected.key, -1);
    }
    if (keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"))) {
        settings_option_change(selected.key, 1);
    }
    if (keyboard_check_pressed(vk_space)) {
        settings_option_change(selected.key, 1);
    }
}

if (keyboard_check_pressed(vk_enter)) {
    go_continue();
}
