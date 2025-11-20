Feature: Cambio de idioma en la aplicación

  Como agricultor
  Quiero poder cambiar el idioma de la aplicación
  Para utilizarla en el idioma que me sea más cómodo

  Scenario Outline: Cambio de idioma exitoso (INPUT)
    Given que el agricultor está autenticado en la aplicación
    And se encuentra en la pantalla de "Perfil de Usuario" donde se muestra la opción "Idioma"
    When selecciona la opción "Idioma"
    And elige uno de los idiomas disponibles "<idioma>"
    Then la aplicación debe actualizar inmediatamente toda la interfaz al idioma seleccionado
    And guardar la preferencia para que se mantenga en próximos inicios de sesión
    And mostrar un mensaje indicando que el cambio se realizó correctamente

    Examples:
      | idioma   |
      | Español  |
      | Inglés   |
      | Quechua  |

  Scenario: No se pudo cambiar idioma
    Given que el agricultor intenta ingresar a la opción "Idioma" desde la pantalla de "Perfil de Usuario"
    When selecciona un idioma diferente
    And la aplicación no puede cargar los recursos de traducción por problemas de red, error del servidor o archivos dañados
    Then la aplicación debe mantener el idioma actual sin cambios
    And mostrar un mensaje indicando que no fue posible aplicar el cambio de idioma
    And sugerir reintentar más tarde o verificar la conexión a internet

