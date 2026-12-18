# Contrato HTTP de comunidades

## Unirse a una comunidad pública

`POST /v1/communities/{community_id}/join` requiere una sesión Amino válida. No acepta cuerpo ni datos de usuario: la identidad se obtiene de la sesión autenticada. El identificador de comunidad debe ser un UUID.

Si la comunidad es pública, la API crea la membresía activa. Repetir la solicitud es seguro: la clave primaria `(community_id, account_id)` impide duplicados. Un usuario que ya sea miembro recibe el mismo resultado.

Respuesta `200 application/json`:

```json
{
  "community_id": "4e261dc0-fd67-4a63-a5dc-f50efc7e42e0",
  "status": "active"
}
```

Las comunidades privadas y las inexistentes devuelven el mismo `404` genérico para no revelar su existencia. Un identificador mal formado también devuelve ese `404`. La API no devuelve el identificador de cuenta ni otros datos de sesión.
