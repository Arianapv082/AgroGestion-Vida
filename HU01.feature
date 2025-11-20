Feature: Registro y acceso de usuario en AgroGestión&Vida

  Como agricultor
  Quiero registrarme en la aplicación AgroGestión&Vida
  Para acceder a un perfil personalizado donde pueda guardar mis datos,
  recibir recomendaciones de plaguicidas y llevar un control de mis cultivos


  Scenario Outline: Registro exitoso de nueva cuenta
    Given que el usuario desea crear una cuenta en AgroGestión&Vida
    And completó correctamente todos los campos obligatorios del formulario
    When confirma la acción presionando el botón "Registrar"
    Then el sistema crea la cuenta correctamente
    And muestra el mensaje "Registro exitoso"

    Examples:
      | Nombre completo   | DNI       | Correo electrónico       | Contraseña   | Teléfono   | Rol           |
      | Juan Pérez        | 45123678  | juan.perez@mail.com      | JuPe@2024    | 987456321  | Agricultor    |
      | Marta Aguilar     | 75412369  | m.aguilar@gmail.com      | MaAg#55      | 912345678  | Administrador |
      | Carlos Ramírez    | 68974512  | carlos.r@outlook.com     | Cr2025!      | 999888777  | Agricultor    |


  Scenario Outline: Inicio de sesión exitoso y acceso al perfil
    Given que el usuario ya se encuentra registrado en AgroGestión&Vida
    When ingresa sus credenciales válidas en la pantalla de inicio de sesión
    Then el sistema le permite acceder a su perfil personalizado según su rol

    Examples:
      | Correo electrónico       | Contraseña |
      | juan.perez@mail.com      | JuPe@2024  |
      | m.aguilar@gmail.com      | MaAg#55    |
      | carlos.r@outlook.com     | Cr2025!    |
