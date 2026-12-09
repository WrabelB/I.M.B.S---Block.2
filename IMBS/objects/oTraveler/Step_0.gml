if (state == "arriving") {
    x += walk_speed;

    // reached the booth
    if (x >= booth_x) {
        x = booth_x;
        state = "waiting";
    }
}

// "waiting": the Approve / Deny buttons decide, then set the state to "leaving"

if (state == "leaving") {
    x += walk_speed;

    // out of the room on the right
    if (bbox_left > room_width) {
        instance_destroy();
    }
}
