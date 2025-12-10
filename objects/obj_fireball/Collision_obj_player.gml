/// Evento Colisão (obj_fireball com obj_player)

// Usamos 'other' para referenciar a instância do Player
var _player = other;

// 1. Aplica o dano se o Player NÃO estiver invulnerável
if (_player.invul_timer == 0)
{
    // A. Perde vidas (usa a variável global)
    global.lives -= damage;
    
    // B. Toca som de dano
    audio_play_sound(snd_player_hurt, 20, false);
    
    // C. Inicia o período de invulnerabilidade do Player
    _player.invul_timer = _player.invul_duration;
    
    // D. Aplica um pequeno knockback vertical
    _player.vsp = -_player.jump_spd / 2;
    
    // E. Checa Game Over
    if (global.lives <= 0) 
    { 
        game_restart(); 
    }
}

// 2. Destrói a bola de fogo (acertando ou não)
instance_destroy();