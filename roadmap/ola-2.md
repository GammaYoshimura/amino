# Ola 2 · Estabilidad y moderación

[Guía y reglas de entrega](README.md) · [Índice](indice.md) · [Seguimiento](seguimiento.csv)

345 pasos. Cada ID aplica la [política de seguridad](../SECURITY.md) y requiere pruebas, commit propio y push verificado. P añade despliegue y verificación en el servidor una vez habilitado. F incluye prueba Flutter. R registra la evidencia correspondiente.


## Pasos 204–233

### A021 · Definir POST /v1/sesiones para revocar sesión

Paso 204 · Contrato · XS · R · sesiones · Depende de A007, A010, G017, G018, G019, G020, G021, SEC012, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye dispositivo, sesión y un ejemplo con token rechazado al siguiente acceso.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E001 · Definir POST /v1/alias para editar perfil local

Paso 205 · Contrato · XS · R · alias · Depende de A007, A010, B026, G017, G018, G019, G020, G021, SEC012, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye alias, comunidad y un ejemplo con alias independiente del perfil global.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### SEC013 · Proteger la recuperación de identidad

Paso 206 · Seguridad · M · R · seguridad · Depende de A007, A010, G017, G018, G019, G020, G021, SEC012, UI008

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — Se documentan respuestas indistinguibles, vigencia, uso único y revocación de sesiones.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### A033 · Definir POST /v1/recuperar para solicitar recuperación

Paso 207 · Contrato · XS · R · recuperar · Depende de SEC013

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye correo, caducidad y un ejemplo con respuesta genérica sin revelar cuentas.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A022 · Definir persistencia de sesiones para dispositivo, sesión

Paso 208 · DB · S · P · sesiones · Depende de A021

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera dispositivo, sesión sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E002 · Definir persistencia de alias para alias, comunidad

Paso 209 · DB · S · P · alias · Depende de E001

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera alias, comunidad sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A034 · Definir persistencia de recuperar para correo, caducidad

Paso 210 · DB · S · P · recuperar · Depende de A033

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera correo, caducidad sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A023 · Validar las condiciones para revocar sesión

Paso 211 · Go · S · P · sesiones · Depende de A022

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «sesión ajena» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E003 · Validar las condiciones para editar perfil local

Paso 212 · Go · S · P · alias · Depende de E002

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «alias reservado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A035 · Validar las condiciones para solicitar recuperación

Paso 213 · Go · S · P · recuperar · Depende de A034

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «correo desconocido» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A024 · Implementar la operación de dominio para revocar sesión

Paso 214 · Go · M · P · sesiones · Depende de A023

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene token rechazado al siguiente acceso.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E004 · Implementar la operación de dominio para editar perfil local

Paso 215 · Go · M · P · alias · Depende de E003

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene alias independiente del perfil global.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A036 · Implementar la operación de dominio para solicitar recuperación

Paso 216 · Go · M · P · recuperar · Depende de A035

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene respuesta genérica sin revelar cuentas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A025 · Proteger la escritura de sesiones ante reintentos

Paso 217 · Go · S · P · sesiones · Depende de A024

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre dispositivo, sesión.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E005 · Proteger la escritura de alias ante reintentos

Paso 218 · Go · S · P · alias · Depende de E004

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre alias, comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A037 · Proteger la escritura de recuperar ante reintentos

Paso 219 · Go · S · P · recuperar · Depende de A036

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre correo, caducidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A026 · Aplicar permisos a POST /v1/sesiones

Paso 220 · Go · S · P · sesiones · Depende de A025

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para revocar sesión.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E006 · Aplicar permisos a POST /v1/alias

Paso 221 · Go · S · P · alias · Depende de E005

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para editar perfil local.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A038 · Aplicar permisos a POST /v1/recuperar

Paso 222 · Go · S · P · recuperar · Depende de A037

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para solicitar recuperación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A027 · Conectar POST /v1/sesiones al servicio Go

Paso 223 · Go · M · P · sesiones · Depende de A026

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja token rechazado al siguiente acceso.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E007 · Conectar POST /v1/alias al servicio Go

Paso 224 · Go · M · P · alias · Depende de E006

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja alias independiente del perfil global.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A039 · Conectar POST /v1/recuperar al servicio Go

Paso 225 · Go · M · P · recuperar · Depende de A038

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja respuesta genérica sin revelar cuentas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A028 · Probar POST /v1/sesiones contra PostgreSQL

Paso 226 · Prueba · S · R · sesiones · Depende de A027

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «sesión ajena» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E008 · Probar POST /v1/alias contra PostgreSQL

Paso 227 · Prueba · S · R · alias · Depende de E007

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «alias reservado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A040 · Probar POST /v1/recuperar contra PostgreSQL

Paso 228 · Prueba · S · R · recuperar · Depende de A039

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «correo desconocido» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A029 · Implementar cliente Dart de POST /v1/sesiones

Paso 229 · Flutter · S · F · sesiones · Depende de A028

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa dispositivo, sesión y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E009 · Implementar cliente Dart de POST /v1/alias

Paso 230 · Flutter · S · F · alias · Depende de E008

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa alias, comunidad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A041 · Implementar cliente Dart de POST /v1/recuperar

Paso 231 · Flutter · S · F · recuperar · Depende de A040

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa correo, caducidad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A030 · Construir la interfaz para revocar sesión

Paso 232 · Flutter · M · F · sesiones · Depende de A029

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica token rechazado al siguiente acceso.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E010 · Construir la interfaz para editar perfil local

Paso 233 · Flutter · M · F · alias · Depende de E009

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica alias independiente del perfil global.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 234–263

### A042 · Construir la interfaz para solicitar recuperación

Paso 234 · Flutter · M · F · recuperar · Depende de A041

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica respuesta genérica sin revelar cuentas.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A031 · Gestionar recuperación de red al revocar sesión

Paso 235 · Flutter · S · F · sesiones · Depende de A030

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de sesiones sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E011 · Gestionar recuperación de red al editar perfil local

Paso 236 · Flutter · S · F · alias · Depende de E010

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de alias sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A043 · Gestionar recuperación de red al solicitar recuperación

Paso 237 · Flutter · S · F · recuperar · Depende de A042

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de recuperar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A032 · Verificar en Android el flujo «Revocar sesión»

Paso 238 · Integración · S · R · sesiones · Depende de A031

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma token rechazado al siguiente acceso. Se contrasta el caso «sesión ajena».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C046 · Definir POST /v1/editar para editar publicación

Paso 239 · Contrato · XS · R · editar · Depende de A007, A010, C013, G017, G018, G019, G020, G021, SEC012, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye versión, cuerpo y un ejemplo con nueva revisión sin perder comentarios.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E012 · Verificar en Android el flujo «Editar perfil local»

Paso 240 · Integración · S · R · alias · Depende de E011

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma alias independiente del perfil global. Se contrasta el caso «alias reservado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E013 · Definir POST /v1/bio para guardar biografía local

Paso 241 · Contrato · XS · R · bio · Depende de A007, A010, E012, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye bio, idioma y un ejemplo con biografía limitada a una comunidad.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A044 · Verificar en Android el flujo «Solicitar recuperación»

Paso 242 · Integración · S · R · recuperar · Depende de A043

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma respuesta genérica sin revelar cuentas. Se contrasta el caso «correo desconocido».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C047 · Definir persistencia de editar para versión, cuerpo

Paso 243 · DB · S · P · editar · Depende de C046

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera versión, cuerpo sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E014 · Definir persistencia de bio para bio, idioma

Paso 244 · DB · S · P · bio · Depende de E013

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera bio, idioma sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### G023 · Configurar salida de correo transaccional

Paso 245 · Servidor · M · P · recuperar · Depende de A044

Completa el recorrido de solicitar recuperación. **Aceptación** — Un buzón de prueba recibe el enlace sin filtrar códigos en los logs.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### A045 · Definir POST /v1/clave para cambiar contraseña con código

Paso 246 · Contrato · XS · R · clave · Depende de A007, A010, A032, G017, G018, G019, G020, G021, G023, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye código, contraseña y un ejemplo con contraseña renovada y sesiones invalidadas.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C048 · Validar las condiciones para editar publicación

Paso 247 · Go · S · P · editar · Depende de C047

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «versión obsoleta» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E015 · Validar las condiciones para guardar biografía local

Paso 248 · Go · S · P · bio · Depende de E014

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «bio demasiado larga» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A046 · Definir persistencia de clave para código, contraseña

Paso 249 · DB · S · P · clave · Depende de A045

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera código, contraseña sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C049 · Implementar la operación de dominio para editar publicación

Paso 250 · Go · M · P · editar · Depende de C048

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene nueva revisión sin perder comentarios.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E016 · Implementar la operación de dominio para guardar biografía local

Paso 251 · Go · M · P · bio · Depende de E015

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene biografía limitada a una comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A047 · Validar las condiciones para cambiar contraseña con código

Paso 252 · Go · S · P · clave · Depende de A046

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «código ya consumido» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C050 · Proteger la escritura de editar ante reintentos

Paso 253 · Go · S · P · editar · Depende de C049

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre versión, cuerpo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E017 · Proteger la escritura de bio ante reintentos

Paso 254 · Go · S · P · bio · Depende de E016

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre bio, idioma.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A048 · Implementar la operación de dominio para cambiar contraseña con código

Paso 255 · Go · M · P · clave · Depende de A047

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene contraseña renovada y sesiones invalidadas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C051 · Aplicar permisos a POST /v1/editar

Paso 256 · Go · S · P · editar · Depende de C050

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para editar publicación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E018 · Aplicar permisos a POST /v1/bio

Paso 257 · Go · S · P · bio · Depende de E017

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para guardar biografía local.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A049 · Proteger la escritura de clave ante reintentos

Paso 258 · Go · S · P · clave · Depende de A048

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre código, contraseña.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C052 · Conectar POST /v1/editar al servicio Go

Paso 259 · Go · M · P · editar · Depende de C051

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja nueva revisión sin perder comentarios.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E019 · Conectar POST /v1/bio al servicio Go

Paso 260 · Go · M · P · bio · Depende de E018

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja biografía limitada a una comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A050 · Aplicar permisos a POST /v1/clave

Paso 261 · Go · S · P · clave · Depende de A049

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para cambiar contraseña con código.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C053 · Probar POST /v1/editar contra PostgreSQL

Paso 262 · Prueba · S · R · editar · Depende de C052

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «versión obsoleta» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E020 · Probar POST /v1/bio contra PostgreSQL

Paso 263 · Prueba · S · R · bio · Depende de E019

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «bio demasiado larga» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.


## Pasos 264–293

### A051 · Conectar POST /v1/clave al servicio Go

Paso 264 · Go · M · P · clave · Depende de A050

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja contraseña renovada y sesiones invalidadas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C054 · Implementar cliente Dart de POST /v1/editar

Paso 265 · Flutter · S · F · editar · Depende de C053

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa versión, cuerpo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E021 · Implementar cliente Dart de POST /v1/bio

Paso 266 · Flutter · S · F · bio · Depende de E020

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa bio, idioma y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A052 · Probar POST /v1/clave contra PostgreSQL

Paso 267 · Prueba · S · R · clave · Depende de A051

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «código ya consumido» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C055 · Construir la interfaz para editar publicación

Paso 268 · Flutter · M · F · editar · Depende de C054

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica nueva revisión sin perder comentarios.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E022 · Construir la interfaz para guardar biografía local

Paso 269 · Flutter · M · F · bio · Depende de E021

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica biografía limitada a una comunidad.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A053 · Implementar cliente Dart de POST /v1/clave

Paso 270 · Flutter · S · F · clave · Depende de A052

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa código, contraseña y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C056 · Gestionar recuperación de red al editar publicación

Paso 271 · Flutter · S · F · editar · Depende de C055

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de editar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E023 · Gestionar recuperación de red al guardar biografía local

Paso 272 · Flutter · S · F · bio · Depende de E022

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de bio sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A054 · Construir la interfaz para cambiar contraseña con código

Paso 273 · Flutter · M · F · clave · Depende de A053

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica contraseña renovada y sesiones invalidadas.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C057 · Verificar en Android el flujo «Editar publicación»

Paso 274 · Integración · S · R · editar · Depende de C056

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma nueva revisión sin perder comentarios. Se contrasta el caso «versión obsoleta».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E024 · Verificar en Android el flujo «Guardar biografía local»

Paso 275 · Integración · S · R · bio · Depende de E023

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma biografía limitada a una comunidad. Se contrasta el caso «bio demasiado larga».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E025 · Definir GET /v1/perfil para leer ficha de miembro

Paso 276 · Contrato · XS · R · perfil · Depende de A007, A010, E024, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye alias, bio y un ejemplo con datos locales del miembro seleccionado.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A055 · Gestionar recuperación de red al cambiar contraseña con código

Paso 277 · Flutter · S · F · clave · Depende de A054

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de clave sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C058 · Persistir borrador local en Flutter

Paso 278 · Flutter · M · F · editar · Depende de C057

Completa el recorrido de editar publicación. **Aceptación** — Forzar cierre y abrir recupera texto por cuenta y comunidad.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E026 · Preparar consulta de perfil por alias, bio

Paso 279 · DB · S · P · perfil · Depende de E025

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — perfil de comunidad inaccesible.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A056 · Verificar en Android el flujo «Cambiar contraseña con código»

Paso 280 · Integración · S · R · clave · Depende de A055

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma contraseña renovada y sesiones invalidadas. Se contrasta el caso «código ya consumido».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A057 · Definir POST /v1/vincular para vincular correo verificado

Paso 281 · Contrato · XS · R · vincular · Depende de A007, A010, G017, G018, G019, G020, G021, G023, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye correo, código y un ejemplo con correo confirmado en cuenta actual.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C059 · Resolver conflicto de borrador

Paso 282 · Flutter · M · F · editar · Depende de C058

Completa el recorrido de editar publicación. **Aceptación** — Dos revisiones divergentes permiten conservar una copia local.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D060 · Definir GET /v1/unidas para consultar salas unidas

Paso 283 · Contrato · XS · R · unidas · Depende de A007, A010, D048, G017, G018, G019, G020, G021, SEC012, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye último mensaje, sala y un ejemplo con salas por actividad reciente.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E027 · Comprobar el plan de lectura de perfil

Paso 284 · DB · S · P · perfil · Depende de E026

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para alias, bio.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A058 · Definir persistencia de vincular para correo, código

Paso 285 · DB · S · P · vincular · Depende de A057

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera correo, código sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D061 · Preparar consulta de unidas por último mensaje, sala

Paso 286 · DB · S · P · unidas · Depende de D060

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — participación finalizada.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E028 · Aplicar permisos a GET /v1/perfil

Paso 287 · Go · S · P · perfil · Depende de E027

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer ficha de miembro.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A059 · Validar las condiciones para vincular correo verificado

Paso 288 · Go · S · P · vincular · Depende de A058

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «código vencido» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D062 · Comprobar el plan de lectura de unidas

Paso 289 · DB · S · P · unidas · Depende de D061

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para último mensaje, sala.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E029 · Conectar GET /v1/perfil al servicio Go

Paso 290 · Go · M · P · perfil · Depende de E028

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja datos locales del miembro seleccionado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A060 · Implementar la operación de dominio para vincular correo verificado

Paso 291 · Go · M · P · vincular · Depende de A059

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene correo confirmado en cuenta actual.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D063 · Aplicar permisos a GET /v1/unidas

Paso 292 · Go · S · P · unidas · Depende de D062

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar salas unidas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E030 · Probar GET /v1/perfil contra PostgreSQL

Paso 293 · Prueba · S · R · perfil · Depende de E029

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «perfil de comunidad inaccesible» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.


## Pasos 294–323

### A061 · Proteger la escritura de vincular ante reintentos

Paso 294 · Go · S · P · vincular · Depende de A060

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre correo, código.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D064 · Conectar GET /v1/unidas al servicio Go

Paso 295 · Go · M · P · unidas · Depende de D063

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja salas por actividad reciente.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E031 · Implementar cliente Dart de GET /v1/perfil

Paso 296 · Flutter · S · F · perfil · Depende de E030

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa alias, bio y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A062 · Aplicar permisos a POST /v1/vincular

Paso 297 · Go · S · P · vincular · Depende de A061

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para vincular correo verificado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D065 · Probar GET /v1/unidas contra PostgreSQL

Paso 298 · Prueba · S · R · unidas · Depende de D064

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «participación finalizada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E032 · Construir la interfaz para leer ficha de miembro

Paso 299 · Flutter · M · F · perfil · Depende de E031

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica datos locales del miembro seleccionado.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A063 · Conectar POST /v1/vincular al servicio Go

Paso 300 · Go · M · P · vincular · Depende de A062

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja correo confirmado en cuenta actual.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D066 · Implementar cliente Dart de GET /v1/unidas

Paso 301 · Flutter · S · F · unidas · Depende de D065

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa último mensaje, sala y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E033 · Gestionar recuperación de red al leer ficha de miembro

Paso 302 · Flutter · S · F · perfil · Depende de E032

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de perfil sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A064 · Probar POST /v1/vincular contra PostgreSQL

Paso 303 · Prueba · S · R · vincular · Depende de A063

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «código vencido» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D067 · Construir la interfaz para consultar salas unidas

Paso 304 · Flutter · M · F · unidas · Depende de D066

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica salas por actividad reciente.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E034 · Verificar en Android el flujo «Leer ficha de miembro»

Paso 305 · Integración · S · R · perfil · Depende de E033

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma datos locales del miembro seleccionado. Se contrasta el caso «perfil de comunidad inaccesible».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### B037 · Definir GET /v1/miembros para consultar directorio de miembros

Paso 306 · Contrato · XS · R · miembros · Depende de A007, A010, E034, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye alias, fecha de alta y un ejemplo con miembros activos por alias.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A065 · Implementar cliente Dart de POST /v1/vincular

Paso 307 · Flutter · S · F · vincular · Depende de A064

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa correo, código y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D068 · Gestionar recuperación de red al consultar salas unidas

Paso 308 · Flutter · S · F · unidas · Depende de D067

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de unidas sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B038 · Preparar consulta de miembros por alias, fecha de alta

Paso 309 · DB · S · P · miembros · Depende de B037

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — cuenta desactivada.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A066 · Construir la interfaz para vincular correo verificado

Paso 310 · Flutter · M · F · vincular · Depende de A065

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica correo confirmado en cuenta actual.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D069 · Verificar en Android el flujo «Consultar salas unidas»

Paso 311 · Integración · S · R · unidas · Depende de D068

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma salas por actividad reciente. Se contrasta el caso «participación finalizada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C060 · Definir POST /v1/borrar para eliminar publicación propia

Paso 312 · Contrato · XS · R · borrar · Depende de A007, A010, C023, G017, G018, G019, G020, G021, SEC012, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye post, autor y un ejemplo con entrada retirada de feed y detalle.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### B039 · Comprobar el plan de lectura de miembros

Paso 313 · DB · S · P · miembros · Depende de B038

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para alias, fecha de alta.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A067 · Gestionar recuperación de red al vincular correo verificado

Paso 314 · Flutter · S · F · vincular · Depende de A066

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de vincular sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C061 · Definir persistencia de borrar para post, autor

Paso 315 · DB · S · P · borrar · Depende de C060

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera post, autor sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### B040 · Aplicar permisos a GET /v1/miembros

Paso 316 · Go · S · P · miembros · Depende de B039

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar directorio de miembros.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A068 · Verificar en Android el flujo «Vincular correo verificado»

Paso 317 · Integración · S · R · vincular · Depende de A067

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma correo confirmado en cuenta actual. Se contrasta el caso «código vencido».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D070 · Definir POST /v1/salir-sala para abandonar sala

Paso 318 · Contrato · XS · R · salir-sala · Depende de A007, A010, D069, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye sala, participante y un ejemplo con suscripción cancelada.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C062 · Validar las condiciones para eliminar publicación propia

Paso 319 · Go · S · P · borrar · Depende de C061

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «post ajeno» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B041 · Conectar GET /v1/miembros al servicio Go

Paso 320 · Go · M · P · miembros · Depende de B040

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja miembros activos por alias.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D071 · Definir persistencia de salir-sala para sala, participante

Paso 321 · DB · S · P · salir-sala · Depende de D070

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera sala, participante sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C063 · Implementar la operación de dominio para eliminar publicación propia

Paso 322 · Go · M · P · borrar · Depende de C062

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene entrada retirada de feed y detalle.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B042 · Probar GET /v1/miembros contra PostgreSQL

Paso 323 · Prueba · S · R · miembros · Depende de B041

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «cuenta desactivada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.


## Pasos 324–353

### D072 · Validar las condiciones para abandonar sala

Paso 324 · Go · S · P · salir-sala · Depende de D071

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «único anfitrión sin sucesor» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C064 · Proteger la escritura de borrar ante reintentos

Paso 325 · Go · S · P · borrar · Depende de C063

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre post, autor.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B043 · Implementar cliente Dart de GET /v1/miembros

Paso 326 · Flutter · S · F · miembros · Depende de B042

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa alias, fecha de alta y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D073 · Implementar la operación de dominio para abandonar sala

Paso 327 · Go · M · P · salir-sala · Depende de D072

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene suscripción cancelada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C065 · Aplicar permisos a POST /v1/borrar

Paso 328 · Go · S · P · borrar · Depende de C064

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para eliminar publicación propia.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B044 · Construir la interfaz para consultar directorio de miembros

Paso 329 · Flutter · M · F · miembros · Depende de B043

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica miembros activos por alias.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D074 · Proteger la escritura de salir-sala ante reintentos

Paso 330 · Go · S · P · salir-sala · Depende de D073

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre sala, participante.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C066 · Conectar POST /v1/borrar al servicio Go

Paso 331 · Go · M · P · borrar · Depende de C065

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja entrada retirada de feed y detalle.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B045 · Gestionar recuperación de red al consultar directorio de miembros

Paso 332 · Flutter · S · F · miembros · Depende de B044

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de miembros sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D075 · Aplicar permisos a POST /v1/salir-sala

Paso 333 · Go · S · P · salir-sala · Depende de D074

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para abandonar sala.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C067 · Probar POST /v1/borrar contra PostgreSQL

Paso 334 · Prueba · S · R · borrar · Depende de C066

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «post ajeno» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### B046 · Verificar en Android el flujo «Consultar directorio de miembros»

Paso 335 · Integración · S · R · miembros · Depende de B045

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma miembros activos por alias. Se contrasta el caso «cuenta desactivada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C072 · Definir POST /v1/responder para responder comentario

Paso 336 · Contrato · XS · R · responder · Depende de A007, A010, C045, G017, G018, G019, G020, G021, SEC012, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye padre, texto y un ejemplo con respuesta bajo el comentario elegido.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D076 · Conectar POST /v1/salir-sala al servicio Go

Paso 337 · Go · M · P · salir-sala · Depende de D075

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja suscripción cancelada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C068 · Implementar cliente Dart de POST /v1/borrar

Paso 338 · Flutter · S · F · borrar · Depende de C067

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa post, autor y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C073 · Definir persistencia de responder para padre, texto

Paso 339 · DB · S · P · responder · Depende de C072

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera padre, texto sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D077 · Probar POST /v1/salir-sala contra PostgreSQL

Paso 340 · Prueba · S · R · salir-sala · Depende de D076

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «único anfitrión sin sucesor» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C069 · Construir la interfaz para eliminar publicación propia

Paso 341 · Flutter · M · F · borrar · Depende de C068

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica entrada retirada de feed y detalle.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C074 · Validar las condiciones para responder comentario

Paso 342 · Go · S · P · responder · Depende de C073

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «padre de otro post» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D078 · Implementar cliente Dart de POST /v1/salir-sala

Paso 343 · Flutter · S · F · salir-sala · Depende de D077

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sala, participante y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C070 · Gestionar recuperación de red al eliminar publicación propia

Paso 344 · Flutter · S · F · borrar · Depende de C069

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de borrar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C075 · Implementar la operación de dominio para responder comentario

Paso 345 · Go · M · P · responder · Depende de C074

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene respuesta bajo el comentario elegido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D079 · Construir la interfaz para abandonar sala

Paso 346 · Flutter · M · F · salir-sala · Depende de D078

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica suscripción cancelada.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C071 · Verificar en Android el flujo «Eliminar publicación propia»

Paso 347 · Integración · S · R · borrar · Depende de C070

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma entrada retirada de feed y detalle. Se contrasta el caso «post ajeno».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D082 · Definir POST /v1/lectura para marcar mensajes leídos

Paso 348 · Contrato · XS · R · lectura · Depende de A007, A010, G017, G018, G019, G020, G021, SEC012, UI008, UI009

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye sala, secuencia y un ejemplo con contador reducido hasta la marca.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C076 · Proteger la escritura de responder ante reintentos

Paso 349 · Go · S · P · responder · Depende de C075

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre padre, texto.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D080 · Gestionar recuperación de red al abandonar sala

Paso 350 · Flutter · S · F · salir-sala · Depende de D079

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de salir-sala sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D083 · Definir persistencia de lectura para sala, secuencia

Paso 351 · DB · S · P · lectura · Depende de D082

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera sala, secuencia sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C077 · Aplicar permisos a POST /v1/responder

Paso 352 · Go · S · P · responder · Depende de C076

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para responder comentario.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D081 · Verificar en Android el flujo «Abandonar sala»

Paso 353 · Integración · S · R · salir-sala · Depende de D080

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma suscripción cancelada. Se contrasta el caso «único anfitrión sin sucesor».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.


## Pasos 354–383

### D094 · Definir POST /v1/bloqueo para bloquear usuario

Paso 354 · Contrato · XS · R · bloqueo · Depende de A007, A010, G017, G018, G019, G020, G021, SEC012, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye destino, cuenta y un ejemplo con contacto directo impedido.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D084 · Validar las condiciones para marcar mensajes leídos

Paso 355 · Go · S · P · lectura · Depende de D083

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «secuencia futura» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C078 · Conectar POST /v1/responder al servicio Go

Paso 356 · Go · M · P · responder · Depende de C077

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja respuesta bajo el comentario elegido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D095 · Definir persistencia de bloqueo para destino, cuenta

Paso 357 · DB · S · P · bloqueo · Depende de D094

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera destino, cuenta sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D085 · Implementar la operación de dominio para marcar mensajes leídos

Paso 358 · Go · M · P · lectura · Depende de D084

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene contador reducido hasta la marca.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C079 · Probar POST /v1/responder contra PostgreSQL

Paso 359 · Prueba · S · R · responder · Depende de C078

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «padre de otro post» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D096 · Validar las condiciones para bloquear usuario

Paso 360 · Go · S · P · bloqueo · Depende de D095

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «autobloqueo» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D086 · Proteger la escritura de lectura ante reintentos

Paso 361 · Go · S · P · lectura · Depende de D085

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre sala, secuencia.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C080 · Implementar cliente Dart de POST /v1/responder

Paso 362 · Flutter · S · F · responder · Depende de C079

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa padre, texto y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D097 · Implementar la operación de dominio para bloquear usuario

Paso 363 · Go · M · P · bloqueo · Depende de D096

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene contacto directo impedido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D087 · Aplicar permisos a POST /v1/lectura

Paso 364 · Go · S · P · lectura · Depende de D086

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para marcar mensajes leídos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C081 · Construir la interfaz para responder comentario

Paso 365 · Flutter · M · F · responder · Depende de C080

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica respuesta bajo el comentario elegido.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D098 · Proteger la escritura de bloqueo ante reintentos

Paso 366 · Go · S · P · bloqueo · Depende de D097

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre destino, cuenta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D088 · Conectar POST /v1/lectura al servicio Go

Paso 367 · Go · M · P · lectura · Depende de D087

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja contador reducido hasta la marca.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C082 · Gestionar recuperación de red al responder comentario

Paso 368 · Flutter · S · F · responder · Depende de C081

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de responder sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D099 · Aplicar permisos a POST /v1/bloqueo

Paso 369 · Go · S · P · bloqueo · Depende de D098

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para bloquear usuario.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D089 · Probar POST /v1/lectura contra PostgreSQL

Paso 370 · Prueba · S · R · lectura · Depende de D088

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «secuencia futura» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C083 · Verificar en Android el flujo «Responder comentario»

Paso 371 · Integración · S · R · responder · Depende de C082

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma respuesta bajo el comentario elegido. Se contrasta el caso «padre de otro post».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C084 · Definir POST /v1/retirar para eliminar comentario propio

Paso 372 · Contrato · XS · R · retirar · Depende de A007, A010, C083, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye comentario, autor y un ejemplo con marcador de borrado que conserva respuestas.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D100 · Conectar POST /v1/bloqueo al servicio Go

Paso 373 · Go · M · P · bloqueo · Depende de D099

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja contacto directo impedido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D090 · Implementar cliente Dart de POST /v1/lectura

Paso 374 · Flutter · S · F · lectura · Depende de D089

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sala, secuencia y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C085 · Definir persistencia de retirar para comentario, autor

Paso 375 · DB · S · P · retirar · Depende de C084

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera comentario, autor sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D101 · Probar POST /v1/bloqueo contra PostgreSQL

Paso 376 · Prueba · S · R · bloqueo · Depende de D100

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «autobloqueo» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D091 · Construir la interfaz para marcar mensajes leídos

Paso 377 · Flutter · M · F · lectura · Depende de D090

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica contador reducido hasta la marca.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C086 · Validar las condiciones para eliminar comentario propio

Paso 378 · Go · S · P · retirar · Depende de C085

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «autor distinto» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D102 · Implementar cliente Dart de POST /v1/bloqueo

Paso 379 · Flutter · S · F · bloqueo · Depende de D101

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa destino, cuenta y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D092 · Gestionar recuperación de red al marcar mensajes leídos

Paso 380 · Flutter · S · F · lectura · Depende de D091

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de lectura sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C087 · Implementar la operación de dominio para eliminar comentario propio

Paso 381 · Go · M · P · retirar · Depende de C086

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene marcador de borrado que conserva respuestas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D103 · Construir la interfaz para bloquear usuario

Paso 382 · Flutter · M · F · bloqueo · Depende de D102

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica contacto directo impedido.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D093 · Verificar en Android el flujo «Marcar mensajes leídos»

Paso 383 · Integración · S · R · lectura · Depende de D092

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma contador reducido hasta la marca. Se contrasta el caso «secuencia futura».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.


## Pasos 384–413

### C088 · Proteger la escritura de retirar ante reintentos

Paso 384 · Go · S · P · retirar · Depende de C087

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre comentario, autor.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D104 · Gestionar recuperación de red al bloquear usuario

Paso 385 · Flutter · S · F · bloqueo · Depende de D103

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de bloqueo sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### G024 · Medir memoria y latencia con salas concurrentes

Paso 386 · Servidor · M · P · lectura · Depende de D093

Completa el recorrido de marcar mensajes leídos. **Aceptación** — Un informe registra usuarios, p95 y RAM sin provocar OOM en 2 GB.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### SEC014 · Exigir segundo factor para roles privilegiados

Paso 387 · Seguridad · M · R · seguridad · Depende de A007, A010, B046, G017, G018, G019, G020, G021, UI008

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — La prueba de un rol privilegiado sin segundo factor resistente al phishing deniega la operación.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### F001 · Definir POST /v1/curadores para nombrar curador

Paso 388 · Contrato · XS · R · curadores · Depende de SEC014

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye miembro, comunidad y un ejemplo con permisos de curación activos.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C089 · Aplicar permisos a POST /v1/retirar

Paso 389 · Go · S · P · retirar · Depende de C088

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para eliminar comentario propio.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D105 · Verificar en Android el flujo «Bloquear usuario»

Paso 390 · Integración · S · R · bloqueo · Depende de D104

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma contacto directo impedido. Se contrasta el caso «autobloqueo».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D106 · Definir POST /v1/desbloqueo para desbloquear usuario

Paso 391 · Contrato · XS · R · desbloqueo · Depende de A007, A010, D105, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye destino, bloqueo y un ejemplo con contacto permitido según privacidad.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F002 · Definir persistencia de curadores para miembro, comunidad

Paso 392 · DB · S · P · curadores · Depende de F001

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera miembro, comunidad sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C090 · Conectar POST /v1/retirar al servicio Go

Paso 393 · Go · M · P · retirar · Depende de C089

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja marcador de borrado que conserva respuestas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D107 · Definir persistencia de desbloqueo para destino, bloqueo

Paso 394 · DB · S · P · desbloqueo · Depende de D106

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera destino, bloqueo sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F003 · Validar las condiciones para nombrar curador

Paso 395 · Go · S · P · curadores · Depende de F002

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «solicitante sin liderazgo» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C091 · Probar POST /v1/retirar contra PostgreSQL

Paso 396 · Prueba · S · R · retirar · Depende de C090

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «autor distinto» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D108 · Validar las condiciones para desbloquear usuario

Paso 397 · Go · S · P · desbloqueo · Depende de D107

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «bloqueo de otra cuenta» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F004 · Implementar la operación de dominio para nombrar curador

Paso 398 · Go · M · P · curadores · Depende de F003

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene permisos de curación activos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C092 · Implementar cliente Dart de POST /v1/retirar

Paso 399 · Flutter · S · F · retirar · Depende de C091

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa comentario, autor y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D109 · Implementar la operación de dominio para desbloquear usuario

Paso 400 · Go · M · P · desbloqueo · Depende de D108

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene contacto permitido según privacidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F005 · Proteger la escritura de curadores ante reintentos

Paso 401 · Go · S · P · curadores · Depende de F004

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre miembro, comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C093 · Construir la interfaz para eliminar comentario propio

Paso 402 · Flutter · M · F · retirar · Depende de C092

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica marcador de borrado que conserva respuestas.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D110 · Proteger la escritura de desbloqueo ante reintentos

Paso 403 · Go · S · P · desbloqueo · Depende de D109

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre destino, bloqueo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F006 · Aplicar permisos a POST /v1/curadores

Paso 404 · Go · S · P · curadores · Depende de F005

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para nombrar curador.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C094 · Gestionar recuperación de red al eliminar comentario propio

Paso 405 · Flutter · S · F · retirar · Depende de C093

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de retirar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D111 · Aplicar permisos a POST /v1/desbloqueo

Paso 406 · Go · S · P · desbloqueo · Depende de D110

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para desbloquear usuario.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F007 · Conectar POST /v1/curadores al servicio Go

Paso 407 · Go · M · P · curadores · Depende de F006

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja permisos de curación activos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C095 · Verificar en Android el flujo «Eliminar comentario propio»

Paso 408 · Integración · S · R · retirar · Depende de C094

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma marcador de borrado que conserva respuestas. Se contrasta el caso «autor distinto».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### B047 · Definir POST /v1/salir para abandonar comunidad

Paso 409 · Contrato · XS · R · salir · Depende de A007, A010, A020, G017, G018, G019, G020, G021, SEC012, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye miembro, comunidad y un ejemplo con comunidad retirada del inicio.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D112 · Conectar POST /v1/desbloqueo al servicio Go

Paso 410 · Go · M · P · desbloqueo · Depende de D111

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja contacto permitido según privacidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F008 · Probar POST /v1/curadores contra PostgreSQL

Paso 411 · Prueba · S · R · curadores · Depende de F007

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «solicitante sin liderazgo» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### B048 · Definir persistencia de salir para miembro, comunidad

Paso 412 · DB · S · P · salir · Depende de B047

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera miembro, comunidad sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D113 · Probar POST /v1/desbloqueo contra PostgreSQL

Paso 413 · Prueba · S · R · desbloqueo · Depende de D112

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «bloqueo de otra cuenta» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.


## Pasos 414–443

### F009 · Implementar cliente Dart de POST /v1/curadores

Paso 414 · Flutter · S · F · curadores · Depende de F008

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa miembro, comunidad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B049 · Validar las condiciones para abandonar comunidad

Paso 415 · Go · S · P · salir · Depende de B048

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «fundador sin sucesor» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D114 · Implementar cliente Dart de POST /v1/desbloqueo

Paso 416 · Flutter · S · F · desbloqueo · Depende de D113

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa destino, bloqueo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F010 · Construir la interfaz para nombrar curador

Paso 417 · Flutter · M · F · curadores · Depende de F009

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica permisos de curación activos.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B050 · Implementar la operación de dominio para abandonar comunidad

Paso 418 · Go · M · P · salir · Depende de B049

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene comunidad retirada del inicio.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D115 · Construir la interfaz para desbloquear usuario

Paso 419 · Flutter · M · F · desbloqueo · Depende de D114

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica contacto permitido según privacidad.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F011 · Gestionar recuperación de red al nombrar curador

Paso 420 · Flutter · S · F · curadores · Depende de F010

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de curadores sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B051 · Proteger la escritura de salir ante reintentos

Paso 421 · Go · S · P · salir · Depende de B050

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre miembro, comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D116 · Gestionar recuperación de red al desbloquear usuario

Paso 422 · Flutter · S · F · desbloqueo · Depende de D115

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de desbloqueo sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F012 · Verificar en Android el flujo «Nombrar curador»

Paso 423 · Integración · S · R · curadores · Depende de F011

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma permisos de curación activos. Se contrasta el caso «solicitante sin liderazgo».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F013 · Definir POST /v1/reportar para reportar publicación

Paso 424 · Contrato · XS · R · reportar · Depende de A007, A010, C023, F012, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye post, motivo y un ejemplo con reporte pendiente con referencia.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### B052 · Aplicar permisos a POST /v1/salir

Paso 425 · Go · S · P · salir · Depende de B051

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para abandonar comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D117 · Verificar en Android el flujo «Desbloquear usuario»

Paso 426 · Integración · S · R · desbloqueo · Depende de D116

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma contacto permitido según privacidad. Se contrasta el caso «bloqueo de otra cuenta».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F014 · Definir persistencia de reportar para post, motivo

Paso 427 · DB · S · P · reportar · Depende de F013

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera post, motivo sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### B053 · Conectar POST /v1/salir al servicio Go

Paso 428 · Go · M · P · salir · Depende de B052

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja comunidad retirada del inicio.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F015 · Validar las condiciones para reportar publicación

Paso 429 · Go · S · P · reportar · Depende de F014

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «post fuera del ámbito del miembro» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B054 · Probar POST /v1/salir contra PostgreSQL

Paso 430 · Prueba · S · R · salir · Depende de B053

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «fundador sin sucesor» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F016 · Implementar la operación de dominio para reportar publicación

Paso 431 · Go · M · P · reportar · Depende de F015

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene reporte pendiente con referencia.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B055 · Implementar cliente Dart de POST /v1/salir

Paso 432 · Flutter · S · F · salir · Depende de B054

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa miembro, comunidad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F017 · Proteger la escritura de reportar ante reintentos

Paso 433 · Go · S · P · reportar · Depende de F016

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre post, motivo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B056 · Construir la interfaz para abandonar comunidad

Paso 434 · Flutter · M · F · salir · Depende de B055

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica comunidad retirada del inicio.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F018 · Aplicar permisos a POST /v1/reportar

Paso 435 · Go · S · P · reportar · Depende de F017

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para reportar publicación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B057 · Gestionar recuperación de red al abandonar comunidad

Paso 436 · Flutter · S · F · salir · Depende de B056

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de salir sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F019 · Conectar POST /v1/reportar al servicio Go

Paso 437 · Go · M · P · reportar · Depende de F018

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja reporte pendiente con referencia.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B058 · Verificar en Android el flujo «Abandonar comunidad»

Paso 438 · Integración · S · R · salir · Depende de B057

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma comunidad retirada del inicio. Se contrasta el caso «fundador sin sucesor».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F020 · Probar POST /v1/reportar contra PostgreSQL

Paso 439 · Prueba · S · R · reportar · Depende de F019

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «post fuera del ámbito del miembro» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F021 · Implementar cliente Dart de POST /v1/reportar

Paso 440 · Flutter · S · F · reportar · Depende de F020

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa post, motivo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F022 · Construir la interfaz para reportar publicación

Paso 441 · Flutter · M · F · reportar · Depende de F021

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica reporte pendiente con referencia.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F023 · Gestionar recuperación de red al reportar publicación

Paso 442 · Flutter · S · F · reportar · Depende de F022

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de reportar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F024 · Verificar en Android el flujo «Reportar publicación»

Paso 443 · Integración · S · R · reportar · Depende de F023

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma reporte pendiente con referencia. Se contrasta el caso «post fuera del ámbito del miembro».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.


## Pasos 444–473

### F025 · Definir GET /v1/cola para consultar bandeja de reportes

Paso 444 · Contrato · XS · R · cola · Depende de A007, A010, F012, F024, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye estado, antigüedad y un ejemplo con pendientes más antiguos primero.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F026 · Preparar consulta de cola por estado, antigüedad

Paso 445 · DB · S · P · cola · Depende de F025

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — consulta sin rol de staff.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F027 · Comprobar el plan de lectura de cola

Paso 446 · DB · S · P · cola · Depende de F026

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para estado, antigüedad.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F028 · Aplicar permisos a GET /v1/cola

Paso 447 · Go · S · P · cola · Depende de F027

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar bandeja de reportes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F029 · Conectar GET /v1/cola al servicio Go

Paso 448 · Go · M · P · cola · Depende de F028

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja pendientes más antiguos primero.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F030 · Probar GET /v1/cola contra PostgreSQL

Paso 449 · Prueba · S · R · cola · Depende de F029

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «consulta sin rol de staff» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F031 · Implementar cliente Dart de GET /v1/cola

Paso 450 · Flutter · S · F · cola · Depende de F030

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa estado, antigüedad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F032 · Construir la interfaz para consultar bandeja de reportes

Paso 451 · Flutter · M · F · cola · Depende de F031

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica pendientes más antiguos primero.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F033 · Gestionar recuperación de red al consultar bandeja de reportes

Paso 452 · Flutter · S · F · cola · Depende de F032

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de cola sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F034 · Verificar en Android el flujo «Consultar bandeja de reportes»

Paso 453 · Integración · S · R · cola · Depende de F033

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma pendientes más antiguos primero. Se contrasta el caso «consulta sin rol de staff».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F035 · Definir POST /v1/tomar para asignarse reporte

Paso 454 · Contrato · XS · R · tomar · Depende de A007, A010, F034, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye reporte, moderador y un ejemplo con responsable único del caso.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F036 · Definir persistencia de tomar para reporte, moderador

Paso 455 · DB · S · P · tomar · Depende de F035

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera reporte, moderador sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F037 · Validar las condiciones para asignarse reporte

Paso 456 · Go · S · P · tomar · Depende de F036

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «caso ya asignado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F038 · Implementar la operación de dominio para asignarse reporte

Paso 457 · Go · M · P · tomar · Depende de F037

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene responsable único del caso.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F039 · Proteger la escritura de tomar ante reintentos

Paso 458 · Go · S · P · tomar · Depende de F038

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre reporte, moderador.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F040 · Aplicar permisos a POST /v1/tomar

Paso 459 · Go · S · P · tomar · Depende de F039

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para asignarse reporte.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F041 · Conectar POST /v1/tomar al servicio Go

Paso 460 · Go · M · P · tomar · Depende de F040

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja responsable único del caso.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F042 · Probar POST /v1/tomar contra PostgreSQL

Paso 461 · Prueba · S · R · tomar · Depende de F041

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «caso ya asignado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F043 · Implementar cliente Dart de POST /v1/tomar

Paso 462 · Flutter · S · F · tomar · Depende de F042

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa reporte, moderador y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F044 · Construir la interfaz para asignarse reporte

Paso 463 · Flutter · M · F · tomar · Depende de F043

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica responsable único del caso.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F045 · Gestionar recuperación de red al asignarse reporte

Paso 464 · Flutter · S · F · tomar · Depende de F044

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de tomar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F046 · Verificar en Android el flujo «Asignarse reporte»

Paso 465 · Integración · S · R · tomar · Depende de F045

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma responsable único del caso. Se contrasta el caso «caso ya asignado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F047 · Definir POST /v1/ocultar para deshabilitar contenido

Paso 466 · Contrato · XS · R · ocultar · Depende de A007, A010, F046, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye post, justificación y un ejemplo con post oculto con motivo auditable.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F048 · Definir persistencia de ocultar para post, justificación

Paso 467 · DB · S · P · ocultar · Depende de F047

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera post, justificación sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F049 · Validar las condiciones para deshabilitar contenido

Paso 468 · Go · S · P · ocultar · Depende de F048

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «curador de otra comunidad» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F050 · Implementar la operación de dominio para deshabilitar contenido

Paso 469 · Go · M · P · ocultar · Depende de F049

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene post oculto con motivo auditable.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F051 · Proteger la escritura de ocultar ante reintentos

Paso 470 · Go · S · P · ocultar · Depende de F050

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre post, justificación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F052 · Aplicar permisos a POST /v1/ocultar

Paso 471 · Go · S · P · ocultar · Depende de F051

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para deshabilitar contenido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F053 · Conectar POST /v1/ocultar al servicio Go

Paso 472 · Go · M · P · ocultar · Depende de F052

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja post oculto con motivo auditable.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F054 · Probar POST /v1/ocultar contra PostgreSQL

Paso 473 · Prueba · S · R · ocultar · Depende de F053

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «curador de otra comunidad» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.


## Pasos 474–503

### F055 · Implementar cliente Dart de POST /v1/ocultar

Paso 474 · Flutter · S · F · ocultar · Depende de F054

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa post, justificación y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F056 · Construir la interfaz para deshabilitar contenido

Paso 475 · Flutter · M · F · ocultar · Depende de F055

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica post oculto con motivo auditable.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F057 · Gestionar recuperación de red al deshabilitar contenido

Paso 476 · Flutter · S · F · ocultar · Depende de F056

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de ocultar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F058 · Verificar en Android el flujo «Deshabilitar contenido»

Paso 477 · Integración · S · R · ocultar · Depende de F057

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma post oculto con motivo auditable. Se contrasta el caso «curador de otra comunidad».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F059 · Definir GET /v1/registro para leer historial de moderación

Paso 478 · Contrato · XS · R · registro · Depende de A007, A010, F058, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye actor, acción, fecha y un ejemplo con acciones ordenadas con fecha y responsable.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F060 · Preparar consulta de registro por actor, acción, fecha

Paso 479 · DB · S · P · registro · Depende de F059

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — consulta de miembro común.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F061 · Comprobar el plan de lectura de registro

Paso 480 · DB · S · P · registro · Depende de F060

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para actor, acción, fecha.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F062 · Aplicar permisos a GET /v1/registro

Paso 481 · Go · S · P · registro · Depende de F061

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer historial de moderación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F063 · Conectar GET /v1/registro al servicio Go

Paso 482 · Go · M · P · registro · Depende de F062

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja acciones ordenadas con fecha y responsable.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F064 · Probar GET /v1/registro contra PostgreSQL

Paso 483 · Prueba · S · R · registro · Depende de F063

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «consulta de miembro común» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F065 · Implementar cliente Dart de GET /v1/registro

Paso 484 · Flutter · S · F · registro · Depende de F064

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa actor, acción, fecha y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F066 · Construir la interfaz para leer historial de moderación

Paso 485 · Flutter · M · F · registro · Depende de F065

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica acciones ordenadas con fecha y responsable.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F067 · Gestionar recuperación de red al leer historial de moderación

Paso 486 · Flutter · S · F · registro · Depende de F066

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de registro sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F068 · Verificar en Android el flujo «Leer historial de moderación»

Paso 487 · Integración · S · R · registro · Depende de F067

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma acciones ordenadas con fecha y responsable. Se contrasta el caso «consulta de miembro común».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### G025 · Conservar auditoría inmutable por operación de staff

Paso 488 · Servidor · M · P · registro · Depende de F068

Completa el recorrido de leer historial de moderación. **Aceptación** — El rol habitual no puede editar ni eliminar eventos registrados.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### F069 · Definir POST /v1/cerrar para resolver reporte

Paso 489 · Contrato · XS · R · cerrar · Depende de A007, A010, G017, G018, G019, G020, G021, G025, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye caso, resolución y un ejemplo con resolución registrada y caso fuera de pendientes.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F081 · Definir POST /v1/strikes para aplicar advertencia

Paso 490 · Contrato · XS · R · strikes · Depende de A007, A010, G017, G018, G019, G020, G021, G025, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye usuario, motivo y un ejemplo con advertencia contabilizada una vez.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F070 · Definir persistencia de cerrar para caso, resolución

Paso 491 · DB · S · P · cerrar · Depende de F069

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera caso, resolución sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F082 · Definir persistencia de strikes para usuario, motivo

Paso 492 · DB · S · P · strikes · Depende de F081

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera usuario, motivo sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F071 · Validar las condiciones para resolver reporte

Paso 493 · Go · S · P · cerrar · Depende de F070

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «caso cerrado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F083 · Validar las condiciones para aplicar advertencia

Paso 494 · Go · S · P · strikes · Depende de F082

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «sanción contra superior» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F072 · Implementar la operación de dominio para resolver reporte

Paso 495 · Go · M · P · cerrar · Depende de F071

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene resolución registrada y caso fuera de pendientes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F084 · Implementar la operación de dominio para aplicar advertencia

Paso 496 · Go · M · P · strikes · Depende de F083

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene advertencia contabilizada una vez.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F073 · Proteger la escritura de cerrar ante reintentos

Paso 497 · Go · S · P · cerrar · Depende de F072

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre caso, resolución.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F085 · Proteger la escritura de strikes ante reintentos

Paso 498 · Go · S · P · strikes · Depende de F084

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre usuario, motivo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F074 · Aplicar permisos a POST /v1/cerrar

Paso 499 · Go · S · P · cerrar · Depende de F073

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para resolver reporte.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F086 · Aplicar permisos a POST /v1/strikes

Paso 500 · Go · S · P · strikes · Depende de F085

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para aplicar advertencia.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F075 · Conectar POST /v1/cerrar al servicio Go

Paso 501 · Go · M · P · cerrar · Depende de F074

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja resolución registrada y caso fuera de pendientes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F087 · Conectar POST /v1/strikes al servicio Go

Paso 502 · Go · M · P · strikes · Depende de F086

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja advertencia contabilizada una vez.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F076 · Probar POST /v1/cerrar contra PostgreSQL

Paso 503 · Prueba · S · R · cerrar · Depende de F075

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «caso cerrado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.


## Pasos 504–533

### F088 · Probar POST /v1/strikes contra PostgreSQL

Paso 504 · Prueba · S · R · strikes · Depende de F087

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «sanción contra superior» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F077 · Implementar cliente Dart de POST /v1/cerrar

Paso 505 · Flutter · S · F · cerrar · Depende de F076

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa caso, resolución y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F089 · Implementar cliente Dart de POST /v1/strikes

Paso 506 · Flutter · S · F · strikes · Depende de F088

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa usuario, motivo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F078 · Construir la interfaz para resolver reporte

Paso 507 · Flutter · M · F · cerrar · Depende de F077

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica resolución registrada y caso fuera de pendientes.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F090 · Construir la interfaz para aplicar advertencia

Paso 508 · Flutter · M · F · strikes · Depende de F089

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica advertencia contabilizada una vez.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F079 · Gestionar recuperación de red al resolver reporte

Paso 509 · Flutter · S · F · cerrar · Depende de F078

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de cerrar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F091 · Gestionar recuperación de red al aplicar advertencia

Paso 510 · Flutter · S · F · strikes · Depende de F090

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de strikes sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F080 · Verificar en Android el flujo «Resolver reporte»

Paso 511 · Integración · S · R · cerrar · Depende de F079

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma resolución registrada y caso fuera de pendientes. Se contrasta el caso «caso cerrado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F092 · Verificar en Android el flujo «Aplicar advertencia»

Paso 512 · Integración · S · R · strikes · Depende de F091

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma advertencia contabilizada una vez. Se contrasta el caso «sanción contra superior».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A069 · Definir GET /v1/avisos para consultar avisos del sistema

Paso 513 · Contrato · XS · R · avisos · Depende de A007, A010, F092, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye fecha, asunto y un ejemplo con bandeja personal con estado de lectura.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F093 · Definir POST /v1/ban para expulsar de comunidad

Paso 514 · Contrato · XS · R · ban · Depende de A007, A010, D048, F092, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye usuario, causa y un ejemplo con acceso a feed y chat revocado.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A070 · Preparar consulta de avisos por fecha, asunto

Paso 515 · DB · S · P · avisos · Depende de A069

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — aviso ajeno.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F094 · Definir persistencia de ban para usuario, causa

Paso 516 · DB · S · P · ban · Depende de F093

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera usuario, causa sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A071 · Comprobar el plan de lectura de avisos

Paso 517 · DB · S · P · avisos · Depende de A070

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para fecha, asunto.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F095 · Validar las condiciones para expulsar de comunidad

Paso 518 · Go · S · P · ban · Depende de F094

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «objetivo fundador» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A072 · Aplicar permisos a GET /v1/avisos

Paso 519 · Go · S · P · avisos · Depende de A071

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar avisos del sistema.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F096 · Implementar la operación de dominio para expulsar de comunidad

Paso 520 · Go · M · P · ban · Depende de F095

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene acceso a feed y chat revocado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A073 · Conectar GET /v1/avisos al servicio Go

Paso 521 · Go · M · P · avisos · Depende de A072

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja bandeja personal con estado de lectura.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F097 · Proteger la escritura de ban ante reintentos

Paso 522 · Go · S · P · ban · Depende de F096

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre usuario, causa.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A074 · Probar GET /v1/avisos contra PostgreSQL

Paso 523 · Prueba · S · R · avisos · Depende de A073

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «aviso ajeno» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F098 · Aplicar permisos a POST /v1/ban

Paso 524 · Go · S · P · ban · Depende de F097

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para expulsar de comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A075 · Implementar cliente Dart de GET /v1/avisos

Paso 525 · Flutter · S · F · avisos · Depende de A074

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa fecha, asunto y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F099 · Conectar POST /v1/ban al servicio Go

Paso 526 · Go · M · P · ban · Depende de F098

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja acceso a feed y chat revocado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A076 · Construir la interfaz para consultar avisos del sistema

Paso 527 · Flutter · M · F · avisos · Depende de A075

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica bandeja personal con estado de lectura.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F100 · Probar POST /v1/ban contra PostgreSQL

Paso 528 · Prueba · S · R · ban · Depende de F099

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «objetivo fundador» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A077 · Gestionar recuperación de red al consultar avisos del sistema

Paso 529 · Flutter · S · F · avisos · Depende de A076

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de avisos sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F101 · Implementar cliente Dart de POST /v1/ban

Paso 530 · Flutter · S · F · ban · Depende de F100

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa usuario, causa y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A078 · Verificar en Android el flujo «Consultar avisos del sistema»

Paso 531 · Integración · S · R · avisos · Depende de A077

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma bandeja personal con estado de lectura. Se contrasta el caso «aviso ajeno».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A079 · Definir POST /v1/visto para marcar aviso como leído

Paso 532 · Contrato · XS · R · visto · Depende de A007, A010, A078, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye aviso, cuenta y un ejemplo con insignia global actualizada.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F102 · Construir la interfaz para expulsar de comunidad

Paso 533 · Flutter · M · F · ban · Depende de F101

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica acceso a feed y chat revocado.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 534–548

### A080 · Definir persistencia de visto para aviso, cuenta

Paso 534 · DB · S · P · visto · Depende de A079

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera aviso, cuenta sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F103 · Gestionar recuperación de red al expulsar de comunidad

Paso 535 · Flutter · S · F · ban · Depende de F102

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de ban sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A081 · Validar las condiciones para marcar aviso como leído

Paso 536 · Go · S · P · visto · Depende de A080

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «aviso de otra cuenta» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F104 · Verificar en Android el flujo «Expulsar de comunidad»

Paso 537 · Integración · S · R · ban · Depende de F103

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma acceso a feed y chat revocado. Se contrasta el caso «objetivo fundador».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A082 · Implementar la operación de dominio para marcar aviso como leído

Paso 538 · Go · M · P · visto · Depende de A081

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene insignia global actualizada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### G026 · Cerrar sockets al revocar membresía

Paso 539 · Servidor · M · P · ban · Depende de F104

Completa el recorrido de expulsar de comunidad. **Aceptación** — Un cliente conectado deja de recibir eventos tras la expulsión.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### A083 · Proteger la escritura de visto ante reintentos

Paso 540 · Go · S · P · visto · Depende de A082

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre aviso, cuenta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A084 · Aplicar permisos a POST /v1/visto

Paso 541 · Go · S · P · visto · Depende de A083

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para marcar aviso como leído.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A085 · Conectar POST /v1/visto al servicio Go

Paso 542 · Go · M · P · visto · Depende de A084

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja insignia global actualizada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A086 · Probar POST /v1/visto contra PostgreSQL

Paso 543 · Prueba · S · R · visto · Depende de A085

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «aviso de otra cuenta» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A087 · Implementar cliente Dart de POST /v1/visto

Paso 544 · Flutter · S · F · visto · Depende de A086

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa aviso, cuenta y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A088 · Construir la interfaz para marcar aviso como leído

Paso 545 · Flutter · M · F · visto · Depende de A087

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica insignia global actualizada.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A089 · Gestionar recuperación de red al marcar aviso como leído

Paso 546 · Flutter · S · F · visto · Depende de A088

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de visto sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A090 · Verificar en Android el flujo «Marcar aviso como leído»

Paso 547 · Integración · S · R · visto · Depende de A089

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma insignia global actualizada. Se contrasta el caso «aviso de otra cuenta».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### SEC015 · Revisar seguridad y cerrar la Ola 2

Paso 548 · Seguridad · M · R · seguridad · Depende de A056, A068, A090, B058, C059, C071, C095, D081, D117, F080, G024, G026

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — Se revisan evidencias, cambios de amenazas y regresiones. No quedan riesgos altos o críticos ni controles obligatorios pendientes.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

