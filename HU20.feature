Feature: Acceso a capacitaciones 
  Como agricultor
  Quiero acceder a capacitaciones desde la aplicación
  Para aprender mejores prácticas agrícolas
  Scenario Outline: Acceso a capacitaciones
    Given que el agricultor se encuentra autenticado en la aplicación
      And se encuentra en el menú de hamburguesa donde aparece la opción “Capacitaciones”
    When selecciona la opción “Capacitaciones”
      And elige una capacitación disponible de la lista (video)
    Then la aplicación debe mostrar el contenido de la capacitación seleccionada dependiendo del nivel de suscripción que tenga el agricultor
      And permitir reproducir el video o visualizar la información sin errores

      | Capacitación seleccionada | Nivel de suscripción |
      | <capacitacion>            | <suscripcion>        |

    Examples:
      | capacitacion                 | suscripcion |
      | Manejo seguro de plaguicidas | Básico      |
      | Fertilización eficiente      | Premium     |

  Scenario Outline: No hay acceso a capacitaciones
    Given que el agricultor ingresa a la opción “Capacitaciones” desde el menú de hamburguesa
    When la aplicación intenta cargar la lista de capacitaciones
      And ocurre un error con la aplicación o no hay capacitaciones registradas
    Then la aplicación debe mostrar un mensaje indicando que no fue posible cargar el contenido
      And sugerir revisar la conexión o reintentar más tarde
      And en caso de no haber contenido, mostrar el mensaje “No hay capacitaciones disponibles por el momento”
      | Estado del sistema | Resultado mostrado                              |
      | <estado>           | <resultado>                                     |
    Examples:
      | estado                | resultado                                          |
      | Error de conexión     | “No fue posible cargar el contenido”               |
      | Sin registros         | “No hay capacitaciones disponibles por el momento” |
