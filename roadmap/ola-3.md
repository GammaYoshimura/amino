# Ola 3 · Identidad y comunidades

[Guía y reglas de entrega](README.md) · [Índice](indice.md) · [Seguimiento](seguimiento.csv)

951 pasos. Cada ID aplica la [política de seguridad](../SECURITY.md) y requiere pruebas, commit propio y push verificado. P añade despliegue y verificación en el servidor una vez habilitado. F incluye prueba Flutter. R registra la evidencia correspondiente.


## Pasos 549–578

### SEC016 · Diseñar aislamiento de archivos y destinos externos

Paso 549 · Seguridad · M · R · seguridad · Depende de A007, A010, B013, G017, G018, G019, G020, G021, SEC015, UI008

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — El diseño impide servir ficheros sin validar y contactar destinos internos desde vistas previas.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### A091 · Definir GET /v1/buscar para buscar comunidades

Paso 550 · Contrato · XS · R · buscar · Depende de SEC016

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye consulta, nombre y un ejemplo con coincidencias públicas relevantes.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F105 · Definir POST /v1/privacidad para cambiar privacidad de comunidad

Paso 551 · Contrato · XS · R · privacidad · Depende de A007, A010, B013, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye modo, comunidad y un ejemplo con acceso público, privado o por aprobación.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F141 · Definir POST /v1/normas para publicar normas

Paso 552 · Contrato · XS · R · normas · Depende de A007, A010, F012, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye texto, versión y un ejemplo con normas vigentes con fecha.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A092 · Preparar consulta de buscar por consulta, nombre

Paso 553 · DB · S · P · buscar · Depende de A091

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — comunidad privada.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F106 · Definir persistencia de privacidad para modo, comunidad

Paso 554 · DB · S · P · privacidad · Depende de F105

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera modo, comunidad sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F142 · Definir persistencia de normas para texto, versión

Paso 555 · DB · S · P · normas · Depende de F141

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera texto, versión sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A093 · Comprobar el plan de lectura de buscar

Paso 556 · DB · S · P · buscar · Depende de A092

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para consulta, nombre.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F107 · Validar las condiciones para cambiar privacidad de comunidad

Paso 557 · Go · S · P · privacidad · Depende de F106

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «modo desconocido» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F143 · Validar las condiciones para publicar normas

Paso 558 · Go · S · P · normas · Depende de F142

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «revisión desactualizada» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A094 · Aplicar permisos a GET /v1/buscar

Paso 559 · Go · S · P · buscar · Depende de A093

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para buscar comunidades.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F108 · Implementar la operación de dominio para cambiar privacidad de comunidad

Paso 560 · Go · M · P · privacidad · Depende de F107

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene acceso público, privado o por aprobación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F144 · Implementar la operación de dominio para publicar normas

Paso 561 · Go · M · P · normas · Depende de F143

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene normas vigentes con fecha.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A095 · Conectar GET /v1/buscar al servicio Go

Paso 562 · Go · M · P · buscar · Depende de A094

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja coincidencias públicas relevantes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F109 · Proteger la escritura de privacidad ante reintentos

Paso 563 · Go · S · P · privacidad · Depende de F108

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre modo, comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F145 · Proteger la escritura de normas ante reintentos

Paso 564 · Go · S · P · normas · Depende de F144

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre texto, versión.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A096 · Probar GET /v1/buscar contra PostgreSQL

Paso 565 · Prueba · S · R · buscar · Depende de A095

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «comunidad privada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F110 · Aplicar permisos a POST /v1/privacidad

Paso 566 · Go · S · P · privacidad · Depende de F109

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para cambiar privacidad de comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F146 · Aplicar permisos a POST /v1/normas

Paso 567 · Go · S · P · normas · Depende de F145

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para publicar normas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A097 · Implementar cliente Dart de GET /v1/buscar

Paso 568 · Flutter · S · F · buscar · Depende de A096

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa consulta, nombre y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F111 · Conectar POST /v1/privacidad al servicio Go

Paso 569 · Go · M · P · privacidad · Depende de F110

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja acceso público, privado o por aprobación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F147 · Conectar POST /v1/normas al servicio Go

Paso 570 · Go · M · P · normas · Depende de F146

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja normas vigentes con fecha.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A098 · Construir la interfaz para buscar comunidades

Paso 571 · Flutter · M · F · buscar · Depende de A097

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica coincidencias públicas relevantes.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F112 · Probar POST /v1/privacidad contra PostgreSQL

Paso 572 · Prueba · S · R · privacidad · Depende de F111

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «modo desconocido» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F148 · Probar POST /v1/normas contra PostgreSQL

Paso 573 · Prueba · S · R · normas · Depende de F147

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «revisión desactualizada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A099 · Gestionar recuperación de red al buscar comunidades

Paso 574 · Flutter · S · F · buscar · Depende de A098

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de buscar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F113 · Implementar cliente Dart de POST /v1/privacidad

Paso 575 · Flutter · S · F · privacidad · Depende de F112

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa modo, comunidad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F149 · Implementar cliente Dart de POST /v1/normas

Paso 576 · Flutter · S · F · normas · Depende de F148

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa texto, versión y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A100 · Verificar en Android el flujo «Buscar comunidades»

Paso 577 · Integración · S · R · buscar · Depende de A099

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma coincidencias públicas relevantes. Se contrasta el caso «comunidad privada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F114 · Construir la interfaz para cambiar privacidad de comunidad

Paso 578 · Flutter · M · F · privacidad · Depende de F113

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica acceso público, privado o por aprobación.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 579–608

### F150 · Construir la interfaz para publicar normas

Paso 579 · Flutter · M · F · normas · Depende de F149

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica normas vigentes con fecha.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### G027 · Preparar almacenamiento local de medios

Paso 580 · Servidor · M · P · buscar · Depende de A100

Completa el recorrido de buscar comunidades. **Aceptación** — Cuotas por usuario y rutas opacas impiden sobrescritura y acceso cruzado.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### F115 · Gestionar recuperación de red al cambiar privacidad de comunidad

Paso 581 · Flutter · S · F · privacidad · Depende de F114

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de privacidad sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F151 · Gestionar recuperación de red al publicar normas

Paso 582 · Flutter · S · F · normas · Depende de F150

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de normas sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### G028 · Implementar subida con límites de tamaño y tipo real

Paso 583 · Servidor · M · P · buscar · Depende de G027

Completa el recorrido de buscar comunidades. **Aceptación** — Un fichero con extensión falsa se rechaza antes de guardarse.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### F116 · Verificar en Android el flujo «Cambiar privacidad de comunidad»

Paso 584 · Integración · S · R · privacidad · Depende de F115

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma acceso público, privado o por aprobación. Se contrasta el caso «modo desconocido».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### B059 · Definir POST /v1/solicitud para solicitar ingreso

Paso 585 · Contrato · XS · R · solicitud · Depende de A007, A010, F116, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye comunidad, presentación y un ejemplo con petición pendiente para líderes.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F152 · Verificar en Android el flujo «Publicar normas»

Paso 586 · Integración · S · R · normas · Depende de F151

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma normas vigentes con fecha. Se contrasta el caso «revisión desactualizada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F153 · Definir POST /v1/categorias para crear categoría de posts

Paso 587 · Contrato · XS · R · categorias · Depende de A007, A010, F012, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye nombre, orden y un ejemplo con categoría seleccionable en editor.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### G029 · Ampliar copias de seguridad a medios

Paso 588 · Servidor · M · P · buscar · Depende de G028

Completa el recorrido de buscar comunidades. **Aceptación** — Una restauración de muestra devuelve imágenes con checksum idéntico.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### A101 · Definir GET /v1/temas para consultar categorías globales

Paso 589 · Contrato · XS · R · temas · Depende de A007, A010, G017, G018, G019, G020, G021, G029, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye tema, idioma y un ejemplo con categorías navegables con recuento.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### B060 · Definir persistencia de solicitud para comunidad, presentación

Paso 590 · DB · S · P · solicitud · Depende de B059

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera comunidad, presentación sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F154 · Definir persistencia de categorias para nombre, orden

Paso 591 · DB · S · P · categorias · Depende de F153

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera nombre, orden sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A102 · Preparar consulta de temas por tema, idioma

Paso 592 · DB · S · P · temas · Depende de A101

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — categoría retirada.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### B061 · Validar las condiciones para solicitar ingreso

Paso 593 · Go · S · P · solicitud · Depende de B060

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «solicitud duplicada» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F155 · Validar las condiciones para crear categoría de posts

Paso 594 · Go · S · P · categorias · Depende de F154

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «nombre repetido» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A103 · Comprobar el plan de lectura de temas

Paso 595 · DB · S · P · temas · Depende de A102

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para tema, idioma.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### B062 · Implementar la operación de dominio para solicitar ingreso

Paso 596 · Go · M · P · solicitud · Depende de B061

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene petición pendiente para líderes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F156 · Implementar la operación de dominio para crear categoría de posts

Paso 597 · Go · M · P · categorias · Depende de F155

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene categoría seleccionable en editor.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A104 · Aplicar permisos a GET /v1/temas

Paso 598 · Go · S · P · temas · Depende de A103

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar categorías globales.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B063 · Proteger la escritura de solicitud ante reintentos

Paso 599 · Go · S · P · solicitud · Depende de B062

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre comunidad, presentación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F157 · Proteger la escritura de categorias ante reintentos

Paso 600 · Go · S · P · categorias · Depende de F156

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre nombre, orden.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A105 · Conectar GET /v1/temas al servicio Go

Paso 601 · Go · M · P · temas · Depende de A104

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja categorías navegables con recuento.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B064 · Aplicar permisos a POST /v1/solicitud

Paso 602 · Go · S · P · solicitud · Depende de B063

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para solicitar ingreso.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F158 · Aplicar permisos a POST /v1/categorias

Paso 603 · Go · S · P · categorias · Depende de F157

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para crear categoría de posts.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A106 · Probar GET /v1/temas contra PostgreSQL

Paso 604 · Prueba · S · R · temas · Depende de A105

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «categoría retirada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### B065 · Conectar POST /v1/solicitud al servicio Go

Paso 605 · Go · M · P · solicitud · Depende de B064

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja petición pendiente para líderes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F159 · Conectar POST /v1/categorias al servicio Go

Paso 606 · Go · M · P · categorias · Depende de F158

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja categoría seleccionable en editor.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A107 · Implementar cliente Dart de GET /v1/temas

Paso 607 · Flutter · S · F · temas · Depende de A106

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa tema, idioma y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B066 · Probar POST /v1/solicitud contra PostgreSQL

Paso 608 · Prueba · S · R · solicitud · Depende de B065

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «solicitud duplicada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.


## Pasos 609–638

### F160 · Probar POST /v1/categorias contra PostgreSQL

Paso 609 · Prueba · S · R · categorias · Depende de F159

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «nombre repetido» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A108 · Construir la interfaz para consultar categorías globales

Paso 610 · Flutter · M · F · temas · Depende de A107

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica categorías navegables con recuento.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B067 · Implementar cliente Dart de POST /v1/solicitud

Paso 611 · Flutter · S · F · solicitud · Depende de B066

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa comunidad, presentación y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F161 · Implementar cliente Dart de POST /v1/categorias

Paso 612 · Flutter · S · F · categorias · Depende de F160

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa nombre, orden y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A109 · Gestionar recuperación de red al consultar categorías globales

Paso 613 · Flutter · S · F · temas · Depende de A108

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de temas sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B068 · Construir la interfaz para solicitar ingreso

Paso 614 · Flutter · M · F · solicitud · Depende de B067

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica petición pendiente para líderes.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F162 · Construir la interfaz para crear categoría de posts

Paso 615 · Flutter · M · F · categorias · Depende de F161

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica categoría seleccionable en editor.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A110 · Verificar en Android el flujo «Consultar categorías globales»

Paso 616 · Integración · S · R · temas · Depende de A109

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma categorías navegables con recuento. Se contrasta el caso «categoría retirada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A111 · Definir POST /v1/intereses para guardar intereses iniciales

Paso 617 · Contrato · XS · R · intereses · Depende de A007, A010, A110, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye temas, cuenta y un ejemplo con selección recuperable al volver.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### B069 · Gestionar recuperación de red al solicitar ingreso

Paso 618 · Flutter · S · F · solicitud · Depende de B068

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de solicitud sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F163 · Gestionar recuperación de red al crear categoría de posts

Paso 619 · Flutter · S · F · categorias · Depende de F162

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de categorias sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A112 · Definir persistencia de intereses para temas, cuenta

Paso 620 · DB · S · P · intereses · Depende de A111

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera temas, cuenta sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### B070 · Verificar en Android el flujo «Solicitar ingreso»

Paso 621 · Integración · S · R · solicitud · Depende de B069

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma petición pendiente para líderes. Se contrasta el caso «solicitud duplicada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F117 · Definir POST /v1/aprobar para aprobar ingreso

Paso 622 · Contrato · XS · R · aprobar · Depende de A007, A010, B070, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye solicitud, líder y un ejemplo con nuevo miembro activo.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F164 · Verificar en Android el flujo «Crear categoría de posts»

Paso 623 · Integración · S · R · categorias · Depende de F163

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma categoría seleccionable en editor. Se contrasta el caso «nombre repetido».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F129 · Definir POST /v1/denegar para rechazar ingreso

Paso 624 · Contrato · XS · R · denegar · Depende de A007, A010, B070, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye solicitud, motivo y un ejemplo con solicitante avisado sin acceso.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A113 · Validar las condiciones para guardar intereses iniciales

Paso 625 · Go · S · P · intereses · Depende de A112

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «tema inexistente» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F118 · Definir persistencia de aprobar para solicitud, líder

Paso 626 · DB · S · P · aprobar · Depende de F117

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera solicitud, líder sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F130 · Definir persistencia de denegar para solicitud, motivo

Paso 627 · DB · S · P · denegar · Depende de F129

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera solicitud, motivo sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A114 · Implementar la operación de dominio para guardar intereses iniciales

Paso 628 · Go · M · P · intereses · Depende de A113

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene selección recuperable al volver.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F119 · Validar las condiciones para aprobar ingreso

Paso 629 · Go · S · P · aprobar · Depende de F118

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «petición cancelada» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F131 · Validar las condiciones para rechazar ingreso

Paso 630 · Go · S · P · denegar · Depende de F130

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «petición resuelta» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A115 · Proteger la escritura de intereses ante reintentos

Paso 631 · Go · S · P · intereses · Depende de A114

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre temas, cuenta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F120 · Implementar la operación de dominio para aprobar ingreso

Paso 632 · Go · M · P · aprobar · Depende de F119

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene nuevo miembro activo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F132 · Implementar la operación de dominio para rechazar ingreso

Paso 633 · Go · M · P · denegar · Depende de F131

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene solicitante avisado sin acceso.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A116 · Aplicar permisos a POST /v1/intereses

Paso 634 · Go · S · P · intereses · Depende de A115

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para guardar intereses iniciales.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F121 · Proteger la escritura de aprobar ante reintentos

Paso 635 · Go · S · P · aprobar · Depende de F120

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre solicitud, líder.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F133 · Proteger la escritura de denegar ante reintentos

Paso 636 · Go · S · P · denegar · Depende de F132

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre solicitud, motivo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A117 · Conectar POST /v1/intereses al servicio Go

Paso 637 · Go · M · P · intereses · Depende de A116

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja selección recuperable al volver.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F122 · Aplicar permisos a POST /v1/aprobar

Paso 638 · Go · S · P · aprobar · Depende de F121

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para aprobar ingreso.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 639–668

### F134 · Aplicar permisos a POST /v1/denegar

Paso 639 · Go · S · P · denegar · Depende de F133

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para rechazar ingreso.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A118 · Probar POST /v1/intereses contra PostgreSQL

Paso 640 · Prueba · S · R · intereses · Depende de A117

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «tema inexistente» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F123 · Conectar POST /v1/aprobar al servicio Go

Paso 641 · Go · M · P · aprobar · Depende de F122

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja nuevo miembro activo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F135 · Conectar POST /v1/denegar al servicio Go

Paso 642 · Go · M · P · denegar · Depende de F134

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja solicitante avisado sin acceso.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A119 · Implementar cliente Dart de POST /v1/intereses

Paso 643 · Flutter · S · F · intereses · Depende de A118

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa temas, cuenta y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F124 · Probar POST /v1/aprobar contra PostgreSQL

Paso 644 · Prueba · S · R · aprobar · Depende de F123

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «petición cancelada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F136 · Probar POST /v1/denegar contra PostgreSQL

Paso 645 · Prueba · S · R · denegar · Depende de F135

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «petición resuelta» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A120 · Construir la interfaz para guardar intereses iniciales

Paso 646 · Flutter · M · F · intereses · Depende de A119

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica selección recuperable al volver.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F125 · Implementar cliente Dart de POST /v1/aprobar

Paso 647 · Flutter · S · F · aprobar · Depende de F124

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa solicitud, líder y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F137 · Implementar cliente Dart de POST /v1/denegar

Paso 648 · Flutter · S · F · denegar · Depende de F136

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa solicitud, motivo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A121 · Gestionar recuperación de red al guardar intereses iniciales

Paso 649 · Flutter · S · F · intereses · Depende de A120

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de intereses sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F126 · Construir la interfaz para aprobar ingreso

Paso 650 · Flutter · M · F · aprobar · Depende de F125

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica nuevo miembro activo.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F138 · Construir la interfaz para rechazar ingreso

Paso 651 · Flutter · M · F · denegar · Depende de F137

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica solicitante avisado sin acceso.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A122 · Verificar en Android el flujo «Guardar intereses iniciales»

Paso 652 · Integración · S · R · intereses · Depende de A121

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma selección recuperable al volver. Se contrasta el caso «tema inexistente».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A123 · Definir GET /v1/explorar para leer comunidades por interés

Paso 653 · Contrato · XS · R · explorar · Depende de A007, A010, A122, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye tema, actividad y un ejemplo con sugerencias del tema seleccionado.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F127 · Gestionar recuperación de red al aprobar ingreso

Paso 654 · Flutter · S · F · aprobar · Depende de F126

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de aprobar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F139 · Gestionar recuperación de red al rechazar ingreso

Paso 655 · Flutter · S · F · denegar · Depende de F138

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de denegar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A124 · Preparar consulta de explorar por tema, actividad

Paso 656 · DB · S · P · explorar · Depende de A123

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — comunidad no publicada.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F128 · Verificar en Android el flujo «Aprobar ingreso»

Paso 657 · Integración · S · R · aprobar · Depende de F127

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma nuevo miembro activo. Se contrasta el caso «petición cancelada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A143 · Definir GET /v1/portada para leer carrusel editorial

Paso 658 · Contrato · XS · R · portada · Depende de A007, A010, G017, G018, G019, G020, G021, G029, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye posición, vigencia y un ejemplo con tarjetas en orden editorial.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F140 · Verificar en Android el flujo «Rechazar ingreso»

Paso 659 · Integración · S · R · denegar · Depende de F139

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma solicitante avisado sin acceso. Se contrasta el caso «petición resuelta».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A153 · Definir POST /v1/atajos para fijar acceso rápido

Paso 660 · Contrato · XS · R · atajos · Depende de A007, A010, A020, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye comunidad, posición y un ejemplo con acceso persistente en inicio.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A125 · Comprobar el plan de lectura de explorar

Paso 661 · DB · S · P · explorar · Depende de A124

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para tema, actividad.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A144 · Preparar consulta de portada por posición, vigencia

Paso 662 · DB · S · P · portada · Depende de A143

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — destacado caducado.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A154 · Definir persistencia de atajos para comunidad, posición

Paso 663 · DB · S · P · atajos · Depende de A153

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera comunidad, posición sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A126 · Aplicar permisos a GET /v1/explorar

Paso 664 · Go · S · P · explorar · Depende de A125

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer comunidades por interés.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A145 · Comprobar el plan de lectura de portada

Paso 665 · DB · S · P · portada · Depende de A144

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para posición, vigencia.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A155 · Validar las condiciones para fijar acceso rápido

Paso 666 · Go · S · P · atajos · Depende de A154

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «comunidad no unida» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A127 · Conectar GET /v1/explorar al servicio Go

Paso 667 · Go · M · P · explorar · Depende de A126

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja sugerencias del tema seleccionado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A146 · Aplicar permisos a GET /v1/portada

Paso 668 · Go · S · P · portada · Depende de A145

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer carrusel editorial.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 669–698

### A156 · Implementar la operación de dominio para fijar acceso rápido

Paso 669 · Go · M · P · atajos · Depende de A155

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene acceso persistente en inicio.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A128 · Probar GET /v1/explorar contra PostgreSQL

Paso 670 · Prueba · S · R · explorar · Depende de A127

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «comunidad no publicada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A147 · Conectar GET /v1/portada al servicio Go

Paso 671 · Go · M · P · portada · Depende de A146

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja tarjetas en orden editorial.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A157 · Proteger la escritura de atajos ante reintentos

Paso 672 · Go · S · P · atajos · Depende de A156

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre comunidad, posición.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A129 · Implementar cliente Dart de GET /v1/explorar

Paso 673 · Flutter · S · F · explorar · Depende de A128

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa tema, actividad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A148 · Probar GET /v1/portada contra PostgreSQL

Paso 674 · Prueba · S · R · portada · Depende de A147

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «destacado caducado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A158 · Aplicar permisos a POST /v1/atajos

Paso 675 · Go · S · P · atajos · Depende de A157

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para fijar acceso rápido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A130 · Construir la interfaz para leer comunidades por interés

Paso 676 · Flutter · M · F · explorar · Depende de A129

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica sugerencias del tema seleccionado.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A149 · Implementar cliente Dart de GET /v1/portada

Paso 677 · Flutter · S · F · portada · Depende de A148

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa posición, vigencia y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A159 · Conectar POST /v1/atajos al servicio Go

Paso 678 · Go · M · P · atajos · Depende de A158

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja acceso persistente en inicio.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A131 · Gestionar recuperación de red al leer comunidades por interés

Paso 679 · Flutter · S · F · explorar · Depende de A130

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de explorar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A150 · Construir la interfaz para leer carrusel editorial

Paso 680 · Flutter · M · F · portada · Depende de A149

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica tarjetas en orden editorial.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A160 · Probar POST /v1/atajos contra PostgreSQL

Paso 681 · Prueba · S · R · atajos · Depende de A159

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «comunidad no unida» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A132 · Verificar en Android el flujo «Leer comunidades por interés»

Paso 682 · Integración · S · R · explorar · Depende de A131

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma sugerencias del tema seleccionado. Se contrasta el caso «comunidad no publicada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A133 · Definir GET /v1/tendencia para consultar tendencias

Paso 683 · Contrato · XS · R · tendencia · Depende de A007, A010, A132, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye ventana, miembros activos y un ejemplo con ranking por usuarios únicos.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A151 · Gestionar recuperación de red al leer carrusel editorial

Paso 684 · Flutter · S · F · portada · Depende de A150

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de portada sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A161 · Implementar cliente Dart de POST /v1/atajos

Paso 685 · Flutter · S · F · atajos · Depende de A160

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa comunidad, posición y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A134 · Preparar consulta de tendencia por ventana, miembros activos

Paso 686 · DB · S · P · tendencia · Depende de A133

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — actividad fuera de ventana.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A152 · Verificar en Android el flujo «Leer carrusel editorial»

Paso 687 · Integración · S · R · portada · Depende de A151

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma tarjetas en orden editorial. Se contrasta el caso «destacado caducado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C096 · Definir POST /v1/clasificar para asignar categoría

Paso 688 · Contrato · XS · R · clasificar · Depende de A007, A010, F164, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye post, categoría y un ejemplo con post clasificado en su comunidad.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A162 · Construir la interfaz para fijar acceso rápido

Paso 689 · Flutter · M · F · atajos · Depende de A161

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica acceso persistente en inicio.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A135 · Comprobar el plan de lectura de tendencia

Paso 690 · DB · S · P · tendencia · Depende de A134

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para ventana, miembros activos.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C097 · Definir persistencia de clasificar para post, categoría

Paso 691 · DB · S · P · clasificar · Depende de C096

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera post, categoría sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A163 · Gestionar recuperación de red al fijar acceso rápido

Paso 692 · Flutter · S · F · atajos · Depende de A162

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de atajos sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A136 · Aplicar permisos a GET /v1/tendencia

Paso 693 · Go · S · P · tendencia · Depende de A135

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar tendencias.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C098 · Validar las condiciones para asignar categoría

Paso 694 · Go · S · P · clasificar · Depende de C097

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «categoría de otra comunidad» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A164 · Verificar en Android el flujo «Fijar acceso rápido»

Paso 695 · Integración · S · R · atajos · Depende de A163

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma acceso persistente en inicio. Se contrasta el caso «comunidad no unida».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A165 · Definir POST /v1/preferencias para guardar ajustes globales

Paso 696 · Contrato · XS · R · preferencias · Depende de A007, A010, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye idioma, tema y un ejemplo con preferencias restauradas al iniciar.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A137 · Conectar GET /v1/tendencia al servicio Go

Paso 697 · Go · M · P · tendencia · Depende de A136

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja ranking por usuarios únicos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C099 · Implementar la operación de dominio para asignar categoría

Paso 698 · Go · M · P · clasificar · Depende de C098

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene post clasificado en su comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 699–728

### A166 · Definir persistencia de preferencias para idioma, tema

Paso 699 · DB · S · P · preferencias · Depende de A165

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera idioma, tema sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A138 · Probar GET /v1/tendencia contra PostgreSQL

Paso 700 · Prueba · S · R · tendencia · Depende de A137

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «actividad fuera de ventana» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C100 · Proteger la escritura de clasificar ante reintentos

Paso 701 · Go · S · P · clasificar · Depende de C099

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre post, categoría.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A167 · Validar las condiciones para guardar ajustes globales

Paso 702 · Go · S · P · preferencias · Depende de A166

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «idioma no soportado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A139 · Implementar cliente Dart de GET /v1/tendencia

Paso 703 · Flutter · S · F · tendencia · Depende de A138

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa ventana, miembros activos y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C101 · Aplicar permisos a POST /v1/clasificar

Paso 704 · Go · S · P · clasificar · Depende de C100

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para asignar categoría.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A168 · Implementar la operación de dominio para guardar ajustes globales

Paso 705 · Go · M · P · preferencias · Depende de A167

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene preferencias restauradas al iniciar.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A140 · Construir la interfaz para consultar tendencias

Paso 706 · Flutter · M · F · tendencia · Depende de A139

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica ranking por usuarios únicos.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C102 · Conectar POST /v1/clasificar al servicio Go

Paso 707 · Go · M · P · clasificar · Depende de C101

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja post clasificado en su comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A169 · Proteger la escritura de preferencias ante reintentos

Paso 708 · Go · S · P · preferencias · Depende de A168

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre idioma, tema.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A141 · Gestionar recuperación de red al consultar tendencias

Paso 709 · Flutter · S · F · tendencia · Depende de A140

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de tendencia sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C103 · Probar POST /v1/clasificar contra PostgreSQL

Paso 710 · Prueba · S · R · clasificar · Depende de C102

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «categoría de otra comunidad» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A170 · Aplicar permisos a POST /v1/preferencias

Paso 711 · Go · S · P · preferencias · Depende de A169

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para guardar ajustes globales.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A142 · Verificar en Android el flujo «Consultar tendencias»

Paso 712 · Integración · S · R · tendencia · Depende de A141

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma ranking por usuarios únicos. Se contrasta el caso «actividad fuera de ventana».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A177 · Definir POST /v1/handle para reservar identificador global

Paso 713 · Contrato · XS · R · handle · Depende de A007, A010, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye handle, cuenta y un ejemplo con identificador único normalizado.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C104 · Implementar cliente Dart de POST /v1/clasificar

Paso 714 · Flutter · S · F · clasificar · Depende de C103

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa post, categoría y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A171 · Conectar POST /v1/preferencias al servicio Go

Paso 715 · Go · M · P · preferencias · Depende de A170

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja preferencias restauradas al iniciar.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A178 · Definir persistencia de handle para handle, cuenta

Paso 716 · DB · S · P · handle · Depende de A177

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera handle, cuenta sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C105 · Construir la interfaz para asignar categoría

Paso 717 · Flutter · M · F · clasificar · Depende de C104

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica post clasificado en su comunidad.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A172 · Probar POST /v1/preferencias contra PostgreSQL

Paso 718 · Prueba · S · R · preferencias · Depende de A171

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «idioma no soportado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A179 · Validar las condiciones para reservar identificador global

Paso 719 · Go · S · P · handle · Depende de A178

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «variante de mayúsculas ocupada» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C106 · Gestionar recuperación de red al asignar categoría

Paso 720 · Flutter · S · F · clasificar · Depende de C105

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de clasificar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A173 · Implementar cliente Dart de POST /v1/preferencias

Paso 721 · Flutter · S · F · preferencias · Depende de A172

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa idioma, tema y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A180 · Implementar la operación de dominio para reservar identificador global

Paso 722 · Go · M · P · handle · Depende de A179

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene identificador único normalizado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C107 · Verificar en Android el flujo «Asignar categoría»

Paso 723 · Integración · S · R · clasificar · Depende de C106

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma post clasificado en su comunidad. Se contrasta el caso «categoría de otra comunidad».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### B071 · Definir GET /v1/filtro para leer feed por categoría

Paso 724 · Contrato · XS · R · filtro · Depende de A007, A010, C107, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye categoría, fecha y un ejemplo con solo entradas de la categoría elegida.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A174 · Construir la interfaz para guardar ajustes globales

Paso 725 · Flutter · M · F · preferencias · Depende de A173

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica preferencias restauradas al iniciar.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A181 · Proteger la escritura de handle ante reintentos

Paso 726 · Go · S · P · handle · Depende de A180

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre handle, cuenta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B072 · Preparar consulta de filtro por categoría, fecha

Paso 727 · DB · S · P · filtro · Depende de B071

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — post de otra categoría.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A175 · Gestionar recuperación de red al guardar ajustes globales

Paso 728 · Flutter · S · F · preferencias · Depende de A174

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de preferencias sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 729–758

### A182 · Aplicar permisos a POST /v1/handle

Paso 729 · Go · S · P · handle · Depende de A181

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para reservar identificador global.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B073 · Comprobar el plan de lectura de filtro

Paso 730 · DB · S · P · filtro · Depende de B072

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para categoría, fecha.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A176 · Verificar en Android el flujo «Guardar ajustes globales»

Paso 731 · Integración · S · R · preferencias · Depende de A175

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma preferencias restauradas al iniciar. Se contrasta el caso «idioma no soportado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F165 · Definir POST /v1/destacar para destacar publicación

Paso 732 · Contrato · XS · R · destacar · Depende de A007, A010, F058, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye post, vencimiento y un ejemplo con entrada destacada con vigencia.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A183 · Conectar POST /v1/handle al servicio Go

Paso 733 · Go · M · P · handle · Depende de A182

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja identificador único normalizado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B074 · Aplicar permisos a GET /v1/filtro

Paso 734 · Go · S · P · filtro · Depende de B073

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer feed por categoría.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F166 · Definir persistencia de destacar para post, vencimiento

Paso 735 · DB · S · P · destacar · Depende de F165

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera post, vencimiento sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A184 · Probar POST /v1/handle contra PostgreSQL

Paso 736 · Prueba · S · R · handle · Depende de A183

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «variante de mayúsculas ocupada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### B075 · Conectar GET /v1/filtro al servicio Go

Paso 737 · Go · M · P · filtro · Depende de B074

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja solo entradas de la categoría elegida.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F167 · Validar las condiciones para destacar publicación

Paso 738 · Go · S · P · destacar · Depende de F166

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «post deshabilitado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A185 · Implementar cliente Dart de POST /v1/handle

Paso 739 · Flutter · S · F · handle · Depende de A184

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa handle, cuenta y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B076 · Probar GET /v1/filtro contra PostgreSQL

Paso 740 · Prueba · S · R · filtro · Depende de B075

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «post de otra categoría» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F168 · Implementar la operación de dominio para destacar publicación

Paso 741 · Go · M · P · destacar · Depende de F167

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene entrada destacada con vigencia.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A186 · Construir la interfaz para reservar identificador global

Paso 742 · Flutter · M · F · handle · Depende de A185

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica identificador único normalizado.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B077 · Implementar cliente Dart de GET /v1/filtro

Paso 743 · Flutter · S · F · filtro · Depende de B076

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa categoría, fecha y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F169 · Proteger la escritura de destacar ante reintentos

Paso 744 · Go · S · P · destacar · Depende de F168

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre post, vencimiento.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A187 · Gestionar recuperación de red al reservar identificador global

Paso 745 · Flutter · S · F · handle · Depende de A186

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de handle sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B078 · Construir la interfaz para leer feed por categoría

Paso 746 · Flutter · M · F · filtro · Depende de B077

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica solo entradas de la categoría elegida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F170 · Aplicar permisos a POST /v1/destacar

Paso 747 · Go · S · P · destacar · Depende de F169

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para destacar publicación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A188 · Verificar en Android el flujo «Reservar identificador global»

Paso 748 · Integración · S · R · handle · Depende de A187

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma identificador único normalizado. Se contrasta el caso «variante de mayúsculas ocupada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A189 · Definir POST /v1/descripcion para editar presentación global

Paso 749 · Contrato · XS · R · descripcion · Depende de A007, A010, A188, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye biografía, nombre y un ejemplo con presentación compartida entre comunidades.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### B079 · Gestionar recuperación de red al leer feed por categoría

Paso 750 · Flutter · S · F · filtro · Depende de B078

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de filtro sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F171 · Conectar POST /v1/destacar al servicio Go

Paso 751 · Go · M · P · destacar · Depende de F170

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja entrada destacada con vigencia.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A190 · Definir persistencia de descripcion para biografía, nombre

Paso 752 · DB · S · P · descripcion · Depende de A189

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera biografía, nombre sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### B080 · Verificar en Android el flujo «Leer feed por categoría»

Paso 753 · Integración · S · R · filtro · Depende de B079

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma solo entradas de la categoría elegida. Se contrasta el caso «post de otra categoría».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A233 · Definir POST /v1/invitacion para invitar a comunidad

Paso 754 · Contrato · XS · R · invitacion · Depende de A007, A010, D105, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye destinatario, vigencia y un ejemplo con invitación pendiente en bandeja.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F172 · Probar POST /v1/destacar contra PostgreSQL

Paso 755 · Prueba · S · R · destacar · Depende de F171

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «post deshabilitado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A191 · Validar las condiciones para editar presentación global

Paso 756 · Go · S · P · descripcion · Depende de A190

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «nombre vacío» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A234 · Definir persistencia de invitacion para destinatario, vigencia

Paso 757 · DB · S · P · invitacion · Depende de A233

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera destinatario, vigencia sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F173 · Implementar cliente Dart de POST /v1/destacar

Paso 758 · Flutter · S · F · destacar · Depende de F172

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa post, vencimiento y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 759–788

### A192 · Implementar la operación de dominio para editar presentación global

Paso 759 · Go · M · P · descripcion · Depende de A191

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene presentación compartida entre comunidades.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A235 · Validar las condiciones para invitar a comunidad

Paso 760 · Go · S · P · invitacion · Depende de A234

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «destinatario bloqueado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F174 · Construir la interfaz para destacar publicación

Paso 761 · Flutter · M · F · destacar · Depende de F173

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica entrada destacada con vigencia.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A193 · Proteger la escritura de descripcion ante reintentos

Paso 762 · Go · S · P · descripcion · Depende de A192

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre biografía, nombre.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A236 · Implementar la operación de dominio para invitar a comunidad

Paso 763 · Go · M · P · invitacion · Depende de A235

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene invitación pendiente en bandeja.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F175 · Gestionar recuperación de red al destacar publicación

Paso 764 · Flutter · S · F · destacar · Depende de F174

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de destacar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A194 · Aplicar permisos a POST /v1/descripcion

Paso 765 · Go · S · P · descripcion · Depende de A193

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para editar presentación global.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A237 · Proteger la escritura de invitacion ante reintentos

Paso 766 · Go · S · P · invitacion · Depende de A236

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre destinatario, vigencia.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F176 · Verificar en Android el flujo «Destacar publicación»

Paso 767 · Integración · S · R · destacar · Depende de F175

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma entrada destacada con vigencia. Se contrasta el caso «post deshabilitado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F177 · Definir POST /v1/quitar para quitar destacado

Paso 768 · Contrato · XS · R · quitar · Depende de A007, A010, F176, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye post, destacado y un ejemplo con post conservado en recientes.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A195 · Conectar POST /v1/descripcion al servicio Go

Paso 769 · Go · M · P · descripcion · Depende de A194

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja presentación compartida entre comunidades.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A238 · Aplicar permisos a POST /v1/invitacion

Paso 770 · Go · S · P · invitacion · Depende de A237

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para invitar a comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F178 · Definir persistencia de quitar para post, destacado

Paso 771 · DB · S · P · quitar · Depende de F177

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera post, destacado sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A196 · Probar POST /v1/descripcion contra PostgreSQL

Paso 772 · Prueba · S · R · descripcion · Depende de A195

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «nombre vacío» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A239 · Conectar POST /v1/invitacion al servicio Go

Paso 773 · Go · M · P · invitacion · Depende de A238

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja invitación pendiente en bandeja.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F179 · Validar las condiciones para quitar destacado

Paso 774 · Go · S · P · quitar · Depende de F178

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «destacado de otra comunidad» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A197 · Implementar cliente Dart de POST /v1/descripcion

Paso 775 · Flutter · S · F · descripcion · Depende de A196

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa biografía, nombre y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A240 · Probar POST /v1/invitacion contra PostgreSQL

Paso 776 · Prueba · S · R · invitacion · Depende de A239

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «destinatario bloqueado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F180 · Implementar la operación de dominio para quitar destacado

Paso 777 · Go · M · P · quitar · Depende de F179

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene post conservado en recientes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A198 · Construir la interfaz para editar presentación global

Paso 778 · Flutter · M · F · descripcion · Depende de A197

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica presentación compartida entre comunidades.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A241 · Implementar cliente Dart de POST /v1/invitacion

Paso 779 · Flutter · S · F · invitacion · Depende de A240

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa destinatario, vigencia y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F181 · Proteger la escritura de quitar ante reintentos

Paso 780 · Go · S · P · quitar · Depende de F180

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre post, destacado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A199 · Gestionar recuperación de red al editar presentación global

Paso 781 · Flutter · S · F · descripcion · Depende de A198

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de descripcion sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A242 · Construir la interfaz para invitar a comunidad

Paso 782 · Flutter · M · F · invitacion · Depende de A241

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica invitación pendiente en bandeja.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F182 · Aplicar permisos a POST /v1/quitar

Paso 783 · Go · S · P · quitar · Depende de F181

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para quitar destacado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A200 · Verificar en Android el flujo «Editar presentación global»

Paso 784 · Integración · S · R · descripcion · Depende de A199

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma presentación compartida entre comunidades. Se contrasta el caso «nombre vacío».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A201 · Definir POST /v1/avatar para cambiar avatar global

Paso 785 · Contrato · XS · R · avatar · Depende de A007, A010, A200, G017, G018, G019, G020, G021, G029, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye archivo, recorte y un ejemplo con miniatura visible en perfil.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A243 · Gestionar recuperación de red al invitar a comunidad

Paso 786 · Flutter · S · F · invitacion · Depende de A242

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de invitacion sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F183 · Conectar POST /v1/quitar al servicio Go

Paso 787 · Go · M · P · quitar · Depende de F182

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja post conservado en recientes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A202 · Definir persistencia de avatar para archivo, recorte

Paso 788 · DB · S · P · avatar · Depende de A201

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera archivo, recorte sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.


## Pasos 789–818

### A244 · Verificar en Android el flujo «Invitar a comunidad»

Paso 789 · Integración · S · R · invitacion · Depende de A243

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma invitación pendiente en bandeja. Se contrasta el caso «destinatario bloqueado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A245 · Definir POST /v1/aceptar para aceptar invitación

Paso 790 · Contrato · XS · R · aceptar · Depende de A007, A010, A244, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye token, cuenta y un ejemplo con alta única en comunidad de destino.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F184 · Probar POST /v1/quitar contra PostgreSQL

Paso 791 · Prueba · S · R · quitar · Depende de F183

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «destacado de otra comunidad» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A203 · Validar las condiciones para cambiar avatar global

Paso 792 · Go · S · P · avatar · Depende de A202

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «imagen de formato inválido» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A246 · Definir persistencia de aceptar para token, cuenta

Paso 793 · DB · S · P · aceptar · Depende de A245

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera token, cuenta sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F185 · Implementar cliente Dart de POST /v1/quitar

Paso 794 · Flutter · S · F · quitar · Depende de F184

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa post, destacado y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A204 · Implementar la operación de dominio para cambiar avatar global

Paso 795 · Go · M · P · avatar · Depende de A203

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene miniatura visible en perfil.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A247 · Validar las condiciones para aceptar invitación

Paso 796 · Go · S · P · aceptar · Depende de A246

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «token caducado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F186 · Construir la interfaz para quitar destacado

Paso 797 · Flutter · M · F · quitar · Depende de F185

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica post conservado en recientes.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A205 · Proteger la escritura de avatar ante reintentos

Paso 798 · Go · S · P · avatar · Depende de A204

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre archivo, recorte.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A248 · Implementar la operación de dominio para aceptar invitación

Paso 799 · Go · M · P · aceptar · Depende de A247

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene alta única en comunidad de destino.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F187 · Gestionar recuperación de red al quitar destacado

Paso 800 · Flutter · S · F · quitar · Depende de F186

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de quitar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A206 · Aplicar permisos a POST /v1/avatar

Paso 801 · Go · S · P · avatar · Depende de A205

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para cambiar avatar global.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A249 · Proteger la escritura de aceptar ante reintentos

Paso 802 · Go · S · P · aceptar · Depende de A248

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre token, cuenta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F188 · Verificar en Android el flujo «Quitar destacado»

Paso 803 · Integración · S · R · quitar · Depende de F187

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma post conservado en recientes. Se contrasta el caso «destacado de otra comunidad».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C108 · Definir POST /v1/likes para dar me gusta

Paso 804 · Contrato · XS · R · likes · Depende de A007, A010, C023, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye post, usuario y un ejemplo con reacción única y contador actualizado.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A207 · Conectar POST /v1/avatar al servicio Go

Paso 805 · Go · M · P · avatar · Depende de A206

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja miniatura visible en perfil.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A250 · Aplicar permisos a POST /v1/aceptar

Paso 806 · Go · S · P · aceptar · Depende de A249

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para aceptar invitación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C109 · Definir persistencia de likes para post, usuario

Paso 807 · DB · S · P · likes · Depende de C108

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera post, usuario sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A208 · Probar POST /v1/avatar contra PostgreSQL

Paso 808 · Prueba · S · R · avatar · Depende de A207

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «imagen de formato inválido» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A251 · Conectar POST /v1/aceptar al servicio Go

Paso 809 · Go · M · P · aceptar · Depende de A250

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja alta única en comunidad de destino.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C110 · Validar las condiciones para dar me gusta

Paso 810 · Go · S · P · likes · Depende de C109

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «post oculto» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A209 · Implementar cliente Dart de POST /v1/avatar

Paso 811 · Flutter · S · F · avatar · Depende de A208

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa archivo, recorte y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A252 · Probar POST /v1/aceptar contra PostgreSQL

Paso 812 · Prueba · S · R · aceptar · Depende de A251

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «token caducado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C111 · Implementar la operación de dominio para dar me gusta

Paso 813 · Go · M · P · likes · Depende de C110

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene reacción única y contador actualizado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A210 · Construir la interfaz para cambiar avatar global

Paso 814 · Flutter · M · F · avatar · Depende de A209

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica miniatura visible en perfil.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A253 · Implementar cliente Dart de POST /v1/aceptar

Paso 815 · Flutter · S · F · aceptar · Depende de A252

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa token, cuenta y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C112 · Proteger la escritura de likes ante reintentos

Paso 816 · Go · S · P · likes · Depende de C111

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre post, usuario.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A211 · Gestionar recuperación de red al cambiar avatar global

Paso 817 · Flutter · S · F · avatar · Depende de A210

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de avatar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A254 · Construir la interfaz para aceptar invitación

Paso 818 · Flutter · M · F · aceptar · Depende de A253

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica alta única en comunidad de destino.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 819–848

### C113 · Aplicar permisos a POST /v1/likes

Paso 819 · Go · S · P · likes · Depende de C112

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para dar me gusta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A212 · Verificar en Android el flujo «Cambiar avatar global»

Paso 820 · Integración · S · R · avatar · Depende de A211

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma miniatura visible en perfil. Se contrasta el caso «imagen de formato inválido».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F189 · Definir POST /v1/icono para configurar icono de comunidad

Paso 821 · Contrato · XS · R · icono · Depende de A007, A010, A212, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye imagen, recorte y un ejemplo con icono actualizado en inicio.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A255 · Gestionar recuperación de red al aceptar invitación

Paso 822 · Flutter · S · F · aceptar · Depende de A254

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de aceptar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C114 · Conectar POST /v1/likes al servicio Go

Paso 823 · Go · M · P · likes · Depende de C113

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja reacción única y contador actualizado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F190 · Definir persistencia de icono para imagen, recorte

Paso 824 · DB · S · P · icono · Depende de F189

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera imagen, recorte sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A256 · Verificar en Android el flujo «Aceptar invitación»

Paso 825 · Integración · S · R · aceptar · Depende de A255

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma alta única en comunidad de destino. Se contrasta el caso «token caducado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A213 · Definir GET /v1/global para leer perfil global

Paso 826 · Contrato · XS · R · global · Depende de A007, A010, A212, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye handle, comunidades visibles y un ejemplo con perfil con contador público correcto.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C115 · Probar POST /v1/likes contra PostgreSQL

Paso 827 · Prueba · S · R · likes · Depende de C114

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «post oculto» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F191 · Validar las condiciones para configurar icono de comunidad

Paso 828 · Go · S · P · icono · Depende de F190

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «archivo corrupto» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A214 · Preparar consulta de global por handle, comunidades visibles

Paso 829 · DB · S · P · global · Depende de A213

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — membresía privada.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C116 · Implementar cliente Dart de POST /v1/likes

Paso 830 · Flutter · S · F · likes · Depende de C115

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa post, usuario y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F192 · Implementar la operación de dominio para configurar icono de comunidad

Paso 831 · Go · M · P · icono · Depende de F191

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene icono actualizado en inicio.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A215 · Comprobar el plan de lectura de global

Paso 832 · DB · S · P · global · Depende de A214

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para handle, comunidades visibles.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C117 · Construir la interfaz para dar me gusta

Paso 833 · Flutter · M · F · likes · Depende de C116

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica reacción única y contador actualizado.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F193 · Proteger la escritura de icono ante reintentos

Paso 834 · Go · S · P · icono · Depende de F192

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre imagen, recorte.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A216 · Aplicar permisos a GET /v1/global

Paso 835 · Go · S · P · global · Depende de A215

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer perfil global.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C118 · Gestionar recuperación de red al dar me gusta

Paso 836 · Flutter · S · F · likes · Depende de C117

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de likes sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F194 · Aplicar permisos a POST /v1/icono

Paso 837 · Go · S · P · icono · Depende de F193

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para configurar icono de comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A217 · Conectar GET /v1/global al servicio Go

Paso 838 · Go · M · P · global · Depende de A216

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja perfil con contador público correcto.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C119 · Verificar en Android el flujo «Dar me gusta»

Paso 839 · Integración · S · R · likes · Depende de C118

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma reacción única y contador actualizado. Se contrasta el caso «post oculto».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C120 · Definir POST /v1/unlike para retirar me gusta

Paso 840 · Contrato · XS · R · unlike · Depende de A007, A010, C119, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye post, reacción y un ejemplo con contador reducido sin valores negativos.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F195 · Conectar POST /v1/icono al servicio Go

Paso 841 · Go · M · P · icono · Depende de F194

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja icono actualizado en inicio.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A218 · Probar GET /v1/global contra PostgreSQL

Paso 842 · Prueba · S · R · global · Depende de A217

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «membresía privada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C121 · Definir persistencia de unlike para post, reacción

Paso 843 · DB · S · P · unlike · Depende de C120

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera post, reacción sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F196 · Probar POST /v1/icono contra PostgreSQL

Paso 844 · Prueba · S · R · icono · Depende de F195

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «archivo corrupto» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A219 · Implementar cliente Dart de GET /v1/global

Paso 845 · Flutter · S · F · global · Depende de A218

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa handle, comunidades visibles y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C122 · Validar las condiciones para retirar me gusta

Paso 846 · Go · S · P · unlike · Depende de C121

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «reacción ajena» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F197 · Implementar cliente Dart de POST /v1/icono

Paso 847 · Flutter · S · F · icono · Depende de F196

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa imagen, recorte y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A220 · Construir la interfaz para leer perfil global

Paso 848 · Flutter · M · F · global · Depende de A219

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica perfil con contador público correcto.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 849–878

### C123 · Implementar la operación de dominio para retirar me gusta

Paso 849 · Go · M · P · unlike · Depende de C122

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene contador reducido sin valores negativos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F198 · Construir la interfaz para configurar icono de comunidad

Paso 850 · Flutter · M · F · icono · Depende de F197

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica icono actualizado en inicio.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A221 · Gestionar recuperación de red al leer perfil global

Paso 851 · Flutter · S · F · global · Depende de A220

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de global sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C124 · Proteger la escritura de unlike ante reintentos

Paso 852 · Go · S · P · unlike · Depende de C123

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre post, reacción.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F199 · Gestionar recuperación de red al configurar icono de comunidad

Paso 853 · Flutter · S · F · icono · Depende de F198

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de icono sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A222 · Verificar en Android el flujo «Leer perfil global»

Paso 854 · Integración · S · R · global · Depende de A221

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma perfil con contador público correcto. Se contrasta el caso «membresía privada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### A223 · Definir GET /v1/menciones para consultar menciones globales

Paso 855 · Contrato · XS · R · menciones · Depende de A007, A010, A222, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye origen, fecha y un ejemplo con enlace al contenido permitido.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C125 · Aplicar permisos a POST /v1/unlike

Paso 856 · Go · S · P · unlike · Depende de C124

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para retirar me gusta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F200 · Verificar en Android el flujo «Configurar icono de comunidad»

Paso 857 · Integración · S · R · icono · Depende de F199

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma icono actualizado en inicio. Se contrasta el caso «archivo corrupto».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F201 · Definir POST /v1/banner para cambiar banner del panel

Paso 858 · Contrato · XS · R · banner · Depende de A007, A010, F200, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye imagen, posición y un ejemplo con cabecera actualizada en panel izquierdo.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A224 · Preparar consulta de menciones por origen, fecha

Paso 859 · DB · S · P · menciones · Depende de A223

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — origen inaccesible.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C126 · Conectar POST /v1/unlike al servicio Go

Paso 860 · Go · M · P · unlike · Depende de C125

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja contador reducido sin valores negativos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F202 · Definir persistencia de banner para imagen, posición

Paso 861 · DB · S · P · banner · Depende de F201

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera imagen, posición sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A225 · Comprobar el plan de lectura de menciones

Paso 862 · DB · S · P · menciones · Depende de A224

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para origen, fecha.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C127 · Probar POST /v1/unlike contra PostgreSQL

Paso 863 · Prueba · S · R · unlike · Depende de C126

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «reacción ajena» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F203 · Validar las condiciones para cambiar banner del panel

Paso 864 · Go · S · P · banner · Depende de F202

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «imagen demasiado grande» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A226 · Aplicar permisos a GET /v1/menciones

Paso 865 · Go · S · P · menciones · Depende de A225

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar menciones globales.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C128 · Implementar cliente Dart de POST /v1/unlike

Paso 866 · Flutter · S · F · unlike · Depende de C127

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa post, reacción y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F204 · Implementar la operación de dominio para cambiar banner del panel

Paso 867 · Go · M · P · banner · Depende de F203

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene cabecera actualizada en panel izquierdo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A227 · Conectar GET /v1/menciones al servicio Go

Paso 868 · Go · M · P · menciones · Depende de A226

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja enlace al contenido permitido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C129 · Construir la interfaz para retirar me gusta

Paso 869 · Flutter · M · F · unlike · Depende de C128

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica contador reducido sin valores negativos.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F205 · Proteger la escritura de banner ante reintentos

Paso 870 · Go · S · P · banner · Depende de F204

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre imagen, posición.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A228 · Probar GET /v1/menciones contra PostgreSQL

Paso 871 · Prueba · S · R · menciones · Depende de A227

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «origen inaccesible» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C130 · Gestionar recuperación de red al retirar me gusta

Paso 872 · Flutter · S · F · unlike · Depende de C129

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de unlike sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F206 · Aplicar permisos a POST /v1/banner

Paso 873 · Go · S · P · banner · Depende de F205

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para cambiar banner del panel.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A229 · Implementar cliente Dart de GET /v1/menciones

Paso 874 · Flutter · S · F · menciones · Depende de A228

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa origen, fecha y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C131 · Verificar en Android el flujo «Retirar me gusta»

Paso 875 · Integración · S · R · unlike · Depende de C130

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma contador reducido sin valores negativos. Se contrasta el caso «reacción ajena».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F225 · Definir POST /v1/logo para guardar logo de comunidad

Paso 876 · Contrato · XS · R · logo · Depende de A007, A010, F200, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye logo, variante y un ejemplo con logo correcto en tema oscuro.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F207 · Conectar POST /v1/banner al servicio Go

Paso 877 · Go · M · P · banner · Depende de F206

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja cabecera actualizada en panel izquierdo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A230 · Construir la interfaz para consultar menciones globales

Paso 878 · Flutter · M · F · menciones · Depende de A229

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica enlace al contenido permitido.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 879–908

### F226 · Definir persistencia de logo para logo, variante

Paso 879 · DB · S · P · logo · Depende de F225

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera logo, variante sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F208 · Probar POST /v1/banner contra PostgreSQL

Paso 880 · Prueba · S · R · banner · Depende de F207

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «imagen demasiado grande» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A231 · Gestionar recuperación de red al consultar menciones globales

Paso 881 · Flutter · S · F · menciones · Depende de A230

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de menciones sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F227 · Validar las condiciones para guardar logo de comunidad

Paso 882 · Go · S · P · logo · Depende de F226

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «variante desconocida» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F209 · Implementar cliente Dart de POST /v1/banner

Paso 883 · Flutter · S · F · banner · Depende de F208

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa imagen, posición y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A232 · Verificar en Android el flujo «Consultar menciones globales»

Paso 884 · Integración · S · R · menciones · Depende de A231

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma enlace al contenido permitido. Se contrasta el caso «origen inaccesible».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### B102 · Definir GET /v1/destacados para consultar feed destacado

Paso 885 · Contrato · XS · R · destacados · Depende de A007, A010, F176, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye prioridad, fecha y un ejemplo con selección vigente por prioridad.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F228 · Implementar la operación de dominio para guardar logo de comunidad

Paso 886 · Go · M · P · logo · Depende de F227

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene logo correcto en tema oscuro.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F210 · Construir la interfaz para cambiar banner del panel

Paso 887 · Flutter · M · F · banner · Depende de F209

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica cabecera actualizada en panel izquierdo.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B103 · Preparar consulta de destacados por prioridad, fecha

Paso 888 · DB · S · P · destacados · Depende de B102

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — destacado vencido.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F229 · Proteger la escritura de logo ante reintentos

Paso 889 · Go · S · P · logo · Depende de F228

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre logo, variante.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F211 · Gestionar recuperación de red al cambiar banner del panel

Paso 890 · Flutter · S · F · banner · Depende de F210

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de banner sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B104 · Comprobar el plan de lectura de destacados

Paso 891 · DB · S · P · destacados · Depende de B103

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para prioridad, fecha.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F230 · Aplicar permisos a POST /v1/logo

Paso 892 · Go · S · P · logo · Depende de F229

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para guardar logo de comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F212 · Verificar en Android el flujo «Cambiar banner del panel»

Paso 893 · Integración · S · R · banner · Depende de F211

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma cabecera actualizada en panel izquierdo. Se contrasta el caso «imagen demasiado grande».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F213 · Definir POST /v1/color para configurar acento de comunidad

Paso 894 · Contrato · XS · R · color · Depende de A007, A010, F212, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye color, contraste y un ejemplo con tema local legible.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### B105 · Aplicar permisos a GET /v1/destacados

Paso 895 · Go · S · P · destacados · Depende de B104

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar feed destacado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F231 · Conectar POST /v1/logo al servicio Go

Paso 896 · Go · M · P · logo · Depende de F230

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja logo correcto en tema oscuro.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F214 · Definir persistencia de color para color, contraste

Paso 897 · DB · S · P · color · Depende de F213

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera color, contraste sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### B106 · Conectar GET /v1/destacados al servicio Go

Paso 898 · Go · M · P · destacados · Depende de B105

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja selección vigente por prioridad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F232 · Probar POST /v1/logo contra PostgreSQL

Paso 899 · Prueba · S · R · logo · Depende de F231

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «variante desconocida» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F215 · Validar las condiciones para configurar acento de comunidad

Paso 900 · Go · S · P · color · Depende de F214

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «contraste insuficiente» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B107 · Probar GET /v1/destacados contra PostgreSQL

Paso 901 · Prueba · S · R · destacados · Depende de B106

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «destacado vencido» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F233 · Implementar cliente Dart de POST /v1/logo

Paso 902 · Flutter · S · F · logo · Depende de F232

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa logo, variante y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F216 · Implementar la operación de dominio para configurar acento de comunidad

Paso 903 · Go · M · P · color · Depende de F215

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene tema local legible.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B108 · Implementar cliente Dart de GET /v1/destacados

Paso 904 · Flutter · S · F · destacados · Depende de B107

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa prioridad, fecha y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F234 · Construir la interfaz para guardar logo de comunidad

Paso 905 · Flutter · M · F · logo · Depende de F233

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica logo correcto en tema oscuro.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F217 · Proteger la escritura de color ante reintentos

Paso 906 · Go · S · P · color · Depende de F216

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre color, contraste.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B109 · Construir la interfaz para consultar feed destacado

Paso 907 · Flutter · M · F · destacados · Depende de B108

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica selección vigente por prioridad.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F235 · Gestionar recuperación de red al guardar logo de comunidad

Paso 908 · Flutter · S · F · logo · Depende de F234

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de logo sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 909–938

### F218 · Aplicar permisos a POST /v1/color

Paso 909 · Go · S · P · color · Depende de F217

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para configurar acento de comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B110 · Gestionar recuperación de red al consultar feed destacado

Paso 910 · Flutter · S · F · destacados · Depende de B109

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de destacados sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F236 · Verificar en Android el flujo «Guardar logo de comunidad»

Paso 911 · Integración · S · R · logo · Depende de F235

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma logo correcto en tema oscuro. Se contrasta el caso «variante desconocida».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F237 · Definir POST /v1/lanzamiento para configurar bienvenida

Paso 912 · Contrato · XS · R · lanzamiento · Depende de A007, A010, F236, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye imagen, saludo y un ejemplo con pantalla inicial personalizada.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F219 · Conectar POST /v1/color al servicio Go

Paso 913 · Go · M · P · color · Depende de F218

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja tema local legible.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B111 · Verificar en Android el flujo «Consultar feed destacado»

Paso 914 · Integración · S · R · destacados · Depende de B110

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma selección vigente por prioridad. Se contrasta el caso «destacado vencido».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C132 · Definir POST /v1/repost para compartir publicación

Paso 915 · Contrato · XS · R · repost · Depende de A007, A010, C023, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye origen, comentario y un ejemplo con referencia navegable al original.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F238 · Definir persistencia de lanzamiento para imagen, saludo

Paso 916 · DB · S · P · lanzamiento · Depende de F237

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera imagen, saludo sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F220 · Probar POST /v1/color contra PostgreSQL

Paso 917 · Prueba · S · R · color · Depende de F219

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «contraste insuficiente» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C133 · Definir persistencia de repost para origen, comentario

Paso 918 · DB · S · P · repost · Depende de C132

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera origen, comentario sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F239 · Validar las condiciones para configurar bienvenida

Paso 919 · Go · S · P · lanzamiento · Depende de F238

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «imagen no disponible» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F221 · Implementar cliente Dart de POST /v1/color

Paso 920 · Flutter · S · F · color · Depende de F220

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa color, contraste y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C134 · Validar las condiciones para compartir publicación

Paso 921 · Go · S · P · repost · Depende de C133

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «origen privado externo» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F240 · Implementar la operación de dominio para configurar bienvenida

Paso 922 · Go · M · P · lanzamiento · Depende de F239

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene pantalla inicial personalizada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F222 · Construir la interfaz para configurar acento de comunidad

Paso 923 · Flutter · M · F · color · Depende de F221

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica tema local legible.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C135 · Implementar la operación de dominio para compartir publicación

Paso 924 · Go · M · P · repost · Depende de C134

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene referencia navegable al original.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F241 · Proteger la escritura de lanzamiento ante reintentos

Paso 925 · Go · S · P · lanzamiento · Depende de F240

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre imagen, saludo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F223 · Gestionar recuperación de red al configurar acento de comunidad

Paso 926 · Flutter · S · F · color · Depende de F222

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de color sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C136 · Proteger la escritura de repost ante reintentos

Paso 927 · Go · S · P · repost · Depende de C135

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre origen, comentario.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F242 · Aplicar permisos a POST /v1/lanzamiento

Paso 928 · Go · S · P · lanzamiento · Depende de F241

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para configurar bienvenida.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F224 · Verificar en Android el flujo «Configurar acento de comunidad»

Paso 929 · Integración · S · R · color · Depende de F223

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma tema local legible. Se contrasta el caso «contraste insuficiente».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### B081 · Definir GET /v1/panel para leer menú lateral izquierdo

Paso 930 · Contrato · XS · R · panel · Depende de A007, A010, F012, F224, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye sección, rol y un ejemplo con navegación por rol con cabecera local.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C137 · Aplicar permisos a POST /v1/repost

Paso 931 · Go · S · P · repost · Depende de C136

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para compartir publicación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F243 · Conectar POST /v1/lanzamiento al servicio Go

Paso 932 · Go · M · P · lanzamiento · Depende de F242

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja pantalla inicial personalizada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B082 · Preparar consulta de panel por sección, rol

Paso 933 · DB · S · P · panel · Depende de B081

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — opción de staff sin permiso.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C138 · Conectar POST /v1/repost al servicio Go

Paso 934 · Go · M · P · repost · Depende de C137

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja referencia navegable al original.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F244 · Probar POST /v1/lanzamiento contra PostgreSQL

Paso 935 · Prueba · S · R · lanzamiento · Depende de F243

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «imagen no disponible» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### B083 · Comprobar el plan de lectura de panel

Paso 936 · DB · S · P · panel · Depende de B082

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para sección, rol.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C139 · Probar POST /v1/repost contra PostgreSQL

Paso 937 · Prueba · S · R · repost · Depende de C138

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «origen privado externo» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F245 · Implementar cliente Dart de POST /v1/lanzamiento

Paso 938 · Flutter · S · F · lanzamiento · Depende de F244

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa imagen, saludo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 939–968

### B084 · Aplicar permisos a GET /v1/panel

Paso 939 · Go · S · P · panel · Depende de B083

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer menú lateral izquierdo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C140 · Implementar cliente Dart de POST /v1/repost

Paso 940 · Flutter · S · F · repost · Depende de C139

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa origen, comentario y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F246 · Construir la interfaz para configurar bienvenida

Paso 941 · Flutter · M · F · lanzamiento · Depende de F245

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica pantalla inicial personalizada.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B085 · Conectar GET /v1/panel al servicio Go

Paso 942 · Go · M · P · panel · Depende de B084

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja navegación por rol con cabecera local.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C141 · Construir la interfaz para compartir publicación

Paso 943 · Flutter · M · F · repost · Depende de C140

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica referencia navegable al original.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F247 · Gestionar recuperación de red al configurar bienvenida

Paso 944 · Flutter · S · F · lanzamiento · Depende de F246

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de lanzamiento sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B086 · Probar GET /v1/panel contra PostgreSQL

Paso 945 · Prueba · S · R · panel · Depende de B085

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «opción de staff sin permiso» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C142 · Gestionar recuperación de red al compartir publicación

Paso 946 · Flutter · S · F · repost · Depende de C141

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de repost sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F248 · Verificar en Android el flujo «Configurar bienvenida»

Paso 947 · Integración · S · R · lanzamiento · Depende de F247

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma pantalla inicial personalizada. Se contrasta el caso «imagen no disponible».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### B112 · Definir POST /v1/fijar para fijar anuncio

Paso 948 · Contrato · XS · R · fijar · Depende de A007, A010, F152, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye post, posición y un ejemplo con anuncio encima del feed.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### B087 · Implementar cliente Dart de GET /v1/panel

Paso 949 · Flutter · S · F · panel · Depende de B086

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sección, rol y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C143 · Verificar en Android el flujo «Compartir publicación»

Paso 950 · Integración · S · R · repost · Depende de C142

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma referencia navegable al original. Se contrasta el caso «origen privado externo».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C144 · Definir POST /v1/bloques para guardar bloques enriquecidos

Paso 951 · Contrato · XS · R · bloques · Depende de A007, A010, C059, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye tipo, posición, contenido y un ejemplo con bloques ordenados al reabrir.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### B113 · Definir persistencia de fijar para post, posición

Paso 952 · DB · S · P · fijar · Depende de B112

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera post, posición sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### B088 · Construir la interfaz para leer menú lateral izquierdo

Paso 953 · Flutter · M · F · panel · Depende de B087

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica navegación por rol con cabecera local.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C145 · Definir persistencia de bloques para tipo, posición, contenido

Paso 954 · DB · S · P · bloques · Depende de C144

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera tipo, posición, contenido sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### B114 · Validar las condiciones para fijar anuncio

Paso 955 · Go · S · P · fijar · Depende de B113

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «posición fuera de límite» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B089 · Gestionar recuperación de red al leer menú lateral izquierdo

Paso 956 · Flutter · S · F · panel · Depende de B088

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de panel sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C146 · Validar las condiciones para guardar bloques enriquecidos

Paso 957 · Go · S · P · bloques · Depende de C145

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «tipo no admitido» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B115 · Implementar la operación de dominio para fijar anuncio

Paso 958 · Go · M · P · fijar · Depende de B114

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene anuncio encima del feed.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B090 · Verificar en Android el flujo «Leer menú lateral izquierdo»

Paso 959 · Integración · S · R · panel · Depende de B089

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma navegación por rol con cabecera local. Se contrasta el caso «opción de staff sin permiso».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C147 · Implementar la operación de dominio para guardar bloques enriquecidos

Paso 960 · Go · M · P · bloques · Depende de C146

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene bloques ordenados al reabrir.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B116 · Proteger la escritura de fijar ante reintentos

Paso 961 · Go · S · P · fijar · Depende de B115

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre post, posición.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B091 · Verificar accesibilidad de ambos paneles

Paso 962 · Integración · M · R · panel · Depende de B090

Completa el recorrido de leer menú lateral izquierdo. **Aceptación** — TalkBack anuncia secciones y el foco vuelve al control de apertura.

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### B092 · Definir GET /v1/activas para consultar chats activos

Paso 963 · Contrato · XS · R · activas · Depende de A007, A010, B091, D069, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye sala, última actividad y un ejemplo con panel derecho sin perder posición del feed.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C148 · Proteger la escritura de bloques ante reintentos

Paso 964 · Go · S · P · bloques · Depende de C147

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre tipo, posición, contenido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B117 · Aplicar permisos a POST /v1/fijar

Paso 965 · Go · S · P · fijar · Depende de B116

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para fijar anuncio.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B093 · Preparar consulta de activas por sala, última actividad

Paso 966 · DB · S · P · activas · Depende de B092

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — sala inaccesible.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C149 · Aplicar permisos a POST /v1/bloques

Paso 967 · Go · S · P · bloques · Depende de C148

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para guardar bloques enriquecidos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B118 · Conectar POST /v1/fijar al servicio Go

Paso 968 · Go · M · P · fijar · Depende de B117

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja anuncio encima del feed.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 969–998

### B094 · Comprobar el plan de lectura de activas

Paso 969 · DB · S · P · activas · Depende de B093

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para sala, última actividad.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C150 · Conectar POST /v1/bloques al servicio Go

Paso 970 · Go · M · P · bloques · Depende de C149

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja bloques ordenados al reabrir.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B119 · Probar POST /v1/fijar contra PostgreSQL

Paso 971 · Prueba · S · R · fijar · Depende de B118

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «posición fuera de límite» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### B095 · Aplicar permisos a GET /v1/activas

Paso 972 · Go · S · P · activas · Depende de B094

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar chats activos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C151 · Probar POST /v1/bloques contra PostgreSQL

Paso 973 · Prueba · S · R · bloques · Depende de C150

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «tipo no admitido» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### B120 · Implementar cliente Dart de POST /v1/fijar

Paso 974 · Flutter · S · F · fijar · Depende de B119

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa post, posición y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B096 · Conectar GET /v1/activas al servicio Go

Paso 975 · Go · M · P · activas · Depende de B095

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja panel derecho sin perder posición del feed.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C152 · Implementar cliente Dart de POST /v1/bloques

Paso 976 · Flutter · S · F · bloques · Depende de C151

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa tipo, posición, contenido y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B121 · Construir la interfaz para fijar anuncio

Paso 977 · Flutter · M · F · fijar · Depende de B120

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica anuncio encima del feed.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B097 · Probar GET /v1/activas contra PostgreSQL

Paso 978 · Prueba · S · R · activas · Depende de B096

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «sala inaccesible» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C153 · Construir la interfaz para guardar bloques enriquecidos

Paso 979 · Flutter · M · F · bloques · Depende de C152

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica bloques ordenados al reabrir.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B122 · Gestionar recuperación de red al fijar anuncio

Paso 980 · Flutter · S · F · fijar · Depende de B121

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de fijar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B098 · Implementar cliente Dart de GET /v1/activas

Paso 981 · Flutter · S · F · activas · Depende de B097

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sala, última actividad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C154 · Gestionar recuperación de red al guardar bloques enriquecidos

Paso 982 · Flutter · S · F · bloques · Depende de C153

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de bloques sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B123 · Verificar en Android el flujo «Fijar anuncio»

Paso 983 · Integración · S · R · fijar · Depende de B122

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma anuncio encima del feed. Se contrasta el caso «posición fuera de límite».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E035 · Definir POST /v1/seguir para seguir miembro

Paso 984 · Contrato · XS · R · seguir · Depende de A007, A010, D105, E034, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye perfil, seguidor y un ejemplo con relación local visible.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### B099 · Construir la interfaz para consultar chats activos

Paso 985 · Flutter · M · F · activas · Depende de B098

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica panel derecho sin perder posición del feed.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C155 · Verificar en Android el flujo «Guardar bloques enriquecidos»

Paso 986 · Integración · S · R · bloques · Depende de C154

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma bloques ordenados al reabrir. Se contrasta el caso «tipo no admitido».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E036 · Definir persistencia de seguir para perfil, seguidor

Paso 987 · DB · S · P · seguir · Depende de E035

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera perfil, seguidor sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### B100 · Gestionar recuperación de red al consultar chats activos

Paso 988 · Flutter · S · F · activas · Depende de B099

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de activas sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C156 · Previsualizar borrador con el lector Flutter

Paso 989 · Flutter · M · F · bloques · Depende de C155

Completa el recorrido de guardar bloques enriquecidos. **Aceptación** — El mismo árbol de bloques se muestra antes y después de publicar.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E037 · Validar las condiciones para seguir miembro

Paso 990 · Go · S · P · seguir · Depende de E036

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «perfil bloqueado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B101 · Verificar en Android el flujo «Consultar chats activos»

Paso 991 · Integración · S · R · activas · Depende de B100

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma panel derecho sin perder posición del feed. Se contrasta el caso «sala inaccesible».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C206 · Definir POST /v1/enlace para publicar enlace

Paso 992 · Contrato · XS · R · enlace · Depende de A007, A010, C013, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye URL, título y un ejemplo con tarjeta con dominio y título.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C157 · Migrar borradores de texto a bloques

Paso 993 · Flutter · M · F · bloques · Depende de C156

Completa el recorrido de guardar bloques enriquecidos. **Aceptación** — Abrir un borrador antiguo conserva texto y saltos de línea.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C158 · Definir POST /v1/fotos para insertar imagen en texto

Paso 994 · Contrato · XS · R · fotos · Depende de A007, A010, A212, C157, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye archivo, índice y un ejemplo con imagen intercalada en el bloque elegido.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E038 · Implementar la operación de dominio para seguir miembro

Paso 995 · Go · M · P · seguir · Depende de E037

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene relación local visible.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C207 · Definir persistencia de enlace para URL, título

Paso 996 · DB · S · P · enlace · Depende de C206

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera URL, título sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C159 · Definir persistencia de fotos para archivo, índice

Paso 997 · DB · S · P · fotos · Depende de C158

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera archivo, índice sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E039 · Proteger la escritura de seguir ante reintentos

Paso 998 · Go · S · P · seguir · Depende de E038

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre perfil, seguidor.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 999–1028

### C208 · Validar las condiciones para publicar enlace

Paso 999 · Go · S · P · enlace · Depende de C207

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «esquema peligroso» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C160 · Validar las condiciones para insertar imagen en texto

Paso 1000 · Go · S · P · fotos · Depende de C159

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «índice inválido» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E040 · Aplicar permisos a POST /v1/seguir

Paso 1001 · Go · S · P · seguir · Depende de E039

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para seguir miembro.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C209 · Implementar la operación de dominio para publicar enlace

Paso 1002 · Go · M · P · enlace · Depende de C208

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene tarjeta con dominio y título.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C161 · Implementar la operación de dominio para insertar imagen en texto

Paso 1003 · Go · M · P · fotos · Depende de C160

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene imagen intercalada en el bloque elegido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E041 · Conectar POST /v1/seguir al servicio Go

Paso 1004 · Go · M · P · seguir · Depende de E040

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja relación local visible.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C210 · Proteger la escritura de enlace ante reintentos

Paso 1005 · Go · S · P · enlace · Depende de C209

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre URL, título.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C162 · Proteger la escritura de fotos ante reintentos

Paso 1006 · Go · S · P · fotos · Depende de C161

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre archivo, índice.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E042 · Probar POST /v1/seguir contra PostgreSQL

Paso 1007 · Prueba · S · R · seguir · Depende de E041

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «perfil bloqueado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C211 · Aplicar permisos a POST /v1/enlace

Paso 1008 · Go · S · P · enlace · Depende de C210

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para publicar enlace.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C163 · Aplicar permisos a POST /v1/fotos

Paso 1009 · Go · S · P · fotos · Depende de C162

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para insertar imagen en texto.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E043 · Implementar cliente Dart de POST /v1/seguir

Paso 1010 · Flutter · S · F · seguir · Depende de E042

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa perfil, seguidor y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C212 · Conectar POST /v1/enlace al servicio Go

Paso 1011 · Go · M · P · enlace · Depende de C211

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja tarjeta con dominio y título.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C164 · Conectar POST /v1/fotos al servicio Go

Paso 1012 · Go · M · P · fotos · Depende de C163

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja imagen intercalada en el bloque elegido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E044 · Construir la interfaz para seguir miembro

Paso 1013 · Flutter · M · F · seguir · Depende de E043

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica relación local visible.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C213 · Probar POST /v1/enlace contra PostgreSQL

Paso 1014 · Prueba · S · R · enlace · Depende de C212

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «esquema peligroso» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C165 · Probar POST /v1/fotos contra PostgreSQL

Paso 1015 · Prueba · S · R · fotos · Depende de C164

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «índice inválido» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E045 · Gestionar recuperación de red al seguir miembro

Paso 1016 · Flutter · S · F · seguir · Depende de E044

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de seguir sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C214 · Implementar cliente Dart de POST /v1/enlace

Paso 1017 · Flutter · S · F · enlace · Depende de C213

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa URL, título y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C166 · Implementar cliente Dart de POST /v1/fotos

Paso 1018 · Flutter · S · F · fotos · Depende de C165

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa archivo, índice y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E046 · Verificar en Android el flujo «Seguir miembro»

Paso 1019 · Integración · S · R · seguir · Depende de E045

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma relación local visible. Se contrasta el caso «perfil bloqueado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E047 · Definir POST /v1/dejar para dejar de seguir

Paso 1020 · Contrato · XS · R · dejar · Depende de A007, A010, E046, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye relación, perfil y un ejemplo con perfil fuera de seguidos.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C215 · Construir la interfaz para publicar enlace

Paso 1021 · Flutter · M · F · enlace · Depende de C214

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica tarjeta con dominio y título.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C167 · Construir la interfaz para insertar imagen en texto

Paso 1022 · Flutter · M · F · fotos · Depende de C166

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica imagen intercalada en el bloque elegido.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E048 · Definir persistencia de dejar para relación, perfil

Paso 1023 · DB · S · P · dejar · Depende de E047

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera relación, perfil sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C216 · Gestionar recuperación de red al publicar enlace

Paso 1024 · Flutter · S · F · enlace · Depende de C215

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de enlace sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C168 · Gestionar recuperación de red al insertar imagen en texto

Paso 1025 · Flutter · S · F · fotos · Depende de C167

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de fotos sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E049 · Validar las condiciones para dejar de seguir

Paso 1026 · Go · S · P · dejar · Depende de E048

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «relación de otro usuario» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C217 · Verificar en Android el flujo «Publicar enlace»

Paso 1027 · Integración · S · R · enlace · Depende de C216

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma tarjeta con dominio y título. Se contrasta el caso «esquema peligroso».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E059 · Definir GET /v1/seguidores para consultar seguidores

Paso 1028 · Contrato · XS · R · seguidores · Depende de A007, A010, E046, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye perfil, fecha y un ejemplo con seguidores locales ordenados.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.


## Pasos 1029–1058

### C169 · Verificar en Android el flujo «Insertar imagen en texto»

Paso 1029 · Integración · S · R · fotos · Depende de C168

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma imagen intercalada en el bloque elegido. Se contrasta el caso «índice inválido».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C170 · Definir POST /v1/fondos para personalizar fondo de post

Paso 1030 · Contrato · XS · R · fondos · Depende de A007, A010, C169, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye color, imagen y un ejemplo con fondo legible en lector.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E050 · Implementar la operación de dominio para dejar de seguir

Paso 1031 · Go · M · P · dejar · Depende de E049

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene perfil fuera de seguidos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E060 · Preparar consulta de seguidores por perfil, fecha

Paso 1032 · DB · S · P · seguidores · Depende de E059

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — seguidor bloqueado.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C171 · Definir persistencia de fondos para color, imagen

Paso 1033 · DB · S · P · fondos · Depende de C170

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera color, imagen sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E051 · Proteger la escritura de dejar ante reintentos

Paso 1034 · Go · S · P · dejar · Depende de E050

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre relación, perfil.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E061 · Comprobar el plan de lectura de seguidores

Paso 1035 · DB · S · P · seguidores · Depende de E060

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para perfil, fecha.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C172 · Validar las condiciones para personalizar fondo de post

Paso 1036 · Go · S · P · fondos · Depende de C171

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «imagen ajena sin permiso» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E052 · Aplicar permisos a POST /v1/dejar

Paso 1037 · Go · S · P · dejar · Depende de E051

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para dejar de seguir.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E062 · Aplicar permisos a GET /v1/seguidores

Paso 1038 · Go · S · P · seguidores · Depende de E061

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar seguidores.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C173 · Implementar la operación de dominio para personalizar fondo de post

Paso 1039 · Go · M · P · fondos · Depende de C172

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene fondo legible en lector.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E053 · Conectar POST /v1/dejar al servicio Go

Paso 1040 · Go · M · P · dejar · Depende de E052

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja perfil fuera de seguidos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E063 · Conectar GET /v1/seguidores al servicio Go

Paso 1041 · Go · M · P · seguidores · Depende de E062

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja seguidores locales ordenados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C174 · Proteger la escritura de fondos ante reintentos

Paso 1042 · Go · S · P · fondos · Depende de C173

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre color, imagen.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E054 · Probar POST /v1/dejar contra PostgreSQL

Paso 1043 · Prueba · S · R · dejar · Depende de E053

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «relación de otro usuario» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E064 · Probar GET /v1/seguidores contra PostgreSQL

Paso 1044 · Prueba · S · R · seguidores · Depende de E063

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «seguidor bloqueado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C175 · Aplicar permisos a POST /v1/fondos

Paso 1045 · Go · S · P · fondos · Depende de C174

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para personalizar fondo de post.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E055 · Implementar cliente Dart de POST /v1/dejar

Paso 1046 · Flutter · S · F · dejar · Depende de E054

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa relación, perfil y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E065 · Implementar cliente Dart de GET /v1/seguidores

Paso 1047 · Flutter · S · F · seguidores · Depende de E064

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa perfil, fecha y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C176 · Conectar POST /v1/fondos al servicio Go

Paso 1048 · Go · M · P · fondos · Depende de C175

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja fondo legible en lector.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E056 · Construir la interfaz para dejar de seguir

Paso 1049 · Flutter · M · F · dejar · Depende de E055

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica perfil fuera de seguidos.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E066 · Construir la interfaz para consultar seguidores

Paso 1050 · Flutter · M · F · seguidores · Depende de E065

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica seguidores locales ordenados.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C177 · Probar POST /v1/fondos contra PostgreSQL

Paso 1051 · Prueba · S · R · fondos · Depende de C176

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «imagen ajena sin permiso» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E057 · Gestionar recuperación de red al dejar de seguir

Paso 1052 · Flutter · S · F · dejar · Depende de E056

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de dejar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E067 · Gestionar recuperación de red al consultar seguidores

Paso 1053 · Flutter · S · F · seguidores · Depende de E066

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de seguidores sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C178 · Implementar cliente Dart de POST /v1/fondos

Paso 1054 · Flutter · S · F · fondos · Depende de C177

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa color, imagen y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E058 · Verificar en Android el flujo «Dejar de seguir»

Paso 1055 · Integración · S · R · dejar · Depende de E057

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma perfil fuera de seguidos. Se contrasta el caso «relación de otro usuario».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C182 · Definir POST /v1/cabecera para guardar cabecera y pie

Paso 1056 · Contrato · XS · R · cabecera · Depende de A007, A010, C157, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye cabecera, pie y un ejemplo con adornos en los extremos del texto.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E068 · Verificar en Android el flujo «Consultar seguidores»

Paso 1057 · Integración · S · R · seguidores · Depende de E067

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma seguidores locales ordenados. Se contrasta el caso «seguidor bloqueado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E069 · Definir GET /v1/seguidos para consultar perfiles seguidos

Paso 1058 · Contrato · XS · R · seguidos · Depende de A007, A010, E046, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye perfil, alias y un ejemplo con seguidos activos de la comunidad.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.


## Pasos 1059–1088

### C179 · Construir la interfaz para personalizar fondo de post

Paso 1059 · Flutter · M · F · fondos · Depende de C178

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica fondo legible en lector.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C183 · Definir persistencia de cabecera para cabecera, pie

Paso 1060 · DB · S · P · cabecera · Depende de C182

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera cabecera, pie sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E070 · Preparar consulta de seguidos por perfil, alias

Paso 1061 · DB · S · P · seguidos · Depende de E069

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — cuenta eliminada.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C180 · Gestionar recuperación de red al personalizar fondo de post

Paso 1062 · Flutter · S · F · fondos · Depende de C179

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de fondos sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C184 · Validar las condiciones para guardar cabecera y pie

Paso 1063 · Go · S · P · cabecera · Depende de C183

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «bloque de pie duplicado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E071 · Comprobar el plan de lectura de seguidos

Paso 1064 · DB · S · P · seguidos · Depende de E070

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para perfil, alias.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C181 · Verificar en Android el flujo «Personalizar fondo de post»

Paso 1065 · Integración · S · R · fondos · Depende de C180

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma fondo legible en lector. Se contrasta el caso «imagen ajena sin permiso».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C194 · Definir POST /v1/galeria para publicar galería

Paso 1066 · Contrato · XS · R · galeria · Depende de A007, A010, C169, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye imágenes, orden y un ejemplo con post de imágenes en orden elegido.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C185 · Implementar la operación de dominio para guardar cabecera y pie

Paso 1067 · Go · M · P · cabecera · Depende de C184

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene adornos en los extremos del texto.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E072 · Aplicar permisos a GET /v1/seguidos

Paso 1068 · Go · S · P · seguidos · Depende de E071

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar perfiles seguidos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C195 · Definir persistencia de galeria para imágenes, orden

Paso 1069 · DB · S · P · galeria · Depende de C194

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera imágenes, orden sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C186 · Proteger la escritura de cabecera ante reintentos

Paso 1070 · Go · S · P · cabecera · Depende de C185

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre cabecera, pie.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E073 · Conectar GET /v1/seguidos al servicio Go

Paso 1071 · Go · M · P · seguidos · Depende de E072

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja seguidos activos de la comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C196 · Validar las condiciones para publicar galería

Paso 1072 · Go · S · P · galeria · Depende de C195

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «galería vacía» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C187 · Aplicar permisos a POST /v1/cabecera

Paso 1073 · Go · S · P · cabecera · Depende de C186

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para guardar cabecera y pie.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E074 · Probar GET /v1/seguidos contra PostgreSQL

Paso 1074 · Prueba · S · R · seguidos · Depende de E073

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «cuenta eliminada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C197 · Implementar la operación de dominio para publicar galería

Paso 1075 · Go · M · P · galeria · Depende de C196

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene post de imágenes en orden elegido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C188 · Conectar POST /v1/cabecera al servicio Go

Paso 1076 · Go · M · P · cabecera · Depende de C187

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja adornos en los extremos del texto.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E075 · Implementar cliente Dart de GET /v1/seguidos

Paso 1077 · Flutter · S · F · seguidos · Depende de E074

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa perfil, alias y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C198 · Proteger la escritura de galeria ante reintentos

Paso 1078 · Go · S · P · galeria · Depende de C197

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre imágenes, orden.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C189 · Probar POST /v1/cabecera contra PostgreSQL

Paso 1079 · Prueba · S · R · cabecera · Depende de C188

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «bloque de pie duplicado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E076 · Construir la interfaz para consultar perfiles seguidos

Paso 1080 · Flutter · M · F · seguidos · Depende de E075

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica seguidos activos de la comunidad.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C199 · Aplicar permisos a POST /v1/galeria

Paso 1081 · Go · S · P · galeria · Depende de C198

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para publicar galería.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C190 · Implementar cliente Dart de POST /v1/cabecera

Paso 1082 · Flutter · S · F · cabecera · Depende de C189

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa cabecera, pie y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E077 · Gestionar recuperación de red al consultar perfiles seguidos

Paso 1083 · Flutter · S · F · seguidos · Depende de E076

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de seguidos sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C200 · Conectar POST /v1/galeria al servicio Go

Paso 1084 · Go · M · P · galeria · Depende de C199

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja post de imágenes en orden elegido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C191 · Construir la interfaz para guardar cabecera y pie

Paso 1085 · Flutter · M · F · cabecera · Depende de C190

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica adornos en los extremos del texto.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E078 · Verificar en Android el flujo «Consultar perfiles seguidos»

Paso 1086 · Integración · S · R · seguidos · Depende de E077

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma seguidos activos de la comunidad. Se contrasta el caso «cuenta eliminada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### B124 · Definir GET /v1/siguiendo para leer feed de seguidos

Paso 1087 · Contrato · XS · R · siguiendo · Depende de A007, A010, E078, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye autor, fecha y un ejemplo con posts recientes de seguidos.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C201 · Probar POST /v1/galeria contra PostgreSQL

Paso 1088 · Prueba · S · R · galeria · Depende de C200

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «galería vacía» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.


## Pasos 1089–1118

### C192 · Gestionar recuperación de red al guardar cabecera y pie

Paso 1089 · Flutter · S · F · cabecera · Depende de C191

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de cabecera sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B125 · Preparar consulta de siguiendo por autor, fecha

Paso 1090 · DB · S · P · siguiendo · Depende de B124

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — autor no seguido.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C202 · Implementar cliente Dart de POST /v1/galeria

Paso 1091 · Flutter · S · F · galeria · Depende de C201

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa imágenes, orden y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C193 · Verificar en Android el flujo «Guardar cabecera y pie»

Paso 1092 · Integración · S · R · cabecera · Depende de C192

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma adornos en los extremos del texto. Se contrasta el caso «bloque de pie duplicado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E079 · Definir POST /v1/muro para escribir en muro

Paso 1093 · Contrato · XS · R · muro · Depende de A007, A010, E034, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye perfil, texto y un ejemplo con comentario en muro del destinatario.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### B126 · Comprobar el plan de lectura de siguiendo

Paso 1094 · DB · S · P · siguiendo · Depende de B125

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para autor, fecha.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C203 · Construir la interfaz para publicar galería

Paso 1095 · Flutter · M · F · galeria · Depende de C202

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica post de imágenes en orden elegido.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E080 · Definir persistencia de muro para perfil, texto

Paso 1096 · DB · S · P · muro · Depende de E079

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera perfil, texto sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### B127 · Aplicar permisos a GET /v1/siguiendo

Paso 1097 · Go · S · P · siguiendo · Depende de B126

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer feed de seguidos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C204 · Gestionar recuperación de red al publicar galería

Paso 1098 · Flutter · S · F · galeria · Depende de C203

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de galeria sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E081 · Validar las condiciones para escribir en muro

Paso 1099 · Go · S · P · muro · Depende de E080

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «muro cerrado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B128 · Conectar GET /v1/siguiendo al servicio Go

Paso 1100 · Go · M · P · siguiendo · Depende de B127

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja posts recientes de seguidos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C205 · Verificar en Android el flujo «Publicar galería»

Paso 1101 · Integración · S · R · galeria · Depende de C204

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma post de imágenes en orden elegido. Se contrasta el caso «galería vacía».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C218 · Definir POST /v1/video para adjuntar vídeo externo

Paso 1102 · Contrato · XS · R · video · Depende de A007, A010, C217, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye proveedor, identificador y un ejemplo con vídeo accesible desde la vista previa.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E082 · Implementar la operación de dominio para escribir en muro

Paso 1103 · Go · M · P · muro · Depende de E081

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene comentario en muro del destinatario.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B129 · Probar GET /v1/siguiendo contra PostgreSQL

Paso 1104 · Prueba · S · R · siguiendo · Depende de B128

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «autor no seguido» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C219 · Definir persistencia de video para proveedor, identificador

Paso 1105 · DB · S · P · video · Depende de C218

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera proveedor, identificador sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E083 · Proteger la escritura de muro ante reintentos

Paso 1106 · Go · S · P · muro · Depende de E082

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre perfil, texto.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B130 · Implementar cliente Dart de GET /v1/siguiendo

Paso 1107 · Flutter · S · F · siguiendo · Depende de B129

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa autor, fecha y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C220 · Validar las condiciones para adjuntar vídeo externo

Paso 1108 · Go · S · P · video · Depende de C219

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «proveedor no admitido» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E084 · Aplicar permisos a POST /v1/muro

Paso 1109 · Go · S · P · muro · Depende de E083

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para escribir en muro.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B131 · Construir la interfaz para leer feed de seguidos

Paso 1110 · Flutter · M · F · siguiendo · Depende de B130

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica posts recientes de seguidos.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C221 · Implementar la operación de dominio para adjuntar vídeo externo

Paso 1111 · Go · M · P · video · Depende de C220

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene vídeo accesible desde la vista previa.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E085 · Conectar POST /v1/muro al servicio Go

Paso 1112 · Go · M · P · muro · Depende de E084

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja comentario en muro del destinatario.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B132 · Gestionar recuperación de red al leer feed de seguidos

Paso 1113 · Flutter · S · F · siguiendo · Depende de B131

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de siguiendo sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C222 · Proteger la escritura de video ante reintentos

Paso 1114 · Go · S · P · video · Depende de C221

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre proveedor, identificador.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E086 · Probar POST /v1/muro contra PostgreSQL

Paso 1115 · Prueba · S · R · muro · Depende de E085

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «muro cerrado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### B133 · Verificar en Android el flujo «Leer feed de seguidos»

Paso 1116 · Integración · S · R · siguiendo · Depende de B132

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma posts recientes de seguidos. Se contrasta el caso «autor no seguido».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E091 · Definir POST /v1/guardar para guardar publicación

Paso 1117 · Contrato · XS · R · guardar · Depende de A007, A010, C023, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye post, cuenta y un ejemplo con marcador privado en perfil.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C223 · Aplicar permisos a POST /v1/video

Paso 1118 · Go · S · P · video · Depende de C222

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para adjuntar vídeo externo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 1119–1148

### E087 · Implementar cliente Dart de POST /v1/muro

Paso 1119 · Flutter · S · F · muro · Depende de E086

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa perfil, texto y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E092 · Definir persistencia de guardar para post, cuenta

Paso 1120 · DB · S · P · guardar · Depende de E091

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera post, cuenta sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C224 · Conectar POST /v1/video al servicio Go

Paso 1121 · Go · M · P · video · Depende de C223

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja vídeo accesible desde la vista previa.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E088 · Construir la interfaz para escribir en muro

Paso 1122 · Flutter · M · F · muro · Depende de E087

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica comentario en muro del destinatario.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E093 · Validar las condiciones para guardar publicación

Paso 1123 · Go · S · P · guardar · Depende de E092

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «post inaccesible» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C225 · Probar POST /v1/video contra PostgreSQL

Paso 1124 · Prueba · S · R · video · Depende de C224

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «proveedor no admitido» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E089 · Gestionar recuperación de red al escribir en muro

Paso 1125 · Flutter · S · F · muro · Depende de E088

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de muro sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E094 · Implementar la operación de dominio para guardar publicación

Paso 1126 · Go · M · P · guardar · Depende de E093

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene marcador privado en perfil.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C226 · Implementar cliente Dart de POST /v1/video

Paso 1127 · Flutter · S · F · video · Depende de C225

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa proveedor, identificador y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E090 · Verificar en Android el flujo «Escribir en muro»

Paso 1128 · Integración · S · R · muro · Depende de E089

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma comentario en muro del destinatario. Se contrasta el caso «muro cerrado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C230 · Definir POST /v1/wiki para crear ficha wiki

Paso 1129 · Contrato · XS · R · wiki · Depende de A007, A010, C157, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye título, campos y un ejemplo con ficha en borrador del autor.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E095 · Proteger la escritura de guardar ante reintentos

Paso 1130 · Go · S · P · guardar · Depende de E094

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre post, cuenta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C227 · Construir la interfaz para adjuntar vídeo externo

Paso 1131 · Flutter · M · F · video · Depende de C226

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica vídeo accesible desde la vista previa.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C231 · Definir persistencia de wiki para título, campos

Paso 1132 · DB · S · P · wiki · Depende de C230

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera título, campos sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E096 · Aplicar permisos a POST /v1/guardar

Paso 1133 · Go · S · P · guardar · Depende de E095

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para guardar publicación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C228 · Gestionar recuperación de red al adjuntar vídeo externo

Paso 1134 · Flutter · S · F · video · Depende de C227

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de video sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C232 · Validar las condiciones para crear ficha wiki

Paso 1135 · Go · S · P · wiki · Depende de C231

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «campo obligatorio vacío» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E097 · Conectar POST /v1/guardar al servicio Go

Paso 1136 · Go · M · P · guardar · Depende de E096

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja marcador privado en perfil.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C229 · Verificar en Android el flujo «Adjuntar vídeo externo»

Paso 1137 · Integración · S · R · video · Depende de C228

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma vídeo accesible desde la vista previa. Se contrasta el caso «proveedor no admitido».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E113 · Definir GET /v1/autor para leer posts de perfil

Paso 1138 · Contrato · XS · R · autor · Depende de A007, A010, E034, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye autor, comunidad y un ejemplo con publicaciones locales del perfil.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C233 · Implementar la operación de dominio para crear ficha wiki

Paso 1139 · Go · M · P · wiki · Depende de C232

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene ficha en borrador del autor.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E098 · Probar POST /v1/guardar contra PostgreSQL

Paso 1140 · Prueba · S · R · guardar · Depende de E097

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «post inaccesible» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E114 · Preparar consulta de autor por autor, comunidad

Paso 1141 · DB · S · P · autor · Depende de E113

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — post de otro autor.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C234 · Proteger la escritura de wiki ante reintentos

Paso 1142 · Go · S · P · wiki · Depende de C233

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre título, campos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E099 · Implementar cliente Dart de POST /v1/guardar

Paso 1143 · Flutter · S · F · guardar · Depende de E098

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa post, cuenta y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E115 · Comprobar el plan de lectura de autor

Paso 1144 · DB · S · P · autor · Depende de E114

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para autor, comunidad.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C235 · Aplicar permisos a POST /v1/wiki

Paso 1145 · Go · S · P · wiki · Depende de C234

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para crear ficha wiki.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E100 · Construir la interfaz para guardar publicación

Paso 1146 · Flutter · M · F · guardar · Depende de E099

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica marcador privado en perfil.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E116 · Aplicar permisos a GET /v1/autor

Paso 1147 · Go · S · P · autor · Depende de E115

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer posts de perfil.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C236 · Conectar POST /v1/wiki al servicio Go

Paso 1148 · Go · M · P · wiki · Depende de C235

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja ficha en borrador del autor.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 1149–1178

### E101 · Gestionar recuperación de red al guardar publicación

Paso 1149 · Flutter · S · F · guardar · Depende de E100

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de guardar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E117 · Conectar GET /v1/autor al servicio Go

Paso 1150 · Go · M · P · autor · Depende de E116

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja publicaciones locales del perfil.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C237 · Probar POST /v1/wiki contra PostgreSQL

Paso 1151 · Prueba · S · R · wiki · Depende de C236

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «campo obligatorio vacío» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E102 · Verificar en Android el flujo «Guardar publicación»

Paso 1152 · Integración · S · R · guardar · Depende de E101

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma marcador privado en perfil. Se contrasta el caso «post inaccesible».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E103 · Definir GET /v1/guardados para consultar guardados

Paso 1153 · Contrato · XS · R · guardados · Depende de A007, A010, E102, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye fecha, post y un ejemplo con lista privada de posts disponibles.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E118 · Probar GET /v1/autor contra PostgreSQL

Paso 1154 · Prueba · S · R · autor · Depende de E117

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «post de otro autor» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C238 · Implementar cliente Dart de POST /v1/wiki

Paso 1155 · Flutter · S · F · wiki · Depende de C237

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa título, campos y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E104 · Preparar consulta de guardados por fecha, post

Paso 1156 · DB · S · P · guardados · Depende de E103

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — marcador ajeno.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E119 · Implementar cliente Dart de GET /v1/autor

Paso 1157 · Flutter · S · F · autor · Depende de E118

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa autor, comunidad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C239 · Construir la interfaz para crear ficha wiki

Paso 1158 · Flutter · M · F · wiki · Depende de C238

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica ficha en borrador del autor.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E105 · Comprobar el plan de lectura de guardados

Paso 1159 · DB · S · P · guardados · Depende de E104

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para fecha, post.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E120 · Construir la interfaz para leer posts de perfil

Paso 1160 · Flutter · M · F · autor · Depende de E119

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica publicaciones locales del perfil.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C240 · Gestionar recuperación de red al crear ficha wiki

Paso 1161 · Flutter · S · F · wiki · Depende de C239

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de wiki sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E106 · Aplicar permisos a GET /v1/guardados

Paso 1162 · Go · S · P · guardados · Depende de E105

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar guardados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E121 · Gestionar recuperación de red al leer posts de perfil

Paso 1163 · Flutter · S · F · autor · Depende de E120

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de autor sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C241 · Verificar en Android el flujo «Crear ficha wiki»

Paso 1164 · Integración · S · R · wiki · Depende de C240

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma ficha en borrador del autor. Se contrasta el caso «campo obligatorio vacío».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C242 · Definir POST /v1/enviar para enviar ficha a revisión

Paso 1165 · Contrato · XS · R · enviar · Depende de A007, A010, C241, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye ficha, versión y un ejemplo con propuesta en bandeja de curación.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E107 · Conectar GET /v1/guardados al servicio Go

Paso 1166 · Go · M · P · guardados · Depende de E106

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja lista privada de posts disponibles.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E122 · Verificar en Android el flujo «Leer posts de perfil»

Paso 1167 · Integración · S · R · autor · Depende de E121

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma publicaciones locales del perfil. Se contrasta el caso «post de otro autor».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### E123 · Definir POST /v1/retrato para personalizar avatar local

Paso 1168 · Contrato · XS · R · retrato · Depende de A007, A010, A212, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye imagen, comunidad y un ejemplo con avatar local sin cambiar el global.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C243 · Definir persistencia de enviar para ficha, versión

Paso 1169 · DB · S · P · enviar · Depende de C242

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera ficha, versión sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E108 · Probar GET /v1/guardados contra PostgreSQL

Paso 1170 · Prueba · S · R · guardados · Depende de E107

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «marcador ajeno» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### E124 · Definir persistencia de retrato para imagen, comunidad

Paso 1171 · DB · S · P · retrato · Depende de E123

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera imagen, comunidad sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C244 · Validar las condiciones para enviar ficha a revisión

Paso 1172 · Go · S · P · enviar · Depende de C243

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «revisión ya pendiente» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E109 · Implementar cliente Dart de GET /v1/guardados

Paso 1173 · Flutter · S · F · guardados · Depende de E108

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa fecha, post y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E125 · Validar las condiciones para personalizar avatar local

Paso 1174 · Go · S · P · retrato · Depende de E124

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «recurso eliminado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C245 · Implementar la operación de dominio para enviar ficha a revisión

Paso 1175 · Go · M · P · enviar · Depende de C244

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene propuesta en bandeja de curación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E110 · Construir la interfaz para consultar guardados

Paso 1176 · Flutter · M · F · guardados · Depende de E109

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica lista privada de posts disponibles.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E126 · Implementar la operación de dominio para personalizar avatar local

Paso 1177 · Go · M · P · retrato · Depende de E125

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene avatar local sin cambiar el global.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C246 · Proteger la escritura de enviar ante reintentos

Paso 1178 · Go · S · P · enviar · Depende de C245

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre ficha, versión.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 1179–1208

### E111 · Gestionar recuperación de red al consultar guardados

Paso 1179 · Flutter · S · F · guardados · Depende de E110

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de guardados sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### E127 · Proteger la escritura de retrato ante reintentos

Paso 1180 · Go · S · P · retrato · Depende de E126

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre imagen, comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C247 · Aplicar permisos a POST /v1/enviar

Paso 1181 · Go · S · P · enviar · Depende de C246

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para enviar ficha a revisión.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E112 · Verificar en Android el flujo «Consultar guardados»

Paso 1182 · Integración · S · R · guardados · Depende de E111

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma lista privada de posts disponibles. Se contrasta el caso «marcador ajeno».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C276 · Definir POST /v1/encuesta para crear encuesta simple

Paso 1183 · Contrato · XS · R · encuesta · Depende de A007, A010, C013, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye pregunta, opciones, cierre y un ejemplo con encuesta abierta con fecha límite.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### E128 · Aplicar permisos a POST /v1/retrato

Paso 1184 · Go · S · P · retrato · Depende de E127

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para personalizar avatar local.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C248 · Conectar POST /v1/enviar al servicio Go

Paso 1185 · Go · M · P · enviar · Depende de C247

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja propuesta en bandeja de curación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C277 · Definir persistencia de encuesta para pregunta, opciones, cierre

Paso 1186 · DB · S · P · encuesta · Depende de C276

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera pregunta, opciones, cierre sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### E129 · Conectar POST /v1/retrato al servicio Go

Paso 1187 · Go · M · P · retrato · Depende de E128

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja avatar local sin cambiar el global.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C249 · Probar POST /v1/enviar contra PostgreSQL

Paso 1188 · Prueba · S · R · enviar · Depende de C248

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «revisión ya pendiente» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C278 · Validar las condiciones para crear encuesta simple

Paso 1189 · Go · S · P · encuesta · Depende de C277

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «opciones repetidas» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E130 · Probar POST /v1/retrato contra PostgreSQL

Paso 1190 · Prueba · S · R · retrato · Depende de E129

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «recurso eliminado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C250 · Implementar cliente Dart de POST /v1/enviar

Paso 1191 · Flutter · S · F · enviar · Depende de C249

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa ficha, versión y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C279 · Implementar la operación de dominio para crear encuesta simple

Paso 1192 · Go · M · P · encuesta · Depende de C278

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene encuesta abierta con fecha límite.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E131 · Implementar cliente Dart de POST /v1/retrato

Paso 1193 · Flutter · S · F · retrato · Depende de E130

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa imagen, comunidad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C251 · Construir la interfaz para enviar ficha a revisión

Paso 1194 · Flutter · M · F · enviar · Depende de C250

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica propuesta en bandeja de curación.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C280 · Proteger la escritura de encuesta ante reintentos

Paso 1195 · Go · S · P · encuesta · Depende de C279

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre pregunta, opciones, cierre.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E132 · Construir la interfaz para personalizar avatar local

Paso 1196 · Flutter · M · F · retrato · Depende de E131

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica avatar local sin cambiar el global.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C252 · Gestionar recuperación de red al enviar ficha a revisión

Paso 1197 · Flutter · S · F · enviar · Depende de C251

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de enviar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C281 · Aplicar permisos a POST /v1/encuesta

Paso 1198 · Go · S · P · encuesta · Depende de C280

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para crear encuesta simple.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E133 · Gestionar recuperación de red al personalizar avatar local

Paso 1199 · Flutter · S · F · retrato · Depende de E132

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de retrato sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C253 · Verificar en Android el flujo «Enviar ficha a revisión»

Paso 1200 · Integración · S · R · enviar · Depende de C252

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma propuesta en bandeja de curación. Se contrasta el caso «revisión ya pendiente».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F249 · Definir POST /v1/validar para aprobar ficha wiki

Paso 1201 · Contrato · XS · R · validar · Depende de A007, A010, C253, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye propuesta, revisión y un ejemplo con ficha publicada en catálogo.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C282 · Conectar POST /v1/encuesta al servicio Go

Paso 1202 · Go · M · P · encuesta · Depende de C281

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja encuesta abierta con fecha límite.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### E134 · Verificar en Android el flujo «Personalizar avatar local»

Paso 1203 · Integración · S · R · retrato · Depende de E133

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma avatar local sin cambiar el global. Se contrasta el caso «recurso eliminado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F261 · Definir POST /v1/titulos para asignar título

Paso 1204 · Contrato · XS · R · titulos · Depende de A007, A010, E034, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye miembro, etiqueta y un ejemplo con distintivo en ficha local.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F250 · Definir persistencia de validar para propuesta, revisión

Paso 1205 · DB · S · P · validar · Depende de F249

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera propuesta, revisión sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C283 · Probar POST /v1/encuesta contra PostgreSQL

Paso 1206 · Prueba · S · R · encuesta · Depende de C282

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «opciones repetidas» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F262 · Definir persistencia de titulos para miembro, etiqueta

Paso 1207 · DB · S · P · titulos · Depende de F261

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera miembro, etiqueta sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F251 · Validar las condiciones para aprobar ficha wiki

Paso 1208 · Go · S · P · validar · Depende de F250

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «revisión retirada» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 1209–1238

### C284 · Implementar cliente Dart de POST /v1/encuesta

Paso 1209 · Flutter · S · F · encuesta · Depende de C283

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa pregunta, opciones, cierre y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F263 · Validar las condiciones para asignar título

Paso 1210 · Go · S · P · titulos · Depende de F262

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «etiqueta demasiado larga» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F252 · Implementar la operación de dominio para aprobar ficha wiki

Paso 1211 · Go · M · P · validar · Depende de F251

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene ficha publicada en catálogo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C285 · Construir la interfaz para crear encuesta simple

Paso 1212 · Flutter · M · F · encuesta · Depende de C284

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica encuesta abierta con fecha límite.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F264 · Implementar la operación de dominio para asignar título

Paso 1213 · Go · M · P · titulos · Depende de F263

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene distintivo en ficha local.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F253 · Proteger la escritura de validar ante reintentos

Paso 1214 · Go · S · P · validar · Depende de F252

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre propuesta, revisión.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C286 · Gestionar recuperación de red al crear encuesta simple

Paso 1215 · Flutter · S · F · encuesta · Depende de C285

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de encuesta sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F265 · Proteger la escritura de titulos ante reintentos

Paso 1216 · Go · S · P · titulos · Depende de F264

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre miembro, etiqueta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F254 · Aplicar permisos a POST /v1/validar

Paso 1217 · Go · S · P · validar · Depende de F253

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para aprobar ficha wiki.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C287 · Verificar en Android el flujo «Crear encuesta simple»

Paso 1218 · Integración · S · R · encuesta · Depende de C286

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma encuesta abierta con fecha límite. Se contrasta el caso «opciones repetidas».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C288 · Definir POST /v1/votar para votar en encuesta

Paso 1219 · Contrato · XS · R · votar · Depende de A007, A010, C287, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye encuesta, opción y un ejemplo con un voto sumado a la opción.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F266 · Aplicar permisos a POST /v1/titulos

Paso 1220 · Go · S · P · titulos · Depende de F265

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para asignar título.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F255 · Conectar POST /v1/validar al servicio Go

Paso 1221 · Go · M · P · validar · Depende de F254

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja ficha publicada en catálogo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C289 · Definir persistencia de votar para encuesta, opción

Paso 1222 · DB · S · P · votar · Depende de C288

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera encuesta, opción sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F267 · Conectar POST /v1/titulos al servicio Go

Paso 1223 · Go · M · P · titulos · Depende de F266

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja distintivo en ficha local.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F256 · Probar POST /v1/validar contra PostgreSQL

Paso 1224 · Prueba · S · R · validar · Depende de F255

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «revisión retirada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C290 · Validar las condiciones para votar en encuesta

Paso 1225 · Go · S · P · votar · Depende de C289

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «segundo voto del usuario» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F268 · Probar POST /v1/titulos contra PostgreSQL

Paso 1226 · Prueba · S · R · titulos · Depende de F267

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «etiqueta demasiado larga» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F257 · Implementar cliente Dart de POST /v1/validar

Paso 1227 · Flutter · S · F · validar · Depende de F256

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa propuesta, revisión y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C291 · Implementar la operación de dominio para votar en encuesta

Paso 1228 · Go · M · P · votar · Depende de C290

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene un voto sumado a la opción.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F269 · Implementar cliente Dart de POST /v1/titulos

Paso 1229 · Flutter · S · F · titulos · Depende de F268

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa miembro, etiqueta y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F258 · Construir la interfaz para aprobar ficha wiki

Paso 1230 · Flutter · M · F · validar · Depende de F257

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica ficha publicada en catálogo.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C292 · Proteger la escritura de votar ante reintentos

Paso 1231 · Go · S · P · votar · Depende de C291

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre encuesta, opción.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F270 · Construir la interfaz para asignar título

Paso 1232 · Flutter · M · F · titulos · Depende de F269

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica distintivo en ficha local.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F259 · Gestionar recuperación de red al aprobar ficha wiki

Paso 1233 · Flutter · S · F · validar · Depende de F258

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de validar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C293 · Aplicar permisos a POST /v1/votar

Paso 1234 · Go · S · P · votar · Depende de C292

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para votar en encuesta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F271 · Gestionar recuperación de red al asignar título

Paso 1235 · Flutter · S · F · titulos · Depende de F270

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de titulos sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F260 · Verificar en Android el flujo «Aprobar ficha wiki»

Paso 1236 · Integración · S · R · validar · Depende de F259

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma ficha publicada en catálogo. Se contrasta el caso «revisión retirada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C254 · Definir GET /v1/catalogo para buscar fichas de catálogo

Paso 1237 · Contrato · XS · R · catalogo · Depende de A007, A010, F260, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye texto, categoría y un ejemplo con resultados aprobados de la comunidad.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C294 · Conectar POST /v1/votar al servicio Go

Paso 1238 · Go · M · P · votar · Depende de C293

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja un voto sumado a la opción.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 1239–1268

### F272 · Verificar en Android el flujo «Asignar título»

Paso 1239 · Integración · S · R · titulos · Depende de F271

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma distintivo en ficha local. Se contrasta el caso «etiqueta demasiado larga».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F273 · Definir GET /v1/deshabilitados para leer contenido deshabilitado

Paso 1240 · Contrato · XS · R · deshabilitados · Depende de A007, A010, F058, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye motivo, fecha y un ejemplo con piezas ocultas con motivo.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C255 · Preparar consulta de catalogo por texto, categoría

Paso 1241 · DB · S · P · catalogo · Depende de C254

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — ficha pendiente.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C295 · Probar POST /v1/votar contra PostgreSQL

Paso 1242 · Prueba · S · R · votar · Depende de C294

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «segundo voto del usuario» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F274 · Preparar consulta de deshabilitados por motivo, fecha

Paso 1243 · DB · S · P · deshabilitados · Depende de F273

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — consulta sin permisos.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C256 · Comprobar el plan de lectura de catalogo

Paso 1244 · DB · S · P · catalogo · Depende de C255

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para texto, categoría.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C296 · Implementar cliente Dart de POST /v1/votar

Paso 1245 · Flutter · S · F · votar · Depende de C295

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa encuesta, opción y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F275 · Comprobar el plan de lectura de deshabilitados

Paso 1246 · DB · S · P · deshabilitados · Depende de F274

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para motivo, fecha.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C257 · Aplicar permisos a GET /v1/catalogo

Paso 1247 · Go · S · P · catalogo · Depende de C256

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para buscar fichas de catálogo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C297 · Construir la interfaz para votar en encuesta

Paso 1248 · Flutter · M · F · votar · Depende de C296

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica un voto sumado a la opción.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F276 · Aplicar permisos a GET /v1/deshabilitados

Paso 1249 · Go · S · P · deshabilitados · Depende de F275

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer contenido deshabilitado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C258 · Conectar GET /v1/catalogo al servicio Go

Paso 1250 · Go · M · P · catalogo · Depende de C257

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja resultados aprobados de la comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C298 · Gestionar recuperación de red al votar en encuesta

Paso 1251 · Flutter · S · F · votar · Depende de C297

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de votar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F277 · Conectar GET /v1/deshabilitados al servicio Go

Paso 1252 · Go · M · P · deshabilitados · Depende de F276

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja piezas ocultas con motivo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C259 · Probar GET /v1/catalogo contra PostgreSQL

Paso 1253 · Prueba · S · R · catalogo · Depende de C258

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «ficha pendiente» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C299 · Verificar en Android el flujo «Votar en encuesta»

Paso 1254 · Integración · S · R · votar · Depende de C298

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma un voto sumado a la opción. Se contrasta el caso «segundo voto del usuario».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C300 · Definir GET /v1/resultados para leer resultados de encuesta

Paso 1255 · Contrato · XS · R · resultados · Depende de A007, A010, C299, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye opción, conteo y un ejemplo con total igual a votos válidos.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F278 · Probar GET /v1/deshabilitados contra PostgreSQL

Paso 1256 · Prueba · S · R · deshabilitados · Depende de F277

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «consulta sin permisos» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C260 · Implementar cliente Dart de GET /v1/catalogo

Paso 1257 · Flutter · S · F · catalogo · Depende de C259

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa texto, categoría y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C301 · Preparar consulta de resultados por opción, conteo

Paso 1258 · DB · S · P · resultados · Depende de C300

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — voto posterior al cierre.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F279 · Implementar cliente Dart de GET /v1/deshabilitados

Paso 1259 · Flutter · S · F · deshabilitados · Depende de F278

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa motivo, fecha y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C261 · Construir la interfaz para buscar fichas de catálogo

Paso 1260 · Flutter · M · F · catalogo · Depende de C260

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica resultados aprobados de la comunidad.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C302 · Comprobar el plan de lectura de resultados

Paso 1261 · DB · S · P · resultados · Depende de C301

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para opción, conteo.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F280 · Construir la interfaz para leer contenido deshabilitado

Paso 1262 · Flutter · M · F · deshabilitados · Depende de F279

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica piezas ocultas con motivo.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C262 · Gestionar recuperación de red al buscar fichas de catálogo

Paso 1263 · Flutter · S · F · catalogo · Depende de C261

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de catalogo sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C303 · Aplicar permisos a GET /v1/resultados

Paso 1264 · Go · S · P · resultados · Depende de C302

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer resultados de encuesta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F281 · Gestionar recuperación de red al leer contenido deshabilitado

Paso 1265 · Flutter · S · F · deshabilitados · Depende de F280

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de deshabilitados sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C263 · Verificar en Android el flujo «Buscar fichas de catálogo»

Paso 1266 · Integración · S · R · catalogo · Depende de C262

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma resultados aprobados de la comunidad. Se contrasta el caso «ficha pendiente».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C264 · Definir POST /v1/favorito para fijar wiki en perfil

Paso 1267 · Contrato · XS · R · favorito · Depende de A007, A010, C263, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye ficha, posición y un ejemplo con favorito visible en perfil local.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C304 · Conectar GET /v1/resultados al servicio Go

Paso 1268 · Go · M · P · resultados · Depende de C303

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja total igual a votos válidos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 1269–1298

### F282 · Verificar en Android el flujo «Leer contenido deshabilitado»

Paso 1269 · Integración · S · R · deshabilitados · Depende de F281

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma piezas ocultas con motivo. Se contrasta el caso «consulta sin permisos».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F283 · Definir POST /v1/restaurar para restaurar contenido

Paso 1270 · Contrato · XS · R · restaurar · Depende de A007, A010, F282, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye post, resolución y un ejemplo con post visible con restauración auditada.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C265 · Definir persistencia de favorito para ficha, posición

Paso 1271 · DB · S · P · favorito · Depende de C264

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera ficha, posición sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C305 · Probar GET /v1/resultados contra PostgreSQL

Paso 1272 · Prueba · S · R · resultados · Depende de C304

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «voto posterior al cierre» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F284 · Definir persistencia de restaurar para post, resolución

Paso 1273 · DB · S · P · restaurar · Depende de F283

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera post, resolución sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C266 · Validar las condiciones para fijar wiki en perfil

Paso 1274 · Go · S · P · favorito · Depende de C265

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «ficha retirada» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C306 · Implementar cliente Dart de GET /v1/resultados

Paso 1275 · Flutter · S · F · resultados · Depende de C305

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa opción, conteo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F285 · Validar las condiciones para restaurar contenido

Paso 1276 · Go · S · P · restaurar · Depende de F284

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «post borrado por autor» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C267 · Implementar la operación de dominio para fijar wiki en perfil

Paso 1277 · Go · M · P · favorito · Depende de C266

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene favorito visible en perfil local.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C307 · Construir la interfaz para leer resultados de encuesta

Paso 1278 · Flutter · M · F · resultados · Depende de C306

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica total igual a votos válidos.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F286 · Implementar la operación de dominio para restaurar contenido

Paso 1279 · Go · M · P · restaurar · Depende de F285

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene post visible con restauración auditada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C268 · Proteger la escritura de favorito ante reintentos

Paso 1280 · Go · S · P · favorito · Depende de C267

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre ficha, posición.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C308 · Gestionar recuperación de red al leer resultados de encuesta

Paso 1281 · Flutter · S · F · resultados · Depende de C307

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de resultados sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F287 · Proteger la escritura de restaurar ante reintentos

Paso 1282 · Go · S · P · restaurar · Depende de F286

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre post, resolución.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C269 · Aplicar permisos a POST /v1/favorito

Paso 1283 · Go · S · P · favorito · Depende de C268

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para fijar wiki en perfil.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C309 · Verificar en Android el flujo «Leer resultados de encuesta»

Paso 1284 · Integración · S · R · resultados · Depende de C308

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma total igual a votos válidos. Se contrasta el caso «voto posterior al cierre».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F288 · Aplicar permisos a POST /v1/restaurar

Paso 1285 · Go · S · P · restaurar · Depende de F287

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para restaurar contenido.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C270 · Conectar POST /v1/favorito al servicio Go

Paso 1286 · Go · M · P · favorito · Depende de C269

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja favorito visible en perfil local.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C310 · Emitir recuentos en vivo por WSS

Paso 1287 · Go · M · P · resultados · Depende de C309

Completa el recorrido de leer resultados de encuesta. **Aceptación** — Un voto actualiza dos vistas abiertas sin recargar.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C311 · Definir POST /v1/cerrar-encuesta para cerrar encuesta

Paso 1288 · Contrato · XS · R · cerrar-encuesta · Depende de A007, A010, C310, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye encuesta, fecha y un ejemplo con resultado definitivo sin nuevos votos.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F289 · Conectar POST /v1/restaurar al servicio Go

Paso 1289 · Go · M · P · restaurar · Depende de F288

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja post visible con restauración auditada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C271 · Probar POST /v1/favorito contra PostgreSQL

Paso 1290 · Prueba · S · R · favorito · Depende de C270

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «ficha retirada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C312 · Definir persistencia de cerrar-encuesta para encuesta, fecha

Paso 1291 · DB · S · P · cerrar-encuesta · Depende de C311

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera encuesta, fecha sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F290 · Probar POST /v1/restaurar contra PostgreSQL

Paso 1292 · Prueba · S · R · restaurar · Depende de F289

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «post borrado por autor» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C272 · Implementar cliente Dart de POST /v1/favorito

Paso 1293 · Flutter · S · F · favorito · Depende de C271

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa ficha, posición y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C313 · Validar las condiciones para cerrar encuesta

Paso 1294 · Go · S · P · cerrar-encuesta · Depende de C312

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «cierre prematuro sin permiso» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F291 · Implementar cliente Dart de POST /v1/restaurar

Paso 1295 · Flutter · S · F · restaurar · Depende de F290

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa post, resolución y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C273 · Construir la interfaz para fijar wiki en perfil

Paso 1296 · Flutter · M · F · favorito · Depende de C272

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica favorito visible en perfil local.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C314 · Implementar la operación de dominio para cerrar encuesta

Paso 1297 · Go · M · P · cerrar-encuesta · Depende de C313

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene resultado definitivo sin nuevos votos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F292 · Construir la interfaz para restaurar contenido

Paso 1298 · Flutter · M · F · restaurar · Depende de F291

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica post visible con restauración auditada.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 1299–1328

### C274 · Gestionar recuperación de red al fijar wiki en perfil

Paso 1299 · Flutter · S · F · favorito · Depende de C273

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de favorito sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C315 · Proteger la escritura de cerrar-encuesta ante reintentos

Paso 1300 · Go · S · P · cerrar-encuesta · Depende de C314

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre encuesta, fecha.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F293 · Gestionar recuperación de red al restaurar contenido

Paso 1301 · Flutter · S · F · restaurar · Depende de F292

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de restaurar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C275 · Verificar en Android el flujo «Fijar wiki en perfil»

Paso 1302 · Integración · S · R · favorito · Depende de C274

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma favorito visible en perfil local. Se contrasta el caso «ficha retirada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### F295 · Definir POST /v1/readmitir para levantar expulsión

Paso 1303 · Contrato · XS · R · readmitir · Depende de A007, A010, G017, G018, G019, G020, G021, G026, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye sanción, motivo y un ejemplo con posibilidad de nuevo ingreso.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C316 · Aplicar permisos a POST /v1/cerrar-encuesta

Paso 1304 · Go · S · P · cerrar-encuesta · Depende de C315

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para cerrar encuesta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F294 · Verificar en Android el flujo «Restaurar contenido»

Paso 1305 · Integración · S · R · restaurar · Depende de F293

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma post visible con restauración auditada. Se contrasta el caso «post borrado por autor».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D118 · Definir GET /v1/buscar-sala para buscar salas públicas

Paso 1306 · Contrato · XS · R · buscar-sala · Depende de A007, A010, D022, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye nombre, idioma y un ejemplo con salas abiertas que coinciden.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F296 · Definir persistencia de readmitir para sanción, motivo

Paso 1307 · DB · S · P · readmitir · Depende de F295

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera sanción, motivo sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C317 · Conectar POST /v1/cerrar-encuesta al servicio Go

Paso 1308 · Go · M · P · cerrar-encuesta · Depende de C316

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja resultado definitivo sin nuevos votos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D119 · Preparar consulta de buscar-sala por nombre, idioma

Paso 1309 · DB · S · P · buscar-sala · Depende de D118

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — sala archivada.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F297 · Validar las condiciones para levantar expulsión

Paso 1310 · Go · S · P · readmitir · Depende de F296

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «sanción de otra comunidad» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C318 · Probar POST /v1/cerrar-encuesta contra PostgreSQL

Paso 1311 · Prueba · S · R · cerrar-encuesta · Depende de C317

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «cierre prematuro sin permiso» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D120 · Comprobar el plan de lectura de buscar-sala

Paso 1312 · DB · S · P · buscar-sala · Depende de D119

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para nombre, idioma.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F298 · Implementar la operación de dominio para levantar expulsión

Paso 1313 · Go · M · P · readmitir · Depende de F297

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene posibilidad de nuevo ingreso.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C319 · Implementar cliente Dart de POST /v1/cerrar-encuesta

Paso 1314 · Flutter · S · F · cerrar-encuesta · Depende de C318

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa encuesta, fecha y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D121 · Aplicar permisos a GET /v1/buscar-sala

Paso 1315 · Go · S · P · buscar-sala · Depende de D120

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para buscar salas públicas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F299 · Proteger la escritura de readmitir ante reintentos

Paso 1316 · Go · S · P · readmitir · Depende de F298

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre sanción, motivo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C320 · Construir la interfaz para cerrar encuesta

Paso 1317 · Flutter · M · F · cerrar-encuesta · Depende de C319

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica resultado definitivo sin nuevos votos.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D122 · Conectar GET /v1/buscar-sala al servicio Go

Paso 1318 · Go · M · P · buscar-sala · Depende de D121

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja salas abiertas que coinciden.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### F300 · Aplicar permisos a POST /v1/readmitir

Paso 1319 · Go · S · P · readmitir · Depende de F299

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para levantar expulsión.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C321 · Gestionar recuperación de red al cerrar encuesta

Paso 1320 · Flutter · S · F · cerrar-encuesta · Depende de C320

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de cerrar-encuesta sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D123 · Probar GET /v1/buscar-sala contra PostgreSQL

Paso 1321 · Prueba · S · R · buscar-sala · Depende de D122

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «sala archivada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### F301 · Conectar POST /v1/readmitir al servicio Go

Paso 1322 · Go · M · P · readmitir · Depende de F300

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja posibilidad de nuevo ingreso.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C322 · Verificar en Android el flujo «Cerrar encuesta»

Paso 1323 · Integración · S · R · cerrar-encuesta · Depende de C321

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma resultado definitivo sin nuevos votos. Se contrasta el caso «cierre prematuro sin permiso».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D128 · Definir POST /v1/cita para responder a mensaje

Paso 1324 · Contrato · XS · R · cita · Depende de A007, A010, G017, G018, G019, G020, G021, SEC015, UI008, UI009

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye mensaje, referencia y un ejemplo con cita con salto al original.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D124 · Implementar cliente Dart de GET /v1/buscar-sala

Paso 1325 · Flutter · S · F · buscar-sala · Depende de D123

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa nombre, idioma y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F302 · Probar POST /v1/readmitir contra PostgreSQL

Paso 1326 · Prueba · S · R · readmitir · Depende de F301

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «sanción de otra comunidad» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D129 · Definir persistencia de cita para mensaje, referencia

Paso 1327 · DB · S · P · cita · Depende de D128

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera mensaje, referencia sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D125 · Construir la interfaz para buscar salas públicas

Paso 1328 · Flutter · M · F · buscar-sala · Depende de D124

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica salas abiertas que coinciden.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 1329–1358

### F303 · Implementar cliente Dart de POST /v1/readmitir

Paso 1329 · Flutter · S · F · readmitir · Depende de F302

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sanción, motivo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D130 · Validar las condiciones para responder a mensaje

Paso 1330 · Go · S · P · cita · Depende de D129

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «referencia de otra sala» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D126 · Gestionar recuperación de red al buscar salas públicas

Paso 1331 · Flutter · S · F · buscar-sala · Depende de D125

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de buscar-sala sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### F304 · Construir la interfaz para levantar expulsión

Paso 1332 · Flutter · M · F · readmitir · Depende de F303

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica posibilidad de nuevo ingreso.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D131 · Implementar la operación de dominio para responder a mensaje

Paso 1333 · Go · M · P · cita · Depende de D130

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene cita con salto al original.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D127 · Verificar en Android el flujo «Buscar salas públicas»

Paso 1334 · Integración · S · R · buscar-sala · Depende de D126

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma salas abiertas que coinciden. Se contrasta el caso «sala archivada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D140 · Definir POST /v1/nombrar para mencionar participante

Paso 1335 · Contrato · XS · R · nombrar · Depende de A007, A010, A232, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye mensaje, destinatario y un ejemplo con mención enlazada en bandeja.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### F305 · Gestionar recuperación de red al levantar expulsión

Paso 1336 · Flutter · S · F · readmitir · Depende de F304

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de readmitir sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D132 · Proteger la escritura de cita ante reintentos

Paso 1337 · Go · S · P · cita · Depende de D131

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre mensaje, referencia.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D141 · Definir persistencia de nombrar para mensaje, destinatario

Paso 1338 · DB · S · P · nombrar · Depende de D140

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera mensaje, destinatario sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### F306 · Verificar en Android el flujo «Levantar expulsión»

Paso 1339 · Integración · S · R · readmitir · Depende de F305

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma posibilidad de nuevo ingreso. Se contrasta el caso «sanción de otra comunidad».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D152 · Definir POST /v1/imagen para enviar imagen en chat

Paso 1340 · Contrato · XS · R · imagen · Depende de A007, A010, A212, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye archivo, sala y un ejemplo con miniatura asociada al mensaje.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D133 · Aplicar permisos a POST /v1/cita

Paso 1341 · Go · S · P · cita · Depende de D132

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para responder a mensaje.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D142 · Validar las condiciones para mencionar participante

Paso 1342 · Go · S · P · nombrar · Depende de D141

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «destinatario fuera de sala» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D153 · Definir persistencia de imagen para archivo, sala

Paso 1343 · DB · S · P · imagen · Depende de D152

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera archivo, sala sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D134 · Conectar POST /v1/cita al servicio Go

Paso 1344 · Go · M · P · cita · Depende de D133

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja cita con salto al original.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D143 · Implementar la operación de dominio para mencionar participante

Paso 1345 · Go · M · P · nombrar · Depende de D142

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene mención enlazada en bandeja.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D154 · Validar las condiciones para enviar imagen en chat

Paso 1346 · Go · S · P · imagen · Depende de D153

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «imagen dañada» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D135 · Probar POST /v1/cita contra PostgreSQL

Paso 1347 · Prueba · S · R · cita · Depende de D134

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «referencia de otra sala» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D144 · Proteger la escritura de nombrar ante reintentos

Paso 1348 · Go · S · P · nombrar · Depende de D143

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre mensaje, destinatario.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D155 · Implementar la operación de dominio para enviar imagen en chat

Paso 1349 · Go · M · P · imagen · Depende de D154

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene miniatura asociada al mensaje.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D136 · Implementar cliente Dart de POST /v1/cita

Paso 1350 · Flutter · S · F · cita · Depende de D135

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa mensaje, referencia y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D145 · Aplicar permisos a POST /v1/nombrar

Paso 1351 · Go · S · P · nombrar · Depende de D144

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para mencionar participante.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D156 · Proteger la escritura de imagen ante reintentos

Paso 1352 · Go · S · P · imagen · Depende de D155

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre archivo, sala.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D137 · Construir la interfaz para responder a mensaje

Paso 1353 · Flutter · M · F · cita · Depende de D136

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica cita con salto al original.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D146 · Conectar POST /v1/nombrar al servicio Go

Paso 1354 · Go · M · P · nombrar · Depende de D145

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja mención enlazada en bandeja.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D157 · Aplicar permisos a POST /v1/imagen

Paso 1355 · Go · S · P · imagen · Depende de D156

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para enviar imagen en chat.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D138 · Gestionar recuperación de red al responder a mensaje

Paso 1356 · Flutter · S · F · cita · Depende de D137

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de cita sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D147 · Probar POST /v1/nombrar contra PostgreSQL

Paso 1357 · Prueba · S · R · nombrar · Depende de D146

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «destinatario fuera de sala» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D158 · Conectar POST /v1/imagen al servicio Go

Paso 1358 · Go · M · P · imagen · Depende de D157

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja miniatura asociada al mensaje.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 1359–1388

### D139 · Verificar en Android el flujo «Responder a mensaje»

Paso 1359 · Integración · S · R · cita · Depende de D138

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma cita con salto al original. Se contrasta el caso «referencia de otra sala».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D164 · Definir POST /v1/sticker para enviar sticker

Paso 1360 · Contrato · XS · R · sticker · Depende de A007, A010, D048, G017, G018, G019, G020, G021, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye paquete, sticker y un ejemplo con sticker visible en ambos clientes.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D148 · Implementar cliente Dart de POST /v1/nombrar

Paso 1361 · Flutter · S · F · nombrar · Depende de D147

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa mensaje, destinatario y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D159 · Probar POST /v1/imagen contra PostgreSQL

Paso 1362 · Prueba · S · R · imagen · Depende de D158

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «imagen dañada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D165 · Definir persistencia de sticker para paquete, sticker

Paso 1363 · DB · S · P · sticker · Depende de D164

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera paquete, sticker sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D149 · Construir la interfaz para mencionar participante

Paso 1364 · Flutter · M · F · nombrar · Depende de D148

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica mención enlazada en bandeja.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D160 · Implementar cliente Dart de POST /v1/imagen

Paso 1365 · Flutter · S · F · imagen · Depende de D159

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa archivo, sala y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D166 · Validar las condiciones para enviar sticker

Paso 1366 · Go · S · P · sticker · Depende de D165

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «paquete no disponible» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D150 · Gestionar recuperación de red al mencionar participante

Paso 1367 · Flutter · S · F · nombrar · Depende de D149

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de nombrar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D161 · Construir la interfaz para enviar imagen en chat

Paso 1368 · Flutter · M · F · imagen · Depende de D160

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica miniatura asociada al mensaje.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D167 · Implementar la operación de dominio para enviar sticker

Paso 1369 · Go · M · P · sticker · Depende de D166

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene sticker visible en ambos clientes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D151 · Verificar en Android el flujo «Mencionar participante»

Paso 1370 · Integración · S · R · nombrar · Depende de D150

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma mención enlazada en bandeja. Se contrasta el caso «destinatario fuera de sala».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D176 · Definir POST /v1/pin para fijar mensaje

Paso 1371 · Contrato · XS · R · pin · Depende de A007, A010, G017, G018, G019, G020, G021, SEC015, UI008, UI009

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye mensaje, anfitrión y un ejemplo con mensaje destacado en cabecera de sala.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D162 · Gestionar recuperación de red al enviar imagen en chat

Paso 1372 · Flutter · S · F · imagen · Depende de D161

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de imagen sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D168 · Proteger la escritura de sticker ante reintentos

Paso 1373 · Go · S · P · sticker · Depende de D167

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre paquete, sticker.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D177 · Definir persistencia de pin para mensaje, anfitrión

Paso 1374 · DB · S · P · pin · Depende de D176

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera mensaje, anfitrión sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D163 · Verificar en Android el flujo «Enviar imagen en chat»

Paso 1375 · Integración · S · R · imagen · Depende de D162

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma miniatura asociada al mensaje. Se contrasta el caso «imagen dañada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D188 · Definir POST /v1/cohost para designar coanfitrión

Paso 1376 · Contrato · XS · R · cohost · Depende de A007, A010, G017, G018, G019, G020, G021, G022, SEC015, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye sala, participante y un ejemplo con controles de moderación habilitados.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D169 · Aplicar permisos a POST /v1/sticker

Paso 1377 · Go · S · P · sticker · Depende de D168

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para enviar sticker.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D178 · Validar las condiciones para fijar mensaje

Paso 1378 · Go · S · P · pin · Depende de D177

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «mensaje eliminado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D189 · Definir persistencia de cohost para sala, participante

Paso 1379 · DB · S · P · cohost · Depende de D188

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera sala, participante sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D170 · Conectar POST /v1/sticker al servicio Go

Paso 1380 · Go · M · P · sticker · Depende de D169

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja sticker visible en ambos clientes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D179 · Implementar la operación de dominio para fijar mensaje

Paso 1381 · Go · M · P · pin · Depende de D178

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene mensaje destacado en cabecera de sala.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D190 · Validar las condiciones para designar coanfitrión

Paso 1382 · Go · S · P · cohost · Depende de D189

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «usuario ajeno a la sala» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D171 · Probar POST /v1/sticker contra PostgreSQL

Paso 1383 · Prueba · S · R · sticker · Depende de D170

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «paquete no disponible» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D180 · Proteger la escritura de pin ante reintentos

Paso 1384 · Go · S · P · pin · Depende de D179

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre mensaje, anfitrión.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D191 · Implementar la operación de dominio para designar coanfitrión

Paso 1385 · Go · M · P · cohost · Depende de D190

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene controles de moderación habilitados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D172 · Implementar cliente Dart de POST /v1/sticker

Paso 1386 · Flutter · S · F · sticker · Depende de D171

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa paquete, sticker y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D181 · Aplicar permisos a POST /v1/pin

Paso 1387 · Go · S · P · pin · Depende de D180

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para fijar mensaje.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D192 · Proteger la escritura de cohost ante reintentos

Paso 1388 · Go · S · P · cohost · Depende de D191

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre sala, participante.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 1389–1418

### D173 · Construir la interfaz para enviar sticker

Paso 1389 · Flutter · M · F · sticker · Depende de D172

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica sticker visible en ambos clientes.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D182 · Conectar POST /v1/pin al servicio Go

Paso 1390 · Go · M · P · pin · Depende de D181

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja mensaje destacado en cabecera de sala.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D193 · Aplicar permisos a POST /v1/cohost

Paso 1391 · Go · S · P · cohost · Depende de D192

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para designar coanfitrión.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D174 · Gestionar recuperación de red al enviar sticker

Paso 1392 · Flutter · S · F · sticker · Depende de D173

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de sticker sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D183 · Probar POST /v1/pin contra PostgreSQL

Paso 1393 · Prueba · S · R · pin · Depende de D182

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «mensaje eliminado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D194 · Conectar POST /v1/cohost al servicio Go

Paso 1394 · Go · M · P · cohost · Depende de D193

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja controles de moderación habilitados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D175 · Verificar en Android el flujo «Enviar sticker»

Paso 1395 · Integración · S · R · sticker · Depende de D174

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma sticker visible en ambos clientes. Se contrasta el caso «paquete no disponible».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### SEC017 · Delimitar privacidad de conversaciones

Paso 1396 · Seguridad · M · R · seguridad · Depende de A007, A010, D105, G017, G018, G019, G020, G021, SEC015, UI008

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — Bloqueos y bajas se aplican también a metadatos, adjuntos, notificaciones y reconexión.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### D224 · Definir POST /v1/solicitud-dm para solicitar conversación privada

Paso 1397 · Contrato · XS · R · solicitud-dm · Depende de SEC017

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye destinatario, texto y un ejemplo con solicitud única pendiente.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D184 · Implementar cliente Dart de POST /v1/pin

Paso 1398 · Flutter · S · F · pin · Depende de D183

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa mensaje, anfitrión y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D195 · Probar POST /v1/cohost contra PostgreSQL

Paso 1399 · Prueba · S · R · cohost · Depende de D194

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «usuario ajeno a la sala» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D225 · Definir persistencia de solicitud-dm para destinatario, texto

Paso 1400 · DB · S · P · solicitud-dm · Depende de D224

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera destinatario, texto sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D185 · Construir la interfaz para fijar mensaje

Paso 1401 · Flutter · M · F · pin · Depende de D184

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica mensaje destacado en cabecera de sala.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D196 · Implementar cliente Dart de POST /v1/cohost

Paso 1402 · Flutter · S · F · cohost · Depende de D195

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sala, participante y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D226 · Validar las condiciones para solicitar conversación privada

Paso 1403 · Go · S · P · solicitud-dm · Depende de D225

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «contacto bloqueado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D186 · Gestionar recuperación de red al fijar mensaje

Paso 1404 · Flutter · S · F · pin · Depende de D185

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de pin sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D197 · Construir la interfaz para designar coanfitrión

Paso 1405 · Flutter · M · F · cohost · Depende de D196

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica controles de moderación habilitados.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D227 · Implementar la operación de dominio para solicitar conversación privada

Paso 1406 · Go · M · P · solicitud-dm · Depende de D226

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene solicitud única pendiente.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D187 · Verificar en Android el flujo «Fijar mensaje»

Paso 1407 · Integración · S · R · pin · Depende de D186

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma mensaje destacado en cabecera de sala. Se contrasta el caso «mensaje eliminado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D198 · Gestionar recuperación de red al designar coanfitrión

Paso 1408 · Flutter · S · F · cohost · Depende de D197

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de cohost sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D228 · Proteger la escritura de solicitud-dm ante reintentos

Paso 1409 · Go · S · P · solicitud-dm · Depende de D227

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre destinatario, texto.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D199 · Verificar en Android el flujo «Designar coanfitrión»

Paso 1410 · Integración · S · R · cohost · Depende de D198

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma controles de moderación habilitados. Se contrasta el caso «usuario ajeno a la sala».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D200 · Definir POST /v1/silencio para silenciar participante

Paso 1411 · Contrato · XS · R · silencio · Depende de A007, A010, D199, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye miembro, duración y un ejemplo con envío impedido hasta el vencimiento.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D212 · Definir POST /v1/expulsar para expulsar participante

Paso 1412 · Contrato · XS · R · expulsar · Depende de A007, A010, D199, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye miembro, sala y un ejemplo con conexión de sala revocada.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D229 · Aplicar permisos a POST /v1/solicitud-dm

Paso 1413 · Go · S · P · solicitud-dm · Depende de D228

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para solicitar conversación privada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D201 · Definir persistencia de silencio para miembro, duración

Paso 1414 · DB · S · P · silencio · Depende de D200

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera miembro, duración sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D213 · Definir persistencia de expulsar para miembro, sala

Paso 1415 · DB · S · P · expulsar · Depende de D212

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera miembro, sala sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D230 · Conectar POST /v1/solicitud-dm al servicio Go

Paso 1416 · Go · M · P · solicitud-dm · Depende de D229

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja solicitud única pendiente.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D202 · Validar las condiciones para silenciar participante

Paso 1417 · Go · S · P · silencio · Depende de D201

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «duración negativa» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D214 · Validar las condiciones para expulsar participante

Paso 1418 · Go · S · P · expulsar · Depende de D213

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «objetivo anfitrión» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 1419–1448

### D231 · Probar POST /v1/solicitud-dm contra PostgreSQL

Paso 1419 · Prueba · S · R · solicitud-dm · Depende de D230

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «contacto bloqueado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D203 · Implementar la operación de dominio para silenciar participante

Paso 1420 · Go · M · P · silencio · Depende de D202

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene envío impedido hasta el vencimiento.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D215 · Implementar la operación de dominio para expulsar participante

Paso 1421 · Go · M · P · expulsar · Depende de D214

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene conexión de sala revocada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D232 · Implementar cliente Dart de POST /v1/solicitud-dm

Paso 1422 · Flutter · S · F · solicitud-dm · Depende de D231

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa destinatario, texto y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D204 · Proteger la escritura de silencio ante reintentos

Paso 1423 · Go · S · P · silencio · Depende de D203

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre miembro, duración.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D216 · Proteger la escritura de expulsar ante reintentos

Paso 1424 · Go · S · P · expulsar · Depende de D215

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre miembro, sala.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D233 · Construir la interfaz para solicitar conversación privada

Paso 1425 · Flutter · M · F · solicitud-dm · Depende de D232

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica solicitud única pendiente.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D205 · Aplicar permisos a POST /v1/silencio

Paso 1426 · Go · S · P · silencio · Depende de D204

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para silenciar participante.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D217 · Aplicar permisos a POST /v1/expulsar

Paso 1427 · Go · S · P · expulsar · Depende de D216

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para expulsar participante.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D234 · Gestionar recuperación de red al solicitar conversación privada

Paso 1428 · Flutter · S · F · solicitud-dm · Depende de D233

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de solicitud-dm sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D206 · Conectar POST /v1/silencio al servicio Go

Paso 1429 · Go · M · P · silencio · Depende de D205

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja envío impedido hasta el vencimiento.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D218 · Conectar POST /v1/expulsar al servicio Go

Paso 1430 · Go · M · P · expulsar · Depende de D217

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja conexión de sala revocada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D235 · Verificar en Android el flujo «Solicitar conversación privada»

Paso 1431 · Integración · S · R · solicitud-dm · Depende de D234

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma solicitud única pendiente. Se contrasta el caso «contacto bloqueado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D236 · Definir GET /v1/peticiones para consultar solicitudes de chat

Paso 1432 · Contrato · XS · R · peticiones · Depende de A007, A010, D235, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye remitente, fecha y un ejemplo con solicitudes pendientes del destinatario.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D207 · Probar POST /v1/silencio contra PostgreSQL

Paso 1433 · Prueba · S · R · silencio · Depende de D206

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «duración negativa» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D219 · Probar POST /v1/expulsar contra PostgreSQL

Paso 1434 · Prueba · S · R · expulsar · Depende de D218

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «objetivo anfitrión» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D237 · Preparar consulta de peticiones por remitente, fecha

Paso 1435 · DB · S · P · peticiones · Depende de D236

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — remitente bloqueado.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D208 · Implementar cliente Dart de POST /v1/silencio

Paso 1436 · Flutter · S · F · silencio · Depende de D207

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa miembro, duración y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D220 · Implementar cliente Dart de POST /v1/expulsar

Paso 1437 · Flutter · S · F · expulsar · Depende de D219

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa miembro, sala y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D238 · Comprobar el plan de lectura de peticiones

Paso 1438 · DB · S · P · peticiones · Depende de D237

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para remitente, fecha.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D209 · Construir la interfaz para silenciar participante

Paso 1439 · Flutter · M · F · silencio · Depende de D208

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica envío impedido hasta el vencimiento.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D221 · Construir la interfaz para expulsar participante

Paso 1440 · Flutter · M · F · expulsar · Depende de D220

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica conexión de sala revocada.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D239 · Aplicar permisos a GET /v1/peticiones

Paso 1441 · Go · S · P · peticiones · Depende de D238

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar solicitudes de chat.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D210 · Gestionar recuperación de red al silenciar participante

Paso 1442 · Flutter · S · F · silencio · Depende de D209

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de silencio sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D222 · Gestionar recuperación de red al expulsar participante

Paso 1443 · Flutter · S · F · expulsar · Depende de D221

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de expulsar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D240 · Conectar GET /v1/peticiones al servicio Go

Paso 1444 · Go · M · P · peticiones · Depende de D239

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja solicitudes pendientes del destinatario.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D211 · Verificar en Android el flujo «Silenciar participante»

Paso 1445 · Integración · S · R · silencio · Depende de D210

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma envío impedido hasta el vencimiento. Se contrasta el caso «duración negativa».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D223 · Verificar en Android el flujo «Expulsar participante»

Paso 1446 · Integración · S · R · expulsar · Depende de D222

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma conexión de sala revocada. Se contrasta el caso «objetivo anfitrión».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D241 · Probar GET /v1/peticiones contra PostgreSQL

Paso 1447 · Prueba · S · R · peticiones · Depende de D240

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «remitente bloqueado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D242 · Implementar cliente Dart de GET /v1/peticiones

Paso 1448 · Flutter · S · F · peticiones · Depende de D241

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa remitente, fecha y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 1449–1478

### D243 · Construir la interfaz para consultar solicitudes de chat

Paso 1449 · Flutter · M · F · peticiones · Depende de D242

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica solicitudes pendientes del destinatario.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D244 · Gestionar recuperación de red al consultar solicitudes de chat

Paso 1450 · Flutter · S · F · peticiones · Depende de D243

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de peticiones sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D245 · Verificar en Android el flujo «Consultar solicitudes de chat»

Paso 1451 · Integración · S · R · peticiones · Depende de D244

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma solicitudes pendientes del destinatario. Se contrasta el caso «remitente bloqueado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D246 · Definir POST /v1/aceptar-dm para aceptar chat privado

Paso 1452 · Contrato · XS · R · aceptar-dm · Depende de A007, A010, D245, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye petición, receptor y un ejemplo con conversación con dos participantes.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D247 · Definir persistencia de aceptar-dm para petición, receptor

Paso 1453 · DB · S · P · aceptar-dm · Depende de D246

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera petición, receptor sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D248 · Validar las condiciones para aceptar chat privado

Paso 1454 · Go · S · P · aceptar-dm · Depende de D247

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «receptor incorrecto» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D249 · Implementar la operación de dominio para aceptar chat privado

Paso 1455 · Go · M · P · aceptar-dm · Depende de D248

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene conversación con dos participantes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D250 · Proteger la escritura de aceptar-dm ante reintentos

Paso 1456 · Go · S · P · aceptar-dm · Depende de D249

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre petición, receptor.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D251 · Aplicar permisos a POST /v1/aceptar-dm

Paso 1457 · Go · S · P · aceptar-dm · Depende de D250

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para aceptar chat privado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D252 · Conectar POST /v1/aceptar-dm al servicio Go

Paso 1458 · Go · M · P · aceptar-dm · Depende de D251

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja conversación con dos participantes.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D253 · Probar POST /v1/aceptar-dm contra PostgreSQL

Paso 1459 · Prueba · S · R · aceptar-dm · Depende de D252

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «receptor incorrecto» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D254 · Implementar cliente Dart de POST /v1/aceptar-dm

Paso 1460 · Flutter · S · F · aceptar-dm · Depende de D253

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa petición, receptor y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D255 · Construir la interfaz para aceptar chat privado

Paso 1461 · Flutter · M · F · aceptar-dm · Depende de D254

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica conversación con dos participantes.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D256 · Gestionar recuperación de red al aceptar chat privado

Paso 1462 · Flutter · S · F · aceptar-dm · Depende de D255

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de aceptar-dm sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D257 · Verificar en Android el flujo «Aceptar chat privado»

Paso 1463 · Integración · S · R · aceptar-dm · Depende de D256

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma conversación con dos participantes. Se contrasta el caso «receptor incorrecto».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D258 · Definir POST /v1/enviar-dm para enviar mensaje privado

Paso 1464 · Contrato · XS · R · enviar-dm · Depende de A007, A010, D048, D257, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye conversación, texto y un ejemplo con mensaje visible solo para interlocutores.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D259 · Definir persistencia de enviar-dm para conversación, texto

Paso 1465 · DB · S · P · enviar-dm · Depende de D258

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera conversación, texto sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D260 · Validar las condiciones para enviar mensaje privado

Paso 1466 · Go · S · P · enviar-dm · Depende de D259

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «bloqueo posterior al alta» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D261 · Implementar la operación de dominio para enviar mensaje privado

Paso 1467 · Go · M · P · enviar-dm · Depende de D260

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene mensaje visible solo para interlocutores.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D262 · Proteger la escritura de enviar-dm ante reintentos

Paso 1468 · Go · S · P · enviar-dm · Depende de D261

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre conversación, texto.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D263 · Aplicar permisos a POST /v1/enviar-dm

Paso 1469 · Go · S · P · enviar-dm · Depende de D262

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para enviar mensaje privado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D264 · Conectar POST /v1/enviar-dm al servicio Go

Paso 1470 · Go · M · P · enviar-dm · Depende de D263

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja mensaje visible solo para interlocutores.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D265 · Probar POST /v1/enviar-dm contra PostgreSQL

Paso 1471 · Prueba · S · R · enviar-dm · Depende de D264

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «bloqueo posterior al alta» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D266 · Implementar cliente Dart de POST /v1/enviar-dm

Paso 1472 · Flutter · S · F · enviar-dm · Depende de D265

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa conversación, texto y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D267 · Construir la interfaz para enviar mensaje privado

Paso 1473 · Flutter · M · F · enviar-dm · Depende de D266

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica mensaje visible solo para interlocutores.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D268 · Gestionar recuperación de red al enviar mensaje privado

Paso 1474 · Flutter · S · F · enviar-dm · Depende de D267

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de enviar-dm sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D269 · Verificar en Android el flujo «Enviar mensaje privado»

Paso 1475 · Integración · S · R · enviar-dm · Depende de D268

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma mensaje visible solo para interlocutores. Se contrasta el caso «bloqueo posterior al alta».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D270 · Aislar canales privados en WSS

Paso 1476 · Go · M · P · enviar-dm · Depende de D269

Completa el recorrido de enviar mensaje privado. **Aceptación** — Un tercero no puede suscribirse ni recibe datos del mensaje.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D271 · Definir GET /v1/privados para leer historial privado

Paso 1477 · Contrato · XS · R · privados · Depende de A007, A010, D270, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye cursor, secuencia y un ejemplo con mensajes privados sin solapamiento.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D272 · Preparar consulta de privados por cursor, secuencia

Paso 1478 · DB · S · P · privados · Depende de D271

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — tercer usuario.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.


## Pasos 1479–1499

### D273 · Comprobar el plan de lectura de privados

Paso 1479 · DB · S · P · privados · Depende de D272

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para cursor, secuencia.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D274 · Aplicar permisos a GET /v1/privados

Paso 1480 · Go · S · P · privados · Depende de D273

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer historial privado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D275 · Conectar GET /v1/privados al servicio Go

Paso 1481 · Go · M · P · privados · Depende de D274

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja mensajes privados sin solapamiento.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D276 · Probar GET /v1/privados contra PostgreSQL

Paso 1482 · Prueba · S · R · privados · Depende de D275

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «tercer usuario» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D277 · Implementar cliente Dart de GET /v1/privados

Paso 1483 · Flutter · S · F · privados · Depende de D276

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa cursor, secuencia y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D278 · Construir la interfaz para leer historial privado

Paso 1484 · Flutter · M · F · privados · Depende de D277

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica mensajes privados sin solapamiento.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D279 · Gestionar recuperación de red al leer historial privado

Paso 1485 · Flutter · S · F · privados · Depende de D278

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de privados sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D280 · Verificar en Android el flujo «Leer historial privado»

Paso 1486 · Integración · S · R · privados · Depende de D279

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma mensajes privados sin solapamiento. Se contrasta el caso «tercer usuario».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D281 · Definir POST /v1/reporte-dm para reportar mensaje privado

Paso 1487 · Contrato · XS · R · reporte-dm · Depende de A007, A010, D280, F034, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye mensaje, motivo y un ejemplo con reporte limitado al mensaje denunciado.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D282 · Definir persistencia de reporte-dm para mensaje, motivo

Paso 1488 · DB · S · P · reporte-dm · Depende de D281

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera mensaje, motivo sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D283 · Validar las condiciones para reportar mensaje privado

Paso 1489 · Go · S · P · reporte-dm · Depende de D282

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «mensaje ajeno a la conversación» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D284 · Implementar la operación de dominio para reportar mensaje privado

Paso 1490 · Go · M · P · reporte-dm · Depende de D283

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene reporte limitado al mensaje denunciado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D285 · Proteger la escritura de reporte-dm ante reintentos

Paso 1491 · Go · S · P · reporte-dm · Depende de D284

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre mensaje, motivo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D286 · Aplicar permisos a POST /v1/reporte-dm

Paso 1492 · Go · S · P · reporte-dm · Depende de D285

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para reportar mensaje privado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D287 · Conectar POST /v1/reporte-dm al servicio Go

Paso 1493 · Go · M · P · reporte-dm · Depende de D286

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja reporte limitado al mensaje denunciado.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D288 · Probar POST /v1/reporte-dm contra PostgreSQL

Paso 1494 · Prueba · S · R · reporte-dm · Depende de D287

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «mensaje ajeno a la conversación» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D289 · Implementar cliente Dart de POST /v1/reporte-dm

Paso 1495 · Flutter · S · F · reporte-dm · Depende de D288

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa mensaje, motivo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D290 · Construir la interfaz para reportar mensaje privado

Paso 1496 · Flutter · M · F · reporte-dm · Depende de D289

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica reporte limitado al mensaje denunciado.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D291 · Gestionar recuperación de red al reportar mensaje privado

Paso 1497 · Flutter · S · F · reporte-dm · Depende de D290

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de reporte-dm sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D292 · Verificar en Android el flujo «Reportar mensaje privado»

Paso 1498 · Integración · S · R · reporte-dm · Depende de D291

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma reporte limitado al mensaje denunciado. Se contrasta el caso «mensaje ajeno a la conversación».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### SEC018 · Revisar seguridad y cerrar la Ola 3

Paso 1499 · Seguridad · M · R · seguridad · Depende de A142, A152, A164, A176, A256, B080, B101, B111, B123, B133, C131, C143, C181, C193, C205, C229, C275, C322, D127, D139, D151, D163, D175, D187, D211, D223, D292, E058, E068, E090, E112, E122, E134, F128, F140, F188, F248, F272, F294, F306

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — Se revisan evidencias, cambios de amenazas y regresiones. No quedan riesgos altos o críticos ni controles obligatorios pendientes.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

