Feature: Reporte Estadístico
  Como Administrador
  Quiero poder tener acceso a los reportes individuales de mis trabajadores
  Para monitorear su desempeño y asegurar el cumplimiento de las tareas asignadas

  Scenario Outline: Visualización de Reportes Individuales
    Given que el Administrador accede a la Zona Administrativa
    And selecciona la opción "Reportes"
    When selecciona un trabajador específico de la lista:
      | Trabajador |
      | <trabajador> |
    Then el sistema debe mostrar un reporte detallado con el historial de aplicación de plaguicidas 
    (fecha, cantidad, tipo), protocolos cumplidos y productividad (si aplica)
    And debe permitir la descarga del reporte en formato digital
    Examples:
      | trabajador      |
      | Juan Pérez      |
      | María López     |
      | Carlos Ramírez  |

  Scenario Outline: Monitoreo de Cumplimiento de Tareas
    Given que el reporte individual está activo
    When el Administrador revisa la sección de cumplimiento seleccionando:
      | Sección |
      | <seccion> |
    Then el sistema debe mostrar un indicador claro sobre el porcentaje de tareas de fumigación y 
    limpieza que el trabajador ha marcado como completadas
    Examples:
      | seccion       | porcentaje_completado |
      | Cumplimiento  | 80%                   |
      | Progreso      | 65%                   |
      | Verificación  | 92%                   |
