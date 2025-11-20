Feature: Acceso móvil sin conexión 

  Como Agricultor
  Quiero poder acceder a mis reportes y recomendaciones incluso sin conexión a internet
  Para consultar información crítica mientras trabajo en zonas rurales con poca cobertura

  Scenario: Acceso a Información Crítica en Modo Offline
    Given que el agricultor se encuentra en una zona sin conexión a internet
    When accede a la aplicación AgroGestión&Vida
    Then puede visualizar la base de datos de plaguicidas previamente sincronizada
      And puede visualizar símbolos, precauciones y dosis sin conexión
      And puede ver sus reportes e historiales de salud y fumigación guardados en el dispositivo
      And el sistema muestra claramente el mensaje "Modo Offline"

  Scenario Outline: Sincronización de Datos al Recuperar Conexión
    Given que el agricultor ha registrado nueva información en Modo Offline:
      | Tipo de registro | Valor                 |
      | <tipo>           | <valor>               |
    When la conexión a internet es restablecida
    Then el sistema sincroniza automáticamente los datos locales con la base de datos central
      And notifica al agricultor que la sincronización fue exitosa

    Examples:
      | tipo                       | valor                      |
      | Síntoma registrado         | Mareos moderados           |
      | Aplicación de plaguicida   | 150 ml - Cultivo de papa   |
