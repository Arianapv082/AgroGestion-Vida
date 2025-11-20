Feature: Alerta de vencimiento de plaguicidas en AgroGestión&Vida
  Como agricultor
  Quiero recibir alertas cuando un plaguicida esté próximo a vencer
  Para evitar riesgos de salud
  Scenario Outline: Envío de alerta de plaguicida por fecha de vencimiento
    Given que el agricultor tiene plaguicidas registrados
    When el sistema detecta que la fecha de vencimiento de un plaguicida está dentro del rango de 15 días faltantes
    Then el sistema genera una notificación automática
      And envía un correo al correo registrado
      And envía un mensaje SMS al número registrado
      And el sistema muestra una alerta visual dentro de la pantalla “Pesticidas” indicando que el producto “X” está próximo a vencer
      And la alerta debe permanecer activa hasta que el producto sea reemplazado, actualizado o retirado del inventario
      | Producto         | Días restantes |
      | <producto>       | <dias>         |
    Examples:
      | producto     | dias |
      | Plaguicida A | 10   |
      | Plaguicida B | 5    |
  Scenario Outline: No hay envío de alerta de plaguicida por fecha de vencimiento
    Given que el agricultor tiene plaguicidas registrados
      And los plaguicidas tienen fechas de vencimiento que aún no están dentro del rango de 15 días establecido
    When el sistema verifica las fechas de vencimiento
    Then el sistema no envía ningún correo o mensaje SMS al agricultor
      And no se muestra ninguna alerta dentro de la pantalla “Pesticidas”
      And el sistema debe mantener el estado normal del inventario sin generar advertencias innecesarias

      | Producto         | Días restantes |
      | <producto>       | <dias>         |
    Examples:
      | producto     | dias |
      | Plaguicida A | 40   |
      | Plaguicida B | 22   |
