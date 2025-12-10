/// @description Variáveis Base do Inimigo

// --- Estatísticas ---
enemy_hp = 3;        
contact_damage = 0.5;

// --- Movimento (Inicialização obrigatória!) ---
hsp = 1;             // Velocidade horizontal inicial
grav = 0.3;          // Gravidade
vsp = 0;             // Velocidade vertical (Começa em 0)
walk_direction = 1;  // Direção inicial

// --- Colisão ---
tile_platform = layer_tilemap_get_id("Platforms");