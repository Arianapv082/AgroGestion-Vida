Feature: Recomendación de equipos de protección
  Como agricultor
  Quiero que la aplicación me sugiera guantes, mascarilla o ropa adecuada según el plaguicida que use
  Para reducir riesgos a mi salud durante el trabajo en el campo

  Scenario Outline: Recomendación según la selección del plaguicida
    Given que el agricultor desea recibir recomendaciones de equipos de protección
    And se encuentra en la pantalla de selección de plaguicidas
    When selecciona el siguiente plaguicida:
      | Plaguicida   |
      | <plaguicida> |
    Then el sistema identifica el tipo de plaguicida
    And muestra las siguientes recomendaciones de equipos de protección:
      | Equipo recomendado |
      | <recomendacion1>  |
      | <recomendacion2>  |
      | <recomendacion3>  |
    Examples:
      | plaguicida   | recomendacion1     | recomendacion2   | recomendacion3     |
      | Glifosato    | Guantes de nitrilo | Mascarilla N95   | Ropa impermeable   |
      | Malatión     | Guantes largos     | Protector facial | Mandil resistente  |
      | Clorpirifos  | Guantes de goma    | Respirador P100  | Goggles de seguridad |

  Scenario: Visualización de los equipos recomendados
    Given que el agricultor ha seleccionado fumigación
    And necesita recibir sugerencias de equipos adecuados
    When accede a la sección de fumigación y selecciona el momento del proceso:
    Then el sistema muestra los equipos adecuados como guantes, mascarilla y ropa recomendada
    And presenta la información en formato checklist según el plaguicida elegido
