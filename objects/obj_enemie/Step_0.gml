/// @description Aplicar Física Universal e Colisão

// O objeto filho (ex: obj_slimer) deve ter definido hsp ANTES
// de chamar event_inherited() ou este código.

// 1. Aplica Gravidade
vsp += grav;

// 2. --- COLISÃO VERTICAL (OBJETOS E TILEMAPS) ---

// A. Colisão com Objetos (obj_platform)
if (place_meeting(x, y + vsp, obj_platform))
{
    while (!place_meeting(x, y + sign(vsp), obj_platform))
    {
        y += sign(vsp);
    }
    vsp = 0;
}

// B. Colisão com Tilemap
// Note: 'tile_platform' deve ter sido inicializada no Create Event do obj_enemie
var _colide_v_tile = tilemap_get_at_pixel(tile_platform, x, y + vsp);

if (_colide_v_tile != 0)
{
    while (tilemap_get_at_pixel(tile_platform, x, y + sign(vsp)) == 0) 
    {
        y += sign(vsp);
    }
    vsp = 0;
}

// C. Aplica o movimento vertical
y += vsp;

// 3. --- COLISÃO HORIZONTAL E MOVIMENTO ---

// Checa a próxima posição X.
var _next_x = x + hsp;

// A. Colisão com Paredes/Objetos Laterais: Se for bater em algo
// --- CHECA OBJ_PLATFORM OU TILEMAP NA LATERAL ---
if (place_meeting(_next_x, y, obj_platform) || tilemap_get_at_pixel(tile_platform, _next_x, y) != 0) 
{
    // Resolve a colisão horizontal
    while (!place_meeting(x + sign(hsp), y, obj_platform) && tilemap_get_at_pixel(tile_platform, x + sign(hsp), y) == 0)
    {
        x += sign(hsp);
    }
    hsp = 0; // O inimigo para ao bater.
}

// B. Aplica Movimento Horizontal APÓS a colisão
x += hsp;

// 4. Animação Flip
if (hsp != 0) 
{
    // Vira o sprite para a direção do movimento.
    image_xscale = -sign(hsp);
}