# Contrato HTTP para editar una publicación

`PATCH /v1/posts/{post_id}` requiere una sesión activa y que la cuenta sea miembro de la comunidad y autora de la publicación. El cliente envía la versión que leyó; una versión vencida recibe `409` para no sobrescribir una edición concurrente. La clave `Idempotency-Key` UUID es obligatoria.

```http
PATCH /v1/posts/4e261dc0-fd67-4a63-a5dc-f50efc7e42e0
Idempotency-Key: <uuid-generado-por-el-cliente>
Content-Type: application/json
```

```json
{"title":"Título revisado","body":"Texto revisado","version":1}
```

La respuesta contiene el ID, la versión nueva y la fecha de edición. Repetir clave y contenido devuelve el mismo resultado. Reutilizarla con contenido distinto devuelve `409`. Publicación ajena, eliminada o no visible se representa con `404` genérico.
