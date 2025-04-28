final Map<String, String> esES = {
  'app_name': "Simulador de Imp's Adventure",
  'action_settings': "Ajustes",
  'normal_dice': "Dados a usar",
  'special_dice': "Dados de la suerte",
  'stars_number': "Stars",
  'position': "Posición",
  'use_smart': "Lucky Dices Optimization",
  'use_no_speical_in_19': "No hay suerte en el 19",
  'use_lucky_card': "Optimizar tarjeta de la suerte",
  'use_karma_out': "Salvarse del Karma",
  'parameters_label': "Parámetros de la Simulación",
  'start_simulation': "Iniciar Simulación",
  'stop_simulation': "Detener Simulación",
  'simulation_stoped': "Simulación Interrumpida",
  'simulation_stop_text': "¿Quieres cancelar la simulación?",
  'simulation_stop_title': "Cancelar Simulación",
  'information': "Información",
  'hint1':
      "El Simulador de Imp's Adventure te va a permitir simular las tiradas de dados para estimar las probabilidades de ganar los distintos premios.",
  'hint2':
      "Debe introducir la cantidad de dados normales que piensa usar, la cantidad de dados de la suerte que ha conseguido, y la posición actual en el tablero (número de casilla, entre 1-20, y 0 la posición inicial). La aplicación va a realizar miles de simulaciones (configurable) para estimar los posibles resultados.",
  'hint3':
      "Basado en estos resultados estimados, podrá decidir con mayor precisión qué cantidad de dados comprar con gemas o dinero.",
  'copyright': "HestinGames © 2020",
  'simulating_label': "Simulación en curso",
  'min': "Min",
  'max': "Max",
  'average': "Promedio",
  'probabilities': "Probabilidades",
  'results': "Resultados de la Simulación",
  'simulations': "Simulaciones",
  'mushroom_level': "Nivel",
  'simulating': "Simulando...",
  'required_fields': "Todos los campos son obligatorios",
  'mushroom_field_validation':
      "El nivel de la casilla del Hongo debe estar entre 1 y 3",
  'mushroom_field_validation_error': "Error de validación del hongo",
  'strategies': "Estrategias",
  'active_strategies': "Estrategias Activas",
  'pass_strategies': "Estrategias Pasivas",
  'optimize_lucky_dices_hint':
      "Cuando se tiene un único dado de la suerte, este es utilizado solamente para obtener otro.",
  'strategy_not_in_19_hint':
      "No utilizar el dado de la suerte para obtener otro dado de la suerte cuando estas en la casilla 19.",
  'strategy_smart_lucky_card_hint':
      "Utilizar el dado de la suerte (con el numero 5) con la tarjeta de la suerte activa para obtener otro dado de la suerte y avanzar 10 casillas.",
  'strategy_karma_out_hint':
      "Utilizar el dado de la suerte extra para salir de la casa del Karma.",
  'strategy_not_in_19_help':
      "No hay suerte en el 19: No utilizar el dado de la suerte para obtener otro dado de la suerte cuando estas en la casilla 19.",
  'strategy_smart_lucky_card_help':
      "Optimizar tarjeta de la suerte: Utilizar el dado de la suerte (con el numero 5) con la tarjeta de la suerte activa para obtener otro dado de la suerte y avanzar 10 casillas.",
  'strategy_karma_out_help':
      "Salvarse del Karma: Utilizar el dado de la suerte extra para salir de la casa del Karma.",
  'strategy_active_hint':
      "Todas las estrategias activas se pueden activar o desactivar en las configuraciones.",
  'pass_strategy_save_dice_hint':
      "Cuando solo te queda un dado y estas a una o dos estrellas de obtener la siguiente recompensa, guardarlo para obtener dos estrellas por él.",
  'pass_strategy_end_get_dices_hint':
      "Cuando no tienes más dados normales y aun tienes dados de la suerte se intentarán optimizar para obtener más dados. Si no es posible se usará el número 6.",
  'position_validation': "La posición debe estar entre 0 and 20",
  'position_validation_error': "Error de validación de posición",
  'help': "Ayuda",
  'donate': "Donaciones",
  'donate_text1': "¡Cualquier ayuda es buena!",
  'donate_text2':
      "¡Hola! Soy un desarrollador y jugador apasionado de Idle Heroes que ha creado esta app para ayudarte a dominar el evento. Si te gusta mi trabajo y quieres que siga mejorando esta aplicación (¡y creando otras igual de geniales!), puedes apoyarme de varias maneras. ¡Tu apoyo realmente marca la diferencia! 😊",
  'parameters': "Parámetros:",
  'save': "Guardar",
  'configs': "Ajustes",
  'configs_saved': "Ajustes guardados.",
  'configs_saved_text': "Todos los ajustes se han guardado correctamente.",
  'configs_alert':
      "1 000 000 de simulaciones puede ser muy agresivo para su teléfono, tenga cuidado.",
  'config_text':
      "Puede configurar la cantidad de simulaciones del juego que desee realizar. Tenga en cuenta que mientras más simulaciones, más demandante será el proceso para su teléfono móvil.",
  'config_text_strategy':
      "Puede activar o desactivar las estrategias a utilizar en la simulación, tenga en cuenta que cada estrategia puede ser positiva o negativa según la situación.",
  'config_text_strategy_2':
      "Mientras más estrategias activas, más costoso será el proceso de simulación para su dispositivo.",
  'board_positions': "Posiciones del Tablero:",
  'help_text_1':
      "Imp's Adventure Simulator es un simulador para el evento Imp's Adventure dentro del juego Idle Heroes. Su objetivo es calcular, con la mayor precisión posible, cuáles son sus posibilidades de obtener los distintos premios disponibles a partir de los parámetros ofrecidos por usted.",
  'help_parameters_1':
      "Número de la casilla donde se encuentra su Imp actualmente.",
  'help_parameters_2': "Número de estrellas que ha ganado hasta el momento.",
  'help_parameters_3': "Cantidad de dados normales que piensa emplear.",
  'help_parameters_4': "Cantidad de dados de la suerte que posee.",
  'help_parameters_5':
      "Nivel actual de la casilla número 4, donde está el primer hongo.",
  'help_parameters_7':
      "Nivel actual de la casilla número 11, donde está el segundo hongo.",
  'help_parameters_8':
      "Nivel actual de la casilla número 18, donde está el último hongo.",
  'help_parameters_6':
      "Optimizar dados de la suerte: Cuando se tiene un solo dado de la suerte, este dado se utilizará únicamente para caer nuevamente en la Casa del Dado de la Suerte (casilla #20), para así obtener un nuevo dado de la suerte. Esto garantiza que en cada vuelta al tablero tendrá al menos una tirada \"adicional\".",
  'help_text_3':
      "En los ajustes podrá especificar la cantidad de simulaciones que desea realizar. Tenga en cuenta que mientras más simulaciones se realicen, más demandante será el proceso para su teléfono.",
  'help_text_4':
      "Esta aplicación fue desarrollada de manera gratuita para la comunidad de Idle Heroes. Muchos de los recursos gráficos y los términos que se utilizan son propiedad de DHGames y todos los derechos son reservados a ellos.",
  'help_text_5': "Cualquier duda o sugerencia puede escribirnos a:",
  'help_text_6':
      "Si quiere ayudarnos a seguir mejorando esta aplicación y a poder crear nuevas herramientas para la comunidad de Idle Heroes hágalo aquí:",
  'close_confirm_tile': "Salir de la Aplicación",
  'close_confirm_text': "¿Está seguro que quiere salir de la aplicación?",
  'yes': "Si",
  'no': "No",
  'of': "de",
  'email': "hestingames@gmail.com",
  'version': "Versión 1.16",
  'resources': "Recursos Estimados",
  'paypal3': "¡Quiero Ayudar!",
  'paypal2':
      "Por políticas de Google no podemos poner el enlace a nuestro PayPal para recibir donaciones, si realmente quiere apoyar este proyecto envíenos un correo y le responderemos con los datos necesarios para que pueda ayudarnos. Gracias.",
  'resources_hint':
      "No se tienen en cuenta los recursos obtenidos ni el nivel de las casillas antes de la simulación.",
  'help_subject': "Solicitud de Asistencia",
  'donate_subject': "Donación de Tarjeta de Regalo de Google Play",
  'donate_paypal_subject': "Quiero hacer una donación",
  'email_chooser': "Selecciona un cliente de correo:",
  'activeTarot': "Tarjeta de tarot activa",
  'noActiveTarot': "Ninguna tarjeta activa",
  'coffe_here': "Café Aqui ☕ !",
  'buy_coffee': "Regalar Café",
  'obtainedCards': "Total de tarjeta obtenidas",
  'activeCardsHelp':
      "Tarjeta activa: Permite especificar si tienes una tarjeta del tarot activa en el momento de realizar la simulación.",
  'paypal': "Donación con PayPal",
  'giftcard': "Tarjeta de Regalo de Google Play",
  'giftcard_hint':
      "Puedes ayudarme a seguir mejorándo la APP y a crear muchas más increíbles simplemente invitándome a un café ☕. ¡Tu apoyo hace la diferencia!",
  'shared_title':
      "*Prueba este emulador genial para el evento Imp's Adventure del Idle Heroes.*",
  'shared_via': "Compartir en:",
  'rate_title': "¿Te gusta la aplicación?",
  'rate_body': "Por favor valóranos en Google Play",
  'rate_yes': "¡Si Quiero!",
  'rate_late': "Despues",
  'rate_never': "No quiero",
  'collaborate_title': "Colaborar 💪!",
  'collaborate':
      "Si eres desarrollador o diseñador y te gustaría sumarte a este proyecto (¡o ayudarme con otras ideas geniales que tengo en mente!), ¡escríbeme! Me encantaría colaborar contigo y crear cosas increíbles juntos. Contáctame a este email 📧",
  'collaborate_email': "Enviame un email",
  'simulation_completed': "Simulación terminada",
  'simulation_completed_text':
      "La simulación ha terminado. Puedes ver los resultados en la sección Resultados.",
  'reset_parameters': "Reiniciar Parámetros",
  'reset_parameters_text': "¿Está seguro que desea reiniciar los parámetros?",
  'cancel': "Cancelar",
  'confirm': "Confirmar",
  'stop_simulation_title': "Detener Simulación",
  'stop_simulation_text': "¿Está seguro que desea detener la simulación?",
};
