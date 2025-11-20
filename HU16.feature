Feature: Foros Comunitarios

  Como agricultor
  Quiero participar en los foros comunitarios de los agricultores
  Para compartir experiencias y aprender de otros agricultores

  Scenario Outline: Mensaje en el Foro publicado
    Given que el agricultor ingresa a la opción “Foro” en la pantalla del menú de hamburguesa ubicado en la esquina superior derecha de la aplicación
      And se muestra la pantalla “Foro”
      And el agricultor escribe en el cuadro de texto “Escribir”
      And el sistema valida la cantidad de caracteres escritas según el plan obtenido por el agricultor
    When el agricultor publica su mensaje al foro
    Then el sistema actualizará la pantalla “Foro”
      And el sistema muestra el mensaje publicado

      | Mensaje     | Validación |
      | <mensaje>   | <estado>   |

    Examples:
      | mensaje            | estado      |
      | Hola a todos       | Permitido   |
      | Buen día comunidad | Permitido   |

  Scenario Outline: Mensaje en el Foro no publicado
    Given que el agricultor ingresa a la opción “Foro” en la pantalla del menú de hamburguesa ubicado en la esquina superior derecha de la aplicación
      And se muestra la pantalla “Foro”
      And el agricultor escribe un mensaje en el cuadro de texto “Escribir”
      And el mensaje excede la cantidad de caracteres permitidos según el plan obtenido por el agricultor
    When el agricultor intenta publicar su mensaje
    Then el sistema mostrará un mensaje de error indicando que superó el límite de caracteres
      And el mensaje no será publicado
      And la pantalla “Foro” no se actualizará

      | Mensaje Excedido | Validación |
      | <mensaje_excedido> | <estado> |

    Examples:
      | mensaje_excedido                                      | estado     |
      | Este mensaje es demasiado largo para el límite actual | Rechazado |
      | Necesito ayuda pero mi texto supera el límite         | Rechazado |
