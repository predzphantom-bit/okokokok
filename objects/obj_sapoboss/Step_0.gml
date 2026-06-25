if (!dead)
{
    idle_float += 0.03;
    y = base_y + sin(idle_float) * 2;

    if (hp <= 0)
    {
        dead = true;

        image_speed = 0;

        alarm[0] = room_speed * 2;
    }
}