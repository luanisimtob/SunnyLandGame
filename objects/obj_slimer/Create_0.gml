/// Evento Create (obj_slimer)

event_inherited(); // MUITO IMPORTANTE: Chama o código do obj_enemie

// Sobrescreve variáveis do pai:
hsp = 1;             // Apenas uma variável base (a velocidade real será 3 no Step)
enemy_hp = 1;        
contact_damage = 0.5;

// --- Variáveis Específicas do Slimer ---

// Máquina de Estados (para controlar se está parado ou andando)
enum SLIMER_STATE {
    IDLE,
    MOVING
}
state = SLIMER_STATE.IDLE;

// Variáveis de Tempo
max_move_steps = 60;   
max_idle_steps = 120;  

current_timer = max_idle_steps; // Começa no estado IDLE (Parado)
walk_direction = -1; // Começa andando para a esquerda (mude para 1 para direita)