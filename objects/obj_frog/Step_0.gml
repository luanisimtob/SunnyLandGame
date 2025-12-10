/// Evento Step (obj_frog) - Lógica de Salto

// --- LÓGICA DE ESTADOS E ATRIBUIÇÃO DE SPRITE ---

var _on_ground = place_meeting(x, y + 1, obj_platform) || 
                 tilemap_get_at_pixel(tile_platform, x, y + 1) != 0;

switch (state) {
    
    case FROG_STATE.IDLE: 
        // 1. Garante que está parado e seta o sprite
        hsp = 0;
        sprite_index = spr_frog_idle; // Seu sprite parado
        image_speed = 1; 

        // 2. Temporizador
        current_timer--;
        
        // 3. Transição: Hora de Pular
        if (current_timer <= 0) {
            // Inverte a direção horizontal antes de pular (Comportamento de patrulha)
            walk_direction *= -1; 
            
            // Aplica o salto vertical
            vsp = frog_jump_power;
            
            audio_play_sound(snd_frog_jump, 10, false); // Assumindo snd_frog_jump

            state = FROG_STATE.JUMPING;
        }
        break;
        
    case FROG_STATE.JUMPING:
        // 1. Aplica a velocidade horizontal
        hsp = walk_direction * frog_horizontal_speed; 
        
        // 2. Sprite
        sprite_index = spr_frog_jump; // Seu sprite de salto
        image_speed = 1; 
        
        // 3. Transição: Checa se está caindo (vsp positivo)
        // Isso evita que ele volte a IDLE antes de tocar o chão.
        if (vsp >= 0) {
            state = FROG_STATE.FALLING;
        }
        
        break;
        
    case FROG_STATE.FALLING:
        // 1. Mantém a velocidade horizontal
        hsp = walk_direction * frog_horizontal_speed;
        
        // 2. Transição: Aterrissou
        if (_on_ground) {
            hsp = 0; // Para o movimento horizontal ao aterrissar
            state = FROG_STATE.IDLE;
            current_timer = idle_duration; // Recarrega o tempo de espera
        }
        break;
}

// -------------------------------------------------------------------
// --- CHAMADA DA FÍSICA E COLISÃO UNIVERSAL DO OBJ_ENEMIE (PAI) ---
// -------------------------------------------------------------------
// O pai aplica a gravidade, colisão e flip de sprite.
event_inherited();