Feature: Panel comparativo de productividad 

  Como Administrador
  Quiero visualizar un panel comparativo de la productividad entre parcelas y trabajadores
  Para identificar buenas prácticas y áreas que requieren intervención

  Scenario Outline: Visualización del panel comparativo
    Given que el Administrador se encuentra en el menú principal
    When selecciona la opción "Comparaciones de rendimiento"
    Then el sistema muestra el panel con métricas de productividad para cada parcela según los siguientes datos:
      | Parcela   | Trabajador | Cultivo   | Producción (kg) | Eficiencia (%) |
      | <parcela> | <trabajador> | <cultivo> | <produccion> | <eficiencia>    |
    And el panel se actualiza automáticamente cada 24 horas

    Examples:
      | parcela | trabajador  | cultivo  | produccion | eficiencia |
      | 1       | Juan Pérez  | Maíz     | 1200       | 85         |
      | 2       | Ana Ruiz    | Trigo    | 950        | 78         |
      | 3       | Luis Gómez  | Tomate   | 400        | 92         |

  Scenario: Comparación entre trabajadores y parcelas
    Given que el panel está visible
    When el Administrador interactúa con el gráfico o las listas del panel
    Then el sistema debe permitir filtrar o comparar la productividad de diferentes trabajadores 
    And parcelas para la toma de decisiones.
