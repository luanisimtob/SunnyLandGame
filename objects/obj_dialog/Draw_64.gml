/// @description Desenhar Caixa de Diálogo

// Defina as dimensões da caixa de diálogo na tela (GUI)
var _w = 600; // Largura da caixa
var _h = 100; // Altura da caixa
var _x1 = (640 - _w) / 2; // Centraliza X na tela 640
var _y1 = 360 - _h - 20; // Posição Y na parte inferior

// 1. Desenhar o Fundo (Preto Sólido com Transparência)
draw_set_alpha(0.8);
// Usamos draw_rectangle(x1, y1, x2, y2, outline?)
// O argumento "outline" deve ser FALSE para PREENCHER o retângulo
draw_set_color(c_black);
draw_rectangle(_x1, _y1, _x1 + _w, _y1 + _h, false); 
draw_set_alpha(1); // Restaura a opacidade

// 2. Desenhar a Borda (Branca e Não Preenchida)
draw_set_color(c_white);
// O argumento "outline" deve ser TRUE para desenhar apenas o contorno
draw_rectangle(_x1, _y1, _x1 + _w, _y1 + _h, true);

// 3. Desenhar o Texto (continua o mesmo)
// draw_set_font(fnt_pixel); 
draw_set_halign(fa_left);

// Pega o texto atual que deve ser mostrado
var _texto_parcial = string_copy(texto_para_exibir, 1, floor(caractere_atual));

var _largura_max_texto = _w - 40; // Largura da caixa (600) menos 20px de margem em cada lado

draw_text_ext(_x1 + 20, _y1 + 10, _texto_parcial, -1, _largura_max_texto);

// 4. Desenhar aviso para avançar
if (caractere_atual >= string_length(texto_para_exibir))
{
    draw_set_halign(fa_right);
    draw_text(_x1 + _w - 10, _y1 + _h - 20, "Pressione [Esc]");
}