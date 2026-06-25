if (ativo)
{
    if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(vk_down))
    {
        opcao = 1 - opcao;
    }

    if (keyboard_check_pressed(vk_enter))
    {
        if (opcao == 0)
        {
            // Aproximar-se
            show_debug_message("Aproximou-se do sapo");
            ativo = false;
        }
        else
        {
            // Fugir
            room_goto(Room3);
        }
    }
}