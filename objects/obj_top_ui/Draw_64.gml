var battle = instance_find(obj_battle_ui, 0);

var ui_x = 4;
var ui_y = 4;
var s = 0.55;

draw_sprite_ext(sprite_HP_UI, 0, ui_x, ui_y, s, s, 0, c_white, 1);

if (battle != noone)
{
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);

    draw_text_transformed(
        ui_x + 36,
        ui_y + 8,
        string(battle.player_hp) + "/" + string(battle.player_max_hp),
        s, s, 0
    );

    draw_text_transformed(
        ui_x + 36,
        ui_y + 23,
        string(battle.player_mana) + "/" + string(battle.player_max_mana),
        s, s, 0
    );
}