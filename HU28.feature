Feature: Disponibilidad del sistema en AgroGestión&Vida

  Como usuario
  Quiero que la aplicación esté disponible en cualquier momento del día
  Para hacer uso de ella en el momento que requiera

  Scenario Outline: Uso en cualquier momento del día
    Given que el usuario quiere usar el aplicativo
      And está en un horario no comercial
    When acceda a la aplicación
    Then el sistema debe cargar la pantalla de inicio
      And permitir el uso sin errores

      | horario          |
      | <horario>        |

    Examples:
      | horario        |
      | 03:15 AM       |
      | 11:40 PM       |

  Scenario Outline: Aviso informativo durante mantenimiento del sistema
    Given que el usuario quiera usar el aplicativo
      And este está en mantenimiento programado
      And se halla avisado de este previamente
    When el usuario accede a la aplicación
    Then el sistema mostrará un aviso indicando que el sistema no está disponible por mantenimiento

      | estado_mantenimiento |
      | <estado>             |

    Examples:
      | estado      |
      | Activo      |
      | En proceso  |
