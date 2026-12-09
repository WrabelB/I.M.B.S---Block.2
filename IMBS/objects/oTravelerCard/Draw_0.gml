draw_self();

// someone is waiting -> show their info
if (instance_exists(oTraveler) && oTraveler.state == "waiting") {
    ui_text(x + 30, y + 40, oTraveler.traveler_name, 36, c_black);
    ui_text(x + 30, y + 110, "From: " + oTraveler.country, 28, c_black);

    ui_text_wrap(x + 30, y + 170, oTraveler.clue1, 24, c_black, 440);
    ui_text_wrap(x + 30, y + 260, oTraveler.clue2, 24, c_black, 440);
    ui_text_wrap(x + 30, y + 350, oTraveler.clue3, 24, c_black, 440);
}
// nobody is waiting -> show how the last decision went
else {
    ui_text_wrap(x + 30, y + 30, oDesk.message, 28, c_black, 440);
}
