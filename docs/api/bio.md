# Contrato HTTP de biografía local

`POST /v1/bio` guarda la biografía y el idioma de la cuenta autenticada dentro de una comunidad donde tiene membresía activa. No cambia la ficha global ni expone información de otras comunidades.

```json
{
  "community_id": "900c1bd0-3f2a-4fcb-a0d4-8fdcf567206a",
  "bio": "Me gustan las novelas históricas.",
  "language": "es"
}
```

La biografía admite de 0 a 500 caracteres Unicode. El idioma usa una etiqueta corta como `es` o `es-MX`. El servidor obtiene la cuenta de la sesión. La respuesta contiene la comunidad, la biografía y el idioma guardados. Una comunidad inaccesible produce un error genérico.
