if (ativo)
{
    var gui_w = display_get_gui_width();
    var gui_h = display_get_gui_height();

    var box_w = 320;
    var box_h = 80;
    var box_x = (gui_w - box_w) / 2;
    var box_y = gui_h - box_h - 12;

    // fundo
    draw_set_alpha(0.95);
    draw_set_color(make_color_rgb(20, 15, 30));
    draw_rectangle(box_x, box_y, box_x + box_w, box_y + box_h, false);

    // borda dourada
    draw_set_alpha(1);
    draw_set_color(make_color_rgb(190, 140, 50));
    draw_rectangle(box_x, box_y, box_x + box_w, box_y + box_h, true);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    // texto
    draw_set_color(c_white);
    draw_text(box_x + box_w/2, box_y + 22,
              "Você encontra um sapo misterioso");

    // opções
    if (opcao == 0)
        draw_set_color(c_yellow);
    else
        draw_set_color(c_white);

    draw_text(box_x + 105, box_y + 58, "Aproximar-se");

    if (opcao == 1)
        draw_set_color(c_yellow);
    else
        draw_set_color(c_white);

    draw_text(box_x + 240, box_y + 58, "Fugir");
}