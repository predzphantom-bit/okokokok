// ===============================
// DISPLAY CONTROLLER - STEP
// ===============================

// Alternar fullscreen com F11
if (keyboard_check_pressed(vk_f11)) {
    global.fullscreen = !global.fullscreen;
    window_set_fullscreen(global.fullscreen);
}

// Garantir que a textura continua sem filtro
gpu_set_texfilter(false);