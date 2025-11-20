Feature: Recordatorios de ropa y limpieza después de la fumigación

  Como agricultor
  Quiero recibir recordatorios de quitarme la ropa usada y lavarla por separado después de fumigar
  Para proteger a mi familia

  Scenario Outline: Activación de recordatorios de limpieza
    Given que el agricultor ha registrado una actividad de fumigación en la aplicación
    And desea recibir recordatorios de limpieza después de fumigar
    When habilita la opción de recibir recordatorios de limpieza después de fumigar con la siguiente configuración:
      | Tiempo posterior | Medio de notificación |
      | <tiempo>         | <medio>              |
    Then el sistema envía un recordatorio para quitarse la ropa usada y lavarla por separado
    And el recordatorio queda programado correctamente

    Examples:
      | tiempo     | medio          |
      | 30 minutos | Notificación   |
      | 1 hora     | SMS            |
      | 2 horas    | Notificación   |

  Scenario: Recepción del recordatorio programado
    Given que el agricultor tiene activa la función de recordatorios después de fumigar
    And ha registrado previamente una fumigación
    When se cumple el tiempo establecido tras registrar la fumigación
    Then el sistema notifica al agricultor sobre la importancia de cambiarse y lavar la ropa para proteger a su familia
    And el mensaje incluye la recomendación de lavado separado
