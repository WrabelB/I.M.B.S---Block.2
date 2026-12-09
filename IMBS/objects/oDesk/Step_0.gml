// nobody at the booth -> send in the next traveler
if (!instance_exists(oTraveler) && traveler_number < total_travelers) {
    instance_create_layer(-60, 860, "Instances", oTraveler);
    traveler_number += 1;
}
