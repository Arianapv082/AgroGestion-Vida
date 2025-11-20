Feature: Soporte en tiempo real en AgroGestión&Vida

  Como agricultor
  Quiero contactar por chat o llamada a un asesor agrícola
  Para resolver dudas sobre el uso de químicos

  Scenario Outline: Contacto con soporte
    Given que el agricultor requiere ayuda de soporte
      And presiona la opción que se encuentra en la parte inferior de la pantalla de la aplicación “Escríbenos”
      And se muestra la pantalla “Soporte”
      And se muestra el cuadro para escribir en el chat de asesor
      And se muestra la opción “Llamar” para poder contactarse mediante teléfono con un asesor
    Then la aplicación debe iniciar la comunicación
      And mostrará un mensaje indicando que un asesor responderá en breve (chat)
      And en caso de llamada, se activará la función de llamada contactándolo con un asesor disponible

      | Método_contacto |
      | <metodo>        |

    Examples:
      | metodo  |
      | Chat    |
      | Llamada |

  Scenario Outline: No hubo contacto con soporte
    Given que el agricultor acceder a la pantalla de Soporte
    When el agricultor intenta comunicarse con Soporte mediante chat o llamada
      And no hay asesores disponibles
    Then la aplicación debe mostrar un aviso indicando que no es posible establecer el contacto en ese momento
      And la aplicación indica mediante un mensaje que envíe su mensaje por chat y cuando un asesor se encuentre disponible, le responderá inmediatamente

