/// @description Desenhar cartaz e aviso

draw_self();

if (pode_interagir)
{
    // Desenha o aviso "Pressione [E]" acima do cartaz
    // Certifique-se de que sua fonte está corrigida (fnt_pixel, etc.)
    // draw_set_font(fnt_pixel); 
    draw_set_halign(fa_center);
    draw_set_color(c_yellow);
    
    // Desenha o texto um pouco acima da origem do sprite
    draw_text(x, y - sprite_height - 10, "[E] para ler");
}