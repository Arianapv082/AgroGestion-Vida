Feature: Generación de código de verificación por SMS

  Como agricultor
  Quiero recibir un código de verificación por SMS
  Para garantizar un acceso seguro y protegido

  Scenario Outline: Envío de código por SMS exitoso
    Given que el agricultor ha registrado su número
    When se encuentra en la pantalla de inicio para iniciar sesión
      And al presionar el botón “Iniciar Sesión” se muestra un cuadro en medio de la pantalla diciendo: “Verifique el código de 6 dígitos que se le ha enviado por mensaje SMS”
      And se muestra un cuadro de texto para ingresar el código
      And debajo del cuadro de texto se muestra un tiempo de expiración del código
    Then el sistema genera un código de verificación único de 6 dígitos
      And el sistema envía el código al número registrado mediante SMS
      And el sistema permite ingresar el código recibido

      | Número registrado | Estado código |
      | <numero>          | <estado>      |

    Examples:
      | numero     | estado     |
      | 987654321  | Enviado    |
      | 912345678  | Enviado    |

  Scenario Outline: Validación del código de verificación
    Given que el agricultor ha recibido un código de verificación
    When ingresa el código en el cuadro de texto dentro del cuadro de verificación
    Then el sistema valida que el código ingresado coincide con el enviado
      And permite el acceso a la aplicación si el código es correcto
      And muestra un mensaje de error si el código es incorrecto
      And debajo del mensaje de expiración de código se muestra una opción para “Reenviar código”

      | Código ingresado | Resultado    |
      | <codigo>         | <resultado>  |

    Examples:
      | codigo | resultado |
      | 123456 | Correcto  |
      | 112233 | Incorrecto |
