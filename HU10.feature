Feature: Registro de aplicación de plaguicidas en AgroGestión&Vida

  Como agricultor
  Quiero registrar la fecha, tipo y cantidad de plaguicida aplicado en cada cultivo
  Para llevar un control preciso y evitar el uso excesivo o repetido que pueda afectar mi salud o el rendimiento del cultivo

  Scenario: Registro exitoso de aplicación
    Given que el agricultor accede al módulo de registro de plaguicidas aplicados
    When ingresa la siguiente información:
      | Tipo de plaguicida | Cantidad utilizada | Fecha       | Cultivo tratado |
      | <plaguicida>       | <cantidad>        | <fecha>     | <cultivo>       |
    Then el sistema guarda el registro en el historial de aplicaciones del agricultor
    And actualiza el inventario de plaguicidas restando la cantidad aplicada

    Examples:
      | plaguicida      | cantidad | fecha       | cultivo     |
      | Herbicida A     | 2 L      | 2025-03-15  | Maíz        |
      | Insecticida B   | 1.5 L    | 2025-03-15  | Trigo       |
      | Fungicida C     | 0.8 L    | 2025-03-15  | Tomate      |

  Scenario: Alerta por dosis excesiva
    Given que el agricultor intenta registrar la aplicación de un plaguicida
    When ingresa una cantidad que excede la dosis recomendada para ese plaguicida y cultivo
    Then el sistema emite una alerta automática de "dosis incorrecta"
    And solicita al usuario confirmar si desea registrar esa cantidad a pesar de la advertencia
