Feature: Validación de reportes de cultivos 

  Como Administrador
  Quiero poder revisar y aprobar los reportes de cultivos enviados por cada Agricultor
  Para asegurar que la información registrada sea correcta y confiable antes de consolidarla en los reportes generales

  Scenario: Revisión y aprobación del reporte
    Given que un agricultor ha finalizado un registro de cultivo o aplicación de plaguicida
      And ha marcado el reporte como "listo para revisión"
    When el Administrador accede a la sección "Validación de reportes de cultivos"
    Then el sistema muestra una lista de reportes pendientes de validación
      And permite seleccionar un reporte específico
      And muestra la opción "Aprobar" el reporte
      And al aprobarlo, el sistema consolida automáticamente los datos en los reportes generales

  Scenario Outline: Rechazo y retroalimentación del reporte
    Given que el Administrador identifica una inconsistencia o error en un reporte enviado
    When selecciona la opción "Rechazar" e ingresa la siguiente observación:
      | Observación        |
      | <observacion>      |
    Then el sistema envía una notificación al agricultor con el detalle del rechazo
      And el reporte no se consolida hasta que sea corregido y reenviado

    Examples:
      | observacion                            |
      | Falta fecha de aplicación              |
      | Dosis de plaguicida no coincide        |
      | Información incompleta en el registro  |
