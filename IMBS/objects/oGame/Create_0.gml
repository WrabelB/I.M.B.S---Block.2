// Persistent. game_ensure_controller() creates it in the first room, so it doesn't need to be placed anywhere.

settings_load();
ui_apply_font();
settings_apply_all();

// The application surface is drawn manually in Post Draw, through the brightness / colour blindness shader
application_surface_draw_enable(false);

u_type = shader_get_uniform(shColorblind, "u_type");
u_severity = shader_get_uniform(shColorblind, "u_severity");
u_correct = shader_get_uniform(shColorblind, "u_correct");
u_simulate = shader_get_uniform(shColorblind, "u_simulate");
u_gamma = shader_get_uniform(shColorblind, "u_gamma");
