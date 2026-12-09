walk_speed = 8;
booth_x = room_width / 2; // stops in the middle of the room
jump = 0;
ground= y


// "arriving" -> "waiting" -> "leaving"
state = "arriving";

// Who is this traveler? oDesk counts which one comes next.
switch (oDesk.traveler_number) {
    case 0:
        traveler_name = "Ivan Happyman";
        country = "Latveria";
        clue1 = "Looks at the floor the whole time.";
        clue2 = "Photo matches. Stamp is round.";
        clue3 = "Says: 'Visiting my grandmother.'";
        is_fraud = false;
        reason = "In Latveria looking an officer in the eye is rude.";
        note = "Latveria: looking down = respect";
        break;

    case 1:
        traveler_name = "Thijs";
        country = "Wakanda";
        clue1 = "Photo has brown eyes. His eyes are blue.";
        clue2 = "Stamp is round.";
        clue3 = "Says: 'Business trip, three days.'";
        is_fraud = true;
        reason = "The photo didn't match.";
        note = "";
        break;

    case 2:
        traveler_name = "Kaan";
        country = "Wakanda";
        clue1 = "Answers everything with 'Maybe'.";
        clue2 = "Photo matches.";
        clue3 = "Stamp is round.";
        is_fraud = false;
        reason = "In Wakanda short, vague answers are polite.";
        note = "Wakanda: vague answers = polite";
        break;

    case 3:
        traveler_name = "Pedro Floris Pascal";
        country = "Latveria";
        clue1 = "Offers you a small box of sweets.";
        clue2 = "Photo matches.";
        clue3 = "Stamp is round.";
        is_fraud = false;
        reason = "In Latveria a small gift means thank you, not a bribe.";
        note = "Latveria: small gift = thank you";
        break;

    case 4:
        traveler_name = "Moh";
        country = "Latveria";
        clue1 = "Looks at the floor.";
        clue2 = "Photo matches.";
        clue3 = "Stamp is square.";
        is_fraud = true;
        reason = "Stamps are always round. This one was fake.";
        note = "";
        break;

    case 5:
        traveler_name = "Ineke";
        country = "Wakanda";
        clue1 = "Date of birth: 1991 / 23 / 04";
        clue2 = "Photo matches.";
        clue3 = "Stamp is round.";
        is_fraud = false;
        reason = "Wakanda writes dates as year / day / month.";
        note = "Wakanda: dates are year/day/month";
        break;

    case 6:
        traveler_name = "ICC Mitchell";
        country = "Latveria";
        clue1 = "Says he's here for a business meeting.";
        clue2 = "His bag: a beach towel and a snorkel.";
        clue3 = "Photo matches. Stamp is round.";
        is_fraud = true;
        reason = "His story didn't add up.";
        note = "";
        break;

    case 7:
        traveler_name = "Mira Sol";
        country = "Wakanda";
        clue1 = "Says: 'Here for... things.'";
        clue2 = "Photo matches.";
        clue3 = "Stamp is round.";
        is_fraud = false;
        reason = "Vague answers are just polite in Wakanda.";
        note = "Wakanda: vague answers = polite";
        break;

    case 8:
        traveler_name = "Tomas Doren";
        country = "Latveria";
        clue1 = "Passport name: Doren Tomas.";
        clue2 = "Photo matches.";
        clue3 = "Stamp is round.";
        is_fraud = false;
        reason = "In Latveria the family name is written first.";
        note = "Latveria: family name comes first";
        break;
}
