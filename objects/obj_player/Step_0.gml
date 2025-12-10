/// @description Core da Movimentação

// 1. PAUSA O JOGO DURANTE O DIÁLOGO
if (global.game_state == "Dialogo")
{
    // Se estiver em diálogo, não processa o restante do Step (movimento, pulo, etc.)
    exit; 
}


// --- LÓGICA DE INTERAÇÃO (NA PARTE DO INPUT) ---

// Distância máxima para interagir (o mesmo valor usado no pergaminho/cartaz)
var _distancia_max = 32; 
var _interact_target = noone;

// Se a tecla de interação (E) for pressionada
if (keyboard_check_pressed(ord("E")) && global.game_state == "Jogando") // Adicionamos checagem de estado para segurança
{
    // 1. CHECA SE EXISTE UM CARTAZ PRÓXIMO
    // Usa instance_nearest para encontrar a instância de cartaz mais próxima
    var _cartaz = instance_nearest(x, y, obj_poster);

    if (instance_exists(_cartaz) && point_distance(x, y, _cartaz.x, _cartaz.y) < _distancia_max)
    {
        _interact_target = _cartaz;
    }
    
    // 2. CHECA SE EXISTE UM PERGAMINHO PRÓXIMO (SÓ SE NADA FOI ENCONTRADO AINDA)
    if (!instance_exists(_interact_target))
    {
        var _pergaminho = instance_nearest(x, y, obj_parchment);

        if (instance_exists(_pergaminho) && point_distance(x, y, _pergaminho.x, _pergaminho.y) < _distancia_max)
        {
             _interact_target = _pergaminho;
        }
    }


    // 3. SE UM ALVO VÁLIDO FOI ENCONTRADO
    if (instance_exists(_interact_target))
    {
        // Cria a instância de diálogo e passa o texto
        var _dialogo_inst = instance_create_depth(0, 0, -9999, obj_dialog);
		_dialogo_inst.texto_para_exibir = _interact_target.dialogo_texto;
        
        // Se for um pergaminho, destrói após a leitura
        if (_interact_target.object_index == obj_parchment)
        {
			_dialogo_inst.next_action = 1;
            instance_destroy(_interact_target); 
        }
		else // Cartazes, NPCs ou qualquer outra coisa
		{
	        _dialogo_inst.next_action = 0; 
		}
    }
}


// Controle de movimentos

var _can_move = true;

// 1. --- INPUTS (Controles) ---
var _key_right = keyboard_check(vk_right) || keyboard_check(ord("D"));
var _key_left  = keyboard_check(vk_left)  || keyboard_check(ord("A"));
var _key_jump  = keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_up);

// 2. --- FUNÇÃO AUXILIAR: ESTAR NO CHÃO ---
// Define se o jogador está tocando o chão, checando Objetos E Tiles
var _on_ground = function() {
    // Checa colisão com objeto (obj_platform)
    if (place_meeting(x, y + 1, obj_platform)) {
        return true;
    }
    
    // Checa colisão com Tilemap no pixel abaixo
    var _tile_id = tilemap_get_at_pixel(tile_platform, x, y + 1);
    
    // Se o ID do tile for diferente de zero (tile vazio), há colisão.
    if (_tile_id != 0) {
        return true;
    }
    
    return false;
}

// 3. --- CÁLCULO DE MOVIMENTO ---
var _move = _key_right - _key_left;
hsp = _move * walk_spd;

vsp = vsp + grv; // Aplica gravidade

// 4. --- PULO ---
// Usa a função auxiliar para checar se está no chão
if (_on_ground()) && (_key_jump)
{
    vsp = jump_spd;
	audio_play_sound(snd_player_jump, 10, false);
}

// 5. --- COLISÃO HORIZONTAL (OBJETOS E TILEMAPS) ---

// 5a. Colisão com Objetos (obj_platform) - REVISADA
// Só checa colisão se o Player NÃO estiver no chão.
if (place_meeting(x + hsp, y, obj_platform) && !_on_ground()) // Checa o corpo todo
{
    // Resolve a colisão pixel por pixel e zera a velocidade horizontal.
    while (!place_meeting(x + sign(hsp), y, obj_platform))
    {
        x = x + sign(hsp);
    }
    hsp = 0; // PARA O MOVIMENTO HORIZONTAL
}

// 5b. Colisão com Tilemap (tile_platform) - CORRIGIDO
// Usa y - 1 (um pixel acima dos pés) para ignorar o chão
var _colide_h_tile = tilemap_get_at_pixel(tile_platform, x + hsp, y - 1); 

if (_colide_h_tile != 0) // Se o Tile não for vazio (colide)
{
    // Resolve a colisão pixel por pixel
    // Usa y - 1 no while loop também
    while (tilemap_get_at_pixel(tile_platform, x + sign(hsp), y - 1) == 0) 
    {
        x = x + sign(hsp);
    }
    hsp = 0; // PARA O MOVIMENTO HORIZONTAL (AGORA SÓ PARA EM PAREDES)
}

// 5c. APLICA O MOVIMENTO HORIZONTAL FINAL
x = x + hsp; // Movimenta o Player de acordo com a velocidade (zerada se bateu)

// 6. --- COLISÃO VERTICAL (Objetos E Tilesets) ---

// 6a. Colisão com Objeto (obj_platform)
if (place_meeting(x, y + vsp, obj_platform))
{
    // Aproximação: move pixel por pixel até tocar a borda
    while (!place_meeting(x, y + sign(vsp), obj_platform))
    {
        y = y + sign(vsp);
    }
    
    // CORREÇÃO ANTI-JITTER
    y = round(y); // Arredonda Y para o inteiro mais próximo
    
    // Zera velocidade após pouso/batida
    vsp = 0; 
}

// 6b. Colisão com Tilemap (tile_platform)
else if (tilemap_get_at_pixel(tile_platform, x, y + vsp) != 0)
{
    // Aproximação: move pixel por pixel até tocar a borda
    while (tilemap_get_at_pixel(tile_platform, x, y + sign(vsp)) == 0)
    {
        y = y + sign(vsp);
    }
    
    // CORREÇÃO ANTI-JITTER
    y = round(y); // Arredonda Y para o inteiro mais próximo
    
    // Zera velocidade após pouso/batida
    vsp = 0;
}

y = y + vsp; // Aplica o movimento vertical final


// 7. --- ANIMAÇÃO E FLIP DO SPRITE ---

// SE O PLAYER ESTIVER INVULNERÁVEL, SAIA DA ANIMAÇÃO NORMAL
if (invul_timer > 0)
{
    // A animação de 'hurt' roda aqui (opcional: image_speed = 0 para um frame fixo)
    // Se o sprite de dano tiver animação, ele rodará por si mesmo.
    // Garantimos que ele não volte para o sprite de corrida/pulo/idle.
    
    // IMPORTANTE: Se o invul_timer acabou neste frame, redefina o sprite
    if (invul_timer == 1) // O sprite será redefinido no último frame antes de timer=0
    {
        // Redefine para o estado de Idle (parado), permitindo a lógica normal abaixo retornar
        sprite_index = spr_player_idle; 
    }
    
    // Sai da lógica normal de animação, mas continua o Step Event.
    // Vamos pular o resto do bloco 7.
    // return; // Se você estiver usando GML moderno, pode usar 'continue' ou 'break' para pular, 
    // mas a forma mais segura é envolver o Bloco 7 em um 'if' statement maior.
    
    // Como o código Step é executado em sequência, vamos apenas sair daqui
    // para garantir que o código de corrida/pulo/idle não seja executado:
} 
else // SE O PLAYER NÃO ESTIVER INVULNERÁVEL (invul_timer == 0)
{
	// Inverter o sprite (olhar para esquerda ou direita)
	if (hsp != 0) image_xscale = sign(hsp);

	// Trocar sprites
	if (!_on_ground()) // Se não estiver no chão (usando a função auxiliar)
	{
	    sprite_index = spr_player_jump; // No ar
	    image_speed = 1; // Permite animação de pulo/queda
    
	}
	else // Está no chão
	{
	    image_speed = 1; 
	    if (hsp == 0)
	    {
	        sprite_index = spr_player_idle; // Parado
	    }
	    else
	    {
	        sprite_index = spr_player_run; // Correndo
	    }
	}
}

// --- 8. LÓGICA DE DANO POR PERIGO (ESPINHOS) ---

// 8a. Decrementa o contador de invulnerabilidade
if (invul_timer > 0)
{
    invul_timer--;
    
    // Alterna a flag para piscar o sprite
    if (invul_timer mod 4 == 0) // Pisca a cada 4 passos
    {
        is_flashing = !is_flashing;
    }
}
else
{
    is_flashing = false; // Garante que não está piscando quando vulnerável
}


// 8b. Checa a colisão com perigos SE ESTIVER VULNERÁVEL
if (invul_timer == 0)
{
    if (place_meeting(x, y, obj_hazards)) 
    {
        // Encontra o perigo com o qual está colidindo para pegar o valor do dano
        var _perigo = instance_place(x, y, obj_hazards);
        
        // 1. Perde uma vida
        global.lives -= _perigo.dano_valor; // Usa a variável do objeto pai
        show_debug_message("DANO! Vidas restantes: " + string(global.lives));
		
		audio_play_sound(snd_player_hurt, 20, false); // Som de dano
        
        // 2. Inicia o período de invulnerabilidade
        invul_timer = invul_duration;
		
		// Seta o sprite de 'hurt' (dano)
        sprite_index = spr_player_hurt; 
        image_index = 0; // Inicia a animação de 'hurt' do zero
        
        // 3. Aplica um pequeno 'knockback' vertical (opcional)
        vsp = -jump_spd / 2;
        
        // 4. Se vidas acabarem, Game Over (ou reinicia fase)
        if (global.lives <= 0)
        {
            // show_message("GAME OVER!"); 
            game_restart();
        }
    }
}