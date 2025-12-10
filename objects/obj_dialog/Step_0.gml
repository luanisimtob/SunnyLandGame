/// @description Gerenciar Diálogo

// 1. Digitação do Texto
if (caractere_atual < string_length(texto_para_exibir))
{
    caractere_atual += velocidade_escrita;
}

// 2. Avanço do Diálogo (Pressione ESPAÇO ou ACEITAR)
if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("E")))
{
    // Se o texto não terminou de digitar, finalize-o instantaneamente
    if (caractere_atual < string_length(texto_para_exibir))
    {
        caractere_atual = string_length(texto_para_exibir);
    }
    else
    {
        // Se o texto terminou, feche o diálogo e avance a fase.
        global.game_state = "Jogando"; // Volta ao jogo
		
        instance_destroy();
		
		room_goto(rm_level7);
		        
        if(next_action == 1) {
			//room_goto_next();
		}
    }
}