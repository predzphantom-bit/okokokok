// Resolução interna do jogo
global.game_width = 640;
global.game_height = 360;

// Tamanho da janela inicial
window_set_size(global.game_width * 2, global.game_height * 2);

// Centralizar janela
window_center();

// Manter pixel art nítido
gpu_set_texfilter(false);

// Configurar application surface
surface_resize(application_surface, global.game_width, global.game_height);

// GUI com a mesma resolução base
display_set_gui_size(global.game_width, global.game_height);