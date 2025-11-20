Feature: Validación de cumplimiento de protocolos 
  Como Administrador
  Quiero verificar si los trabajadores han cumplido con los protocolos de limpieza y protección antes y después de aplicar plaguicidas
  Para garantizar que se sigan las normas de seguridad establecidas
  Scenario Outline: Verificación del Checklist "Antes de Fumigar"
    Given que el trabajador ha completado el checklist "Antes de fumigar"
      And ha registrado las siguientes acciones previas:
        | Acción                      | Estado     |
        | <accion_antes>             | <estado>   |
    When el Administrador revisa el reporte de cumplimiento
    Then el sistema registra el cumplimiento positivo de esta fase
      And muestra que los protocolos previos de seguridad fueron seguidos
    Examples:
      | accion_antes                 | estado      |
      | Uso de mascarilla           | Completado  |
      | Uso de guantes              | Completado  |
      | Preparación de mezcla segura| Completado  |

  Scenario Outline: Verificación del Checklist "Después de Fumigar"
    Given que el trabajador ha completado el checklist "Después de fumigar"
      And ha registrado las siguientes acciones posteriores:
        | Acción                       | Estado     |
        | <accion_despues>             | <estado>   |
    When el Administrador accede a la información de cumplimiento del trabajador
    Then el sistema registra el cumplimiento positivo de la fase posterior
      And muestra que las normas de seguridad posteriores fueron seguidas correctamente

    Examples:
      | accion_despues                | estado      |
      | Lavado de ropa por separado  | Completado  |
      | Limpieza de mochila          | Completado  |
      | Desinfección de equipos      | Completado  |
