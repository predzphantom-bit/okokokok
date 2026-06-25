// ===============================
// DISPLAY CONTROLLER - DRAW GUI END
// ===============================

if (surface_exists(application_surface)) {
    
    var base_w = global.game_width;
    var base_h = global.game_height;
    
    var screen_w;
    var screen_h;
    
    if (window_get_fullscreen()) {
        screen_w = display_get_width();
        screen_h = display_get_height();
    } else {
        screen_w = window_get_width();
        screen_h = window_get_height();
    }
    
    var scale = floor(min(screen_w / base_w, screen_h / base_h));
    
    if (scale < 1) {
        scale = 1;
    }
    
    var final_w = base_w * scale;
    var final_h = base_h * scale;
    
    var offset_x = floor((screen_w - final_w) / 2);
    var offset_y = floor((screen_h - final_h) / 2);
    
    // Fundo preto para as barras laterais
    draw_set_color(c_black);
    // draw_rectangle(0, 0, screen_w, screen_h, false);
    
    // Desenhar o jogo com escala inteira
    draw_surface_ext(
        application_surface,
        offset_x,
        offset_y,
        scale,
        scale,
        0,
        c_white,
        1
    );
}