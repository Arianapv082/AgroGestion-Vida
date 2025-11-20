Feature: Login seguro

  Como agricultor
  Quiero iniciar sesión con mi correo y contraseña
  Para acceder a la pantalla principal de la aplicación

  Scenario Outline: Inicio de Sesión
    Given que el agricultor se ha registrado
    When el agricultor rellena los campos “Correo” y “Contraseña” que anteriormente ha registrado
      And le da click al botón “Iniciar Sesión”
    Then el sistema lo redirige a la pantalla principal de la aplicación

      | Correo       | Contraseña     |
      | <correo>     | <contrasena>   |

    Examples:
      | correo                | contrasena |
      | juan@mail.com         | 12345678   |
      | maria.agro@mail.com   | seguro2025 |

  Scenario Outline: Olvidó su contraseña
    Given que el agricultor se ha registrado
    When el agricultor rellena los campos “Correo” y “Contraseña” que anteriormente ha registrado
      And le click al botón “Iniciar Sesión”
      And el sistema no valida su contraseña
      And el sistema muestra un mensaje en pop-up diciendo “Datos de contraseña incorrectos”
    Then el agricultor le da click a la opción “¿Olvidó su contraseña?”
      And lo redirige a la pantalla de “Cambiar contraseña”

      | Correo       | Contraseña inválida |
      | <correo>     | <contrasena_invalida> |

    Examples:
      | correo                | contrasena_invalida |
      | juan@mail.com         | 9999                |
      | maria.agro@mail.com   | claveincorrecta     |
