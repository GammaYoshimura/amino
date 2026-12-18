# Contrato HTTP de mis comunidades

## Listar comunidades de la cuenta autenticada

`GET /v1/communities` requiere una sesión Amino válida. La cuenta se deriva de la sesión; el cliente no envía ni puede elegir `account_id`.

La respuesta es una lista de membresías activas ordenada por última visita descendente. Las comunidades sin visitas aparecen después, ordenadas por fecha de ingreso. El servidor actualiza `last_visited_at` al abrir correctamente el feed.

Respuesta `200 application/json`:

```json
[
  {
    "id": "4e261dc0-fd67-4a63-a5dc-f50efc7e42e0",
    "name": "Amino Lectores",
    "slug": "amino-lectores",
    "visibility": "public",
    "role": "member",
    "last_visited_at": null
  }
]
```

El identificador de cuenta no se expone. Las comunidades sin una membresía activa no aparecen en la respuesta.
