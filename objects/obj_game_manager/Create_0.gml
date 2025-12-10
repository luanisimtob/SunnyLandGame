/// @description Configuração de Vidas e Pontuação

// --- Vidas ---
global.max_lives = 3;     // Capacidade máxima inicial de vidas (Total de corações)
global.lives = 3;         // Vidas atuais do jogador

// --- Coletáveis ---
global.score = 0;

// --- Checkpoints para Bônus ---
// O próximo valor de 'score' que acionará a recuperação/bônus.
global.recovery_checkpoint = 30;    // Próxima recuperação em 50, 100, 150...
global.extra_life_checkpoint = 60; // Próxima vida extra em 100, 200, 300...