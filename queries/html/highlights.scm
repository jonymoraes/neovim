;; Resaltar etiquetas que empiezan con mat-
(element
  name: (tag_name) @tag.builtin
  (#lua-match? @tag.builtin "^mat%-"))

;; Resaltar etiquetas personalizadas comunes (componentes Angular)
(element
  name: (tag_name) @tag.builtin
  (#lua-match? @tag.builtin "^[%a]+%-%a+"))  ;; cualquier etiqueta con guion: app-header, main-layout, etc.

;; Resaltar atributos Angular como matInput, mat-button, etc.
(attribute
  (attribute_name) @attribute.builtin
  (#lua-match? @attribute.builtin "^mat[%-%u%l]*$"))
