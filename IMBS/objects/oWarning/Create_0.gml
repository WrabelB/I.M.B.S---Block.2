// This is the first object of the game, so it creates oGame (which loads the settings)
game_ensure_controller();

show_time = 7; // seconds before it moves on by itself
skip_lock = 0.5; // it can't be skipped before this, so nobody skips it by accident
fade_speed = 0.08;

timer = 0;
fade = 0;
leaving = false;
