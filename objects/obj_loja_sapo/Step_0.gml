// Navegar opções
if (keyboard_check_pressed(vk_left))
{
    opcao = max(0, opcao - 1);
}

if (keyboard_check_pressed(vk_right))
{
    opcao = min(1, opcao + 1);
}

// Confirmar opção
if (keyboard_check_pressed(vk_enter))
{
    switch (estado)
    {
        case "inicio":
            if (opcao == 0)
            {
                estado = "fala";

                texto =
                "Bem-vindo viajante!\n\n" +
                "Tenho pocoes magicas,\n" +
                "artefatos raros e reliquias.\n\n" +
                "Queres ver os meus itens?";

                opcao = 0;
            }
            else
            {
                room_goto(Room4);
            }
        break;

        case "fala":
            if (opcao == 0)
            {
                estado = "loja";
                opcao = 0;
            }
            else
            {
                room_goto(Room4);
            }
        break;
    }
}

// Fechar loja com ESC
if (estado == "loja")
{
    if (keyboard_check_pressed(vk_escape))
    {
        estado = "fala";
        opcao = 0;
    }
}