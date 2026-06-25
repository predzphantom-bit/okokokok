var battle = instance_find(obj_battle_ui, 0);

if (battle != noone && battle.menu_visible && battle.battle_state == "player")
{
    battle.is_defending = true;
    battle.battle_state = "enemy";
    battle.menu_visible = false;

    sprite_index = player_hands_defense;

    battle.alarm[1] = room_speed;
}
