Feature: Alerta de limpieza de herramientas después de fumigar

  Como agricultor
  Quiero recibir un recordatorio para limpiar mi mochila y equipos después de fumigar
  Para evitar contaminación

  Scenario Outline: Visualización del checklist "Después de fumigar"
    Given que el agricultor inicia la sección de Fumigación en la aplicación
    And se encuentra revisando el checklist correspondiente
    When accede al apartado "Después" dentro del checklist y visualiza las siguientes tareas:
      | Tarea                         |
      | <tarea1>                      |
      | <tarea2>                      |
    Then el sistema muestra los recordatorios relacionados con la limpieza de la mochila y equipos utilizados
    And confirma que las tareas pertenecen a la etapa "Después de fumigar"

    Examples:
      | tarea1                      | tarea2                        |
      | Limpiar mochila             | Enjuagar embases              |
      | Revisar filtros             | Secar equipo antes de guardar |

  Scenario Outline: Activación del recordatorio de limpieza
    Given que el agricultor ha completado una fumigación
    And se encuentra en la sección "Después" del checklist
    When marca las siguientes tareas o finaliza el apartado
    Then el sistema envía un recordatorio indicando que debe limpiar su mochila y equipos para evitar contaminación
    And la alerta queda registrada en el historial de recordatorios
