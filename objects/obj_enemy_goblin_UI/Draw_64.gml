var enemy = instance_find(obj_enemy_goblin, 0);
var enemy_name = "Goblin";

if (enemy == noone)
{
    enemy = instance_find(obj_sapoenemy, 0);
    enemy_name = "Sapo";
}

if (enemy == noone)
{
    enemy = instance_find(obj_sapoboss, 0);
    enemy_name = "Sapo Boss";
}

if (enemy != noone)
{
    draw_sprite(spr_enemy_goblin_UI, 0, 430, 20);

    draw_text(500, 18, enemy_name);

    draw_text(
        500,
        38,
        string(enemy.hp) + "/" + string(enemy.max_hp)
    );
}
