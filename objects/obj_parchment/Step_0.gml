/// @description Verificar Interação

// Distância máxima para interagir (ajuste 32 para a distância ideal)
var _distancia_max = 32;

// Checa a distância entre o pergaminho e o player
if (point_distance(x, y, obj_player.x, obj_player.y) < _distancia_max)
{
    pode_interagir = true;
}
else
{
    pode_interagir = false;
}