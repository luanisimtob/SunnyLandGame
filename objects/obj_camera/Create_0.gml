/// @description Inicialização da Câmera e Parallax

// 1. Definições da Câmera
cam = view_camera[0]; // Pega a primeira câmera (Viewport 0)
target = obj_player;  // O alvo que a câmera deve seguir

// 2. Variável para armazenar a velocidade horizontal da câmera
hcam_speed = 0; 

// 3. Configuração do Parallax (usando o código da resposta anterior)
layer_bg_sky = layer_get_id("BgSky");
layer_bg_far = layer_get_id("BgFar");
layer_bg_hill = layer_get_id("BgHill");

parallax_sky = 0.05; 
parallax_far = 0.1; 
parallax_hill = 0.0;