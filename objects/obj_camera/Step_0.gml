/// @description Seguir o Player e Aplicar Parallax

// 1. Lógica de Seguir o Alvo (Player)

// Pega as dimensões atuais da View/Câmera
var _view_w = camera_get_view_width(cam);
var _view_h = camera_get_view_height(cam);

// Calcula a nova posição X e Y da câmera (centralizada no Player)
var _cam_x_new = target.x - _view_w / 2;
var _cam_y_new = target.y - _view_h / 2;

// Garante que a câmera não ultrapasse os limites da room (opcional, mas recomendado)
_cam_x_new = clamp(_cam_x_new, 0, room_width - _view_w);
_cam_y_new = clamp(_cam_y_new, 0, room_height - _view_h);

// 2. Calcula a Velocidade Horizontal da Câmera

// A velocidade é a diferença entre a posição X atual e a posição X anterior.
hcam_speed = _cam_x_new - camera_get_view_x(cam);

// 3. Aplica a nova posição à Câmera
camera_set_view_pos(cam, _cam_x_new, _cam_y_new);

// 4. Aplicação do Efeito Parallax (Usando a hcam_speed calculada)

// Se a câmera se move para a direita (hcam_speed > 0), o fundo se move lentamente para a esquerda.
// Se a câmera se move para a esquerda (hcam_speed < 0), o fundo se move lentamente para a direita.

layer_hspeed(layer_bg_sky, hcam_speed * parallax_sky);
layer_hspeed(layer_bg_far, hcam_speed * parallax_far);
layer_hspeed(layer_bg_hill, hcam_speed * parallax_hill);