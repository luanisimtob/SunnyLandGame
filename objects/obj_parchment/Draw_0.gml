/// @description Desenhar aviso de interação

draw_self();

if (pode_interagir)
{
    // Desenha o aviso "Pressione [E]" acima do pergaminho
    // draw_set_font(fnt_pixel); 
    draw_set_halign(fa_center);
    draw_set_color(c_yellow);
    
    draw_text(x, y - 30, "[E] para ler");
}