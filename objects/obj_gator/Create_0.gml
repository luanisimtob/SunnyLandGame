/// Evento Create (obj_gator)

event_inherited(); // Chama o código do obj_enemie (HP, Dano, etc.)

// Sobrescreve variáveis
move_speed = 1.5; // Velocidade de voo (ajuste se necessário)
enemy_hp = 2;
contact_damage = 1;

// --- LIMITES DE PATRULHA ---
patrol_limite_esq = x - 150; // Limite esquerdo (150 pixels à esquerda da posição inicial)
patrol_limite_dir = x + 150; // Limite direito (150 pixels à direita da posição inicial)

// --- MOVIMENTO ---
hsp = move_speed; // Velocidade inicial. Usaremos apenas hsp
walk_direction = 1; // 1 para começar para a direita, -1 para esquerda

audio_play_sound(snd_gator_move, 5, true);