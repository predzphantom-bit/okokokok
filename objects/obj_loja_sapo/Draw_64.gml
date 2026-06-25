draw_set_halign(fa_center);
draw_set_valign(fa_middle);

switch (estado)
{
    case "inicio":

        draw_set_color(c_black);
        draw_set_alpha(0.85);
        draw_rectangle(100, 250, 540, 345, false);

        draw_set_alpha(1);
        draw_set_color(c_white);
        draw_text(320, 280, "O sapo observa-te em silencio.");

        if (opcao == 0) draw_set_color(c_yellow);
        else draw_set_color(c_white);
        draw_text(240, 325, "Conversar");

        if (opcao == 1) draw_set_color(c_yellow);
        else draw_set_color(c_white);
        draw_text(400, 325, "Sair");

    break;


    case "fala":

        draw_set_color(c_black);
        draw_set_alpha(0.9);
        draw_rectangle(70, 180, 570, 345, false);

        draw_set_alpha(1);
        draw_set_color(c_white);
        draw_text(320, 240, texto);

        if (opcao == 0) draw_set_color(c_yellow);
        else draw_set_color(c_white);
        draw_text(240, 325, "Comprar");

        if (opcao == 1) draw_set_color(c_yellow);
        else draw_set_color(c_white);
        draw_text(400, 325, "Sair");

    break;


    case "loja":

        draw_set_color(c_black);
        draw_set_alpha(0.92);
        draw_rectangle(60, 40, 580, 325, false);

        draw_set_alpha(1);
        draw_set_color(c_yellow);
        draw_text(320, 75, "LOJA DO SAPO");

        draw_set_color(c_white);
        draw_text(320, 135, "Pocao de Vida - 25 Ouro");
        draw_text(320, 175, "Pocao de Mana - 40 Ouro");
        draw_text(320, 215, "Reliquia Misteriosa - 100 Ouro");

        draw_set_color(c_yellow);
        draw_text(320, 290, "ESC para voltar");

    break;
}

draw_set_alpha(1);
draw_set_color(c_white);