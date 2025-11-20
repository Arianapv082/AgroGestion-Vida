Feature: Notificación de vencimiento de productos químicos

  Como Agricultor
  Quiero recibir alertas cuando un plaguicida esté próximo a vencer
  Para evitar su uso y reducir riesgos para mi salud y el cultivo

  Scenario Outline: Notificación de vencimiento próximo
    Given que un plaguicida registrado en el inventario tiene fecha de vencimiento dentro de los próximos <dias_restantes> días
    And el plaguicida tiene la siguiente información:
      | Plaguicida    | Cultivo  | Cantidad disponible |
      | <plaguicida>  | <cultivo> | <cantidad>        |
    When el sistema realiza la verificación de vencimientos
    Then el sistema muestra una alerta visual en la pantalla "Plaguicidas"
    And envía una notificación automática al agricultor vía <medio_notificacion>
    And la alerta permanece activa hasta que el producto sea retirado o actualizado en el inventario

    Examples:
      | plaguicida    | cultivo  | cantidad | dias_restantes | medio_notificacion |
      | Herbicida A   | Maíz     | 20 L     | 10             | Push               |
      | Insecticida B | Trigo    | 15 L     | 7              | Correo             |
      | Fungicida C   | Tomate   | 5 L      | 3              | SMS                |

  Scenario: Sugerencia de alternativa tras alerta
    Given que se ha activado una alerta de vencimiento para un plaguicida con la siguiente información:
    When el agricultor interactúa con la alerta
    Then el sistema sugiere alternativas menos tóxicas para el mismo cultivo
