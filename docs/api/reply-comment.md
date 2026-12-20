# Responder comentarios

`POST /v1/responder` recibe `post_id`, `parent_comment_id` y `body`, autenticado mediante la sesión actual. El servidor solo acepta un comentario raíz del mismo post y limita el texto a 1–2000 caracteres. Respuestas anidadas no se admiten. `Idempotency-Key` permite repetir una petición tras una interrupción sin crear duplicados; reutilizarla con otro contenido devuelve conflicto.

Ejemplo:

```json
{"post_id":"<uuid>","parent_comment_id":"<uuid>","body":"Gracias por aclararlo"}
```

La respuesta devuelve el identificador de la respuesta. Cualquier cuenta miembro de la comunidad puede responder; IDs fuera del post visible producen una respuesta genérica de no disponible.
