# Contrato HTTP de publicaciones

## Publicar texto en una comunidad

`POST /v1/communities/{community_id}/posts` requiere una sesión Amino válida y una membresía activa. El autor se obtiene de la sesión. El cliente envía `title` y `body` como JSON y una cabecera `Idempotency-Key` UUID.

Respuesta `200 application/json`:

```json
{"id":"4e261dc0-fd67-4a63-a5dc-f50efc7e42e0"}
```

Repetir la misma clave y el mismo contenido devuelve el mismo identificador. Reutilizar la clave con otro título o cuerpo devuelve `409`. Las publicaciones de una cuenta no miembro o de una comunidad inexistente no se crean.

## Comentar una publicación

`POST /v1/posts/{post_id}/comments` requiere sesión y membresía activa en la comunidad de la publicación. El cuerpo JSON contiene `body`, limitado a 2.000 caracteres. La identidad del autor procede de la sesión.

```json
{"id":"4e261dc0-fd67-4a63-a5dc-f50efc7e42e0"}
```

Las versiones actuales usan `Idempotency-Key` UUID para repetir envíos de forma segura. Reutilizar la clave con otro post o contenido devuelve `409`.

## Leer comentarios

`GET /v1/posts/{post_id}/comments` requiere sesión y membresía activa en la comunidad de la publicación. Devuelve hasta 100 comentarios visibles ordenados por fecha e identificador ascendente, con cuerpo, autor público y fecha. No incluye cuentas que no pertenecen a la comunidad.
