Feature: Registrar Síntomas en AgroGestión&Vida

  Como agricultor
  Quiero registrar los síntomas que pueda sentir
  Para añadirlo a un perfil de salud

  Scenario Outline: Registrar exitosamente los síntomas
    Given que el agricultor quiere registrar sus síntomas en la aplicación
      And se muestra la pantalla del Menu
      And se presione la opción “Perfil Sintomático”
      And se muestra la pantalla “Perfil Sintomático”
      And muestre el historial sintomatico
      And se muestre el label para registrar sintomas
      And se rellene el espacio en blanco
      And cumpla con los límites de caracteres permitidos
    When presione el icono del lapiz
    Then la aplicación lo registra automáticamente con la fecha actual del dispositivo
      And lo muestra al principio del historial sintomático

      | Sintoma      | Valides     |
      | <sintoma>    | <validar>   |

    Examples:
      | sintoma         | validación |
      | Dolor de cabeza | Sí         |
      | Náuseas         | Sí         |

  Scenario Outline: Registrar los síntomas con exceso de caracteres
    Given que el agricultor quiere registrar sus síntomas en la aplicación
      And se muestra la pantalla del Menu
      And se presione la opción “Perfil Sintomático”
      And se muestra la pantalla “Perfil Sintomático”
      And muestre el historial sintomatico
      And se muestre el label para registrar sintomas
      And se rellene el espacio en blanco
      And NO cumpla con los límites de caracteres permitidos
    When presione el icono del lapiz
    Then la aplicación mandara un aviso diciendo que se superó el máximo de caracteres permitidos
      And no registrara lo escrito en el label

      | Sintoma Largo           | Valides  |
      | <sintoma_largo>         | <validar>|

    Examples:
      | sintoma_largo                                        | validación |
      | Este es un texto demasiado largo para ser aceptado   | No         |
      | Sintoma que supera los límites permitidos            | No         |
