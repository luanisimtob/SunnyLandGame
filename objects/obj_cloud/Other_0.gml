/// @description Limpar e Reciclar

// Pega a posição X da câmera principal (Câmera 0)
var _cam_x = camera_get_view_x(view_camera[0]);

// Se a nuvem sair completamente da Room pela esquerda da câmera, destrua-a.
if (x < _cam_x - sprite_width)
{
    instance_destroy();
}