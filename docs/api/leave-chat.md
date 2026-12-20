# Abandonar una sala

`POST /v1/salir-sala` recibe `chat_id` y requiere una sesión autenticada que sea miembro activo de la comunidad y participante de la sala. El servidor elimina solo la fila de membresía de esa cuenta; los mensajes se conservan. Repetir la petición tras un corte devuelve éxito si la cuenta ya no aparece como participante. Un identificador inválido o fuera de su ámbito devuelve una respuesta genérica de no disponible.

```json
{"chat_id":"<uuid>"}
```
