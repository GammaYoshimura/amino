# Seguridad de suscripciones WSS

## Fronteras y datos

El navegador o Flutter conecta a `/ws` por TLS. La cookie `__Host-amino` es Secure, HttpOnly y SameSite Strict; la URL solo incluye `chat_id`, nunca un token. El middleware comprueba la sesión y deriva la cuenta. Antes de aceptar WSS, el servidor confirma que la cuenta pertenece a la sala y a su comunidad.

## Abusos y controles

| Amenaza | Control aplicado | Límite residual |
|---|---|---|
| Leer o publicar en una sala ajena | Autorización en el handshake y sesión activa en cada mensaje entrante | Los cambios de membresía no se propagan a sockets ya abiertos; la sesión sí se revalida cada 10 segundos |
| Reutilizar una sesión revocada | Consulta de sesión cada 10 segundos en cada conexión; cierra el socket cuando fue revocada, expiró o la consulta falla | La ventana máxima normal de revocación en lectura es 10 segundos |
| Inundar mensajes o tramas | Límite de trama 4 KiB, texto de 2.000 caracteres, nonce UUID y mínimo de 500 ms entre mensajes | No hay un medidor global persistente por cuenta |
| Agotar memoria por lectores lentos | Cola de salida acotada a 32 eventos; al llenarse cierra la conexión para que recupere el historial por secuencia | El cliente debe reabrir el chat para sincronizar |
| Agotar sockets del servidor | Máximo de 128 conexiones totales y 5 por cuenta; ping a 25 s y cierre por inactividad | Un cambio de cuota requiere medir consumo real en el host de 2 vCPU/2 GB |
| Falsificar el origen web | Solo acepta el origen web de Amino; Flutter sin cabecera `Origin` depende de autenticación y autorización del socket | Los clientes no navegador no tienen una señal Origin verificable |
| Duplicar mensajes por desconexión | Nonce único por sala/cuenta y hash del texto; el reintento devuelve el mismo ID | Cambiar el contenido conservando el nonce cierra el envío sin escribir una segunda fila |

Los mensajes no se escriben en logs de acceso ni en errores del protocolo. El historial aplica el mismo control de membresía y entrega cursor por ID persistente.
