ui_text(room_width / 2, 50, "Correct: " + string(correct) + "   Mistakes: " + 
string(mistakes), 34, c_white, fa_center);

// everyone is done
if (traveler_number == total_travelers && !instance_exists(oTraveler)) {
    ui_text(room_width / 2, 450, "END OF SHIFT", 72, c_white, fa_center);
	
	if(end_sound == false){
		audio_play_sound(sndSlotMachine, 1, false, settings_gain_sfx())
		end_sound = true;
	}
	
}
