# Contrato HTTP de perfil en comunidad

`GET /v1/profile?community_id={uuid}&account_id={uuid}` devuelve la ficha local de un miembro visible en la comunidad indicada. La sesión debe ser miembro activo de esa misma comunidad y la cuenta consultada también debe serlo.

```json
{
  "account_id": "4e261dc0-fd67-4a63-a5dc-f50efc7e42e0",
  "display_name": "Alba",
  "alias": "Lectora del norte",
  "bio": "Me gustan las novelas históricas.",
  "language": "es"
}
```

`alias` puede ser nulo si aún no se configuró. El nombre global y la ficha local se devuelven en campos distintos. Una comunidad o miembro no accesible produce el mismo `404` genérico. El endpoint no acepta ni devuelve tokens.
