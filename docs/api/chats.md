# Contrato HTTP de salas

## Crear una sala en una comunidad

`POST /v1/chats` requiere sesión Amino y membresía activa en `community_id`. El cuerpo JSON contiene `community_id` (UUID) y `name` (2–60 caracteres). El creador queda como primer miembro de la sala. El servidor obtiene `created_by` de la sesión.

Respuesta `200 application/json`:

```json
{
  "id": "4e261dc0-fd67-4a63-a5dc-f50efc7e42e0",
  "name": "Lecturas de hoy"
}
```

Las solicitudes a comunidades inexistentes o donde la cuenta no sea miembro devuelven un error genérico y no crean la sala.
