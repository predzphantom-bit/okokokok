// ===============================
// DISPLAY CONTROLLER - CREATE
// ===============================

global.game_width = 640;
global.game_height = 360;

global.fullscreen = false;

// Pixel art nítido
gpu_set_texfilter(false);

// GUI na resolução interna
display_set_gui_size(global.game_width, global.game_height);

// Tamanho da application surface
surface_resize(application_surface, global.game_width, global.game_height);

// Janela inicial
window_set_size(global.game_width * 2, global.game_height * 2);
window_center();

// IMPORTANTE:
// Vamos desenhar a application_surface manualmente
application_surface_draw_enable(false);