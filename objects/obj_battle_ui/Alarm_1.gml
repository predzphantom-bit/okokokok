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
    var damage = 0;

    if (enemy.object_index == obj_sapoboss)
    {
        var atk = irandom_range(1, 3);

        switch (atk)
        {
            case 1:
                enemy.sprite_index = spr_sapoboss_atk1;
                enemy.image_index = 0;
                enemy.alarm[1] = room_speed;

                damage = 10;

                if (is_defending)
                {
                    damage *= 0.5;
                    is_defending = false;
                }

                player_hp -= damage;
            break;

            case 2:
                enemy.sprite_index = spr_sapoboss_atk2;
                enemy.image_index = 0;

                damage = 20;

                if (is_defending)
                {
                    damage *= 0.5;
                    is_defending = false;
                }

                player_hp -= damage;
            break;

            case 3:
                enemy.sprite_index = spr_sapoboss_atk3;
                enemy.image_index = 0;

                global.dot_damage = 3;
                global.dot_ticks = 5;
                global.dot_timer = room_speed;

                if (is_defending)
                {
                    global.dot_damage *= 0.5;
                    is_defending = false;
                }
            break;
        }
    }
    else
    {
        damage = 10;

        if (is_defending)
        {
            damage *= 0.5;
            is_defending = false;
        }

        player_hp -= damage;
    }

    player_hp = max(player_hp, 0);
}
else
{
    is_defending = false;
}

alarm[2] = room_speed * 2;
