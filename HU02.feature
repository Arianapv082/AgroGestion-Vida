Feature: Monitoreo de síntomas en AgroGestión&Vida

  Como agricultor
  Quiero registrar mareos, náuseas u otros síntomas
  Para recibir recomendaciones basadas en mi salud

  Scenario Outline: Registro de síntomas
    Given que el agricultor desea registrar síntomas
    When selecciona la opción "Registrar síntomas" e ingresa la siguiente información:
      | Síntoma     | Intensidad | Fecha       |
      | <sintoma>   | <nivel>    | <fecha>     |
    Then el sistema guarda los síntomas registrados
    And los añade al historial de salud del agricultor

    Examples:
      | sintoma         | nivel     | fecha       |
      | Mareos          | Moderado  | 2025-03-14  |
      | Náuseas         | Alto      | 2025-03-14  |
      | Dolor de cabeza | Bajo      | 2025-03-14  |

  Scenario: Generación de recomendaciones
    Given que el agricultor tiene síntomas registrados en su historial de salud
    When accede a la sección "Recomendaciones de salud"
    Then el sistema muestra recomendaciones basadas en los síntomas registrados previamente
