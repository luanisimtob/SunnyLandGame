/// Evento Create (obj_dragon)

event_inherited(); // Chama o código do obj_enemie (para inicializar vsp, grav, etc.)

// --- 1. SOBRESCRITA DE ESTATÍSTICAS (BOSS) ---
enemy_hp = 5;        // Vida alta para o Chefão
contact_damage = 2;  // Dano de contato alto

// --- 2. VOO E PATRULHA AÉREA ---
move_speed = 1.0; // Velocidade de voo horizontal
walk_direction = 1; // 1 para começar para a direita, -1 para esquerda

// Limites de Patrulha (baseados na posição onde ele é colocado na Room)
// Ajuste os valores (250) conforme o tamanho da sua Room e da arena do Boss
patrol_limite_esq = x - 250; 
patrol_limite_dir = x + 250; 

// --- 3. LÓGICA DE ATAQUE (CUSPE DE FOGO) ---
fire_rate = 120; // Ataca a cada 2 segundos (120 frames)
attack_timer = fire_rate; // Inicia o timer
fire_speed = 5; // Velocidade de saída da bola de fogo
fire_y_offset = 10; // Posição vertical para o projétil sair da "boca" do dragão

// --- 4. SOM DE VOO ---
// Toca o som de voo em loop
audio_play_sound(snd_dragon_fly, 5, true);