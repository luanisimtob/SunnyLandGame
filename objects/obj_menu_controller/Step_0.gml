/// @description Navegação e Ações

// --- CONTROLE DE NAVEGAÇÃO ---
var _left = keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"));
var _right = keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"));
var _select = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);

// Mover direita
if (_right) {
    selectedIndex++;
	audio_play_sound(snd_menu_switch, 1, false);
    // Se passar do último, volta para o primeiro (loop)
    if (selectedIndex >= array_length(menuButtons)) {
        selectedIndex = 0;
    }
}

// Mover para esquerda
if (_left) {
    selectedIndex--;
	audio_play_sound(snd_menu_switch, 1, false);
    // Se for menor que 0, vai para o último
    if (selectedIndex < 0) {
        selectedIndex = array_length(menuButtons) - 1;
    }
}

// --- EFEITO VISUAL (HOVER) ---
// Loop para atualizar todos os botões
for (var i = 0; i < array_length(menuButtons); i++) {
    var _btn = menuButtons[i];
    
    if (i == selectedIndex) {
        // _btn.image_index = 1; //troca a imagem do botão
        _btn.image_xscale = lerp(_btn.image_xscale, 1.1, 0.1);
        _btn.image_yscale = lerp(_btn.image_yscale, 1.1, 0.1);
    } else {
        // btn.image_index = 0;
        _btn.image_xscale = lerp(_btn.image_xscale, 1.0, 0.1);
        _btn.image_yscale = lerp(_btn.image_yscale, 1.0, 0.1);
    }
}

// --- AÇÃO DOS BOTÕES ---
if (_select) {
    switch (selectedIndex) {
        case 0:
            room_goto_next();
            break;
            
        case 1:
            game_end();
            break;
    }
}