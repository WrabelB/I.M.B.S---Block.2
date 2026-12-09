// only works if someone is waiting at the booth
if (instance_exists(oTraveler) && oTraveler.state == "waiting") {

    // denying is right if the traveler IS a fraud
    if (oTraveler.is_fraud == true) {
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
