if (!menu_visible) exit;

var gw = display_get_gui_width();
var gh = display_get_gui_height();

draw_sprite_ext(sprite_UI, 0, gw / 2, gh - 30, 0.6, 0.6, 0, c_white, 1);

if (menu_state == "main") {

    draw_sprite_ext(spr_btn_combat, 0, gw / 2 - 45, gh - 34, 0.6, 0.6, 0, c_white, 1);
    draw_sprite_ext(spr_btn_potions, 0, gw / 2 + 45, gh - 34, 0.6, 0.6, 0, c_white, 1);

}
else if (menu_state == "combat") {

    draw_sprite_ext(spr_btn_defesa, 0, gw / 2 - 45, gh - 34, 0.6, 0.6, 0, c_white, 1);
    draw_sprite_ext(spr_btn_slash, 0, gw / 2 + 45, gh - 34, 0.6, 0.6, 0, c_white, 1);

}