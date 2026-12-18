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

## Migraciones

El servicio carga `AMINO_ADDR` desde `/etc/amino/amino.env`, propiedad de `root:amino` con modo `0640`. El repositorio solo contiene `amino.env.example`; el despliegue crea el archivo privado si falta y conserva cualquier configuración existente.

## Copias de PostgreSQL

`amino-backup.timer` genera una copia diaria en `/var/backups/amino`, cifrada con age y limitada a siete días. El proceso corre como `amino_migrator`; la clave privada queda en `/etc/amino-backup/identity.txt` con acceso solo a root y a esa cuenta, y las copias tienen modo `0600`. El despliegue instala age, la clave y la primera copia si aún no existen.

Para recuperar, crea una base temporal propiedad de `amino_migrator` y descifra la copia en el flujo de `pg_restore`; no guardes el volcado descifrado en una ruta compartida. La restauración de ensayo queda pendiente.

La suma guardada corresponde a los bytes exactos del archivo versionado en Git, con saltos LF. Al preparar un despliegue desde Windows, extraer la migración del commit con `git show COMMIT:backend/migrations/001_accounts.sql` y transferir esos bytes, sin convertir finales de línea. Antes de ejecutar la migración, comparar su SHA-256 con el blob extraído. El ejecutor impide repetir versiones alteradas y aplica todas las pendientes dentro de una transacción con bloqueo.

En la primera instalación se corrigió la suma registrada tras comprobar que el único cambio entre el archivo instalado y el blob era CRLF a LF. La migración no se volvió a ejecutar y la tabla no se modificó.
