/// @description Coleta, Recuperação e Vida Extra

// 1. Adiciona 1 ponto
global.score += 1; 

// --- REGRA 1: Recuperação de Vida (A cada 50) ---
if (global.score >= global.recovery_checkpoint)
{
    // Checa se o jogador perdeu alguma vida (ex: 2/3 < 3/3)
    if (global.lives < global.max_lives)
    {
        global.lives += 1; // Recupera uma vida
        show_debug_message("VIDA RECUPERADA! Score: " + string(global.score));
    }
    
    // Avança o checkpoint para o próximo múltiplo de 50 (50, 100, 150...)
    global.recovery_checkpoint += 30;
}


// --- REGRA 2: Vida Extra (100 pontos, se Vidas Completas) ---
if (global.score >= global.extra_life_checkpoint)
{
    // Checa se o jogador está com a capacidade MÁXIMA de vidas (não perdeu nenhuma recentemente)
    if (global.lives == global.max_lives) 
    {
        global.lives += 1;     // Ganha 1 vida
        global.max_lives += 1; // Aumenta a capacidade máxima de corações
		audio_play_sound(snd_power_up, 10, false);
        show_debug_message("VIDA EXTRA GANHA! Score: " + string(global.score));
    }
    
    // Avança o checkpoint para o próximo múltiplo de 100 (100, 200, 300...)
    global.extra_life_checkpoint += 60;
}

// Som de coleta
audio_play_sound(snd_player_collect, 10, false);

// 3. Destrói o coletável
instance_destroy();