/// @description Definir Sprite Baseado na Room

var _nome_da_room = room_get_name(room); // Obtém o nome da Room atual (ex: "rm_fase_2")

switch (_nome_da_room)
{
    case "rm_level1":
    case "rm_level2":
        // Plataforma para a floresta (seu tema atual)
        sprite_index = spr_platform1; 
        break;
        
    case "rm_level3":
        // Exemplo: Introduzindo o tema de caverna (para perigos estáticos)
        sprite_index = spr_platform3;
        break;
        
    case "rm_level4":
        // Exemplo: Tema de montanha
        sprite_index = spr_platform3;
        break;
        
    // Adicione mais casos conforme você cria novas Rooms
    
    default:
        // Usa um sprite padrão ou de erro caso o nome da Room não seja encontrado
        sprite_index = spr_platform1; 
        break;
}