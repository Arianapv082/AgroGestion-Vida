Feature: Historial de reportes de salud
  Como agricultor
  Quiero que la aplicación AgroGestion&Vida genere un historial o resumen de mis reportes de salud
  Para poder mostrarlo fácilmente a un médico
  Scenario Outline: Acumulación de reportes de salud
    Given que el agricultor registra cómo se siente mediante la opción de reportes de salud
    And desea añadir un nuevo estado al historial
    When ingresa un nuevo reporte seleccionando los siguientes datos:
      | Síntoma o descripción |
      | <reporte>             |
    Then el sistema guarda el reporte
    And lo añade al historial acumulado de salud del agricultor

    Examples:
      | reporte                    |
      | Dolor de cabeza leve       |
      | Náuseas y mareos           |
      | Cansancio extremo          |
      | Sin síntomas, solo cansado |

  Scenario Outline: Descarga de reportes
    Given que el agricultor ha registrado uno o varios síntomas previamente
    And desea revisar su evolución de salud
    When accede a la sección "Historial de síntomas" y selecciona la siguiente opción:
      | Acción       |
      | <accion>     |
    Then el sistema muestra el historial acumulado de todos los síntomas registrados
    And permite la descarga de un reporte con dicha información
    Examples:
      | accion            |
      | Ver historial     |
      | Descargar reporte |
