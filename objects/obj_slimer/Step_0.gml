/// Evento Step (obj_slimer) - Máquina de Estados + Patrulha por Colisão

// --- LÓGICA DE ESTADOS E ATRIBUIÇÃO DE SPRITE (Define o H_SPEED) ---

switch (state) {
    
    case SLIMER_STATE.IDLE: 
        
        // 1. Zera a velocidade e seta o sprite
        hsp = 0;
        sprite_index = spr_slimer_idle; 
        image_speed = 0; 
        
        // 2. Decrementa o tempo
        current_timer--;
        
        // 3. Transição (Por Tempo)
        if (current_timer <= 0) {
            state = SLIMER_STATE.MOVING;
            current_timer = max_move_steps;
			audio_play_sound(snd_slimer_move, 10, false);
        }
        break;
        
    case SLIMER_STATE.MOVING:
        
        // 1. Aplica a velocidade 
        hsp = walk_direction * 1;  // velocidade de movimento
        
        // **ATRIBUIÇÃO DE SPRITE: MOVIMENTO**
        sprite_index = spr_slimer_walk;
        image_speed = 1; 
		        
        // 2. Decrementa o tempo
        current_timer--;
        
        // 3. Transição (Por Tempo)
        if (current_timer <= 0) {
            state = SLIMER_STATE.IDLE;
            current_timer = max_idle_steps;
            // NOTA: NÃO INVERTEMOS AQUI. A COLISÃO FARÁ ISSO.
        }
        break;
}

// -------------------------------------------------------------------
// --- LÓGICA DE INVERSÃO DE DIREÇÃO POR COLISÃO/BORDA ---
// -------------------------------------------------------------------

// 1. Apenas fazemos essa checagem se o Slime estiver atualmente se movendo
if (state == SLIMER_STATE.MOVING) {

    // 2. Calcula a próxima posição horizontal
    var _next_x = x + hsp;

    // 3. Checagem de Parede/Colisão Lateral (incluindo Tilemap)
    var _colide_lateral = place_meeting(_next_x, y, obj_platform) || 
                          tilemap_get_at_pixel(tile_platform, _next_x, y) != 0;

    // 4. Checagem de Borda (não pode haver chão na próxima posição)
    var _no_chao_a_frente = !place_meeting(_next_x, y + 1, obj_platform) && 
                             tilemap_get_at_pixel(tile_platform, _next_x, y + 1) == 0;

    // 5. Se a colisão ou a borda for detectada:
    if (_colide_lateral || _no_chao_a_frente)
    {
        // A. Inverte a direção para o próximo ciclo
        walk_direction *= -1;
        
        // B. Força o Slime a parar IMEDIATAMENTE (e entrar no estado IDLE)
        // para que ele não deslize nem continue o tempo de movimento.
        hsp = 0;
        state = SLIMER_STATE.IDLE;
        current_timer = max_idle_steps; 
    }
}


// --------------------------------------------------------
// --- CHAMADA DA FÍSICA E COLISÃO UNIVERSAL DO OBJ_ENEMIE ---
// --------------------------------------------------------
// O pai aplica a gravidade, checa colisões e move o objeto, 
// usando o hsp definido/ajustado acima.
event_inherited();