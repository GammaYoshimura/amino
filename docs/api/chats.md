# Contrato HTTP de salas

## Crear una sala en una comunidad

`POST /v1/chats` requiere sesión Amino y membresía activa en `community_id`. El cuerpo JSON contiene `community_id` (UUID) y `name` (2–60 caracteres). El creador queda como primer miembro de la sala. El servidor obtiene `created_by` de la sesión. Las versiones actuales envían `Idempotency-Key` UUID.

Respuesta `200 application/json`:

```json
{
  "id": "4e261dc0-fd67-4a63-a5dc-f50efc7e42e0",
  "name": "Lecturas de hoy"
}
```

Las solicitudes a comunidades inexistentes o donde la cuenta no sea miembro devuelven un error genérico y no crean la sala.

Repetir una solicitud con la misma clave y contenido devuelve el mismo identificador. Usar la clave con otro nombre o comunidad devuelve `409`. Se aceptan solicitudes antiguas sin esa cabecera para permitir actualizar la app gradualmente.

## Listar salas accesibles

`GET /v1/chats?community_id={uuid}` requiere una sesión Amino. La lista incluye salas de comunidades donde la cuenta tiene membresía activa y el número de miembros de cada sala. `community_id` es opcional; al omitirlo se listan salas de todas las comunidades propias.

```json
[
  {
    "id": "4e261dc0-fd67-4a63-a5dc-f50efc7e42e0",
    "name": "Lecturas de hoy",
    "community_id": "900c1bd0-3f2a-4fcb-a0d4-8fdcf567206a",
    "participants": 8
  }
]
```

La consulta excluye las comunidades donde la cuenta no es miembro, incluidas las privadas. El total cuenta miembros de la sala, no miembros de la comunidad.

## Enviar texto en vivo

`GET /ws?chat_id={uuid}` abre WSS con una sesión Amino válida y membresía activa en la sala y comunidad. El cliente envía `{"body":"Hola","nonce":"uuid"}`. El servidor persiste cada mensaje y devuelve eventos con secuencia `id`; el `nonce` permite confirmar y reintentar un envío sin crear otro mensaje.

## Entrar en una sala

`POST /v1/chats/{chat_id}/join` requiere sesión y membresía activa en la comunidad de la sala. No recibe cuerpo. La clave primaria de `(chat_id, account_id)` hace seguro repetir la solicitud; la API responde `204` cuando la cuenta ya pertenece a la sala o acaba de entrar. Sala inexistente y cuenta sin acceso comparten el `404` genérico.
