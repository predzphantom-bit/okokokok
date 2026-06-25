if (!dead)
{
    idle_float += 0.05;
    y = base_y + sin(idle_float) * 2;

    if (hp <= 0)
    {
        dead = true;

        sprite_index = spr_goblin_queda;
        image_index = 0;
        image_speed = 0.3;

        alarm[0] = room_speed * 1;
    }
}