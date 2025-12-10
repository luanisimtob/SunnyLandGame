/// @description Configuração de Interação

var _nome_da_room = room_get_name(room);

switch (_nome_da_room)
        {
            case "rm_level1":
                dialogo_texto = "Hmm, um pergaminho?! O que sera que temos aqui? \n'Seus amigos agora sao meus. \nVenha me enfrentar se quiser salva-los.'";
                break;
				
			case "rm_level2":
                dialogo_texto = "'Entao voce encontrou as frutas… \nOtimo. Quero ver ate onde sua forca vai.\n Estamos apenas comecando... \nContinue me seguindo, se puder.'";
                break;
				
			case "rm_level3":
				dialogo_texto = "'Voce esta se achando o espertinho, nao e mesmo? \nUm obstaculo ou outro nao sao pareo para voce? \nVamos como voce lida com meus aliados adiante...'";
                break;
				
			case "rm_level4":
				dialogo_texto = "'Ate que voce nao esta indo mal... \nSera?'";
                break;
				
			case "rm_level5":
				dialogo_texto = "'Voce não desiste dos seus amigos, nao e mesmo? \nSera que você da conta do próximo desafio?'";
                break;
				
			case "rm_level6":
				dialogo_texto = "'Wow! Estou imporessionado com sua habilidade! Acho que finalmente você está preparado para me enfrentar!'";
                break;

        }




// Flag para saber se o Player está no alcance
pode_interagir = false;