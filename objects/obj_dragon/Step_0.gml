// Evento Step do obj_dragon (LÓGICA DE ATAQUE)

attack_timer--;

if (attack_timer <= 0)
{
    // 1. Tenta criar o projétil
    var _fire = instance_create_layer(x + (walk_direction * 16), y + fire_y_offset, "Enemies", obj_fireball);
    
    // 2. Verifica se a criação foi bem-sucedida (o GameMaker retornará "noone" se falhar)
    if (instance_exists(_fire)) 
    {
        // 3. Configura a direção e velocidade (SOMENTE SE _fire EXISTIR)
        // 0 graus para direita (walk_direction = 1), 180 para esquerda (walk_direction = -1)
        if (walk_direction > 0)
        {
            _fire.direction = 180; // Se Dragão olha para a direita, projétil vai para 0 graus
        }
        else
        {
            _fire.direction = 0; // Se Dragão olha para a esquerda, projétil vai para 180 graus
        } 
        _fire.speed = fire_speed;
        
        // 4. Toca som de ataque
        audio_play_sound(snd_dragon_spit, 10, false); 
    }

    // 5. Reinicia o temporizador, independentemente de o projétil ter sido criado ou não
    attack_timer = fire_rate;
}