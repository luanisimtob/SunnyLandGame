/// @description Configuração e Velocidade

// Velocidade para a esquerda (negativo). Ajuste este valor (ex: 0.1, 0.5)
// para controlar a rapidez com que o vento leva a nuvem.
velocidade_vento = -0.2; 

// 1. Aleatoriedade Visual (mantida do passo anterior)
// Assume que spr_nuvem tem vários frames ou que você quer variar o tamanho
image_index = irandom(image_number - 1); 
image_xscale = choose(1, 1.2, 0.6);
image_yscale = image_xscale;