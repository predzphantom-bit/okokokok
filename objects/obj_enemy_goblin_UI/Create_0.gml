enemy = instance_find(obj_enemy_goblin, 0);

if (enemy == noone)
{
    enemy = instance_find(obj_sapoenemy, 0);
}

if (enemy == noone)
{
    enemy = instance_find(obj_sapoboss, 0);
}
