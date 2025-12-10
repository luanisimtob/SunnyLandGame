/// @description Lógica de Spawn

// criando as nuvens
if (qtd_nuvens < limite_nuvens)
{
    // 1. CALCULA POSIÇÃO DE SURGIMENTO (Spawn)
        
	var _spawn_x = irandom_range(0, 1920); 
    
    // Altura: Escolhe um ponto aleatório no topo da tela
    var _spawn_y = irandom_range(camera_get_view_y(view_camera[0]) - 50, camera_get_view_y(view_camera[0]) + 100);

    // 2. CRIA A NUVEM
    instance_create_layer(_spawn_x, _spawn_y, "Cloud", obj_cloud); 


    qtd_nuvens += 1; 
}