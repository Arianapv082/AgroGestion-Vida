Feature: Consejos de seguridad 

  Como agricultor
  Quiero recibir consejos de seguridad adaptados al tipo de tarea que esté realizando en el proceso de fumigación
  Para minimizar riesgos de intoxicaciones o accidentes

  Scenario Outline: Seguimiento de pautas de seguridad
    Given que el agricultor accede a la opción de “Fumigación” en la pantalla del menú de hamburguesa
      And el sistema muestra la pantalla de “Fumigación” con las pautas “Antes de la fumigación”, “Durante la fumigación” y “Después de la fumigación”
    When el agricultor selecciona la pauta “Antes de la fumigación”
      And el agricultor marca todos los pasos indicados dentro de la pantalla de la pauta “Antes de la fumigación”
    Then el sistema debe habilitar la siguiente pauta
      And el sistema debe mostrar un mensaje en pop-up confirmando que la pauta actual está completa

      | Pauta seleccionada     | Pasos completados |
      | <pauta>                | <completo>        |

    Examples:
      | pauta                  | completo |
      | Antes de la fumigación | Sí       |
      | Antes de la fumigación | Sí       |

  Scenario Outline: Sin seguimiento de pautas de seguridad
    Given que el agricultor accede a la opción de “Fumigación” en la pantalla del menú de hamburguesa
      And selecciona la pauta “Antes de la fumigación”
    When intenta avanzar a la siguiente pauta sin marcar los pasos requeridos
    Then el sistema debe bloquear el avance a la siguiente pauta
      And se muestra un mensaje en pop-up señalando que aún faltan pasos por completar
      And debe mantener la pauta actual seleccionada sin permitir saltarse pasos

      | Pauta seleccionada      | Pasos completados |
      | <pauta>                 | <completo>        |

    Examples:
      | pauta                  | completo |
      | Antes de la fumigación | No       |
      | Antes de la fumigación | No       |
