if (!variable_global_exists("dot_ticks"))
{
    global.dot_ticks = 0;
    global.dot_damage = 0;
}

if (global.dot_ticks > 0)
{
    if (!variable_global_exists("dot_timer"))
    {
        global.dot_timer = room_speed;
    }

    global.dot_timer--;

    if (global.dot_timer <= 0)
    {
        player_hp -= global.dot_damage;

        global.dot_ticks--;

        global.dot_timer = room_speed;

        player_hp = max(player_hp, 0);
    }
}