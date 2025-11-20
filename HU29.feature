Feature: Subir Imágenes en AgroGestión&Vida
  Como agricultor
  Quiero ser capaz de subir imágenes al sistema
  Para consultar sobre ello
  Scenario Outline: Subir imágenes exitosamente
    Given que el usuario quiere subir imágenes al foro o al registro de síntomas
      And presionen el icono de imagen
      And seleccionen la imagen que quieran subir
    When el sistema detecte el tamaño de la imagen a subir
      And corrobore que no sobrepasa el límite del tamaño establecido por el plan del usuario
    Then la imagen se subirá al sistema
      And al interactuar con el botón para enviar el mensaje se guardará en el chat correspondiente con la imagen previamente seleccionada
      | Imagen           | Tamaño permitido |
      | <imagen>         | <estado>         |
    Examples:
      | imagen             | estado     |
      | foto_cultivo.jpg   | Permitido  |
      | riego_parcela.png  | Permitido  |
  Scenario Outline: Subir imágenes de manera errónea
    Given que el usuario quiere subir imágenes al foro o al registro de síntomas
      And presionen el icono de imagen
      And seleccionen la imagen que quieran subir
    When el sistema detecte el tamaño de la imagen a subir
      And corrobore que sobrepasa el límite del tamaño establecido por el plan del usuario
    Then la imagen se rechazará
      And el sistema mostrará un aviso que indique que la imagen excede el tamaño permitido por el plan actual
      | Imagen             | Tamaño permitido |
      | <imagen>           | <estado>         |

    Examples:
      | imagen               | estado     |
      | archivo_pesado.jpg   | Rechazado  |
      | imagen_grande.png    | Rechazado  |
