/// @description Desenhar HUD (Vidas e Score)

// Configurações de Desenho (MANTENHA ESTAS CONFIGURAÇÕES)
//draw_set_font(fnt_pixel); 
draw_set_halign(fa_left);
draw_set_color(c_white);

// Posição inicial e espaçamento
var _start_x = 10;
var _start_y = 10;
var _heart_w = sprite_get_width(spr_life_full); // Usando um dos sprites de coração
var _gap = 4; // Espaço entre os corações

// --- NOVO LOOP DE DESENHO PARA MEIA-VIDA ---
for (var i = 0; i < global.max_lives; i++)
{
    var _draw_x = _start_x + (i * (_heart_w + _gap));
    
    // 1. Calcula o valor da vida neste slot (1, 2, 3...)
    var _vida_slot = i + 1;
    
    // 2. Decide qual sprite desenhar
    
    if (global.lives >= _vida_slot)
    {
        // Se a vida atual for maior ou igual ao slot (ex: 3.5 >= 3), desenha CHEIO.
        draw_sprite(spr_life_full, 0, _draw_x, _start_y);
    }
    else if (global.lives >= _vida_slot - 0.5)
    {
        // Se a vida atual for maior ou igual ao slot MENOS 0.5 (ex: 2.5 >= 3 - 0.5), desenha MEIO.
        // Isso cobre casos como global.lives = 2.5 no slot 3.
        draw_sprite(spr_life_half, 0, _draw_x, _start_y);
    }
    else
    {
        // Caso contrário, desenha VAZIO.
        draw_sprite(spr_life_empty, 0, _draw_x, _start_y);
    }
}
// --- FIM DO LOOP ---

// Desenha a Pontuação abaixo dos corações (MANTENHA ESTE CÓDIGO)
draw_text(_start_x, _start_y + _heart_w + 10, "Score: " + string(global.score));