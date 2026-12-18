# Ola 5 · Multimedia y economía opcional

[Guía y reglas de entrega](README.md) · [Índice](indice.md) · [Seguimiento](seguimiento.csv)

191 pasos. Cada ID aplica la [política de seguridad](../SECURITY.md) y requiere pruebas, commit propio y push verificado. P añade despliegue y verificación en el servidor una vez habilitado. F incluye prueba Flutter. R registra la evidencia correspondiente.


## Pasos 2041–2070

### SEC022 · Presupuestar recursos y privacidad de medios en vivo

Paso 2041 · Seguridad · M · R · seguridad · Depende de A007, A010, C229, D012, G017, G018, G019, G020, G021, SEC021, UI008

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — Se fijan criterios de parada, consentimiento, aforo y liberación de recursos por sesión.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### D293 · Definir POST /v1/proyeccion para crear sala de proyección

Paso 2042 · Contrato · XS · R · proyeccion · Depende de SEC022

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye sala, fuente y un ejemplo con sesión sincronizable sin transcodificación local.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D294 · Definir persistencia de proyeccion para sala, fuente

Paso 2043 · DB · S · P · proyeccion · Depende de D293

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera sala, fuente sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D295 · Validar las condiciones para crear sala de proyección

Paso 2044 · Go · S · P · proyeccion · Depende de D294

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «fuente no permitida» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D296 · Implementar la operación de dominio para crear sala de proyección

Paso 2045 · Go · M · P · proyeccion · Depende de D295

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene sesión sincronizable sin transcodificación local.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D297 · Proteger la escritura de proyeccion ante reintentos

Paso 2046 · Go · S · P · proyeccion · Depende de D296

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre sala, fuente.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D298 · Aplicar permisos a POST /v1/proyeccion

Paso 2047 · Go · S · P · proyeccion · Depende de D297

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para crear sala de proyección.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D299 · Conectar POST /v1/proyeccion al servicio Go

Paso 2048 · Go · M · P · proyeccion · Depende de D298

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja sesión sincronizable sin transcodificación local.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D300 · Probar POST /v1/proyeccion contra PostgreSQL

Paso 2049 · Prueba · S · R · proyeccion · Depende de D299

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «fuente no permitida» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D301 · Implementar cliente Dart de POST /v1/proyeccion

Paso 2050 · Flutter · S · F · proyeccion · Depende de D300

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sala, fuente y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D302 · Construir la interfaz para crear sala de proyección

Paso 2051 · Flutter · M · F · proyeccion · Depende de D301

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica sesión sincronizable sin transcodificación local.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D303 · Gestionar recuperación de red al crear sala de proyección

Paso 2052 · Flutter · S · F · proyeccion · Depende de D302

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de proyeccion sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D304 · Verificar en Android el flujo «Crear sala de proyección»

Paso 2053 · Integración · S · R · proyeccion · Depende de D303

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma sesión sincronizable sin transcodificación local. Se contrasta el caso «fuente no permitida».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### G032 · Medir capacidad de señalización en el servidor

Paso 2054 · Servidor · M · P · proyeccion · Depende de D304

Completa el recorrido de crear sala de proyección. **Aceptación** — El informe fija un aforo según CPU, memoria y ancho de banda medidos.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### SEC023 · Especificar invariantes de cartera virtual

Paso 2055 · Seguridad · M · R · seguridad · Depende de A007, A010, E169, G017, G018, G019, G020, G021, G032, UI008

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — La especificación exige autorización, conservación de puntos, idempotencia y ausencia de saldos negativos.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### A305 · Definir GET /v1/wallet para consultar cartera virtual

Paso 2056 · Contrato · XS · R · wallet · Depende de SEC023

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye saldo, unidad y un ejemplo con saldo personal de puntos sin valor monetario.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D305 · Definir POST /v1/reproducir para iniciar reproducción compartida

Paso 2057 · Contrato · XS · R · reproducir · Depende de A007, A010, G017, G018, G019, G020, G021, G032, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye sesión, posición y un ejemplo con marca temporal común a los clientes.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D351 · Definir GET /v1/lateral para leer chat de proyección

Paso 2058 · Contrato · XS · R · lateral · Depende de A007, A010, G017, G018, G019, G020, G021, G032, UI008, UI009

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye sala, secuencia y un ejemplo con chat lateral sin detener vídeo.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A306 · Preparar consulta de wallet por saldo, unidad

Paso 2059 · DB · S · P · wallet · Depende de A305

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — cartera ajena.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D306 · Definir persistencia de reproducir para sesión, posición

Paso 2060 · DB · S · P · reproducir · Depende de D305

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera sesión, posición sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D352 · Preparar consulta de lateral por sala, secuencia

Paso 2061 · DB · S · P · lateral · Depende de D351

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — mensaje de otra sesión.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A307 · Comprobar el plan de lectura de wallet

Paso 2062 · DB · S · P · wallet · Depende de A306

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para saldo, unidad.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D307 · Validar las condiciones para iniciar reproducción compartida

Paso 2063 · Go · S · P · reproducir · Depende de D306

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «participante sin control» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D353 · Comprobar el plan de lectura de lateral

Paso 2064 · DB · S · P · lateral · Depende de D352

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para sala, secuencia.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A308 · Aplicar permisos a GET /v1/wallet

Paso 2065 · Go · S · P · wallet · Depende de A307

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar cartera virtual.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D308 · Implementar la operación de dominio para iniciar reproducción compartida

Paso 2066 · Go · M · P · reproducir · Depende de D307

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene marca temporal común a los clientes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D354 · Aplicar permisos a GET /v1/lateral

Paso 2067 · Go · S · P · lateral · Depende de D353

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer chat de proyección.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A309 · Conectar GET /v1/wallet al servicio Go

Paso 2068 · Go · M · P · wallet · Depende de A308

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja saldo personal de puntos sin valor monetario.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D309 · Proteger la escritura de reproducir ante reintentos

Paso 2069 · Go · S · P · reproducir · Depende de D308

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre sesión, posición.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D355 · Conectar GET /v1/lateral al servicio Go

Paso 2070 · Go · M · P · lateral · Depende de D354

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja chat lateral sin detener vídeo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 2071–2100

### A310 · Probar GET /v1/wallet contra PostgreSQL

Paso 2071 · Prueba · S · R · wallet · Depende de A309

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «cartera ajena» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D310 · Aplicar permisos a POST /v1/reproducir

Paso 2072 · Go · S · P · reproducir · Depende de D309

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para iniciar reproducción compartida.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D356 · Probar GET /v1/lateral contra PostgreSQL

Paso 2073 · Prueba · S · R · lateral · Depende de D355

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «mensaje de otra sesión» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A311 · Implementar cliente Dart de GET /v1/wallet

Paso 2074 · Flutter · S · F · wallet · Depende de A310

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa saldo, unidad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D311 · Conectar POST /v1/reproducir al servicio Go

Paso 2075 · Go · M · P · reproducir · Depende de D310

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja marca temporal común a los clientes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D357 · Implementar cliente Dart de GET /v1/lateral

Paso 2076 · Flutter · S · F · lateral · Depende de D356

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sala, secuencia y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A312 · Construir la interfaz para consultar cartera virtual

Paso 2077 · Flutter · M · F · wallet · Depende de A311

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica saldo personal de puntos sin valor monetario.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D312 · Probar POST /v1/reproducir contra PostgreSQL

Paso 2078 · Prueba · S · R · reproducir · Depende de D311

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «participante sin control» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D358 · Construir la interfaz para leer chat de proyección

Paso 2079 · Flutter · M · F · lateral · Depende de D357

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica chat lateral sin detener vídeo.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A313 · Gestionar recuperación de red al consultar cartera virtual

Paso 2080 · Flutter · S · F · wallet · Depende de A312

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de wallet sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D313 · Implementar cliente Dart de POST /v1/reproducir

Paso 2081 · Flutter · S · F · reproducir · Depende de D312

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sesión, posición y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D359 · Gestionar recuperación de red al leer chat de proyección

Paso 2082 · Flutter · S · F · lateral · Depende de D358

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de lateral sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A314 · Verificar en Android el flujo «Consultar cartera virtual»

Paso 2083 · Integración · S · R · wallet · Depende de A313

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma saldo personal de puntos sin valor monetario. Se contrasta el caso «cartera ajena».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D314 · Construir la interfaz para iniciar reproducción compartida

Paso 2084 · Flutter · M · F · reproducir · Depende de D313

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica marca temporal común a los clientes.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D360 · Verificar en Android el flujo «Leer chat de proyección»

Paso 2085 · Integración · S · R · lateral · Depende de D359

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma chat lateral sin detener vídeo. Se contrasta el caso «mensaje de otra sesión».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D361 · Definir POST /v1/voz para solicitar turno de voz

Paso 2086 · Contrato · XS · R · voz · Depende de A007, A010, G017, G018, G019, G020, G021, G032, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye sesión, miembro y un ejemplo con solicitud en cola de voz.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A315 · Definir libro de puntos virtuales y saldo inicial

Paso 2087 · Go · M · P · wallet · Depende de A314

Completa el recorrido de consultar cartera virtual. **Aceptación** — El asiento inicial concilia la cartera con los puntos canjeables sin duplicarlos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A316 · Definir GET /v1/movimientos para leer movimientos de cartera

Paso 2088 · Contrato · XS · R · movimientos · Depende de A007, A010, A315, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye fecha, concepto y un ejemplo con historial conciliable con saldo.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D315 · Gestionar recuperación de red al iniciar reproducción compartida

Paso 2089 · Flutter · S · F · reproducir · Depende de D314

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de reproducir sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D362 · Definir persistencia de voz para sesión, miembro

Paso 2090 · DB · S · P · voz · Depende de D361

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera sesión, miembro sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A317 · Preparar consulta de movimientos por fecha, concepto

Paso 2091 · DB · S · P · movimientos · Depende de A316

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — movimiento ajeno.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D316 · Verificar en Android el flujo «Iniciar reproducción compartida»

Paso 2092 · Integración · S · R · reproducir · Depende de D315

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma marca temporal común a los clientes. Se contrasta el caso «participante sin control».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D317 · Definir POST /v1/pausa para pausar reproducción

Paso 2093 · Contrato · XS · R · pausa · Depende de A007, A010, D316, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye sesión, instante y un ejemplo con posición congelada en todos los clientes.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D363 · Validar las condiciones para solicitar turno de voz

Paso 2094 · Go · S · P · voz · Depende de D362

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «petición duplicada» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A318 · Comprobar el plan de lectura de movimientos

Paso 2095 · DB · S · P · movimientos · Depende de A317

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para fecha, concepto.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D318 · Definir persistencia de pausa para sesión, instante

Paso 2096 · DB · S · P · pausa · Depende de D317

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera sesión, instante sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D364 · Implementar la operación de dominio para solicitar turno de voz

Paso 2097 · Go · M · P · voz · Depende de D363

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene solicitud en cola de voz.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A319 · Aplicar permisos a GET /v1/movimientos

Paso 2098 · Go · S · P · movimientos · Depende de A318

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer movimientos de cartera.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D319 · Validar las condiciones para pausar reproducción

Paso 2099 · Go · S · P · pausa · Depende de D318

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «orden desfasada» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D365 · Proteger la escritura de voz ante reintentos

Paso 2100 · Go · S · P · voz · Depende de D364

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre sesión, miembro.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 2101–2130

### A320 · Conectar GET /v1/movimientos al servicio Go

Paso 2101 · Go · M · P · movimientos · Depende de A319

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja historial conciliable con saldo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D320 · Implementar la operación de dominio para pausar reproducción

Paso 2102 · Go · M · P · pausa · Depende de D319

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene posición congelada en todos los clientes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D366 · Aplicar permisos a POST /v1/voz

Paso 2103 · Go · S · P · voz · Depende de D365

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para solicitar turno de voz.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A321 · Probar GET /v1/movimientos contra PostgreSQL

Paso 2104 · Prueba · S · R · movimientos · Depende de A320

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «movimiento ajeno» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D321 · Proteger la escritura de pausa ante reintentos

Paso 2105 · Go · S · P · pausa · Depende de D320

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre sesión, instante.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D367 · Conectar POST /v1/voz al servicio Go

Paso 2106 · Go · M · P · voz · Depende de D366

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja solicitud en cola de voz.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A322 · Implementar cliente Dart de GET /v1/movimientos

Paso 2107 · Flutter · S · F · movimientos · Depende de A321

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa fecha, concepto y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D322 · Aplicar permisos a POST /v1/pausa

Paso 2108 · Go · S · P · pausa · Depende de D321

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para pausar reproducción.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D368 · Probar POST /v1/voz contra PostgreSQL

Paso 2109 · Prueba · S · R · voz · Depende de D367

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «petición duplicada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A323 · Construir la interfaz para leer movimientos de cartera

Paso 2110 · Flutter · M · F · movimientos · Depende de A322

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica historial conciliable con saldo.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D323 · Conectar POST /v1/pausa al servicio Go

Paso 2111 · Go · M · P · pausa · Depende de D322

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja posición congelada en todos los clientes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D369 · Implementar cliente Dart de POST /v1/voz

Paso 2112 · Flutter · S · F · voz · Depende de D368

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sesión, miembro y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A324 · Gestionar recuperación de red al leer movimientos de cartera

Paso 2113 · Flutter · S · F · movimientos · Depende de A323

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de movimientos sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D324 · Probar POST /v1/pausa contra PostgreSQL

Paso 2114 · Prueba · S · R · pausa · Depende de D323

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «orden desfasada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D370 · Construir la interfaz para solicitar turno de voz

Paso 2115 · Flutter · M · F · voz · Depende de D369

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica solicitud en cola de voz.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A325 · Verificar en Android el flujo «Leer movimientos de cartera»

Paso 2116 · Integración · S · R · movimientos · Depende de A324

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma historial conciliable con saldo. Se contrasta el caso «movimiento ajeno».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C548 · Definir POST /v1/props para enviar propina virtual

Paso 2117 · Contrato · XS · R · props · Depende de A007, A010, A315, C023, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye post, cantidad y un ejemplo con débito y crédito atómicos sin dinero real.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D325 · Implementar cliente Dart de POST /v1/pausa

Paso 2118 · Flutter · S · F · pausa · Depende de D324

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sesión, instante y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D371 · Gestionar recuperación de red al solicitar turno de voz

Paso 2119 · Flutter · S · F · voz · Depende de D370

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de voz sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C549 · Definir persistencia de props para post, cantidad

Paso 2120 · DB · S · P · props · Depende de C548

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera post, cantidad sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D326 · Construir la interfaz para pausar reproducción

Paso 2121 · Flutter · M · F · pausa · Depende de D325

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica posición congelada en todos los clientes.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D372 · Verificar en Android el flujo «Solicitar turno de voz»

Paso 2122 · Integración · S · R · voz · Depende de D371

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma solicitud en cola de voz. Se contrasta el caso «petición duplicada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C550 · Validar las condiciones para enviar propina virtual

Paso 2123 · Go · S · P · props · Depende de C549

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «saldo insuficiente» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D327 · Gestionar recuperación de red al pausar reproducción

Paso 2124 · Flutter · S · F · pausa · Depende de D326

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de pausa sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D373 · Implementar negociación WebRTC y permisos de micrófono

Paso 2125 · Flutter · M · F · voz · Depende de D372

Completa el recorrido de solicitar turno de voz. **Aceptación** — Dos dispositivos de prueba negocian audio y denegar permiso conserva el chat.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A326 · Definir POST /v1/tienda para canjear puntos por cosmético

Paso 2126 · Contrato · XS · R · tienda · Depende de A007, A010, A315, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye artículo, precio y un ejemplo con saldo reducido e inventario actualizado.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C551 · Implementar la operación de dominio para enviar propina virtual

Paso 2127 · Go · M · P · props · Depende de C550

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene débito y crédito atómicos sin dinero real.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D328 · Verificar en Android el flujo «Pausar reproducción»

Paso 2128 · Integración · S · R · pausa · Depende de D327

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma posición congelada en todos los clientes. Se contrasta el caso «orden desfasada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D329 · Definir POST /v1/salto para cambiar posición compartida

Paso 2129 · Contrato · XS · R · salto · Depende de A007, A010, D328, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye sesión, segundo y un ejemplo con reproducción alineada al segundo elegido.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A327 · Definir persistencia de tienda para artículo, precio

Paso 2130 · DB · S · P · tienda · Depende de A326

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera artículo, precio sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.


## Pasos 2131–2160

### C552 · Proteger la escritura de props ante reintentos

Paso 2131 · Go · S · P · props · Depende de C551

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre post, cantidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D330 · Definir persistencia de salto para sesión, segundo

Paso 2132 · DB · S · P · salto · Depende de D329

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera sesión, segundo sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A328 · Validar las condiciones para canjear puntos por cosmético

Paso 2133 · Go · S · P · tienda · Depende de A327

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «artículo ya adquirido» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C553 · Aplicar permisos a POST /v1/props

Paso 2134 · Go · S · P · props · Depende de C552

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para enviar propina virtual.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D331 · Validar las condiciones para cambiar posición compartida

Paso 2135 · Go · S · P · salto · Depende de D330

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «posición fuera de duración» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A329 · Implementar la operación de dominio para canjear puntos por cosmético

Paso 2136 · Go · M · P · tienda · Depende de A328

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene saldo reducido e inventario actualizado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C554 · Conectar POST /v1/props al servicio Go

Paso 2137 · Go · M · P · props · Depende de C553

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja débito y crédito atómicos sin dinero real.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D332 · Implementar la operación de dominio para cambiar posición compartida

Paso 2138 · Go · M · P · salto · Depende de D331

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene reproducción alineada al segundo elegido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A330 · Proteger la escritura de tienda ante reintentos

Paso 2139 · Go · S · P · tienda · Depende de A329

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre artículo, precio.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C555 · Probar POST /v1/props contra PostgreSQL

Paso 2140 · Prueba · S · R · props · Depende de C554

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «saldo insuficiente» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D333 · Proteger la escritura de salto ante reintentos

Paso 2141 · Go · S · P · salto · Depende de D332

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre sesión, segundo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A331 · Aplicar permisos a POST /v1/tienda

Paso 2142 · Go · S · P · tienda · Depende de A330

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para canjear puntos por cosmético.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C556 · Implementar cliente Dart de POST /v1/props

Paso 2143 · Flutter · S · F · props · Depende de C555

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa post, cantidad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D334 · Aplicar permisos a POST /v1/salto

Paso 2144 · Go · S · P · salto · Depende de D333

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para cambiar posición compartida.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A332 · Conectar POST /v1/tienda al servicio Go

Paso 2145 · Go · M · P · tienda · Depende de A331

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja saldo reducido e inventario actualizado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C557 · Construir la interfaz para enviar propina virtual

Paso 2146 · Flutter · M · F · props · Depende de C556

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica débito y crédito atómicos sin dinero real.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D335 · Conectar POST /v1/salto al servicio Go

Paso 2147 · Go · M · P · salto · Depende de D334

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja reproducción alineada al segundo elegido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A333 · Probar POST /v1/tienda contra PostgreSQL

Paso 2148 · Prueba · S · R · tienda · Depende de A332

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «artículo ya adquirido» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C558 · Gestionar recuperación de red al enviar propina virtual

Paso 2149 · Flutter · S · F · props · Depende de C557

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de props sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D336 · Probar POST /v1/salto contra PostgreSQL

Paso 2150 · Prueba · S · R · salto · Depende de D335

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «posición fuera de duración» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A334 · Implementar cliente Dart de POST /v1/tienda

Paso 2151 · Flutter · S · F · tienda · Depende de A333

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa artículo, precio y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C559 · Verificar en Android el flujo «Enviar propina virtual»

Paso 2152 · Integración · S · R · props · Depende de C558

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma débito y crédito atómicos sin dinero real. Se contrasta el caso «saldo insuficiente».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D337 · Implementar cliente Dart de POST /v1/salto

Paso 2153 · Flutter · S · F · salto · Depende de D336

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sesión, segundo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A335 · Construir la interfaz para canjear puntos por cosmético

Paso 2154 · Flutter · M · F · tienda · Depende de A334

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica saldo reducido e inventario actualizado.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C560 · Probar dos propinas concurrentes contra el mismo saldo

Paso 2155 · Integración · M · R · props · Depende de C559

Completa el recorrido de enviar propina virtual. **Aceptación** — La suma de saldos se conserva y ninguna cartera queda negativa.

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D374 · Definir POST /v1/turno para conceder turno de voz

Paso 2156 · Contrato · XS · R · turno · Depende de A007, A010, D373, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye petición, duración y un ejemplo con micrófono habilitado para un participante.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D338 · Construir la interfaz para cambiar posición compartida

Paso 2157 · Flutter · M · F · salto · Depende de D337

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica reproducción alineada al segundo elegido.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A336 · Gestionar recuperación de red al canjear puntos por cosmético

Paso 2158 · Flutter · S · F · tienda · Depende de A335

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de tienda sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D375 · Definir persistencia de turno para petición, duración

Paso 2159 · DB · S · P · turno · Depende de D374

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera petición, duración sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D339 · Gestionar recuperación de red al cambiar posición compartida

Paso 2160 · Flutter · S · F · salto · Depende de D338

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de salto sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 2161–2190

### A337 · Verificar en Android el flujo «Canjear puntos por cosmético»

Paso 2161 · Integración · S · R · tienda · Depende de A336

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma saldo reducido e inventario actualizado. Se contrasta el caso «artículo ya adquirido».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A338 · Definir GET /v1/inventario para consultar inventario cosmético

Paso 2162 · Contrato · XS · R · inventario · Depende de A007, A010, A337, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye tipo, adquisición y un ejemplo con cosméticos disponibles por tipo.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D376 · Validar las condiciones para conceder turno de voz

Paso 2163 · Go · S · P · turno · Depende de D375

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «turno simultáneo incompatible» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D340 · Verificar en Android el flujo «Cambiar posición compartida»

Paso 2164 · Integración · S · R · salto · Depende de D339

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma reproducción alineada al segundo elegido. Se contrasta el caso «posición fuera de duración».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D341 · Definir GET /v1/sincronizar para consultar reloj de sala

Paso 2165 · Contrato · XS · R · sincronizar · Depende de A007, A010, D340, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye instante, velocidad y un ejemplo con posición compensada al reconectar.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A339 · Preparar consulta de inventario por tipo, adquisición

Paso 2166 · DB · S · P · inventario · Depende de A338

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — objeto de otro usuario.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D377 · Implementar la operación de dominio para conceder turno de voz

Paso 2167 · Go · M · P · turno · Depende de D376

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene micrófono habilitado para un participante.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D342 · Preparar consulta de sincronizar por instante, velocidad

Paso 2168 · DB · S · P · sincronizar · Depende de D341

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — sesión finalizada.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A340 · Comprobar el plan de lectura de inventario

Paso 2169 · DB · S · P · inventario · Depende de A339

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para tipo, adquisición.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D378 · Proteger la escritura de turno ante reintentos

Paso 2170 · Go · S · P · turno · Depende de D377

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre petición, duración.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D343 · Comprobar el plan de lectura de sincronizar

Paso 2171 · DB · S · P · sincronizar · Depende de D342

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para instante, velocidad.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A341 · Aplicar permisos a GET /v1/inventario

Paso 2172 · Go · S · P · inventario · Depende de A340

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar inventario cosmético.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D379 · Aplicar permisos a POST /v1/turno

Paso 2173 · Go · S · P · turno · Depende de D378

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para conceder turno de voz.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D344 · Aplicar permisos a GET /v1/sincronizar

Paso 2174 · Go · S · P · sincronizar · Depende de D343

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar reloj de sala.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A342 · Conectar GET /v1/inventario al servicio Go

Paso 2175 · Go · M · P · inventario · Depende de A341

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja cosméticos disponibles por tipo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D380 · Conectar POST /v1/turno al servicio Go

Paso 2176 · Go · M · P · turno · Depende de D379

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja micrófono habilitado para un participante.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D345 · Conectar GET /v1/sincronizar al servicio Go

Paso 2177 · Go · M · P · sincronizar · Depende de D344

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja posición compensada al reconectar.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A343 · Probar GET /v1/inventario contra PostgreSQL

Paso 2178 · Prueba · S · R · inventario · Depende de A342

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «objeto de otro usuario» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D381 · Probar POST /v1/turno contra PostgreSQL

Paso 2179 · Prueba · S · R · turno · Depende de D380

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «turno simultáneo incompatible» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D346 · Probar GET /v1/sincronizar contra PostgreSQL

Paso 2180 · Prueba · S · R · sincronizar · Depende de D345

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «sesión finalizada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A344 · Implementar cliente Dart de GET /v1/inventario

Paso 2181 · Flutter · S · F · inventario · Depende de A343

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa tipo, adquisición y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D382 · Implementar cliente Dart de POST /v1/turno

Paso 2182 · Flutter · S · F · turno · Depende de D381

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa petición, duración y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D347 · Implementar cliente Dart de GET /v1/sincronizar

Paso 2183 · Flutter · S · F · sincronizar · Depende de D346

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa instante, velocidad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A345 · Construir la interfaz para consultar inventario cosmético

Paso 2184 · Flutter · M · F · inventario · Depende de A344

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica cosméticos disponibles por tipo.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D383 · Construir la interfaz para conceder turno de voz

Paso 2185 · Flutter · M · F · turno · Depende de D382

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica micrófono habilitado para un participante.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D348 · Construir la interfaz para consultar reloj de sala

Paso 2186 · Flutter · M · F · sincronizar · Depende de D347

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica posición compensada al reconectar.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A346 · Gestionar recuperación de red al consultar inventario cosmético

Paso 2187 · Flutter · S · F · inventario · Depende de A345

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de inventario sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D384 · Gestionar recuperación de red al conceder turno de voz

Paso 2188 · Flutter · S · F · turno · Depende de D383

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de turno sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D349 · Gestionar recuperación de red al consultar reloj de sala

Paso 2189 · Flutter · S · F · sincronizar · Depende de D348

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de sincronizar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A347 · Verificar en Android el flujo «Consultar inventario cosmético»

Paso 2190 · Integración · S · R · inventario · Depende de A346

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma cosméticos disponibles por tipo. Se contrasta el caso «objeto de otro usuario».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.


## Pasos 2191–2220

### D385 · Verificar en Android el flujo «Conceder turno de voz»

Paso 2191 · Integración · S · R · turno · Depende de D384

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma micrófono habilitado para un participante. Se contrasta el caso «turno simultáneo incompatible».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D350 · Verificar en Android el flujo «Consultar reloj de sala»

Paso 2192 · Integración · S · R · sincronizar · Depende de D349

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma posición compensada al reconectar. Se contrasta el caso «sesión finalizada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D386 · Conectar pista de audio al turno activo

Paso 2193 · Flutter · M · F · turno · Depende de D385

Completa el recorrido de conceder turno de voz. **Aceptación** — Solo se oye al titular del turno y la pista se cierra al vencer.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D387 · Definir POST /v1/cortar para revocar turno de voz

Paso 2194 · Contrato · XS · R · cortar · Depende de A007, A010, D386, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye turno, actor y un ejemplo con transmisión detenida al revocar.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D399 · Definir POST /v1/directo para iniciar directo

Paso 2195 · Contrato · XS · R · directo · Depende de A007, A010, D386, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye sala, anfitrión y un ejemplo con emisión activa con límite de asistentes.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D388 · Definir persistencia de cortar para turno, actor

Paso 2196 · DB · S · P · cortar · Depende de D387

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera turno, actor sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D400 · Definir persistencia de directo para sala, anfitrión

Paso 2197 · DB · S · P · directo · Depende de D399

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera sala, anfitrión sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D389 · Validar las condiciones para revocar turno de voz

Paso 2198 · Go · S · P · cortar · Depende de D388

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «actor sin permiso» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D401 · Validar las condiciones para iniciar directo

Paso 2199 · Go · S · P · directo · Depende de D400

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «aforo agotado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D390 · Implementar la operación de dominio para revocar turno de voz

Paso 2200 · Go · M · P · cortar · Depende de D389

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene transmisión detenida al revocar.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D402 · Implementar la operación de dominio para iniciar directo

Paso 2201 · Go · M · P · directo · Depende de D401

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene emisión activa con límite de asistentes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D391 · Proteger la escritura de cortar ante reintentos

Paso 2202 · Go · S · P · cortar · Depende de D390

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre turno, actor.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D403 · Proteger la escritura de directo ante reintentos

Paso 2203 · Go · S · P · directo · Depende de D402

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre sala, anfitrión.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D392 · Aplicar permisos a POST /v1/cortar

Paso 2204 · Go · S · P · cortar · Depende de D391

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para revocar turno de voz.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D404 · Aplicar permisos a POST /v1/directo

Paso 2205 · Go · S · P · directo · Depende de D403

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para iniciar directo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D393 · Conectar POST /v1/cortar al servicio Go

Paso 2206 · Go · M · P · cortar · Depende de D392

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja transmisión detenida al revocar.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D405 · Conectar POST /v1/directo al servicio Go

Paso 2207 · Go · M · P · directo · Depende de D404

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja emisión activa con límite de asistentes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D394 · Probar POST /v1/cortar contra PostgreSQL

Paso 2208 · Prueba · S · R · cortar · Depende de D393

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «actor sin permiso» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D406 · Probar POST /v1/directo contra PostgreSQL

Paso 2209 · Prueba · S · R · directo · Depende de D405

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «aforo agotado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D395 · Implementar cliente Dart de POST /v1/cortar

Paso 2210 · Flutter · S · F · cortar · Depende de D394

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa turno, actor y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D407 · Implementar cliente Dart de POST /v1/directo

Paso 2211 · Flutter · S · F · directo · Depende de D406

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sala, anfitrión y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D396 · Construir la interfaz para revocar turno de voz

Paso 2212 · Flutter · M · F · cortar · Depende de D395

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica transmisión detenida al revocar.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D408 · Construir la interfaz para iniciar directo

Paso 2213 · Flutter · M · F · directo · Depende de D407

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica emisión activa con límite de asistentes.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D397 · Gestionar recuperación de red al revocar turno de voz

Paso 2214 · Flutter · S · F · cortar · Depende de D396

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de cortar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D409 · Gestionar recuperación de red al iniciar directo

Paso 2215 · Flutter · S · F · directo · Depende de D408

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de directo sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D398 · Verificar en Android el flujo «Revocar turno de voz»

Paso 2216 · Integración · S · R · cortar · Depende de D397

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma transmisión detenida al revocar. Se contrasta el caso «actor sin permiso».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D410 · Verificar en Android el flujo «Iniciar directo»

Paso 2217 · Integración · S · R · directo · Depende de D409

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma emisión activa con límite de asistentes. Se contrasta el caso «aforo agotado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### G033 · Probar relevo multimedia externo bajo carga

Paso 2218 · Servidor · M · P · directo · Depende de D410

Completa el recorrido de iniciar directo. **Aceptación** — La prueba documenta límite de conexiones y evita transcodificar en el servidor de 2 GB.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### D411 · Definir POST /v1/finalizar para terminar directo

Paso 2219 · Contrato · XS · R · finalizar · Depende de A007, A010, G017, G018, G019, G020, G021, G033, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye emisión, anfitrión y un ejemplo con recursos liberados y sala cerrada.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D412 · Definir persistencia de finalizar para emisión, anfitrión

Paso 2220 · DB · S · P · finalizar · Depende de D411

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera emisión, anfitrión sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.


## Pasos 2221–2231

### D413 · Validar las condiciones para terminar directo

Paso 2221 · Go · S · P · finalizar · Depende de D412

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «emisión ajena» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D414 · Implementar la operación de dominio para terminar directo

Paso 2222 · Go · M · P · finalizar · Depende de D413

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene recursos liberados y sala cerrada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D415 · Proteger la escritura de finalizar ante reintentos

Paso 2223 · Go · S · P · finalizar · Depende de D414

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre emisión, anfitrión.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D416 · Aplicar permisos a POST /v1/finalizar

Paso 2224 · Go · S · P · finalizar · Depende de D415

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para terminar directo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D417 · Conectar POST /v1/finalizar al servicio Go

Paso 2225 · Go · M · P · finalizar · Depende de D416

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja recursos liberados y sala cerrada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D418 · Probar POST /v1/finalizar contra PostgreSQL

Paso 2226 · Prueba · S · R · finalizar · Depende de D417

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «emisión ajena» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D419 · Implementar cliente Dart de POST /v1/finalizar

Paso 2227 · Flutter · S · F · finalizar · Depende de D418

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa emisión, anfitrión y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D420 · Construir la interfaz para terminar directo

Paso 2228 · Flutter · M · F · finalizar · Depende de D419

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica recursos liberados y sala cerrada.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D421 · Gestionar recuperación de red al terminar directo

Paso 2229 · Flutter · S · F · finalizar · Depende de D420

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de finalizar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D422 · Verificar en Android el flujo «Terminar directo»

Paso 2230 · Integración · S · R · finalizar · Depende de D421

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma recursos liberados y sala cerrada. Se contrasta el caso «emisión ajena».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### SEC024 · Revisar seguridad y cerrar la Ola 5

Paso 2231 · Seguridad · M · R · seguridad · Depende de A325, A347, C560, D350, D360, D398, D422

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — Se revisan evidencias, cambios de amenazas y regresiones. No quedan riesgos altos o críticos ni controles obligatorios pendientes.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

