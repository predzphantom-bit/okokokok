idle_float += 0.05;

y = base_y + sin(idle_float) * 2;

if (hp <= 0)
{
    room_goto(Room3);
}