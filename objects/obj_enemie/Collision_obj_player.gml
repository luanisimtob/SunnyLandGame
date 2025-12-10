/// Evento Colisão (obj_enemie com obj_player)

// other é o obj_player neste evento
var _player = other; 

// 1. CHECAGEM DE STOMP (PULO NA CABEÇA)
// Condição: O Player deve estar caindo (vsp > 0)
if (_player.vsp > 0) 
{
    // A. Player salta de volta (bounce)
    _player.vsp = _player.jump_spd / 2; // Metade da força do pulo
    
    // B. Dragão (self) toma dano
    enemy_hp -= 1; 
    
    // 📢 Toca som de stomp/acerto
    audio_play_sound(snd_stomp, 10, false); 

    // C. Checa Morte do Dragão
    if (enemy_hp <= 0) {
        // Lógica de Fim de Chefão (e.g., explosão, transição)
        instance_destroy(self); 
    }
} 
// 2. SE NÃO FOR STOMP (Colisão Lateral ou por Baixo)
else 
{
    // Lógica existente para Player tomar dano, SÓ SE ESTIVER VULNERÁVEL
    if (_player.invul_timer == 0)
    {
        // ✅ CORRIGIDO: Acessa global.lives diretamente
        global.lives -= contact_damage; 
        
        audio_play_sound(snd_player_hurt, 20, false);
        _player.invul_timer = _player.invul_duration;
        _player.vsp = -_player.jump_spd / 2; // Pequeno knockback vertical
        
        // ✅ CORRIGIDO: Checagem de Game Over acessando global.lives diretamente
        if (global.lives <= 0) { game_restart(); }
    }
}