Feature: Mejorar mi Servicio en AgroGestión&Vida

  Como usuario
  Quiero tener la posibilidad de mejorar los servicios del producto
  Para acceder a más funciones y mejorar mi experiencia en el uso del producto

  Scenario Outline: Mejorar mi plan con el pago aceptado
    Given que el usuario quiere mejorar su plan actual y obtener más beneficios
      And su muestra la pantalla “Perfil del Usuario”
      And se muestre su información relativo al aplicativo
      And se muestre el botón “Membresía”
      And se redirige a la pantalla “Planes”
      And se mostrarán los planes disponibles
    When el usuario seleccione el plan
      And presione el botón “Pagar”
      And el pago sea aceptado
    Then el sistema redirigirá a la pantalla “Perfil del Usuario”
      And se mostrará un aviso indicando que el pago fue exitoso
      And se actualizará la información sobre el plan del usuario y podrá gozar de los beneficios del plan elegido

      | Plan seleccionado | Estado de pago |
      | <plan>            | <estado>       |

    Examples:
      | plan     | estado     |
      | Premium  | Aceptado   |
      | Oro      | Aceptado   |

  Scenario Outline: Mejorar mi plan, pero se rechaza el pago
    Given que el usuario quiere mejorar su plan actual y obtener más beneficios
      And su muestra la pantalla “Perfil del Usuario”
      And se muestre su información relativo al aplicativo
      And se muestre el botón “Membresía”
      And se redirige a la pantalla “Planes”
      And se mostrarán los planes disponibles
    When el usuario seleccione el plan
      And presione el botón “Pagar”
      And el pago sea rechazado
    Then el sistema mostrará un aviso indicando que el pago fue rechazado y que intente nuevamente

      | Plan seleccionado | Estado de pago |
      | <plan>            | <estado>       |

    Examples:
      | plan     | estado    |
      | Premium  | Rechazado |
      | Oro      | Rechazado |
