# Administración inicial de Ubuntu

Validar la huella ED25519 desde la consola del proveedor antes del primer acceso. Usar SSH por clave y comprobar que el servidor rechaza autenticación por contraseña y teclado interactivo. Mantener abierta una sesión de reserva con sudo mientras se comprueba un segundo acceso independiente por clave. Detenerse ante cualquier discrepancia. Antes de modificar el cortafuegos o SSH, comprobar también el acceso fuera de banda y preparar la reversión. No registrar claves ni direcciones en Git.

| Servicio | Exposición prevista |
|---|---|
| Administración SSH | Acceso por clave del operador. Restringir origen solo con red administrativa estable y consola de rescate disponible. |
| HTTP | Al habilitar el proxy, limitar a ACME y redirección. |
| HTTPS y WSS | Nginx tras verificar certificado y permisos de las rutas. |
| API Go | Loopback. Sin escucha pública directa. |
| PostgreSQL | Socket local con permisos de rol. |
| Resto | Sin entrada pública. Verificar reglas de red de IPv4 e IPv6 antes de exponer servicios. |

Para registrar la capacidad usa `ssh amino 'sh -s' < ops/capacity.sh` desde una shell POSIX. El inventario omite identificadores. Si se pierde el acceso durante un cambio, usar la sesión de reserva para revertirlo y repetir la conexión. Si ambas sesiones fallan, recuperar desde la consola del proveedor. Revisar la huella después de una reinstalación.
