# Ola 0 · Cimientos y diseño

[Guía y reglas de entrega](README.md) · [Índice](indice.md) · [Seguimiento](seguimiento.csv)

49 pasos. Cada ID aplica la [política de seguridad](../SECURITY.md) y requiere pruebas, commit propio y push verificado. P añade despliegue y verificación en el servidor una vez habilitado. F incluye prueba Flutter. R registra la evidencia correspondiente.


## Pasos 1–30

### G001 · Inicializar Git en main y enlazar origin

Paso 1 · Repo · S · R · git · Depende de —

Prepara las entregas trazables. **Aceptación** — README y .gitignore sin secretos en el primer commit. El SHA remoto coincide en GammaYoshimura/amino.

**Seguridad** — Revisar datos sensibles, permisos y procedencia antes del push.

### SEC001 · Modelar amenazas y límites de confianza

Paso 2 · Seguridad · M · R · seguridad · Depende de G001

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — El diagrama cubre Android, API, datos, despliegue y terceros con amenazas, controles y responsables.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### SEC002 · Establecer la matriz ASVS y MASVS

Paso 3 · Seguridad · M · R · seguridad · Depende de SEC001

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — La matriz identifica versión, superficie, pruebas, responsables y criterios para justificar exclusiones.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### SEC003 · Automatizar la detección de secretos

Paso 4 · Seguridad · M · R · seguridad · Depende de SEC002

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — Un dato sintético activa el rechazo y la revisión pasa sobre el árbol limpio.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### UI001 · Crear proyecto Android Flutter y raíz MaterialApp

Paso 5 · Flutter · S · F · shell · Depende de SEC003

Prepara la navegación y las pruebas móviles. **Aceptación** — La prueba de arranque muestra la pantalla inicial sin excepciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### UI002 · Definir colores, espacios y tipografía en Dart

Paso 6 · Flutter · S · F · tokens · Depende de UI001

Prepara la navegación y las pruebas móviles. **Aceptación** — Un widget de muestra usa los tokens en claro y oscuro.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### G003 · Registrar preparación de Ubuntu por ssh amino

Paso 7 · Servidor · S · P · host · Depende de G001

Prepara la instalación remota. **Aceptación** — El script detecta la arquitectura y registra espacio y memoria disponibles sin volcar datos sensibles.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### A001 · Dibujar formularios de alta e inicio de sesión

Paso 8 · Flutter · S · F · auth-ui · Depende de UI001

Prepara la navegación y las pruebas móviles. **Aceptación** — Los campos muestran errores locales y ocultan la contraseña.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### SEC004 · Delimitar la administración de Ubuntu

Paso 9 · Seguridad · M · R · seguridad · Depende de G003

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — Se verifica SSH por clave, acceso de recuperación y política de puertos antes de activar servicios.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### G004 · Instalar paquetes base y Go en Ubuntu

Paso 10 · Servidor · S · P · paquetes · Depende de SEC004

Prepara el despliegue en Ubuntu. **Aceptación** — El instalador repetible deja Go compatible con go.mod y utilidades de despliegue disponibles.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### G002 · Crear módulo Go y comando del servidor

Paso 11 · Go · S · P · go · Depende de G004

Prepara la API autenticada. **Aceptación** — go test ./... pasa y el proceso acepta una dirección configurable.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### UI003 · Implementar ThemeExtension por comunidad

Paso 12 · Flutter · S · F · tema · Depende de UI002

Prepara la navegación y las pruebas móviles. **Aceptación** — Cambiar de comunidad restaura su acento sin modificar el global.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### G005 · Crear usuario de servicio y directorios de versiones

Paso 13 · Servidor · S · P · servicio · Depende de G003

Prepara el despliegue en Ubuntu. **Aceptación** — El proceso sin privilegios puede escribir solo en sus rutas de datos.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### SEC005 · Separar roles de aplicación y de migración

Paso 14 · Seguridad · M · R · seguridad · Depende de G004

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — El diseño impide que el proceso Go administre el esquema o usuarios de PostgreSQL.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### G006 · Instalar PostgreSQL y crear rol y base amino

Paso 15 · Servidor · S · P · pg · Depende de SEC005

Prepara la persistencia. **Aceptación** — El rol de aplicación conecta por socket local sin permisos de superusuario.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### A002 · Definir migración de cuentas

Paso 16 · DB · S · P · identidad · Depende de G002

Prepara la persistencia de cuentas. **Aceptación** — Se rechazan dos correos equivalentes tras normalización.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### G007 · Crear ejecutor de migraciones numeradas en Go

Paso 17 · Go · M · P · migrar · Depende de A002, G006

Prepara los cambios de esquema. **Aceptación** — Dos ejecuciones sobre base de prueba aplican cada versión una vez.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### UI004 · Definir rutas de inicio, comunidad, post y sala

Paso 18 · Flutter · S · F · rutas · Depende de UI001

Prepara la navegación y las pruebas móviles. **Aceptación** — Volver desde una sala recupera la ruta de origen.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### G008 · Limitar conexiones de Go a PostgreSQL

Paso 19 · Go · S · P · pool · Depende de G007

Prepara la API autenticada. **Aceptación** — Una prueba concurrente respeta el máximo configurado y cancela consultas vencidas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B001 · Montar Scaffold de comunidad con dos paneles

Paso 20 · Flutter · S · F · contenedor · Depende de UI003, UI004

Prepara la navegación y las pruebas móviles. **Aceptación** — Ambos paneles abren y cierran conservando la pestaña activa.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### G009 · Implementar GET /health y disponibilidad de base de datos

Paso 21 · Go · S · P · health · Depende de G008

Prepara la API autenticada. **Aceptación** — Devuelve 200 con base disponible y 503 sin exponer errores internos al desconectarla.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A003 · Implementar hash de contraseñas con sal y coste calibrado

Paso 22 · Go · S · P · hash · Depende de G002

Prepara la API autenticada. **Aceptación** — Dos hashes difieren y la verificación rechaza una contraseña errónea dentro del presupuesto de RAM.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### G010 · Instalar configuración privada del servicio

Paso 23 · Servidor · S · P · config · Depende de G005, G006

Prepara el despliegue en Ubuntu. **Aceptación** — El usuario de servicio lee la configuración y Git solo contiene la plantilla.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### UI005 · Crear vistas compartidas de espera, vacío y error

Paso 24 · Flutter · S · F · estados · Depende de UI001

Prepara la navegación y las pruebas móviles. **Aceptación** — La acción de reintento dispara una única petición.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### SEC006 · Verificar la cadena de compilación

Paso 25 · Seguridad · M · R · seguridad · Depende de G002, G004, G009

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — La integración continua revisa secretos, dependencias, pruebas Go y Flutter y vincula el artefacto con su SHA.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### G011 · Compilar el binario Go para la arquitectura del host

Paso 26 · Servidor · S · P · compilar · Depende de SEC006

Prepara el despliegue en Ubuntu. **Aceptación** — El artefacto lleva el SHA de origen y su checksum coincide tras transferirlo.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### A004 · Crear POST /auth/register

Paso 27 · Go · S · P · alta-api · Depende de A003, G007

Prepara la API autenticada. **Aceptación** — El alta persiste solo el hash y rechaza duplicados sin crear filas parciales.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### G012 · Instalar unidad systemd con reinicio y límites

Paso 28 · Servidor · S · P · unit · Depende de G010, G011

Prepara el servicio persistente. **Aceptación** — El servicio arranca en loopback y recupera /health tras reinicio.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### SEC007 · Restringir la exposición inicial del proxy

Paso 29 · Seguridad · M · R · seguridad · Depende de G012

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — La política solo publica desafíos ACME y salud mínima hasta validar TLS y autorizaciones.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### G013 · Instalar Nginx y configurar amino.albertosolar.me

Paso 30 · Servidor · S · P · proxy · Depende de SEC007

Prepara el despliegue en Ubuntu. **Aceptación** — El virtual host reenvía /health al puerto local y conserva Upgrade para /ws.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.


## Pasos 31–49

### A005 · Crear tabla de sesiones con expiración

Paso 31 · DB · S · P · tokens-db · Depende de G007

Prepara la persistencia de cuentas. **Aceptación** — La migración almacena huellas de tokens y permite revocar por sesión.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### G014 · Validar DNS público y acceso HTTP para ACME

Paso 32 · Servidor · S · P · dns · Depende de G013

Prepara la emisión del certificado. **Aceptación** — A y AAAA publicados alcanzan el host previsto y la ruta de desafío responde desde fuera.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### G015 · Instalar Certbot y emitir certificado de Let's Encrypt

Paso 33 · Servidor · S · P · tls · Depende de G014

Prepara las conexiones seguras. **Aceptación** — https://amino.albertosolar.me/health responde 200 con cadena válida y HTTP redirige a HTTPS.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### UI006 · Crear cliente Dart para API HTTPS

Paso 34 · Flutter · S · F · http · Depende de G015, UI001

Prepara la navegación y las pruebas móviles. **Aceptación** — Un servidor de prueba verifica el host, el tiempo límite y el mapeo de errores.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### G016 · Activar renovación y recarga de Nginx

Paso 35 · Servidor · S · P · renovar · Depende de G015

Prepara el despliegue en Ubuntu. **Aceptación** — certbot renew --dry-run termina bien y el temporizador queda activo.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### A006 · Implementar POST /auth/login

Paso 36 · Go · M · P · login · Depende de A004, A005

Prepara la API autenticada. **Aceptación** — Credenciales válidas crean sesión y las incorrectas devuelven un error genérico.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### SEC008 · Condicionar despliegues al resultado de CI

Paso 37 · Seguridad · M · R · seguridad · Depende de G012, G015

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — Una revisión sin pruebas válidas no llega al servidor ni recibe credenciales.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### G017 · Automatizar despliegue de una revisión por SSH

Paso 38 · Servidor · M · P · deploy · Depende de SEC008

Prepara las actualizaciones por SHA. **Aceptación** — El script aplica migraciones compatibles, activa la versión por SHA y valida salud externa.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### A007 · Proteger rutas Go con sesión vigente

Paso 39 · Go · S · P · acceso · Depende de A006

Prepara la API autenticada. **Aceptación** — Tokens ausentes, vencidos y revocados producen 401.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### G018 · Ensayar vuelta al binario anterior en entorno aislado

Paso 40 · Servidor · M · P · rollback · Depende de G017

Prepara la recuperación ante fallos. **Aceptación** — Un fallo de salud recupera la versión previa con el esquema compatible.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### A008 · Conectar registro Flutter al backend

Paso 41 · Flutter · S · F · alta · Depende de A001, A004, G017, UI006

Prepara la navegación y las pruebas móviles. **Aceptación** — Una cuenta creada desde Android puede iniciar sesión.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### UI007 · Guardar credenciales de sesión en almacenamiento seguro

Paso 42 · Flutter · S · F · seguro · Depende de UI001

Prepara la navegación y las pruebas móviles. **Aceptación** — Al reiniciar se recupera la sesión y ningún token aparece en logs.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A009 · Conectar login y redirección al inicio

Paso 43 · Flutter · S · F · inicio · Depende de A007, A008, UI007

Prepara la navegación y las pruebas móviles. **Aceptación** — Una sesión válida abre Mis comunidades y un 401 devuelve al login.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### G019 · Programar copias de PostgreSQL con retención limitada

Paso 44 · Servidor · M · P · copias · Depende de G007

Prepara la recuperación de datos. **Aceptación** — Una copia se restaura en base temporal y coincide el número de cuentas de prueba.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### A010 · Invalidar sesión y limpiar datos locales

Paso 45 · Flutter · S · F · logout · Depende de A009

Prepara la navegación y las pruebas móviles. **Aceptación** — Tras salir, volver atrás no revela datos y el token anterior falla.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### G020 · Limitar intentos de autenticación en Go

Paso 46 · Go · S · P · limites · Depende de A007

Prepara la API autenticada. **Aceptación** — Una ráfaga controlada recibe 429 y una cuenta independiente mantiene acceso.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### UI008 · Preparar pruebas de integración Flutter con dos cuentas

Paso 47 · Flutter · S · F · pruebas · Depende de A009, B001

Prepara la navegación y las pruebas móviles. **Aceptación** — Dos sesiones aisladas abren la navegación sin compartir credenciales.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### G021 · Configurar rotación de logs y métricas básicas

Paso 48 · Servidor · S · P · logs · Depende de G012

Prepara el despliegue en Ubuntu. **Aceptación** — Una petición se rastrea por ID sin registrar tokens ni cuerpos privados.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### SEC009 · Revisar seguridad y cerrar la Ola 0

Paso 49 · Seguridad · M · R · seguridad · Depende de A010, G016, G018, G019, G020, G021, UI005, UI008

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — Se revisan evidencias, cambios de amenazas y regresiones. No quedan riesgos altos o críticos ni controles obligatorios pendientes.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

