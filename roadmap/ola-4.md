# Ola 4 · Retención y gamificación

[Guía y reglas de entrega](README.md) · [Índice](indice.md) · [Seguimiento](seguimiento.csv)

541 pasos. Cada ID aplica la [política de seguridad](../SECURITY.md) y requiere pruebas, commit propio y push verificado. P añade despliegue y verificación en el servidor una vez habilitado. F incluye prueba Flutter. R registra la evidencia correspondiente.


## Pasos 1500–1529

### A257 · Definir POST /v1/staff para invitar al equipo de staff

Paso 1500 · Contrato · XS · R · staff · Depende de A007, A010, F012, G017, G018, G019, G020, G021, SEC018, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye rol, miembro y un ejemplo con invitación de staff pendiente.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F307 · Definir POST /v1/terminos para actualizar términos locales

Paso 1501 · Contrato · XS · R · terminos · Depende de A007, A010, F152, G017, G018, G019, G020, G021, SEC018, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye versión, texto y un ejemplo con términos publicados con fecha.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A281 · Definir POST /v1/alertas para configurar notificaciones

Paso 1502 · Contrato · XS · R · alertas · Depende de A007, A010, A078, G017, G018, G019, G020, G021, SEC018, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye canal, frecuencia y un ejemplo con preferencia aplicada a nuevos avisos.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A258 · Definir persistencia de staff para rol, miembro

Paso 1503 · DB · S · P · staff · Depende de A257

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera rol, miembro sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F308 · Definir persistencia de terminos para versión, texto

Paso 1504 · DB · S · P · terminos · Depende de F307

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera versión, texto sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A282 · Definir persistencia de alertas para canal, frecuencia

Paso 1505 · DB · S · P · alertas · Depende de A281

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera canal, frecuencia sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A259 · Validar las condiciones para invitar al equipo de staff

Paso 1506 · Go · S · P · staff · Depende de A258

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «rol superior al propio» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F309 · Validar las condiciones para actualizar términos locales

Paso 1507 · Go · S · P · terminos · Depende de F308

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «versión anterior» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A283 · Validar las condiciones para configurar notificaciones

Paso 1508 · Go · S · P · alertas · Depende de A282

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «canal desconocido» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A260 · Implementar la operación de dominio para invitar al equipo de staff

Paso 1509 · Go · M · P · staff · Depende de A259

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene invitación de staff pendiente.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F310 · Implementar la operación de dominio para actualizar términos locales

Paso 1510 · Go · M · P · terminos · Depende de F309

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene términos publicados con fecha.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A284 · Implementar la operación de dominio para configurar notificaciones

Paso 1511 · Go · M · P · alertas · Depende de A283

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene preferencia aplicada a nuevos avisos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A261 · Proteger la escritura de staff ante reintentos

Paso 1512 · Go · S · P · staff · Depende de A260

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre rol, miembro.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F311 · Proteger la escritura de terminos ante reintentos

Paso 1513 · Go · S · P · terminos · Depende de F310

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre versión, texto.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A285 · Proteger la escritura de alertas ante reintentos

Paso 1514 · Go · S · P · alertas · Depende de A284

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre canal, frecuencia.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A262 · Aplicar permisos a POST /v1/staff

Paso 1515 · Go · S · P · staff · Depende de A261

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para invitar al equipo de staff.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F312 · Aplicar permisos a POST /v1/terminos

Paso 1516 · Go · S · P · terminos · Depende de F311

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para actualizar términos locales.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A286 · Aplicar permisos a POST /v1/alertas

Paso 1517 · Go · S · P · alertas · Depende de A285

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para configurar notificaciones.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A263 · Conectar POST /v1/staff al servicio Go

Paso 1518 · Go · M · P · staff · Depende de A262

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja invitación de staff pendiente.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F313 · Conectar POST /v1/terminos al servicio Go

Paso 1519 · Go · M · P · terminos · Depende de F312

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja términos publicados con fecha.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A287 · Conectar POST /v1/alertas al servicio Go

Paso 1520 · Go · M · P · alertas · Depende de A286

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja preferencia aplicada a nuevos avisos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A264 · Probar POST /v1/staff contra PostgreSQL

Paso 1521 · Prueba · S · R · staff · Depende de A263

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «rol superior al propio» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F314 · Probar POST /v1/terminos contra PostgreSQL

Paso 1522 · Prueba · S · R · terminos · Depende de F313

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «versión anterior» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A288 · Probar POST /v1/alertas contra PostgreSQL

Paso 1523 · Prueba · S · R · alertas · Depende de A287

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «canal desconocido» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A265 · Implementar cliente Dart de POST /v1/staff

Paso 1524 · Flutter · S · F · staff · Depende de A264

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa rol, miembro y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F315 · Implementar cliente Dart de POST /v1/terminos

Paso 1525 · Flutter · S · F · terminos · Depende de F314

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa versión, texto y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A289 · Implementar cliente Dart de POST /v1/alertas

Paso 1526 · Flutter · S · F · alertas · Depende de A288

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa canal, frecuencia y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A266 · Construir la interfaz para invitar al equipo de staff

Paso 1527 · Flutter · M · F · staff · Depende de A265

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica invitación de staff pendiente.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F316 · Construir la interfaz para actualizar términos locales

Paso 1528 · Flutter · M · F · terminos · Depende de F315

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica términos publicados con fecha.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A290 · Construir la interfaz para configurar notificaciones

Paso 1529 · Flutter · M · F · alertas · Depende de A289

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica preferencia aplicada a nuevos avisos.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 1530–1559

### A267 · Gestionar recuperación de red al invitar al equipo de staff

Paso 1530 · Flutter · S · F · staff · Depende de A266

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de staff sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F317 · Gestionar recuperación de red al actualizar términos locales

Paso 1531 · Flutter · S · F · terminos · Depende de F316

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de terminos sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A291 · Gestionar recuperación de red al configurar notificaciones

Paso 1532 · Flutter · S · F · alertas · Depende de A290

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de alertas sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A268 · Verificar en Android el flujo «Invitar al equipo de staff»

Paso 1533 · Integración · S · R · staff · Depende de A267

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma invitación de staff pendiente. Se contrasta el caso «rol superior al propio».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A269 · Definir POST /v1/rol para aceptar puesto de staff

Paso 1534 · Contrato · XS · R · rol · Depende de A007, A010, A268, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye invitación, miembro y un ejemplo con permisos del rol aceptado.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F318 · Verificar en Android el flujo «Actualizar términos locales»

Paso 1535 · Integración · S · R · terminos · Depende de F317

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma términos publicados con fecha. Se contrasta el caso «versión anterior».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F319 · Definir POST /v1/consentimiento para aceptar términos locales

Paso 1536 · Contrato · XS · R · consentimiento · Depende de A007, A010, F318, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye miembro, versión y un ejemplo con aceptación registrada para versión vigente.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A292 · Verificar en Android el flujo «Configurar notificaciones»

Paso 1537 · Integración · S · R · alertas · Depende de A291

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma preferencia aplicada a nuevos avisos. Se contrasta el caso «canal desconocido».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### SEC019 · Restringir avisos push

Paso 1538 · Seguridad · M · R · seguridad · Depende de A007, A010, A292, G017, G018, G019, G020, G021, UI008

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — Un dispositivo desvinculado no recibe avisos y los eventos omiten texto privado.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### F331 · Definir POST /v1/dispositivo para registrar dispositivo push

Paso 1539 · Contrato · XS · R · dispositivo · Depende de SEC019

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye token, plataforma y un ejemplo con dispositivo asociado a sesión vigente.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A270 · Definir persistencia de rol para invitación, miembro

Paso 1540 · DB · S · P · rol · Depende de A269

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera invitación, miembro sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F320 · Definir persistencia de consentimiento para miembro, versión

Paso 1541 · DB · S · P · consentimiento · Depende de F319

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera miembro, versión sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F332 · Definir persistencia de dispositivo para token, plataforma

Paso 1542 · DB · S · P · dispositivo · Depende de F331

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera token, plataforma sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A271 · Validar las condiciones para aceptar puesto de staff

Paso 1543 · Go · S · P · rol · Depende de A270

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «invitación revocada» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F321 · Validar las condiciones para aceptar términos locales

Paso 1544 · Go · S · P · consentimiento · Depende de F320

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «versión desfasada» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F333 · Validar las condiciones para registrar dispositivo push

Paso 1545 · Go · S · P · dispositivo · Depende de F332

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «token vacío» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A272 · Implementar la operación de dominio para aceptar puesto de staff

Paso 1546 · Go · M · P · rol · Depende de A271

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene permisos del rol aceptado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F322 · Implementar la operación de dominio para aceptar términos locales

Paso 1547 · Go · M · P · consentimiento · Depende de F321

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene aceptación registrada para versión vigente.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F334 · Implementar la operación de dominio para registrar dispositivo push

Paso 1548 · Go · M · P · dispositivo · Depende de F333

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene dispositivo asociado a sesión vigente.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A273 · Proteger la escritura de rol ante reintentos

Paso 1549 · Go · S · P · rol · Depende de A272

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre invitación, miembro.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F323 · Proteger la escritura de consentimiento ante reintentos

Paso 1550 · Go · S · P · consentimiento · Depende de F322

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre miembro, versión.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F335 · Proteger la escritura de dispositivo ante reintentos

Paso 1551 · Go · S · P · dispositivo · Depende de F334

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre token, plataforma.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A274 · Aplicar permisos a POST /v1/rol

Paso 1552 · Go · S · P · rol · Depende de A273

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para aceptar puesto de staff.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F324 · Aplicar permisos a POST /v1/consentimiento

Paso 1553 · Go · S · P · consentimiento · Depende de F323

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para aceptar términos locales.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F336 · Aplicar permisos a POST /v1/dispositivo

Paso 1554 · Go · S · P · dispositivo · Depende de F335

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para registrar dispositivo push.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A275 · Conectar POST /v1/rol al servicio Go

Paso 1555 · Go · M · P · rol · Depende de A274

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja permisos del rol aceptado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F325 · Conectar POST /v1/consentimiento al servicio Go

Paso 1556 · Go · M · P · consentimiento · Depende de F324

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja aceptación registrada para versión vigente.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F337 · Conectar POST /v1/dispositivo al servicio Go

Paso 1557 · Go · M · P · dispositivo · Depende de F336

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja dispositivo asociado a sesión vigente.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A276 · Probar POST /v1/rol contra PostgreSQL

Paso 1558 · Prueba · S · R · rol · Depende de A275

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «invitación revocada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F326 · Probar POST /v1/consentimiento contra PostgreSQL

Paso 1559 · Prueba · S · R · consentimiento · Depende de F325

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «versión desfasada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.


## Pasos 1560–1589

### F338 · Probar POST /v1/dispositivo contra PostgreSQL

Paso 1560 · Prueba · S · R · dispositivo · Depende de F337

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «token vacío» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A277 · Implementar cliente Dart de POST /v1/rol

Paso 1561 · Flutter · S · F · rol · Depende de A276

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa invitación, miembro y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F327 · Implementar cliente Dart de POST /v1/consentimiento

Paso 1562 · Flutter · S · F · consentimiento · Depende de F326

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa miembro, versión y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F339 · Implementar cliente Dart de POST /v1/dispositivo

Paso 1563 · Flutter · S · F · dispositivo · Depende de F338

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa token, plataforma y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A278 · Construir la interfaz para aceptar puesto de staff

Paso 1564 · Flutter · M · F · rol · Depende de A277

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica permisos del rol aceptado.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F328 · Construir la interfaz para aceptar términos locales

Paso 1565 · Flutter · M · F · consentimiento · Depende de F327

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica aceptación registrada para versión vigente.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F340 · Construir la interfaz para registrar dispositivo push

Paso 1566 · Flutter · M · F · dispositivo · Depende de F339

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica dispositivo asociado a sesión vigente.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A279 · Gestionar recuperación de red al aceptar puesto de staff

Paso 1567 · Flutter · S · F · rol · Depende de A278

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de rol sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F329 · Gestionar recuperación de red al aceptar términos locales

Paso 1568 · Flutter · S · F · consentimiento · Depende de F328

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de consentimiento sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F341 · Gestionar recuperación de red al registrar dispositivo push

Paso 1569 · Flutter · S · F · dispositivo · Depende de F340

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de dispositivo sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A280 · Verificar en Android el flujo «Aceptar puesto de staff»

Paso 1570 · Integración · S · R · rol · Depende de A279

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma permisos del rol aceptado. Se contrasta el caso «invitación revocada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### SEC020 · Definir límites de abuso de recompensas

Paso 1571 · Seguridad · M · R · seguridad · Depende de A007, A010, E034, G017, G018, G019, G020, G021, SEC018, UI008

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — El plan cubre repeticiones, concurrencia, reloj local alterado y topes diarios por actor.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### E135 · Definir POST /v1/checkin para registrar visita diaria

Paso 1572 · Contrato · XS · R · checkin · Depende de SEC020

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye miembro, día local y un ejemplo con un día acreditado por cuenta.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F330 · Verificar en Android el flujo «Aceptar términos locales»

Paso 1573 · Integración · S · R · consentimiento · Depende de F329

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma aceptación registrada para versión vigente. Se contrasta el caso «versión desfasada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F355 · Definir POST /v1/relevo para transferir liderazgo

Paso 1574 · Contrato · XS · R · relevo · Depende de A007, A010, A280, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye sucesor, comunidad y un ejemplo con nuevo líder sin intervalo vacante.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F342 · Verificar en Android el flujo «Registrar dispositivo push»

Paso 1575 · Integración · S · R · dispositivo · Depende de F341

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma dispositivo asociado a sesión vigente. Se contrasta el caso «token vacío».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E136 · Definir persistencia de checkin para miembro, día local

Paso 1576 · DB · S · P · checkin · Depende de E135

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera miembro, día local sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F356 · Definir persistencia de relevo para sucesor, comunidad

Paso 1577 · DB · S · P · relevo · Depende de F355

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera sucesor, comunidad sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### G030 · Configurar proveedor push con credenciales externas

Paso 1578 · Servidor · M · P · dispositivo · Depende de F342

Completa el recorrido de registrar dispositivo push. **Aceptación** — Una notificación de prueba llega al dispositivo sin claves en Git.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### F343 · Definir POST /v1/difusion para enviar anuncio masivo

Paso 1579 · Contrato · XS · R · difusion · Depende de A007, A010, G017, G018, G019, G020, G021, G030, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye audiencia, mensaje y un ejemplo con envío en lotes a miembros suscritos.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E137 · Validar las condiciones para registrar visita diaria

Paso 1580 · Go · S · P · checkin · Depende de E136

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «segundo registro del día» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F357 · Validar las condiciones para transferir liderazgo

Paso 1581 · Go · S · P · relevo · Depende de F356

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «sucesor inactivo» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F344 · Definir persistencia de difusion para audiencia, mensaje

Paso 1582 · DB · S · P · difusion · Depende de F343

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera audiencia, mensaje sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E138 · Implementar la operación de dominio para registrar visita diaria

Paso 1583 · Go · M · P · checkin · Depende de E137

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene un día acreditado por cuenta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F358 · Implementar la operación de dominio para transferir liderazgo

Paso 1584 · Go · M · P · relevo · Depende de F357

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene nuevo líder sin intervalo vacante.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F345 · Validar las condiciones para enviar anuncio masivo

Paso 1585 · Go · S · P · difusion · Depende de F344

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «emisor sin liderazgo» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E139 · Proteger la escritura de checkin ante reintentos

Paso 1586 · Go · S · P · checkin · Depende de E138

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre miembro, día local.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F359 · Proteger la escritura de relevo ante reintentos

Paso 1587 · Go · S · P · relevo · Depende de F358

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre sucesor, comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F346 · Implementar la operación de dominio para enviar anuncio masivo

Paso 1588 · Go · M · P · difusion · Depende de F345

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene envío en lotes a miembros suscritos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E140 · Aplicar permisos a POST /v1/checkin

Paso 1589 · Go · S · P · checkin · Depende de E139

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para registrar visita diaria.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 1590–1619

### F360 · Aplicar permisos a POST /v1/relevo

Paso 1590 · Go · S · P · relevo · Depende de F359

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para transferir liderazgo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F347 · Proteger la escritura de difusion ante reintentos

Paso 1591 · Go · S · P · difusion · Depende de F346

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre audiencia, mensaje.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E141 · Conectar POST /v1/checkin al servicio Go

Paso 1592 · Go · M · P · checkin · Depende de E140

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja un día acreditado por cuenta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F361 · Conectar POST /v1/relevo al servicio Go

Paso 1593 · Go · M · P · relevo · Depende de F360

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja nuevo líder sin intervalo vacante.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F348 · Aplicar permisos a POST /v1/difusion

Paso 1594 · Go · S · P · difusion · Depende de F347

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para enviar anuncio masivo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E142 · Probar POST /v1/checkin contra PostgreSQL

Paso 1595 · Prueba · S · R · checkin · Depende de E141

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «segundo registro del día» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F362 · Probar POST /v1/relevo contra PostgreSQL

Paso 1596 · Prueba · S · R · relevo · Depende de F361

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «sucesor inactivo» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F349 · Conectar POST /v1/difusion al servicio Go

Paso 1597 · Go · M · P · difusion · Depende de F348

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja envío en lotes a miembros suscritos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E143 · Implementar cliente Dart de POST /v1/checkin

Paso 1598 · Flutter · S · F · checkin · Depende de E142

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa miembro, día local y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F363 · Implementar cliente Dart de POST /v1/relevo

Paso 1599 · Flutter · S · F · relevo · Depende de F362

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sucesor, comunidad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F350 · Probar POST /v1/difusion contra PostgreSQL

Paso 1600 · Prueba · S · R · difusion · Depende de F349

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «emisor sin liderazgo» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E144 · Construir la interfaz para registrar visita diaria

Paso 1601 · Flutter · M · F · checkin · Depende de E143

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica un día acreditado por cuenta.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F364 · Construir la interfaz para transferir liderazgo

Paso 1602 · Flutter · M · F · relevo · Depende de F363

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica nuevo líder sin intervalo vacante.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F351 · Implementar cliente Dart de POST /v1/difusion

Paso 1603 · Flutter · S · F · difusion · Depende de F350

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa audiencia, mensaje y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E145 · Gestionar recuperación de red al registrar visita diaria

Paso 1604 · Flutter · S · F · checkin · Depende de E144

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de checkin sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F365 · Gestionar recuperación de red al transferir liderazgo

Paso 1605 · Flutter · S · F · relevo · Depende de F364

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de relevo sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F352 · Construir la interfaz para enviar anuncio masivo

Paso 1606 · Flutter · M · F · difusion · Depende de F351

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica envío en lotes a miembros suscritos.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E146 · Verificar en Android el flujo «Registrar visita diaria»

Paso 1607 · Integración · S · R · checkin · Depende de E145

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma un día acreditado por cuenta. Se contrasta el caso «segundo registro del día».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E147 · Definir GET /v1/racha para consultar racha diaria

Paso 1608 · Contrato · XS · R · racha · Depende de A007, A010, E146, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye día, zona horaria y un ejemplo con días consecutivos hasta última visita válida.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F366 · Verificar en Android el flujo «Transferir liderazgo»

Paso 1609 · Integración · S · R · relevo · Depende de F365

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma nuevo líder sin intervalo vacante. Se contrasta el caso «sucesor inactivo».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E157 · Definir POST /v1/puntos para acreditar xp de visita

Paso 1610 · Contrato · XS · R · puntos · Depende de A007, A010, E146, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye visita, puntos y un ejemplo con saldo incrementado una vez.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F353 · Gestionar recuperación de red al enviar anuncio masivo

Paso 1611 · Flutter · S · F · difusion · Depende de F352

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de difusion sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E148 · Preparar consulta de racha por día, zona horaria

Paso 1612 · DB · S · P · racha · Depende de E147

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — día sin registro intermedio.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E158 · Definir persistencia de puntos para visita, puntos

Paso 1613 · DB · S · P · puntos · Depende de E157

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera visita, puntos sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F354 · Verificar en Android el flujo «Enviar anuncio masivo»

Paso 1614 · Integración · S · R · difusion · Depende de F353

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma envío en lotes a miembros suscritos. Se contrasta el caso «emisor sin liderazgo».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F367 · Definir POST /v1/destituir para retirar rol de staff

Paso 1615 · Contrato · XS · R · destituir · Depende de A007, A010, A280, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye miembro, rol y un ejemplo con permisos retirados de inmediato.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E149 · Comprobar el plan de lectura de racha

Paso 1616 · DB · S · P · racha · Depende de E148

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para día, zona horaria.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E159 · Validar las condiciones para acreditar xp de visita

Paso 1617 · Go · S · P · puntos · Depende de E158

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «evento ya premiado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F368 · Definir persistencia de destituir para miembro, rol

Paso 1618 · DB · S · P · destituir · Depende de F367

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera miembro, rol sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E150 · Aplicar permisos a GET /v1/racha

Paso 1619 · Go · S · P · racha · Depende de E149

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar racha diaria.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 1620–1649

### E160 · Implementar la operación de dominio para acreditar xp de visita

Paso 1620 · Go · M · P · puntos · Depende de E159

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene saldo incrementado una vez.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F369 · Validar las condiciones para retirar rol de staff

Paso 1621 · Go · S · P · destituir · Depende de F368

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «último líder» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E151 · Conectar GET /v1/racha al servicio Go

Paso 1622 · Go · M · P · racha · Depende de E150

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja días consecutivos hasta última visita válida.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E161 · Proteger la escritura de puntos ante reintentos

Paso 1623 · Go · S · P · puntos · Depende de E160

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre visita, puntos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F370 · Implementar la operación de dominio para retirar rol de staff

Paso 1624 · Go · M · P · destituir · Depende de F369

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene permisos retirados de inmediato.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E152 · Probar GET /v1/racha contra PostgreSQL

Paso 1625 · Prueba · S · R · racha · Depende de E151

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «día sin registro intermedio» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E162 · Aplicar permisos a POST /v1/puntos

Paso 1626 · Go · S · P · puntos · Depende de E161

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para acreditar xp de visita.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F371 · Proteger la escritura de destituir ante reintentos

Paso 1627 · Go · S · P · destituir · Depende de F370

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre miembro, rol.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E153 · Implementar cliente Dart de GET /v1/racha

Paso 1628 · Flutter · S · F · racha · Depende de E152

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa día, zona horaria y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E163 · Conectar POST /v1/puntos al servicio Go

Paso 1629 · Go · M · P · puntos · Depende de E162

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja saldo incrementado una vez.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F372 · Aplicar permisos a POST /v1/destituir

Paso 1630 · Go · S · P · destituir · Depende de F371

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para retirar rol de staff.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E154 · Construir la interfaz para consultar racha diaria

Paso 1631 · Flutter · M · F · racha · Depende de E153

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica días consecutivos hasta última visita válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E164 · Probar POST /v1/puntos contra PostgreSQL

Paso 1632 · Prueba · S · R · puntos · Depende de E163

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «evento ya premiado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F373 · Conectar POST /v1/destituir al servicio Go

Paso 1633 · Go · M · P · destituir · Depende de F372

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja permisos retirados de inmediato.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E155 · Gestionar recuperación de red al consultar racha diaria

Paso 1634 · Flutter · S · F · racha · Depende de E154

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de racha sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E165 · Implementar cliente Dart de POST /v1/puntos

Paso 1635 · Flutter · S · F · puntos · Depende de E164

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa visita, puntos y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F374 · Probar POST /v1/destituir contra PostgreSQL

Paso 1636 · Prueba · S · R · destituir · Depende de F373

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «último líder» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E156 · Verificar en Android el flujo «Consultar racha diaria»

Paso 1637 · Integración · S · R · racha · Depende de E155

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma días consecutivos hasta última visita válida. Se contrasta el caso «día sin registro intermedio».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F379 · Definir POST /v1/retirar-titulo para retirar título

Paso 1638 · Contrato · XS · R · retirar-titulo · Depende de A007, A010, F272, G017, G018, G019, G020, G021, SEC018, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye miembro, título y un ejemplo con etiqueta ausente del perfil.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E166 · Construir la interfaz para acreditar xp de visita

Paso 1639 · Flutter · M · F · puntos · Depende de E165

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica saldo incrementado una vez.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F375 · Implementar cliente Dart de POST /v1/destituir

Paso 1640 · Flutter · S · F · destituir · Depende de F374

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa miembro, rol y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F380 · Definir persistencia de retirar-titulo para miembro, título

Paso 1641 · DB · S · P · retirar-titulo · Depende de F379

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera miembro, título sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E167 · Gestionar recuperación de red al acreditar xp de visita

Paso 1642 · Flutter · S · F · puntos · Depende de E166

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de puntos sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F376 · Construir la interfaz para retirar rol de staff

Paso 1643 · Flutter · M · F · destituir · Depende de F375

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica permisos retirados de inmediato.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F381 · Validar las condiciones para retirar título

Paso 1644 · Go · S · P · retirar-titulo · Depende de F380

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «título de otra comunidad» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E168 · Verificar en Android el flujo «Acreditar XP de visita»

Paso 1645 · Integración · S · R · puntos · Depende de E167

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma saldo incrementado una vez. Se contrasta el caso «evento ya premiado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F377 · Gestionar recuperación de red al retirar rol de staff

Paso 1646 · Flutter · S · F · destituir · Depende de F376

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de destituir sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F382 · Implementar la operación de dominio para retirar título

Paso 1647 · Go · M · P · retirar-titulo · Depende de F381

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene etiqueta ausente del perfil.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E169 · Limitar acumulación automática de reputación

Paso 1648 · Go · M · P · puntos · Depende de E168

Completa el recorrido de acreditar xp de visita. **Aceptación** — Repetir una acción con distintos ID no supera el tope diario.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E170 · Definir POST /v1/lectura-xp para acreditar xp de lectura

Paso 1649 · Contrato · XS · R · lectura-xp · Depende de A007, A010, E169, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye post, tiempo activo y un ejemplo con puntos por lectura válida.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.


## Pasos 1650–1679

### F378 · Verificar en Android el flujo «Retirar rol de staff»

Paso 1650 · Integración · S · R · destituir · Depende de F377

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma permisos retirados de inmediato. Se contrasta el caso «último líder».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E182 · Definir POST /v1/post-xp para acreditar xp de publicación

Paso 1651 · Contrato · XS · R · post-xp · Depende de A007, A010, E169, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye post, autor y un ejemplo con XP ligada al post independiente de reintentos.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F383 · Proteger la escritura de retirar-titulo ante reintentos

Paso 1652 · Go · S · P · retirar-titulo · Depende de F382

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre miembro, título.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E171 · Definir persistencia de lectura-xp para post, tiempo activo

Paso 1653 · DB · S · P · lectura-xp · Depende de E170

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera post, tiempo activo sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E183 · Definir persistencia de post-xp para post, autor

Paso 1654 · DB · S · P · post-xp · Depende de E182

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera post, autor sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F384 · Aplicar permisos a POST /v1/retirar-titulo

Paso 1655 · Go · S · P · retirar-titulo · Depende de F383

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para retirar título.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E172 · Validar las condiciones para acreditar xp de lectura

Paso 1656 · Go · S · P · lectura-xp · Depende de E171

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «lectura por debajo del umbral» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E184 · Validar las condiciones para acreditar xp de publicación

Paso 1657 · Go · S · P · post-xp · Depende de E183

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «límite diario agotado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F385 · Conectar POST /v1/retirar-titulo al servicio Go

Paso 1658 · Go · M · P · retirar-titulo · Depende de F384

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja etiqueta ausente del perfil.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E173 · Implementar la operación de dominio para acreditar xp de lectura

Paso 1659 · Go · M · P · lectura-xp · Depende de E172

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene puntos por lectura válida.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E185 · Implementar la operación de dominio para acreditar xp de publicación

Paso 1660 · Go · M · P · post-xp · Depende de E184

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene XP ligada al post independiente de reintentos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F386 · Probar POST /v1/retirar-titulo contra PostgreSQL

Paso 1661 · Prueba · S · R · retirar-titulo · Depende de F385

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «título de otra comunidad» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E174 · Proteger la escritura de lectura-xp ante reintentos

Paso 1662 · Go · S · P · lectura-xp · Depende de E173

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre post, tiempo activo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E186 · Proteger la escritura de post-xp ante reintentos

Paso 1663 · Go · S · P · post-xp · Depende de E185

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre post, autor.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F387 · Implementar cliente Dart de POST /v1/retirar-titulo

Paso 1664 · Flutter · S · F · retirar-titulo · Depende de F386

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa miembro, título y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E175 · Aplicar permisos a POST /v1/lectura-xp

Paso 1665 · Go · S · P · lectura-xp · Depende de E174

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para acreditar xp de lectura.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E187 · Aplicar permisos a POST /v1/post-xp

Paso 1666 · Go · S · P · post-xp · Depende de E186

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para acreditar xp de publicación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F388 · Construir la interfaz para retirar título

Paso 1667 · Flutter · M · F · retirar-titulo · Depende de F387

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica etiqueta ausente del perfil.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E176 · Conectar POST /v1/lectura-xp al servicio Go

Paso 1668 · Go · M · P · lectura-xp · Depende de E175

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja puntos por lectura válida.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E188 · Conectar POST /v1/post-xp al servicio Go

Paso 1669 · Go · M · P · post-xp · Depende de E187

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja XP ligada al post independiente de reintentos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F389 · Gestionar recuperación de red al retirar título

Paso 1670 · Flutter · S · F · retirar-titulo · Depende de F388

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de retirar-titulo sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E177 · Probar POST /v1/lectura-xp contra PostgreSQL

Paso 1671 · Prueba · S · R · lectura-xp · Depende de E176

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «lectura por debajo del umbral» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E189 · Probar POST /v1/post-xp contra PostgreSQL

Paso 1672 · Prueba · S · R · post-xp · Depende de E188

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «límite diario agotado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F390 · Verificar en Android el flujo «Retirar título»

Paso 1673 · Integración · S · R · retirar-titulo · Depende de F389

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma etiqueta ausente del perfil. Se contrasta el caso «título de otra comunidad».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C323 · Definir POST /v1/quiz para crear cuestionario

Paso 1674 · Contrato · XS · R · quiz · Depende de A007, A010, C013, G017, G018, G019, G020, G021, SEC018, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye título, duración y un ejemplo con cuestionario en borrador.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E178 · Implementar cliente Dart de POST /v1/lectura-xp

Paso 1675 · Flutter · S · F · lectura-xp · Depende de E177

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa post, tiempo activo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E190 · Implementar cliente Dart de POST /v1/post-xp

Paso 1676 · Flutter · S · F · post-xp · Depende de E189

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa post, autor y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C324 · Definir persistencia de quiz para título, duración

Paso 1677 · DB · S · P · quiz · Depende de C323

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera título, duración sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E179 · Construir la interfaz para acreditar xp de lectura

Paso 1678 · Flutter · M · F · lectura-xp · Depende de E178

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica puntos por lectura válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E191 · Construir la interfaz para acreditar xp de publicación

Paso 1679 · Flutter · M · F · post-xp · Depende de E190

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica XP ligada al post independiente de reintentos.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 1680–1709

### C325 · Validar las condiciones para crear cuestionario

Paso 1680 · Go · S · P · quiz · Depende de C324

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «temporizador nulo» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E180 · Gestionar recuperación de red al acreditar xp de lectura

Paso 1681 · Flutter · S · F · lectura-xp · Depende de E179

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de lectura-xp sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E192 · Gestionar recuperación de red al acreditar xp de publicación

Paso 1682 · Flutter · S · F · post-xp · Depende de E191

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de post-xp sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C326 · Implementar la operación de dominio para crear cuestionario

Paso 1683 · Go · M · P · quiz · Depende de C325

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene cuestionario en borrador.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E181 · Verificar en Android el flujo «Acreditar XP de lectura»

Paso 1684 · Integración · S · R · lectura-xp · Depende de E180

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma puntos por lectura válida. Se contrasta el caso «lectura por debajo del umbral».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E194 · Definir POST /v1/niveles para configurar niveles

Paso 1685 · Contrato · XS · R · niveles · Depende de A007, A010, E169, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye umbral, nombre y un ejemplo con escala ordenada por XP.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E193 · Verificar en Android el flujo «Acreditar XP de publicación»

Paso 1686 · Integración · S · R · post-xp · Depende de E192

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma XP ligada al post independiente de reintentos. Se contrasta el caso «límite diario agotado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E236 · Definir GET /v1/constancia para leer ranking de rachas

Paso 1687 · Contrato · XS · R · constancia · Depende de A007, A010, E156, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye miembro, días y un ejemplo con clasificación por racha vigente.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C327 · Proteger la escritura de quiz ante reintentos

Paso 1688 · Go · S · P · quiz · Depende de C326

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre título, duración.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E195 · Definir persistencia de niveles para umbral, nombre

Paso 1689 · DB · S · P · niveles · Depende de E194

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera umbral, nombre sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E237 · Preparar consulta de constancia por miembro, días

Paso 1690 · DB · S · P · constancia · Depende de E236

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — racha interrumpida.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C328 · Aplicar permisos a POST /v1/quiz

Paso 1691 · Go · S · P · quiz · Depende de C327

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para crear cuestionario.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E196 · Validar las condiciones para configurar niveles

Paso 1692 · Go · S · P · niveles · Depende de E195

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «umbrales duplicados» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E238 · Comprobar el plan de lectura de constancia

Paso 1693 · DB · S · P · constancia · Depende de E237

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para miembro, días.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C329 · Conectar POST /v1/quiz al servicio Go

Paso 1694 · Go · M · P · quiz · Depende de C328

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja cuestionario en borrador.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E197 · Implementar la operación de dominio para configurar niveles

Paso 1695 · Go · M · P · niveles · Depende de E196

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene escala ordenada por XP.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E239 · Aplicar permisos a GET /v1/constancia

Paso 1696 · Go · S · P · constancia · Depende de E238

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer ranking de rachas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C330 · Probar POST /v1/quiz contra PostgreSQL

Paso 1697 · Prueba · S · R · quiz · Depende de C329

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «temporizador nulo» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E198 · Proteger la escritura de niveles ante reintentos

Paso 1698 · Go · S · P · niveles · Depende de E197

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre umbral, nombre.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E240 · Conectar GET /v1/constancia al servicio Go

Paso 1699 · Go · M · P · constancia · Depende de E239

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja clasificación por racha vigente.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C331 · Implementar cliente Dart de POST /v1/quiz

Paso 1700 · Flutter · S · F · quiz · Depende de C330

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa título, duración y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E199 · Aplicar permisos a POST /v1/niveles

Paso 1701 · Go · S · P · niveles · Depende de E198

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para configurar niveles.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E241 · Probar GET /v1/constancia contra PostgreSQL

Paso 1702 · Prueba · S · R · constancia · Depende de E240

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «racha interrumpida» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C332 · Construir la interfaz para crear cuestionario

Paso 1703 · Flutter · M · F · quiz · Depende de C331

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica cuestionario en borrador.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E200 · Conectar POST /v1/niveles al servicio Go

Paso 1704 · Go · M · P · niveles · Depende de E199

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja escala ordenada por XP.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E242 · Implementar cliente Dart de GET /v1/constancia

Paso 1705 · Flutter · S · F · constancia · Depende de E241

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa miembro, días y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C333 · Gestionar recuperación de red al crear cuestionario

Paso 1706 · Flutter · S · F · quiz · Depende de C332

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de quiz sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E201 · Probar POST /v1/niveles contra PostgreSQL

Paso 1707 · Prueba · S · R · niveles · Depende de E200

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «umbrales duplicados» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E243 · Construir la interfaz para leer ranking de rachas

Paso 1708 · Flutter · M · F · constancia · Depende de E242

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica clasificación por racha vigente.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C334 · Verificar en Android el flujo «Crear cuestionario»

Paso 1709 · Integración · S · R · quiz · Depende de C333

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma cuestionario en borrador. Se contrasta el caso «temporizador nulo».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.


## Pasos 1710–1739

### C335 · Definir POST /v1/preguntas para añadir pregunta

Paso 1710 · Contrato · XS · R · preguntas · Depende de A007, A010, C334, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye enunciado, opciones, solución y un ejemplo con pregunta con respuesta única.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E202 · Implementar cliente Dart de POST /v1/niveles

Paso 1711 · Flutter · S · F · niveles · Depende de E201

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa umbral, nombre y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E244 · Gestionar recuperación de red al leer ranking de rachas

Paso 1712 · Flutter · S · F · constancia · Depende de E243

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de constancia sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C336 · Definir persistencia de preguntas para enunciado, opciones, solución

Paso 1713 · DB · S · P · preguntas · Depende de C335

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera enunciado, opciones, solución sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E203 · Construir la interfaz para configurar niveles

Paso 1714 · Flutter · M · F · niveles · Depende de E202

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica escala ordenada por XP.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E245 · Verificar en Android el flujo «Leer ranking de rachas»

Paso 1715 · Integración · S · R · constancia · Depende de E244

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma clasificación por racha vigente. Se contrasta el caso «racha interrumpida».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E256 · Definir POST /v1/premio para reclamar premio de racha

Paso 1716 · Contrato · XS · R · premio · Depende de A007, A010, E156, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye hito, miembro y un ejemplo con cosmético desbloqueado una vez.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C337 · Validar las condiciones para añadir pregunta

Paso 1717 · Go · S · P · preguntas · Depende de C336

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «dos soluciones correctas» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E204 · Gestionar recuperación de red al configurar niveles

Paso 1718 · Flutter · S · F · niveles · Depende de E203

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de niveles sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E257 · Definir persistencia de premio para hito, miembro

Paso 1719 · DB · S · P · premio · Depende de E256

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera hito, miembro sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C338 · Implementar la operación de dominio para añadir pregunta

Paso 1720 · Go · M · P · preguntas · Depende de C337

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene pregunta con respuesta única.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E205 · Verificar en Android el flujo «Configurar niveles»

Paso 1721 · Integración · S · R · niveles · Depende de E204

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma escala ordenada por XP. Se contrasta el caso «umbrales duplicados».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E206 · Definir GET /v1/nivel para leer nivel actual

Paso 1722 · Contrato · XS · R · nivel · Depende de A007, A010, B091, E205, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye XP, umbral y un ejemplo con nivel y progreso en panel lateral.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E258 · Validar las condiciones para reclamar premio de racha

Paso 1723 · Go · S · P · premio · Depende de E257

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «hito ya cobrado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C339 · Proteger la escritura de preguntas ante reintentos

Paso 1724 · Go · S · P · preguntas · Depende de C338

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre enunciado, opciones, solución.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E207 · Preparar consulta de nivel por XP, umbral

Paso 1725 · DB · S · P · nivel · Depende de E206

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — puntos de otra comunidad.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E259 · Implementar la operación de dominio para reclamar premio de racha

Paso 1726 · Go · M · P · premio · Depende de E258

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene cosmético desbloqueado una vez.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C340 · Aplicar permisos a POST /v1/preguntas

Paso 1727 · Go · S · P · preguntas · Depende de C339

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para añadir pregunta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E208 · Comprobar el plan de lectura de nivel

Paso 1728 · DB · S · P · nivel · Depende de E207

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para XP, umbral.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E260 · Proteger la escritura de premio ante reintentos

Paso 1729 · Go · S · P · premio · Depende de E259

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre hito, miembro.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C341 · Conectar POST /v1/preguntas al servicio Go

Paso 1730 · Go · M · P · preguntas · Depende de C340

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja pregunta con respuesta única.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E209 · Aplicar permisos a GET /v1/nivel

Paso 1731 · Go · S · P · nivel · Depende de E208

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer nivel actual.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E261 · Aplicar permisos a POST /v1/premio

Paso 1732 · Go · S · P · premio · Depende de E260

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para reclamar premio de racha.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C342 · Probar POST /v1/preguntas contra PostgreSQL

Paso 1733 · Prueba · S · R · preguntas · Depende de C341

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «dos soluciones correctas» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E210 · Conectar GET /v1/nivel al servicio Go

Paso 1734 · Go · M · P · nivel · Depende de E209

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja nivel y progreso en panel lateral.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E262 · Conectar POST /v1/premio al servicio Go

Paso 1735 · Go · M · P · premio · Depende de E261

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja cosmético desbloqueado una vez.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C343 · Implementar cliente Dart de POST /v1/preguntas

Paso 1736 · Flutter · S · F · preguntas · Depende de C342

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa enunciado, opciones, solución y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E211 · Probar GET /v1/nivel contra PostgreSQL

Paso 1737 · Prueba · S · R · nivel · Depende de E210

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «puntos de otra comunidad» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E263 · Probar POST /v1/premio contra PostgreSQL

Paso 1738 · Prueba · S · R · premio · Depende de E262

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «hito ya cobrado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C344 · Construir la interfaz para añadir pregunta

Paso 1739 · Flutter · M · F · preguntas · Depende de C343

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica pregunta con respuesta única.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 1740–1769

### E212 · Implementar cliente Dart de GET /v1/nivel

Paso 1740 · Flutter · S · F · nivel · Depende de E211

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa XP, umbral y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E264 · Implementar cliente Dart de POST /v1/premio

Paso 1741 · Flutter · S · F · premio · Depende de E263

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa hito, miembro y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C345 · Gestionar recuperación de red al añadir pregunta

Paso 1742 · Flutter · S · F · preguntas · Depende de C344

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de preguntas sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E213 · Construir la interfaz para leer nivel actual

Paso 1743 · Flutter · M · F · nivel · Depende de E212

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica nivel y progreso en panel lateral.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E265 · Construir la interfaz para reclamar premio de racha

Paso 1744 · Flutter · M · F · premio · Depende de E264

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica cosmético desbloqueado una vez.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C346 · Verificar en Android el flujo «Añadir pregunta»

Paso 1745 · Integración · S · R · preguntas · Depende de C345

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma pregunta con respuesta única. Se contrasta el caso «dos soluciones correctas».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C347 · Definir POST /v1/publicar-quiz para publicar cuestionario

Paso 1746 · Contrato · XS · R · publicar-quiz · Depende de A007, A010, C346, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye quiz, versión y un ejemplo con versión jugable inmutable.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E214 · Gestionar recuperación de red al leer nivel actual

Paso 1747 · Flutter · S · F · nivel · Depende de E213

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de nivel sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E266 · Gestionar recuperación de red al reclamar premio de racha

Paso 1748 · Flutter · S · F · premio · Depende de E265

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de premio sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C348 · Definir persistencia de publicar-quiz para quiz, versión

Paso 1749 · DB · S · P · publicar-quiz · Depende de C347

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera quiz, versión sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E215 · Verificar en Android el flujo «Leer nivel actual»

Paso 1750 · Integración · S · R · nivel · Depende de E214

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma nivel y progreso en panel lateral. Se contrasta el caso «puntos de otra comunidad».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E216 · Definir GET /v1/diario para consultar actividad diaria

Paso 1751 · Contrato · XS · R · diario · Depende de A007, A010, E215, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye miembro, minutos y un ejemplo con ranking de últimas 24 horas.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E267 · Verificar en Android el flujo «Reclamar premio de racha»

Paso 1752 · Integración · S · R · premio · Depende de E266

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma cosmético desbloqueado una vez. Se contrasta el caso «hito ya cobrado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E246 · Definir GET /v1/fama para leer salón de la fama

Paso 1753 · Contrato · XS · R · fama · Depende de A007, A010, E215, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye miembro, XP y un ejemplo con líderes históricos por reputación.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C349 · Validar las condiciones para publicar cuestionario

Paso 1754 · Go · S · P · publicar-quiz · Depende de C348

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «cuestionario sin preguntas» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E217 · Preparar consulta de diario por miembro, minutos

Paso 1755 · DB · S · P · diario · Depende de E216

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — evento anterior a 24 horas.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E247 · Preparar consulta de fama por miembro, XP

Paso 1756 · DB · S · P · fama · Depende de E246

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — cuenta expulsada.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C350 · Implementar la operación de dominio para publicar cuestionario

Paso 1757 · Go · M · P · publicar-quiz · Depende de C349

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene versión jugable inmutable.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E218 · Comprobar el plan de lectura de diario

Paso 1758 · DB · S · P · diario · Depende de E217

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para miembro, minutos.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E248 · Comprobar el plan de lectura de fama

Paso 1759 · DB · S · P · fama · Depende de E247

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para miembro, XP.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C351 · Proteger la escritura de publicar-quiz ante reintentos

Paso 1760 · Go · S · P · publicar-quiz · Depende de C350

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre quiz, versión.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E219 · Aplicar permisos a GET /v1/diario

Paso 1761 · Go · S · P · diario · Depende de E218

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar actividad diaria.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E249 · Aplicar permisos a GET /v1/fama

Paso 1762 · Go · S · P · fama · Depende de E248

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer salón de la fama.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C352 · Aplicar permisos a POST /v1/publicar-quiz

Paso 1763 · Go · S · P · publicar-quiz · Depende de C351

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para publicar cuestionario.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E220 · Conectar GET /v1/diario al servicio Go

Paso 1764 · Go · M · P · diario · Depende de E219

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja ranking de últimas 24 horas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E250 · Conectar GET /v1/fama al servicio Go

Paso 1765 · Go · M · P · fama · Depende de E249

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja líderes históricos por reputación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C353 · Conectar POST /v1/publicar-quiz al servicio Go

Paso 1766 · Go · M · P · publicar-quiz · Depende de C352

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja versión jugable inmutable.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E221 · Probar GET /v1/diario contra PostgreSQL

Paso 1767 · Prueba · S · R · diario · Depende de E220

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «evento anterior a 24 horas» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E251 · Probar GET /v1/fama contra PostgreSQL

Paso 1768 · Prueba · S · R · fama · Depende de E250

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «cuenta expulsada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C354 · Probar POST /v1/publicar-quiz contra PostgreSQL

Paso 1769 · Prueba · S · R · publicar-quiz · Depende de C353

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «cuestionario sin preguntas» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.


## Pasos 1770–1799

### E222 · Implementar cliente Dart de GET /v1/diario

Paso 1770 · Flutter · S · F · diario · Depende de E221

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa miembro, minutos y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E252 · Implementar cliente Dart de GET /v1/fama

Paso 1771 · Flutter · S · F · fama · Depende de E251

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa miembro, XP y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C355 · Implementar cliente Dart de POST /v1/publicar-quiz

Paso 1772 · Flutter · S · F · publicar-quiz · Depende de C354

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa quiz, versión y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E223 · Construir la interfaz para consultar actividad diaria

Paso 1773 · Flutter · M · F · diario · Depende de E222

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica ranking de últimas 24 horas.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E253 · Construir la interfaz para leer salón de la fama

Paso 1774 · Flutter · M · F · fama · Depende de E252

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica líderes históricos por reputación.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C356 · Construir la interfaz para publicar cuestionario

Paso 1775 · Flutter · M · F · publicar-quiz · Depende de C355

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica versión jugable inmutable.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E224 · Gestionar recuperación de red al consultar actividad diaria

Paso 1776 · Flutter · S · F · diario · Depende de E223

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de diario sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E254 · Gestionar recuperación de red al leer salón de la fama

Paso 1777 · Flutter · S · F · fama · Depende de E253

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de fama sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C357 · Gestionar recuperación de red al publicar cuestionario

Paso 1778 · Flutter · S · F · publicar-quiz · Depende de C356

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de publicar-quiz sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E225 · Verificar en Android el flujo «Consultar actividad diaria»

Paso 1779 · Integración · S · R · diario · Depende de E224

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma ranking de últimas 24 horas. Se contrasta el caso «evento anterior a 24 horas».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E226 · Definir GET /v1/semanal para consultar actividad semanal

Paso 1780 · Contrato · XS · R · semanal · Depende de A007, A010, E225, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye miembro, actividad y un ejemplo con clasificación semanal con desempate estable.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E255 · Verificar en Android el flujo «Leer salón de la fama»

Paso 1781 · Integración · S · R · fama · Depende de E254

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma líderes históricos por reputación. Se contrasta el caso «cuenta expulsada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A293 · Definir POST /v1/marco-global para equipar marco global

Paso 1782 · Contrato · XS · R · marco-global · Depende de A007, A010, A222, E267, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye cuenta, marco y un ejemplo con marco visible en perfil global.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C358 · Verificar en Android el flujo «Publicar cuestionario»

Paso 1783 · Integración · S · R · publicar-quiz · Depende de C357

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma versión jugable inmutable. Se contrasta el caso «cuestionario sin preguntas».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C359 · Definir POST /v1/intento para iniciar partida

Paso 1784 · Contrato · XS · R · intento · Depende de A007, A010, C358, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye quiz, jugador y un ejemplo con primera pregunta con vencimiento del servidor.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E227 · Preparar consulta de semanal por miembro, actividad

Paso 1785 · DB · S · P · semanal · Depende de E226

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — evento anterior a siete días.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A294 · Definir persistencia de marco-global para cuenta, marco

Paso 1786 · DB · S · P · marco-global · Depende de A293

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera cuenta, marco sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C360 · Definir persistencia de intento para quiz, jugador

Paso 1787 · DB · S · P · intento · Depende de C359

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera quiz, jugador sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E228 · Comprobar el plan de lectura de semanal

Paso 1788 · DB · S · P · semanal · Depende de E227

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para miembro, actividad.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A295 · Validar las condiciones para equipar marco global

Paso 1789 · Go · S · P · marco-global · Depende de A294

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «marco exclusivamente local» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C361 · Validar las condiciones para iniciar partida

Paso 1790 · Go · S · P · intento · Depende de C360

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «partida activa duplicada» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E229 · Aplicar permisos a GET /v1/semanal

Paso 1791 · Go · S · P · semanal · Depende de E228

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar actividad semanal.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A296 · Implementar la operación de dominio para equipar marco global

Paso 1792 · Go · M · P · marco-global · Depende de A295

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene marco visible en perfil global.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C362 · Implementar la operación de dominio para iniciar partida

Paso 1793 · Go · M · P · intento · Depende de C361

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene primera pregunta con vencimiento del servidor.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E230 · Conectar GET /v1/semanal al servicio Go

Paso 1794 · Go · M · P · semanal · Depende de E229

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja clasificación semanal con desempate estable.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A297 · Proteger la escritura de marco-global ante reintentos

Paso 1795 · Go · S · P · marco-global · Depende de A296

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre cuenta, marco.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C363 · Proteger la escritura de intento ante reintentos

Paso 1796 · Go · S · P · intento · Depende de C362

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre quiz, jugador.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E231 · Probar GET /v1/semanal contra PostgreSQL

Paso 1797 · Prueba · S · R · semanal · Depende de E230

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «evento anterior a siete días» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A298 · Aplicar permisos a POST /v1/marco-global

Paso 1798 · Go · S · P · marco-global · Depende de A297

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para equipar marco global.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C364 · Aplicar permisos a POST /v1/intento

Paso 1799 · Go · S · P · intento · Depende de C363

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para iniciar partida.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 1800–1829

### E232 · Implementar cliente Dart de GET /v1/semanal

Paso 1800 · Flutter · S · F · semanal · Depende de E231

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa miembro, actividad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A299 · Conectar POST /v1/marco-global al servicio Go

Paso 1801 · Go · M · P · marco-global · Depende de A298

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja marco visible en perfil global.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C365 · Conectar POST /v1/intento al servicio Go

Paso 1802 · Go · M · P · intento · Depende de C364

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja primera pregunta con vencimiento del servidor.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E233 · Construir la interfaz para consultar actividad semanal

Paso 1803 · Flutter · M · F · semanal · Depende de E232

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica clasificación semanal con desempate estable.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A300 · Probar POST /v1/marco-global contra PostgreSQL

Paso 1804 · Prueba · S · R · marco-global · Depende de A299

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «marco exclusivamente local» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C366 · Probar POST /v1/intento contra PostgreSQL

Paso 1805 · Prueba · S · R · intento · Depende de C365

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «partida activa duplicada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E234 · Gestionar recuperación de red al consultar actividad semanal

Paso 1806 · Flutter · S · F · semanal · Depende de E233

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de semanal sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A301 · Implementar cliente Dart de POST /v1/marco-global

Paso 1807 · Flutter · S · F · marco-global · Depende de A300

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa cuenta, marco y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C367 · Implementar cliente Dart de POST /v1/intento

Paso 1808 · Flutter · S · F · intento · Depende de C366

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa quiz, jugador y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E235 · Verificar en Android el flujo «Consultar actividad semanal»

Paso 1809 · Integración · S · R · semanal · Depende de E234

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma clasificación semanal con desempate estable. Se contrasta el caso «evento anterior a siete días».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E268 · Definir POST /v1/marco para equipar marco local

Paso 1810 · Contrato · XS · R · marco · Depende de A007, A010, E134, E267, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye perfil, marco y un ejemplo con marco visible solo en comunidad actual.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A302 · Construir la interfaz para equipar marco global

Paso 1811 · Flutter · M · F · marco-global · Depende de A301

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica marco visible en perfil global.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C368 · Construir la interfaz para iniciar partida

Paso 1812 · Flutter · M · F · intento · Depende de C367

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica primera pregunta con vencimiento del servidor.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E269 · Definir persistencia de marco para perfil, marco

Paso 1813 · DB · S · P · marco · Depende de E268

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera perfil, marco sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A303 · Gestionar recuperación de red al equipar marco global

Paso 1814 · Flutter · S · F · marco-global · Depende de A302

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de marco-global sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C369 · Gestionar recuperación de red al iniciar partida

Paso 1815 · Flutter · S · F · intento · Depende de C368

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de intento sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E270 · Validar las condiciones para equipar marco local

Paso 1816 · Go · S · P · marco · Depende de E269

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «marco sin desbloquear» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A304 · Verificar en Android el flujo «Equipar marco global»

Paso 1817 · Integración · S · R · marco-global · Depende de A303

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma marco visible en perfil global. Se contrasta el caso «marco exclusivamente local».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C408 · Definir POST /v1/torneo para crear encuesta eliminatoria

Paso 1818 · Contrato · XS · R · torneo · Depende de A007, A010, C287, G017, G018, G019, G020, G021, SEC018, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye participantes, rondas y un ejemplo con cuadro inicial con pases libres.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C370 · Verificar en Android el flujo «Iniciar partida»

Paso 1819 · Integración · S · R · intento · Depende de C369

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma primera pregunta con vencimiento del servidor. Se contrasta el caso «partida activa duplicada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E271 · Implementar la operación de dominio para equipar marco local

Paso 1820 · Go · M · P · marco · Depende de E270

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene marco visible solo en comunidad actual.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C409 · Definir persistencia de torneo para participantes, rondas

Paso 1821 · DB · S · P · torneo · Depende de C408

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera participantes, rondas sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C371 · Sincronizar temporizador de partida Flutter

Paso 1822 · Flutter · M · F · intento · Depende de C370

Completa el recorrido de iniciar partida. **Aceptación** — Volver desde segundo plano usa el tiempo restante del servidor.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C372 · Definir POST /v1/respuesta para registrar respuesta

Paso 1823 · Contrato · XS · R · respuesta · Depende de A007, A010, C371, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye intento, opción y un ejemplo con acierto o fallo calculado en servidor.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E272 · Proteger la escritura de marco ante reintentos

Paso 1824 · Go · S · P · marco · Depende de E271

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre perfil, marco.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C410 · Validar las condiciones para crear encuesta eliminatoria

Paso 1825 · Go · S · P · torneo · Depende de C409

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «participante repetido» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C373 · Definir persistencia de respuesta para intento, opción

Paso 1826 · DB · S · P · respuesta · Depende de C372

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera intento, opción sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E273 · Aplicar permisos a POST /v1/marco

Paso 1827 · Go · S · P · marco · Depende de E272

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para equipar marco local.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C411 · Implementar la operación de dominio para crear encuesta eliminatoria

Paso 1828 · Go · M · P · torneo · Depende de C410

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene cuadro inicial con pases libres.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C374 · Validar las condiciones para registrar respuesta

Paso 1829 · Go · S · P · respuesta · Depende de C373

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «respuesta fuera de tiempo» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 1830–1859

### E274 · Conectar POST /v1/marco al servicio Go

Paso 1830 · Go · M · P · marco · Depende de E273

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja marco visible solo en comunidad actual.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C412 · Proteger la escritura de torneo ante reintentos

Paso 1831 · Go · S · P · torneo · Depende de C411

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre participantes, rondas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C375 · Implementar la operación de dominio para registrar respuesta

Paso 1832 · Go · M · P · respuesta · Depende de C374

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene acierto o fallo calculado en servidor.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E275 · Probar POST /v1/marco contra PostgreSQL

Paso 1833 · Prueba · S · R · marco · Depende de E274

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «marco sin desbloquear» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C413 · Aplicar permisos a POST /v1/torneo

Paso 1834 · Go · S · P · torneo · Depende de C412

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para crear encuesta eliminatoria.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C376 · Proteger la escritura de respuesta ante reintentos

Paso 1835 · Go · S · P · respuesta · Depende de C375

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre intento, opción.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E276 · Implementar cliente Dart de POST /v1/marco

Paso 1836 · Flutter · S · F · marco · Depende de E275

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa perfil, marco y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C414 · Conectar POST /v1/torneo al servicio Go

Paso 1837 · Go · M · P · torneo · Depende de C413

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja cuadro inicial con pases libres.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C377 · Aplicar permisos a POST /v1/respuesta

Paso 1838 · Go · S · P · respuesta · Depende de C376

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para registrar respuesta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E277 · Construir la interfaz para equipar marco local

Paso 1839 · Flutter · M · F · marco · Depende de E276

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica marco visible solo en comunidad actual.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C415 · Probar POST /v1/torneo contra PostgreSQL

Paso 1840 · Prueba · S · R · torneo · Depende de C414

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «participante repetido» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C378 · Conectar POST /v1/respuesta al servicio Go

Paso 1841 · Go · M · P · respuesta · Depende de C377

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja acierto o fallo calculado en servidor.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E278 · Gestionar recuperación de red al equipar marco local

Paso 1842 · Flutter · S · F · marco · Depende de E277

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de marco sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C416 · Implementar cliente Dart de POST /v1/torneo

Paso 1843 · Flutter · S · F · torneo · Depende de C415

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa participantes, rondas y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C379 · Probar POST /v1/respuesta contra PostgreSQL

Paso 1844 · Prueba · S · R · respuesta · Depende de C378

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «respuesta fuera de tiempo» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E279 · Verificar en Android el flujo «Equipar marco local»

Paso 1845 · Integración · S · R · marco · Depende de E278

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma marco visible solo en comunidad actual. Se contrasta el caso «marco sin desbloquear».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C454 · Definir POST /v1/album para crear álbum compartido

Paso 1846 · Contrato · XS · R · album · Depende de A007, A010, C205, G017, G018, G019, G020, G021, SEC018, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye nombre, tema y un ejemplo con álbum navegable en carpeta.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C417 · Construir la interfaz para crear encuesta eliminatoria

Paso 1847 · Flutter · M · F · torneo · Depende de C416

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica cuadro inicial con pases libres.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C380 · Implementar cliente Dart de POST /v1/respuesta

Paso 1848 · Flutter · S · F · respuesta · Depende de C379

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa intento, opción y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C455 · Definir persistencia de album para nombre, tema

Paso 1849 · DB · S · P · album · Depende de C454

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera nombre, tema sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C418 · Gestionar recuperación de red al crear encuesta eliminatoria

Paso 1850 · Flutter · S · F · torneo · Depende de C417

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de torneo sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C381 · Construir la interfaz para registrar respuesta

Paso 1851 · Flutter · M · F · respuesta · Depende de C380

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica acierto o fallo calculado en servidor.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C456 · Validar las condiciones para crear álbum compartido

Paso 1852 · Go · S · P · album · Depende de C455

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «nombre vacío» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C419 · Verificar en Android el flujo «Crear encuesta eliminatoria»

Paso 1853 · Integración · S · R · torneo · Depende de C418

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma cuadro inicial con pases libres. Se contrasta el caso «participante repetido».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C420 · Definir POST /v1/duelo para votar en enfrentamiento

Paso 1854 · Contrato · XS · R · duelo · Depende de A007, A010, C419, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye duelo, candidato y un ejemplo con voto único por enfrentamiento.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C382 · Gestionar recuperación de red al registrar respuesta

Paso 1855 · Flutter · S · F · respuesta · Depende de C381

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de respuesta sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C457 · Implementar la operación de dominio para crear álbum compartido

Paso 1856 · Go · M · P · album · Depende de C456

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene álbum navegable en carpeta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C421 · Definir persistencia de duelo para duelo, candidato

Paso 1857 · DB · S · P · duelo · Depende de C420

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera duelo, candidato sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C383 · Verificar en Android el flujo «Registrar respuesta»

Paso 1858 · Integración · S · R · respuesta · Depende de C382

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma acierto o fallo calculado en servidor. Se contrasta el caso «respuesta fuera de tiempo».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C384 · Definir POST /v1/puntuar para finalizar partida

Paso 1859 · Contrato · XS · R · puntuar · Depende de A007, A010, C383, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye intento, última pregunta y un ejemplo con puntuación final reproducible.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.


## Pasos 1860–1889

### C458 · Proteger la escritura de album ante reintentos

Paso 1860 · Go · S · P · album · Depende de C457

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre nombre, tema.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C422 · Validar las condiciones para votar en enfrentamiento

Paso 1861 · Go · S · P · duelo · Depende de C421

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «candidato ajeno al duelo» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C385 · Definir persistencia de puntuar para intento, última pregunta

Paso 1862 · DB · S · P · puntuar · Depende de C384

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera intento, última pregunta sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C459 · Aplicar permisos a POST /v1/album

Paso 1863 · Go · S · P · album · Depende de C458

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para crear álbum compartido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C423 · Implementar la operación de dominio para votar en enfrentamiento

Paso 1864 · Go · M · P · duelo · Depende de C422

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene voto único por enfrentamiento.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C386 · Validar las condiciones para finalizar partida

Paso 1865 · Go · S · P · puntuar · Depende de C385

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «partida incompleta» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C460 · Conectar POST /v1/album al servicio Go

Paso 1866 · Go · M · P · album · Depende de C459

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja álbum navegable en carpeta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C424 · Proteger la escritura de duelo ante reintentos

Paso 1867 · Go · S · P · duelo · Depende de C423

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre duelo, candidato.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C387 · Implementar la operación de dominio para finalizar partida

Paso 1868 · Go · M · P · puntuar · Depende de C386

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene puntuación final reproducible.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C461 · Probar POST /v1/album contra PostgreSQL

Paso 1869 · Prueba · S · R · album · Depende de C460

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «nombre vacío» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C425 · Aplicar permisos a POST /v1/duelo

Paso 1870 · Go · S · P · duelo · Depende de C424

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para votar en enfrentamiento.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C388 · Proteger la escritura de puntuar ante reintentos

Paso 1871 · Go · S · P · puntuar · Depende de C387

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre intento, última pregunta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C462 · Implementar cliente Dart de POST /v1/album

Paso 1872 · Flutter · S · F · album · Depende de C461

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa nombre, tema y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C426 · Conectar POST /v1/duelo al servicio Go

Paso 1873 · Go · M · P · duelo · Depende de C425

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja voto único por enfrentamiento.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C389 · Aplicar permisos a POST /v1/puntuar

Paso 1874 · Go · S · P · puntuar · Depende de C388

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para finalizar partida.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C463 · Construir la interfaz para crear álbum compartido

Paso 1875 · Flutter · M · F · album · Depende de C462

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica álbum navegable en carpeta.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C427 · Probar POST /v1/duelo contra PostgreSQL

Paso 1876 · Prueba · S · R · duelo · Depende de C426

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «candidato ajeno al duelo» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C390 · Conectar POST /v1/puntuar al servicio Go

Paso 1877 · Go · M · P · puntuar · Depende de C389

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja puntuación final reproducible.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C464 · Gestionar recuperación de red al crear álbum compartido

Paso 1878 · Flutter · S · F · album · Depende de C463

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de album sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C428 · Implementar cliente Dart de POST /v1/duelo

Paso 1879 · Flutter · S · F · duelo · Depende de C427

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa duelo, candidato y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C391 · Probar POST /v1/puntuar contra PostgreSQL

Paso 1880 · Prueba · S · R · puntuar · Depende de C390

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «partida incompleta» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C465 · Verificar en Android el flujo «Crear álbum compartido»

Paso 1881 · Integración · S · R · album · Depende de C464

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma álbum navegable en carpeta. Se contrasta el caso «nombre vacío».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C466 · Definir POST /v1/permisos para configurar colaboración de álbum

Paso 1882 · Contrato · XS · R · permisos · Depende de A007, A010, C465, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye álbum, rol mínimo y un ejemplo con subida limitada al rol autorizado.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C429 · Construir la interfaz para votar en enfrentamiento

Paso 1883 · Flutter · M · F · duelo · Depende de C428

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica voto único por enfrentamiento.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C392 · Implementar cliente Dart de POST /v1/puntuar

Paso 1884 · Flutter · S · F · puntuar · Depende de C391

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa intento, última pregunta y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C467 · Definir persistencia de permisos para álbum, rol mínimo

Paso 1885 · DB · S · P · permisos · Depende de C466

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera álbum, rol mínimo sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C430 · Gestionar recuperación de red al votar en enfrentamiento

Paso 1886 · Flutter · S · F · duelo · Depende de C429

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de duelo sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C393 · Construir la interfaz para finalizar partida

Paso 1887 · Flutter · M · F · puntuar · Depende de C392

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica puntuación final reproducible.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C468 · Validar las condiciones para configurar colaboración de álbum

Paso 1888 · Go · S · P · permisos · Depende de C467

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «rol inexistente» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C431 · Verificar en Android el flujo «Votar en enfrentamiento»

Paso 1889 · Integración · S · R · duelo · Depende de C430

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma voto único por enfrentamiento. Se contrasta el caso «candidato ajeno al duelo».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.


## Pasos 1890–1919

### C432 · Definir POST /v1/ronda para avanzar ronda

Paso 1890 · Contrato · XS · R · ronda · Depende de A007, A010, C431, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye ronda, resultados y un ejemplo con ganadores emparejados en ronda siguiente.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C394 · Gestionar recuperación de red al finalizar partida

Paso 1891 · Flutter · S · F · puntuar · Depende de C393

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de puntuar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C469 · Implementar la operación de dominio para configurar colaboración de álbum

Paso 1892 · Go · M · P · permisos · Depende de C468

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene subida limitada al rol autorizado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C433 · Definir persistencia de ronda para ronda, resultados

Paso 1893 · DB · S · P · ronda · Depende de C432

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera ronda, resultados sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C395 · Verificar en Android el flujo «Finalizar partida»

Paso 1894 · Integración · S · R · puntuar · Depende de C394

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma puntuación final reproducible. Se contrasta el caso «partida incompleta».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C396 · Definir POST /v1/hell para activar modo difícil

Paso 1895 · Contrato · XS · R · hell · Depende de A007, A010, C395, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye intento, modo y un ejemplo con partida con tiempo reducido.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C470 · Proteger la escritura de permisos ante reintentos

Paso 1896 · Go · S · P · permisos · Depende de C469

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre álbum, rol mínimo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C434 · Validar las condiciones para avanzar ronda

Paso 1897 · Go · S · P · ronda · Depende de C433

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «duelo sin cerrar» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C397 · Definir persistencia de hell para intento, modo

Paso 1898 · DB · S · P · hell · Depende de C396

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera intento, modo sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C471 · Aplicar permisos a POST /v1/permisos

Paso 1899 · Go · S · P · permisos · Depende de C470

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para configurar colaboración de álbum.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C435 · Implementar la operación de dominio para avanzar ronda

Paso 1900 · Go · M · P · ronda · Depende de C434

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene ganadores emparejados en ronda siguiente.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C398 · Validar las condiciones para activar modo difícil

Paso 1901 · Go · S · P · hell · Depende de C397

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «cambio de modo a mitad de partida» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C472 · Conectar POST /v1/permisos al servicio Go

Paso 1902 · Go · M · P · permisos · Depende de C471

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja subida limitada al rol autorizado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C436 · Proteger la escritura de ronda ante reintentos

Paso 1903 · Go · S · P · ronda · Depende de C435

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre ronda, resultados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C399 · Implementar la operación de dominio para activar modo difícil

Paso 1904 · Go · M · P · hell · Depende de C398

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene partida con tiempo reducido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C473 · Probar POST /v1/permisos contra PostgreSQL

Paso 1905 · Prueba · S · R · permisos · Depende de C472

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «rol inexistente» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C437 · Aplicar permisos a POST /v1/ronda

Paso 1906 · Go · S · P · ronda · Depende de C436

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para avanzar ronda.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C400 · Proteger la escritura de hell ante reintentos

Paso 1907 · Go · S · P · hell · Depende de C399

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre intento, modo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C474 · Implementar cliente Dart de POST /v1/permisos

Paso 1908 · Flutter · S · F · permisos · Depende de C473

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa álbum, rol mínimo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C438 · Conectar POST /v1/ronda al servicio Go

Paso 1909 · Go · M · P · ronda · Depende de C437

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja ganadores emparejados en ronda siguiente.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C401 · Aplicar permisos a POST /v1/hell

Paso 1910 · Go · S · P · hell · Depende de C400

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para activar modo difícil.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C475 · Construir la interfaz para configurar colaboración de álbum

Paso 1911 · Flutter · M · F · permisos · Depende de C474

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica subida limitada al rol autorizado.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C439 · Probar POST /v1/ronda contra PostgreSQL

Paso 1912 · Prueba · S · R · ronda · Depende de C438

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «duelo sin cerrar» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C402 · Conectar POST /v1/hell al servicio Go

Paso 1913 · Go · M · P · hell · Depende de C401

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja partida con tiempo reducido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C476 · Gestionar recuperación de red al configurar colaboración de álbum

Paso 1914 · Flutter · S · F · permisos · Depende de C475

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de permisos sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C440 · Implementar cliente Dart de POST /v1/ronda

Paso 1915 · Flutter · S · F · ronda · Depende de C439

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa ronda, resultados y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C403 · Probar POST /v1/hell contra PostgreSQL

Paso 1916 · Prueba · S · R · hell · Depende de C402

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «cambio de modo a mitad de partida» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C477 · Verificar en Android el flujo «Configurar colaboración de álbum»

Paso 1917 · Integración · S · R · permisos · Depende de C476

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma subida limitada al rol autorizado. Se contrasta el caso «rol inexistente».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E280 · Definir GET /v1/mejores para consultar mejores puntuaciones

Paso 1918 · Contrato · XS · R · mejores · Depende de A007, A010, C395, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye quiz, jugador y un ejemplo con mejor intento por jugador.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C441 · Construir la interfaz para avanzar ronda

Paso 1919 · Flutter · M · F · ronda · Depende de C440

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica ganadores emparejados en ronda siguiente.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 1920–1949

### C404 · Implementar cliente Dart de POST /v1/hell

Paso 1920 · Flutter · S · F · hell · Depende de C403

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa intento, modo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E281 · Preparar consulta de mejores por quiz, jugador

Paso 1921 · DB · S · P · mejores · Depende de E280

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — partida incompleta.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C442 · Gestionar recuperación de red al avanzar ronda

Paso 1922 · Flutter · S · F · ronda · Depende de C441

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de ronda sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C405 · Construir la interfaz para activar modo difícil

Paso 1923 · Flutter · M · F · hell · Depende de C404

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica partida con tiempo reducido.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E282 · Comprobar el plan de lectura de mejores

Paso 1924 · DB · S · P · mejores · Depende de E281

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para quiz, jugador.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C443 · Verificar en Android el flujo «Avanzar ronda»

Paso 1925 · Integración · S · R · ronda · Depende de C442

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma ganadores emparejados en ronda siguiente. Se contrasta el caso «duelo sin cerrar».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E290 · Definir POST /v1/quiz-xp para acreditar xp de quiz

Paso 1926 · Contrato · XS · R · quiz-xp · Depende de A007, A010, C395, E169, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye intento, puntos y un ejemplo con XP ligada a partida completada.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C406 · Gestionar recuperación de red al activar modo difícil

Paso 1927 · Flutter · S · F · hell · Depende de C405

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de hell sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E283 · Aplicar permisos a GET /v1/mejores

Paso 1928 · Go · S · P · mejores · Depende de E282

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar mejores puntuaciones.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E291 · Definir persistencia de quiz-xp para intento, puntos

Paso 1929 · DB · S · P · quiz-xp · Depende de E290

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera intento, puntos sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C407 · Verificar en Android el flujo «Activar modo difícil»

Paso 1930 · Integración · S · R · hell · Depende de C406

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma partida con tiempo reducido. Se contrasta el caso «cambio de modo a mitad de partida».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C444 · Definir GET /v1/cuadro para leer cuadro eliminatorio

Paso 1931 · Contrato · XS · R · cuadro · Depende de A007, A010, C443, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye ronda, ganador y un ejemplo con progreso hasta campeón final.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E284 · Conectar GET /v1/mejores al servicio Go

Paso 1932 · Go · M · P · mejores · Depende de E283

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja mejor intento por jugador.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E292 · Validar las condiciones para acreditar xp de quiz

Paso 1933 · Go · S · P · quiz-xp · Depende de E291

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «intento ya recompensado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C445 · Preparar consulta de cuadro por ronda, ganador

Paso 1934 · DB · S · P · cuadro · Depende de C444

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — duelo de otro torneo.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E285 · Probar GET /v1/mejores contra PostgreSQL

Paso 1935 · Prueba · S · R · mejores · Depende de E284

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «partida incompleta» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E293 · Implementar la operación de dominio para acreditar xp de quiz

Paso 1936 · Go · M · P · quiz-xp · Depende de E292

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene XP ligada a partida completada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C446 · Comprobar el plan de lectura de cuadro

Paso 1937 · DB · S · P · cuadro · Depende de C445

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para ronda, ganador.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E286 · Implementar cliente Dart de GET /v1/mejores

Paso 1938 · Flutter · S · F · mejores · Depende de E285

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa quiz, jugador y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E294 · Proteger la escritura de quiz-xp ante reintentos

Paso 1939 · Go · S · P · quiz-xp · Depende de E293

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre intento, puntos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C447 · Aplicar permisos a GET /v1/cuadro

Paso 1940 · Go · S · P · cuadro · Depende de C446

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer cuadro eliminatorio.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E287 · Construir la interfaz para consultar mejores puntuaciones

Paso 1941 · Flutter · M · F · mejores · Depende de E286

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica mejor intento por jugador.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E295 · Aplicar permisos a POST /v1/quiz-xp

Paso 1942 · Go · S · P · quiz-xp · Depende de E294

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para acreditar xp de quiz.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C448 · Conectar GET /v1/cuadro al servicio Go

Paso 1943 · Go · M · P · cuadro · Depende de C447

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja progreso hasta campeón final.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E288 · Gestionar recuperación de red al consultar mejores puntuaciones

Paso 1944 · Flutter · S · F · mejores · Depende de E287

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de mejores sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E296 · Conectar POST /v1/quiz-xp al servicio Go

Paso 1945 · Go · M · P · quiz-xp · Depende de E295

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja XP ligada a partida completada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C449 · Probar GET /v1/cuadro contra PostgreSQL

Paso 1946 · Prueba · S · R · cuadro · Depende de C448

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «duelo de otro torneo» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E289 · Verificar en Android el flujo «Consultar mejores puntuaciones»

Paso 1947 · Integración · S · R · mejores · Depende de E288

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma mejor intento por jugador. Se contrasta el caso «partida incompleta».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C478 · Definir POST /v1/subir para añadir imagen colaborativa

Paso 1948 · Contrato · XS · R · subir · Depende de A007, A010, C477, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye álbum, imagen y un ejemplo con imagen con crédito al colaborador.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E297 · Probar POST /v1/quiz-xp contra PostgreSQL

Paso 1949 · Prueba · S · R · quiz-xp · Depende de E296

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «intento ya recompensado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.


## Pasos 1950–1979

### C450 · Implementar cliente Dart de GET /v1/cuadro

Paso 1950 · Flutter · S · F · cuadro · Depende de C449

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa ronda, ganador y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C479 · Definir persistencia de subir para álbum, imagen

Paso 1951 · DB · S · P · subir · Depende de C478

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera álbum, imagen sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E298 · Implementar cliente Dart de POST /v1/quiz-xp

Paso 1952 · Flutter · S · F · quiz-xp · Depende de E297

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa intento, puntos y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C451 · Construir la interfaz para leer cuadro eliminatorio

Paso 1953 · Flutter · M · F · cuadro · Depende de C450

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica progreso hasta campeón final.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C480 · Validar las condiciones para añadir imagen colaborativa

Paso 1954 · Go · S · P · subir · Depende de C479

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «cuota agotada» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E299 · Construir la interfaz para acreditar xp de quiz

Paso 1955 · Flutter · M · F · quiz-xp · Depende de E298

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica XP ligada a partida completada.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C452 · Gestionar recuperación de red al leer cuadro eliminatorio

Paso 1956 · Flutter · S · F · cuadro · Depende de C451

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de cuadro sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C481 · Implementar la operación de dominio para añadir imagen colaborativa

Paso 1957 · Go · M · P · subir · Depende de C480

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene imagen con crédito al colaborador.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E300 · Gestionar recuperación de red al acreditar xp de quiz

Paso 1958 · Flutter · S · F · quiz-xp · Depende de E299

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de quiz-xp sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C453 · Verificar en Android el flujo «Leer cuadro eliminatorio»

Paso 1959 · Integración · S · R · cuadro · Depende de C452

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma progreso hasta campeón final. Se contrasta el caso «duelo de otro torneo».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C524 · Definir POST /v1/plantilla para crear plantilla wiki

Paso 1960 · Contrato · XS · R · plantilla · Depende de A007, A010, C241, G017, G018, G019, G020, G021, SEC018, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye campos, tipos y un ejemplo con plantilla reutilizable en fichas.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C482 · Proteger la escritura de subir ante reintentos

Paso 1961 · Go · S · P · subir · Depende de C481

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre álbum, imagen.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E301 · Verificar en Android el flujo «Acreditar XP de quiz»

Paso 1962 · Integración · S · R · quiz-xp · Depende de E300

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma XP ligada a partida completada. Se contrasta el caso «intento ya recompensado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C536 · Definir POST /v1/revision para proponer revisión wiki

Paso 1963 · Contrato · XS · R · revision · Depende de A007, A010, C263, G017, G018, G019, G020, G021, SEC018, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye ficha, versión base y un ejemplo con revisión pendiente sin alterar original.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C525 · Definir persistencia de plantilla para campos, tipos

Paso 1964 · DB · S · P · plantilla · Depende de C524

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera campos, tipos sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C483 · Aplicar permisos a POST /v1/subir

Paso 1965 · Go · S · P · subir · Depende de C482

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para añadir imagen colaborativa.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C537 · Definir persistencia de revision para ficha, versión base

Paso 1966 · DB · S · P · revision · Depende de C536

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera ficha, versión base sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C526 · Validar las condiciones para crear plantilla wiki

Paso 1967 · Go · S · P · plantilla · Depende de C525

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «campo repetido» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C484 · Conectar POST /v1/subir al servicio Go

Paso 1968 · Go · M · P · subir · Depende de C483

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja imagen con crédito al colaborador.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C538 · Validar las condiciones para proponer revisión wiki

Paso 1969 · Go · S · P · revision · Depende de C537

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «versión base obsoleta» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C527 · Implementar la operación de dominio para crear plantilla wiki

Paso 1970 · Go · M · P · plantilla · Depende de C526

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene plantilla reutilizable en fichas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C485 · Probar POST /v1/subir contra PostgreSQL

Paso 1971 · Prueba · S · R · subir · Depende de C484

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «cuota agotada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C539 · Implementar la operación de dominio para proponer revisión wiki

Paso 1972 · Go · M · P · revision · Depende de C538

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene revisión pendiente sin alterar original.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C528 · Proteger la escritura de plantilla ante reintentos

Paso 1973 · Go · S · P · plantilla · Depende de C527

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre campos, tipos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C486 · Implementar cliente Dart de POST /v1/subir

Paso 1974 · Flutter · S · F · subir · Depende de C485

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa álbum, imagen y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C540 · Proteger la escritura de revision ante reintentos

Paso 1975 · Go · S · P · revision · Depende de C539

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre ficha, versión base.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C529 · Aplicar permisos a POST /v1/plantilla

Paso 1976 · Go · S · P · plantilla · Depende de C528

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para crear plantilla wiki.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C487 · Construir la interfaz para añadir imagen colaborativa

Paso 1977 · Flutter · M · F · subir · Depende de C486

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica imagen con crédito al colaborador.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C541 · Aplicar permisos a POST /v1/revision

Paso 1978 · Go · S · P · revision · Depende de C540

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para proponer revisión wiki.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C530 · Conectar POST /v1/plantilla al servicio Go

Paso 1979 · Go · M · P · plantilla · Depende de C529

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja plantilla reutilizable en fichas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 1980–2009

### C488 · Gestionar recuperación de red al añadir imagen colaborativa

Paso 1980 · Flutter · S · F · subir · Depende de C487

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de subir sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C542 · Conectar POST /v1/revision al servicio Go

Paso 1981 · Go · M · P · revision · Depende de C541

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja revisión pendiente sin alterar original.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C531 · Probar POST /v1/plantilla contra PostgreSQL

Paso 1982 · Prueba · S · R · plantilla · Depende de C530

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «campo repetido» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C489 · Verificar en Android el flujo «Añadir imagen colaborativa»

Paso 1983 · Integración · S · R · subir · Depende de C488

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma imagen con crédito al colaborador. Se contrasta el caso «cuota agotada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C543 · Probar POST /v1/revision contra PostgreSQL

Paso 1984 · Prueba · S · R · revision · Depende de C542

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «versión base obsoleta» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C532 · Implementar cliente Dart de POST /v1/plantilla

Paso 1985 · Flutter · S · F · plantilla · Depende de C531

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa campos, tipos y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### G031 · Verificar cuotas y limpieza de archivos huérfanos

Paso 1986 · Servidor · M · P · subir · Depende de C489

Completa el recorrido de añadir imagen colaborativa. **Aceptación** — Una subida cancelada libera espacio y conserva archivos referenciados.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### C490 · Definir GET /v1/carpeta para consultar carpeta compartida

Paso 1987 · Contrato · XS · R · carpeta · Depende de A007, A010, G017, G018, G019, G020, G021, G031, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye tema, portada y un ejemplo con álbumes con portada y recuento.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C544 · Implementar cliente Dart de POST /v1/revision

Paso 1988 · Flutter · S · F · revision · Depende de C543

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa ficha, versión base y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C533 · Construir la interfaz para crear plantilla wiki

Paso 1989 · Flutter · M · F · plantilla · Depende de C532

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica plantilla reutilizable en fichas.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C491 · Preparar consulta de carpeta por tema, portada

Paso 1990 · DB · S · P · carpeta · Depende de C490

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — álbum privado inaccesible.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C545 · Construir la interfaz para proponer revisión wiki

Paso 1991 · Flutter · M · F · revision · Depende de C544

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica revisión pendiente sin alterar original.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C534 · Gestionar recuperación de red al crear plantilla wiki

Paso 1992 · Flutter · S · F · plantilla · Depende de C533

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de plantilla sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C492 · Comprobar el plan de lectura de carpeta

Paso 1993 · DB · S · P · carpeta · Depende de C491

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para tema, portada.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C546 · Gestionar recuperación de red al proponer revisión wiki

Paso 1994 · Flutter · S · F · revision · Depende de C545

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de revision sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C535 · Verificar en Android el flujo «Crear plantilla wiki»

Paso 1995 · Integración · S · R · plantilla · Depende de C534

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma plantilla reutilizable en fichas. Se contrasta el caso «campo repetido».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C512 · Definir POST /v1/moderar para retirar imagen de álbum

Paso 1996 · Contrato · XS · R · moderar · Depende de A007, A010, G017, G018, G019, G020, G021, G025, G031, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye imagen, motivo y un ejemplo con imagen retirada y acción registrada.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C493 · Aplicar permisos a GET /v1/carpeta

Paso 1997 · Go · S · P · carpeta · Depende de C492

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar carpeta compartida.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C547 · Verificar en Android el flujo «Proponer revisión wiki»

Paso 1998 · Integración · S · R · revision · Depende de C546

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma revisión pendiente sin alterar original. Se contrasta el caso «versión base obsoleta».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F391 · Definir POST /v1/devolver para devolver propuesta wiki

Paso 1999 · Contrato · XS · R · devolver · Depende de A007, A010, C547, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye propuesta, observaciones y un ejemplo con borrador devuelto al autor con notas.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C513 · Definir persistencia de moderar para imagen, motivo

Paso 2000 · DB · S · P · moderar · Depende de C512

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera imagen, motivo sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C494 · Conectar GET /v1/carpeta al servicio Go

Paso 2001 · Go · M · P · carpeta · Depende de C493

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja álbumes con portada y recuento.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F392 · Definir persistencia de devolver para propuesta, observaciones

Paso 2002 · DB · S · P · devolver · Depende de F391

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera propuesta, observaciones sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C514 · Validar las condiciones para retirar imagen de álbum

Paso 2003 · Go · S · P · moderar · Depende de C513

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «moderador sin acceso» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C495 · Probar GET /v1/carpeta contra PostgreSQL

Paso 2004 · Prueba · S · R · carpeta · Depende de C494

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «álbum privado inaccesible» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F393 · Validar las condiciones para devolver propuesta wiki

Paso 2005 · Go · S · P · devolver · Depende de F392

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «propuesta resuelta» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C515 · Implementar la operación de dominio para retirar imagen de álbum

Paso 2006 · Go · M · P · moderar · Depende de C514

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene imagen retirada y acción registrada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C496 · Implementar cliente Dart de GET /v1/carpeta

Paso 2007 · Flutter · S · F · carpeta · Depende de C495

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa tema, portada y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F394 · Implementar la operación de dominio para devolver propuesta wiki

Paso 2008 · Go · M · P · devolver · Depende de F393

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene borrador devuelto al autor con notas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C516 · Proteger la escritura de moderar ante reintentos

Paso 2009 · Go · S · P · moderar · Depende de C515

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre imagen, motivo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 2010–2039

### C497 · Construir la interfaz para consultar carpeta compartida

Paso 2010 · Flutter · M · F · carpeta · Depende de C496

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica álbumes con portada y recuento.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F395 · Proteger la escritura de devolver ante reintentos

Paso 2011 · Go · S · P · devolver · Depende de F394

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre propuesta, observaciones.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C517 · Aplicar permisos a POST /v1/moderar

Paso 2012 · Go · S · P · moderar · Depende de C516

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para retirar imagen de álbum.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C498 · Gestionar recuperación de red al consultar carpeta compartida

Paso 2013 · Flutter · S · F · carpeta · Depende de C497

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de carpeta sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F396 · Aplicar permisos a POST /v1/devolver

Paso 2014 · Go · S · P · devolver · Depende de F395

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para devolver propuesta wiki.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C518 · Conectar POST /v1/moderar al servicio Go

Paso 2015 · Go · M · P · moderar · Depende de C517

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja imagen retirada y acción registrada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C499 · Verificar en Android el flujo «Consultar carpeta compartida»

Paso 2016 · Integración · S · R · carpeta · Depende de C498

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma álbumes con portada y recuento. Se contrasta el caso «álbum privado inaccesible».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C500 · Definir GET /v1/descargar para leer y descargar imagen original

Paso 2017 · Contrato · XS · R · descargar · Depende de A007, A010, C499, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye imagen, versión y un ejemplo con archivo local con contenido íntegro.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F397 · Conectar POST /v1/devolver al servicio Go

Paso 2018 · Go · M · P · devolver · Depende de F396

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja borrador devuelto al autor con notas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C519 · Probar POST /v1/moderar contra PostgreSQL

Paso 2019 · Prueba · S · R · moderar · Depende de C518

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «moderador sin acceso» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C501 · Preparar consulta de descargar por imagen, versión

Paso 2020 · DB · S · P · descargar · Depende de C500

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — imagen retirada.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F398 · Probar POST /v1/devolver contra PostgreSQL

Paso 2021 · Prueba · S · R · devolver · Depende de F397

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «propuesta resuelta» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C520 · Implementar cliente Dart de POST /v1/moderar

Paso 2022 · Flutter · S · F · moderar · Depende de C519

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa imagen, motivo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C502 · Comprobar el plan de lectura de descargar

Paso 2023 · DB · S · P · descargar · Depende de C501

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para imagen, versión.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F399 · Implementar cliente Dart de POST /v1/devolver

Paso 2024 · Flutter · S · F · devolver · Depende de F398

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa propuesta, observaciones y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C521 · Construir la interfaz para retirar imagen de álbum

Paso 2025 · Flutter · M · F · moderar · Depende de C520

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica imagen retirada y acción registrada.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C503 · Aplicar permisos a GET /v1/descargar

Paso 2026 · Go · S · P · descargar · Depende de C502

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer y descargar imagen original.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F400 · Construir la interfaz para devolver propuesta wiki

Paso 2027 · Flutter · M · F · devolver · Depende de F399

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica borrador devuelto al autor con notas.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C522 · Gestionar recuperación de red al retirar imagen de álbum

Paso 2028 · Flutter · S · F · moderar · Depende de C521

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de moderar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C504 · Conectar GET /v1/descargar al servicio Go

Paso 2029 · Go · M · P · descargar · Depende de C503

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja archivo local con contenido íntegro.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F401 · Gestionar recuperación de red al devolver propuesta wiki

Paso 2030 · Flutter · S · F · devolver · Depende de F400

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de devolver sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C523 · Verificar en Android el flujo «Retirar imagen de álbum»

Paso 2031 · Integración · S · R · moderar · Depende de C522

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma imagen retirada y acción registrada. Se contrasta el caso «moderador sin acceso».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C505 · Probar GET /v1/descargar contra PostgreSQL

Paso 2032 · Prueba · S · R · descargar · Depende de C504

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «imagen retirada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F402 · Verificar en Android el flujo «Devolver propuesta wiki»

Paso 2033 · Integración · S · R · devolver · Depende de F401

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma borrador devuelto al autor con notas. Se contrasta el caso «propuesta resuelta».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C506 · Implementar cliente Dart de GET /v1/descargar

Paso 2034 · Flutter · S · F · descargar · Depende de C505

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa imagen, versión y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C507 · Construir la interfaz para leer y descargar imagen original

Paso 2035 · Flutter · M · F · descargar · Depende de C506

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica archivo local con contenido íntegro.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C508 · Gestionar recuperación de red al leer y descargar imagen original

Paso 2036 · Flutter · S · F · descargar · Depende de C507

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de descargar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C509 · Verificar en Android el flujo «Leer y descargar imagen original»

Paso 2037 · Integración · S · R · descargar · Depende de C508

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma archivo local con contenido íntegro. Se contrasta el caso «imagen retirada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C510 · Guardar la imagen descargada desde Flutter

Paso 2038 · Flutter · M · F · descargar · Depende de C509

Completa el recorrido de leer y descargar imagen original. **Aceptación** — El archivo aparece en el destino elegido en Android y se abre sin conexión.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C511 · Gestionar cancelación y espacio insuficiente

Paso 2039 · Flutter · M · F · descargar · Depende de C510

Completa el recorrido de leer y descargar imagen original. **Aceptación** — La descarga interrumpida elimina el archivo parcial y permite reintentar.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 2040–2040

### SEC021 · Revisar seguridad y cerrar la Ola 4

Paso 2040 · Seguridad · M · R · seguridad · Depende de A304, C407, C453, C511, C523, C535, E181, E193, E235, E245, E255, E279, E289, E301, F330, F354, F366, F378, F390, F402

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — Se revisan evidencias, cambios de amenazas y regresiones. No quedan riesgos altos o críticos ni controles obligatorios pendientes.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

