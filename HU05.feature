Feature: Gestión de Almacenamiento de Cultivos
  Como administrador
  Quiero registrar y controlar el almacenamiento de los cultivos (cantidad, tipo y ubicación)
  Para optimizar el uso de bodegas y reducir pérdidas por deterioro
  Scenario Outline: Registro de cultivos almacenados
    Given que el administrador se encuentra en la pantalla de Almacenamiento de cultivos
    And visualiza el botón "Agregar"
    When selecciona el botón "Agregar" e ingresa los siguientes datos:
      | Tipo de cultivo | Cantidad | Fecha de sembrado |
      | <tipo>          | <cantidad> | <fecha>          |
    Then el sistema guarda el cultivo registrado
    And lo muestra en la lista de cultivos almacenados

    Examples:
      | tipo         | cantidad | fecha       |
      | Maíz         | 120      | 2025-03-01  |
      | Papa         | 80       | 2025-02-15  |
      | Tomate       | 200      | 2025-01-28  |

  Scenario Outline: Actualización del almacenamiento de cultivos
    Given que el administrador visualiza la lista de cultivos almacenados
    And necesita modificar información de un cultivo existente
    When selecciona un cultivo y modifica los siguientes datos:
      | Cantidad nueva  | Fecha   |
      | <cantidadNueva> | <fecha> |
    Then el sistema actualiza la información del cultivo
    And refleja los cambios en la lista para mantener el control del almacenamiento
    Examples:
      | cantidad Nueva | fecha       |
      | 150            | 2025-01-01  |
      | 60             | 2024-12-01  |
      | 220            | 2025-03-01  |
