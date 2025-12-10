/// Evento Step (obj_fireball)

// 1. Reduz o tempo de vida restante
life_time--;

// 2. Checa se o tempo de vida acabou
if (life_time <= 0)
{
    instance_destroy();
}