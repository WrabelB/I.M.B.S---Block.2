if (state == "arriving") {
    x += walk_speed
	y += jump
	jump += 1;


	if(y >= ground){
		y = ground
		jump = -12;
	}

    // reached the booth
    if (x >= booth_x) {
        x = booth_x;
		y = ground
        state = "waiting";
    }
}

// "waiting": the Approve / Deny buttons decide, then set the state to "leaving"

if (state == "leaving") {
    x += walk_speed
	y += jump;

    // out of the room on the right
    if (bbox_left > room_width) {
        instance_destroy();
    }
}
