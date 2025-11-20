Feature: Emisión de comprobantes de pago en AgroGestión&Vida

  Como usuario
  Quiero que se emitan comprobantes de pago
  Para facilitar mi gestión de gastos y verificar si se emitió el pago respectivo

  Scenario Outline: Generar un comprobante de pago
    Given que el usuario realiza un pago y quiere un comprobante de la acción
      And realiza el pago de la membresía desde la pantalla “Planes”
    When el sistema recibe la confirmación exitosa del pago
      And actualiza su plan
    Then el sistema emitirá un comprobante de pago al correo electrónico del usuario registrado

      | Monto pagado | Método de pago | Fecha        |
      | <monto>      | <metodo>       | <fecha>      |

    Examples:
      | monto  | metodo   | fecha       |
      | 25.00  | Tarjeta  | 2025-03-14  |
      | 40.00  | Yape     | 2025-03-14  |
