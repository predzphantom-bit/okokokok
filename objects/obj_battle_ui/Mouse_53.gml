if (!menu_visible) exit;
if (battle_state != "player") exit;

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

var gw = display_get_gui_width();
var gh = display_get_gui_height();

if (menu_state == "main")
{
    if (point_in_rectangle(mx, my, gw/2 - 100, gh - 55, gw/2 - 30, gh - 20))
    {
        menu_state = "combat";
    }

    if (point_in_rectangle(mx, my, gw/2 + 30, gh - 55, gw/2 + 100, gh - 20))
    {
        show_debug_message("Potions");
    }
}
else if (menu_state == "combat")
{
    // Defesa
    if (point_in_rectangle(mx, my, gw/2 - 100, gh - 55, gw/2 - 30, gh - 20))
    {
        show_debug_message("Defesa ativada");

        is_defending = true;

        with (obj_player_hands)
        {
            sprite_index = player_hands_defense;
        }

        battle_state = "enemy";
        menu_visible = false;

        alarm[1] = room_speed * 1;
    }

    // Slash
    if (point_in_rectangle(mx, my, gw/2 + 30, gh - 55, gw/2 + 100, gh - 20))
    {
        var enemy = instance_find(obj_enemy_goblin, 0);

        if (enemy == noone)
        {
            enemy = instance_find(obj_sapoenemy, 0);
        }

        if (enemy == noone)
        {
            enemy = instance_find(obj_sapoboss, 0);
        }

        if (enemy != noone)
        {
            enemy.hp -= 30;
            enemy.hp = max(enemy.hp, 0);

            instance_create_depth(320, 135, -9999, obj_slash_effect);

            if (enemy.hp > 0)
            {
                battle_state = "enemy";
                menu_visible = false;

                alarm[1] = room_speed * 1;
            }
            else
            {
                menu_visible = false;
            }
        }
    }
}