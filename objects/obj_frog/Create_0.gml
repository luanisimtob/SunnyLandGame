/// Evento Create (obj_frog)

event_inherited(); // Inicializa HP, Dano e variáveis de física (grav, hsp, vsp)

// --- Sobrescreve Variáveis Base ---
enemy_hp = 1;        
contact_damage = 0.5;

// --- Variáveis de Salto ---
frog_jump_power = -5.5; // Potência do salto (valor negativo para subir)
frog_horizontal_speed = 2; // Velocidade horizontal durante o salto
walk_direction = 1;      // Começa pulando para a direita

// --- Máquina de Estados ---
enum FROG_STATE {
    IDLE,
    JUMPING,
    FALLING // Estado de queda/voo parabólico
}
state = FROG_STATE.IDLE;

// --- Temporizadores ---
idle_duration = 120; // 2 segundos parado (120 frames)
jump_duration = 30;  // 0.5 segundo no ar (Será usado para determinar o tempo de salto se não houver chão)
current_timer = idle_duration;