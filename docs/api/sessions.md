# Contrato HTTP de sesiones

## Listar sesiones activas

`GET /v1/sessions` requiere la cookie `__Host-amino`. Devuelve como máximo las 20 sesiones activas más recientes de la cuenta autenticada. El identificador opaco `id` no contiene ni revela el token de sesión; `current` señala la sesión asociada a la cookie presente.

```json
[
  {
    "id": "4e261dc0-fd67-4a63-a5dc-f50efc7e42e0",
    "device": "Android",
    "current": true,
    "created_at": "2026-12-18T12:00:00Z",
    "expires_at": "2027-01-17T12:00:00Z"
  }
]
```

## Revocar una sesión

`POST /v1/sessions` requiere sesión activa y recibe únicamente el identificador de una sesión perteneciente a la misma cuenta. Una revocación repetida es idempotente. La respuesta es `204`; al revocar la sesión actual, el servidor también elimina la cookie.

```json
{"session_id":"4e261dc0-fd67-4a63-a5dc-f50efc7e42e0"}
```

El token secreto no se incluye en rutas, cuerpos ni respuestas. Tras revocarlo, la cookie anterior falla en el siguiente acceso autenticado. Una sesión ajena o inexistente obtiene la misma respuesta `404`.
