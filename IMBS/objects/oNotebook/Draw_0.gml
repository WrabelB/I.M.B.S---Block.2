draw_self();

// The titles and rules are oUIText instances on the "Text" layer in GameRoom.
// Only the culture notes are drawn here, because they change during the game.
for (var i = 0; i < array_length(oDesk.notebook); i++) {
    ui_text(x + 80, y + 370 + i * 40, "- " + oDesk.notebook[i], 24, c_black);
}
