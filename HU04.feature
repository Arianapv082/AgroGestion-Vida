Feature: Gestión de inventario de plaguicidas y fertilizantes
  Como administrador
  Quiero visualizar y gestionar el inventario de plaguicidas y fertilizantes de toda la empresa
  Para evitar desperdicios y riesgos de vencimiento
  Scenario Outline: Visualización del inventario
    Given que el administrador necesita consultar el inventario de plaguicidas y fertilizantes de la empresa
    And requiere conocer cantidades, fechas de vencimiento y estado actual
    When accede al módulo de Gestión de inventario y selecciona la siguiente categoría:
      | Categoría   |
      | <categoria> |
    Then el sistema muestra la lista completa de plaguicidas y fertilizantes con sus cantidades, fechas de vencimiento y estado actual
    And la información corresponde al inventario actualizado

    Examples:
      | Categoria         |
      | Plaguicidas       |
      | Fertilizantes     |
      | Control biológico |

  Scenario Outline: Actualización del inventario
    Given que el administrador desea mantener actualizado el inventario de la empresa
    And identifica un producto que requiere actualización
    When selecciona editar y actualiza los siguientes datos del inventario:
      | Producto          | Nueva cantidad | Nueva fecha de vencimiento |
      | <producto>        | <cantidad>     | <fecha>                    |
    Then el sistema actualiza la información del inventario
    And refleja los cambios en tiempo real para evitar desperdicios y vencimientos
     Examples:
      | producto        | cantidad | fecha        |
      | Herbicida A     | 15       | 2025-08-10   |
      | Fertilizante B  | 40       | 2026-01-20   |
      | Plaguicida C    | 12       | 2025-05-05   |
