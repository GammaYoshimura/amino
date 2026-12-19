# Contrato HTTP para salas a las que se unió la cuenta

`GET /v1/unidas` requiere una sesión activa y lista solo las salas donde esa cuenta tiene membresía activa. Cada fila incluye comunidad, participantes y el último mensaje disponible para que Flutter pueda ordenar por actividad.

```json
[
  {
    "chat_id": "4e261dc0-fd67-4a63-a5dc-f50efc7e42e0",
    "chat_name": "Lecturas de hoy",
    "community_id": "900c1bd0-3f2a-4fcb-a0d4-8fdcf567206a",
    "community_name": "Club de lectura",
    "participants": 8,
    "last_message": "Nos vemos mañana",
    "last_activity": "2026-12-19T20:00:00Z"
  }
]
```

Salas sin mensajes aparecen al final usando su fecha de creación. El ID de cuenta procede de la sesión; el cliente no puede pedir las salas de otra cuenta.
