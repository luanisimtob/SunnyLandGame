/// @description Configurações do Player

hsp = 0;       // Velocidade Horizontal atual
vsp = 0;       // Velocidade Vertical atual
grv = 0.3;     // Gravidade (força que puxa para baixo)
walk_spd = 4;  // Velocidade de caminhada
jump_spd = -7; // Força do pulo (negativo é para cima)
global.game_state = "Jogando";

// Obtém o ID do Tilemap da camada "Platforms" para checagem de colisão.
tile_platform = layer_tilemap_get_id("Platforms");
tile_map_layer = layer_tilemap_get_id(layer_get_id("Platforms"));

// Variáveis de Animação (para garantir que ele não comece espelhado)
image_xscale = 1;


/// Variáveis de Câmera
cam = view_camera[0]; // Pega o ID da câmera 0
cam_w = camera_get_view_width(cam);  // Largura da Câmera (640)
cam_h = camera_get_view_height(cam); // Altura da Câmera (360)

// Posição central (metade da largura/altura)
cam_w_half = cam_w / 2;
cam_h_half = cam_h / 2;

// Fator de Suavidade: quanto menor, mais suave/lento.
// 0.1 é um bom valor de partida.
cam_smoothness = 0.1; 

// Limites da Room
room_max_x = room_width - cam_w; // Limite direito
room_max_y = room_height - cam_h; // Limite inferior


/*Colisão com os perigos*/

// Duração da invulnerabilidade em passos (frames). 
// 60 passos = 1 segundo (se seu jogo roda a 60 FPS)
invul_duration = 60; 

// Contador regressivo (0 = vulnerável)
invul_timer = 0; 

// Flag para alternar a cor/sprite
is_flashing = false;

// Sprite de colisão com inimigos e perigos
player_hurt_spr = spr_player_hurt