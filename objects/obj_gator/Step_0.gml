/// Evento Step (obj_gator) - Voo de Patrulha

// 1. Aplica a velocidade base na direção atual
hsp = walk_direction * move_speed;

// 2. APLICA MOVIMENTO (O Gator voa)
x += hsp;

// 3. LÓGICA DE INVERSÃO DE DIREÇÃO POR LIMITES

// Se o inimigo passar do limite direito OU estiver indo para a direita (walk_direction > 0)
if (x >= patrol_limite_dir && walk_direction > 0)
{
    walk_direction = -1; 
}
// Se o jacaré passar do limite esquerdo OU estiver indo para a esquerda (walk_direction < 0)
else if (x <= patrol_limite_esq && walk_direction < 0)
{
    walk_direction = 1; // Vira para a direita
}

// 4. ANIMAÇÃO E FLIP
// Como ele não muda de sprite, apenas garantimos a direção
image_xscale = -walk_direction;