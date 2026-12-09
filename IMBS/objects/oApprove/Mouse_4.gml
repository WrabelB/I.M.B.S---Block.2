// only works if someone is waiting at the booth
if (instance_exists(oTraveler) && oTraveler.state == "waiting") {

	audio_play_sound(sndApprove, 1, false, settings_gain_sfx())
    // approving is right if the traveler is NOT a fraud
    if (oTraveler.is_fraud == false) {
        oDesk.correct += 1;
        oDesk.message = "Correct! " + oTraveler.reason;
    } else {
        oDesk.mistakes += 1;
        oDesk.message = "Mistake! " + oTraveler.reason;
    }

    // write the culture note in the notebook (only once)
    if (oTraveler.note != "" && !array_contains(oDesk.notebook, oTraveler.note)) {
        array_push(oDesk.notebook, oTraveler.note);
    }

    oTraveler.state = "leaving";
}
