/// @description Seguir o Jogador Suavemente (Smooth Follow)

// 1. OBTER POSIÇÕES ATUAIS
var _cam_x_atual = camera_get_view_x(cam);
var _cam_y_atual = camera_get_view_y(cam);

// 2. CALCULAR POSIÇÃO ALVO
// A posição alvo é o centro da câmera na posição do jogador.
var _x_alvo = x - cam_w_half;
var _y_alvo = y - cam_h_half;

// 3. APLICAR SUAVIZAÇÃO (LERP)
// Lerp: move a posição atual (A) em direção à posição alvo (B) pelo fator (C)
var _cam_x_novo = lerp(_cam_x_atual, _x_alvo, cam_smoothness);
var _cam_y_novo = lerp(_cam_y_atual, _y_alvo, cam_smoothness);

// 4. PRENDER NOS LIMITES DA ROOM (CLAMPEAMENTO)
// Garante que a câmera não saia dos limites da Room.
_cam_x_novo = clamp(_cam_x_novo, 0, room_max_x);
_cam_y_novo = clamp(_cam_y_novo, 0, room_max_y);

// 5. APLICAR NOVA POSIÇÃO À CÂMERA
camera_set_view_pos(cam, _cam_x_novo, _cam_y_novo);