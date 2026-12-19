# Contrato HTTP para eliminar una publicación propia

`POST /v1/borrar` requiere sesión activa, autoría de la publicación y una clave `Idempotency-Key` UUID. El cuerpo contiene solo el ID de la publicación; el autor se obtiene de la sesión.

```json
{"post_id":"4e261dc0-fd67-4a63-a5dc-f50efc7e42e0"}
```

El borrado es lógico: la publicación deja de aparecer en feeds y comentarios, y no se elimina en cascada el historial necesario para trazabilidad. Repetir la misma operación conserva el resultado. Una publicación ajena o inexistente obtiene un `404` genérico; la respuesta exitosa es `204`.
