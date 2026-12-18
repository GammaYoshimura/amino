# Contrato HTTP de alias por comunidad

`POST /v1/alias` requiere sesión activa y membresía en la comunidad indicada. `alias` es el nombre visible de esa cuenta dentro de esa comunidad; no altera el nombre global de la cuenta ni las publicaciones existentes.

```json
{
  "community_id": "900c1bd0-3f2a-4fcb-a0d4-8fdcf567206a",
  "alias": "Lectora del norte"
}
```

El alias se recorta y debe contener de 1 a 32 caracteres. El servidor obtiene la cuenta de la sesión, nunca del cuerpo. La respuesta devuelve solo la comunidad y el alias guardados:

```json
{
  "community_id": "900c1bd0-3f2a-4fcb-a0d4-8fdcf567206a",
  "alias": "Lectora del norte"
}
```

La operación solo modifica el alias del miembro autenticado. Una comunidad inaccesible produce un error genérico, sin revelar si existe.
