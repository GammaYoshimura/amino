# Contrato HTTP del feed reciente

## Leer publicaciones de mis comunidades

`GET /v1/recent` requiere una sesión Amino válida. Solo devuelve publicaciones no eliminadas de comunidades donde la cuenta tiene membresía activa. No acepta un `account_id` del cliente.

La respuesta está ordenada por `created_at` descendente y, en caso de empate, por `id` descendente. Está limitada a 50 publicaciones por solicitud.

```json
[
  {
    "id": "4e261dc0-fd67-4a63-a5dc-f50efc7e42e0",
    "community_id": "900c1bd0-3f2a-4fcb-a0d4-8fdcf567206a",
    "community_name": "Amino Lectores",
    "title": "Mi lectura de hoy",
    "body": "Terminé el primer capítulo.",
    "created_at": "2026-12-18T20:00:00Z",
    "author": "Alba"
  }
]
```
