/// Evento Create (obj_fireball)

// --- Movimento ---
move_speed = 5;     // Velocidade de deslocamento (Ajuste se precisar de projétil mais rápido)
speed = move_speed; // Ativa o movimento com a velocidade definida

// A direção (direction) será definida pelo obj_dragon na hora da criação!

// --- Dano e Vida Útil ---
damage = 1;         // Dano que a bola de fogo causa ao Player
life_time_max = 90; // Tempo máximo de vida em frames (ex: 90 frames = 1.5 segundos)
life_time = life_time_max; // Contador regressivo