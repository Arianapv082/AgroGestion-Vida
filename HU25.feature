Feature: Visualización del perfil de usuario en AgroGestión&Vida

  Como usuario
  Quiero visualizar mi perfil de usuario
  Para comprobar y ver los datos personales que tengo registrados en la aplicación

  Scenario Outline: Visualizar perfil de Usuario
    Given que el usuario quiere visualizar su perfil
      And se muestre la pantalla “Página Principal”
      And se muestre el botón “Perfil”
    When interactúe con el botón “Perfil”
    Then el sistema mostrará la pantalla “Perfil de Usuario”
      And se visualiza un saludo con el nombre del Usuario
      And se visualizará su información relativa a la aplicación
      And se visualizarán botones para ir al Foro y al ajuste de la membresía

      | Pantalla inicial     | Botón seleccionado |
      | <pantalla>           | <boton>           |

    Examples:
      | pantalla          | boton  |
      | Página Principal  | Perfil |
      | Página Principal  | Perfil |
