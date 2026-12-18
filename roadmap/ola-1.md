# Ola 1 · Primer recorrido de extremo a extremo

[Guía y reglas de entrega](README.md) · [Índice](indice.md) · [Seguimiento](seguimiento.csv)

154 pasos. Cada ID aplica la [política de seguridad](../SECURITY.md) y requiere pruebas, commit propio y push verificado. P añade despliegue y verificación en el servidor una vez habilitado. F incluye prueba Flutter. R registra la evidencia correspondiente.


## Pasos 50–79

### SEC010 · Definir pruebas entre comunidades

Paso 50 · Seguridad · M · R · seguridad · Depende de A007, A010, B001, G017, G018, G019, G020, G021, SEC009, UI008

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — La matriz cruza propietario, miembro, invitado y usuario revocado con contenido público y privado.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### B002 · Definir POST /v1/comunidades para crear comunidad

Paso 51 · Contrato · XS · R · comunidades · Depende de SEC010

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye nombre, slug, visibilidad y un ejemplo con comunidad pública o privada según selección y fundador líder.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### B003 · Definir persistencia de comunidades para nombre, slug, visibilidad

Paso 52 · DB · S · P · comunidades · Depende de B002

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera nombre, slug, visibilidad sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### B004 · Validar las condiciones para crear comunidad

Paso 53 · Go · S · P · comunidades · Depende de B003

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «slug ocupado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B005 · Implementar la operación de dominio para crear comunidad

Paso 54 · Go · M · P · comunidades · Depende de B004

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene comunidad pública o privada según selección y fundador líder.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B006 · Proteger la escritura de comunidades ante reintentos

Paso 55 · Go · S · P · comunidades · Depende de B005

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre nombre, slug, visibilidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B007 · Aplicar permisos a POST /v1/comunidades

Paso 56 · Go · S · P · comunidades · Depende de B006

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para crear comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B008 · Conectar POST /v1/comunidades al servicio Go

Paso 57 · Go · M · P · comunidades · Depende de B007

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja comunidad pública o privada según selección y fundador líder.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B009 · Probar POST /v1/comunidades contra PostgreSQL

Paso 58 · Prueba · S · R · comunidades · Depende de B008

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «slug ocupado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### B010 · Implementar cliente Dart de POST /v1/comunidades

Paso 59 · Flutter · S · F · comunidades · Depende de B009

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa nombre, slug, visibilidad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B011 · Construir la interfaz para crear comunidad

Paso 60 · Flutter · M · F · comunidades · Depende de B010

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica comunidad pública o privada según selección y fundador líder.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B012 · Gestionar recuperación de red al crear comunidad

Paso 61 · Flutter · S · F · comunidades · Depende de B011

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de comunidades sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B013 · Verificar en Android el flujo «Crear comunidad»

Paso 62 · Integración · S · R · comunidades · Depende de B012

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma comunidad pública o privada según selección y fundador líder. Se contrasta el caso «slug ocupado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### B014 · Definir POST /v1/ingreso para unirse a comunidad pública

Paso 63 · Contrato · XS · R · ingreso · Depende de A007, A010, B013, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye comunidad, usuario y un ejemplo con membresía activa.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### B015 · Definir persistencia de ingreso para comunidad, usuario

Paso 64 · DB · S · P · ingreso · Depende de B014

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera comunidad, usuario sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### B016 · Validar las condiciones para unirse a comunidad pública

Paso 65 · Go · S · P · ingreso · Depende de B015

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «comunidad privada» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B017 · Implementar la operación de dominio para unirse a comunidad pública

Paso 66 · Go · M · P · ingreso · Depende de B016

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene membresía activa.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B018 · Proteger la escritura de ingreso ante reintentos

Paso 67 · Go · S · P · ingreso · Depende de B017

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma solicitud para la misma comunidad y cuenta conserva una única membresía activa, incluso si se pierde la primera respuesta. La clave primaria `(community_id, account_id)` y `ON CONFLICT DO NOTHING` hacen idempotente esta operación sin almacenar una clave de solicitud separada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B019 · Aplicar permisos a POST /v1/ingreso

Paso 68 · Go · S · P · ingreso · Depende de B018

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para unirse a comunidad pública.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B020 · Conectar POST /v1/ingreso al servicio Go

Paso 69 · Go · M · P · ingreso · Depende de B019

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja membresía activa.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B021 · Probar POST /v1/ingreso contra PostgreSQL

Paso 70 · Prueba · S · R · ingreso · Depende de B020

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «comunidad privada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### B022 · Implementar cliente Dart de POST /v1/ingreso

Paso 71 · Flutter · S · F · ingreso · Depende de B021

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa comunidad, usuario y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B023 · Construir la interfaz para unirse a comunidad pública

Paso 72 · Flutter · M · F · ingreso · Depende de B022

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica membresía activa.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B024 · Gestionar recuperación de red al unirse a comunidad pública

Paso 73 · Flutter · S · F · ingreso · Depende de B023

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de ingreso sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B025 · Verificar en Android el flujo «Unirse a comunidad pública»

Paso 74 · Integración · S · R · ingreso · Depende de B024

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma membresía activa. Se contrasta el caso «comunidad privada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### B026 · Implementar selector del botón +

Paso 75 · Flutter · M · F · ingreso · Depende de B025

Completa el recorrido de unirse a comunidad pública. **Aceptación** — Crear y unirse conducen a rutas distintas y cancelar conserva el inicio.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A011 · Definir GET /v1/mis-comunidades para consultar mis comunidades

Paso 76 · Contrato · XS · R · mis-comunidades · Depende de A007, A010, B026, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato de `GET /v1/communities` incluye última visita, nombre y un ejemplo con tarjeta que abre la comunidad correcta.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C001 · Definir POST /v1/publicar para publicar texto

Paso 77 · Contrato · XS · R · publicar · Depende de A007, A010, B026, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye título, cuerpo y un ejemplo con entrada visible para miembros.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D001 · Definir POST /v1/salas para crear sala pública

Paso 78 · Contrato · XS · R · salas · Depende de A007, A010, B026, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye nombre, comunidad y un ejemplo con sala con anfitrión.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### A012 · Preparar consulta de mis-comunidades por última visita, nombre

Paso 79 · DB · S · P · mis-comunidades · Depende de A011

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — membresía revocada.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.


## Pasos 80–109

### C002 · Definir persistencia de publicar para título, cuerpo

Paso 80 · DB · S · P · publicar · Depende de C001

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera título, cuerpo sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D002 · Definir persistencia de salas para nombre, comunidad

Paso 81 · DB · S · P · salas · Depende de D001

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera nombre, comunidad sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### A013 · Comprobar el plan de lectura de mis-comunidades

Paso 82 · DB · S · P · mis-comunidades · Depende de A012

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para última visita, nombre.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C003 · Validar las condiciones para publicar texto

Paso 83 · Go · S · P · publicar · Depende de C002

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «cuerpo vacío» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D003 · Validar las condiciones para crear sala pública

Paso 84 · Go · S · P · salas · Depende de D002

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «usuario sin membresía» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A014 · Aplicar permisos a GET /v1/mis-comunidades

Paso 85 · Go · S · P · mis-comunidades · Depende de A013

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar mis comunidades.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C004 · Implementar la operación de dominio para publicar texto

Paso 86 · Go · M · P · publicar · Depende de C003

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene entrada visible para miembros.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D004 · Implementar la operación de dominio para crear sala pública

Paso 87 · Go · M · P · salas · Depende de D003

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene sala con anfitrión.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A015 · Conectar GET /v1/mis-comunidades al servicio Go

Paso 88 · Go · M · P · mis-comunidades · Depende de A014

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja tarjeta que abre la comunidad correcta.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C005 · Proteger la escritura de publicar ante reintentos

Paso 89 · Go · S · P · publicar · Depende de C004

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre título, cuerpo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D005 · Proteger la escritura de salas ante reintentos

Paso 90 · Go · S · P · salas · Depende de D004

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre nombre, comunidad.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A016 · Probar GET /v1/mis-comunidades contra PostgreSQL

Paso 91 · Prueba · S · R · mis-comunidades · Depende de A015

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «membresía revocada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C006 · Aplicar permisos a POST /v1/publicar

Paso 92 · Go · S · P · publicar · Depende de C005

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para publicar texto.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D006 · Aplicar permisos a POST /v1/salas

Paso 93 · Go · S · P · salas · Depende de D005

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para crear sala pública.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A017 · Implementar cliente Dart de GET /v1/mis-comunidades

Paso 94 · Flutter · S · F · mis-comunidades · Depende de A016

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa última visita, nombre y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C007 · Conectar POST /v1/publicar al servicio Go

Paso 95 · Go · M · P · publicar · Depende de C006

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja entrada visible para miembros.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D007 · Conectar POST /v1/salas al servicio Go

Paso 96 · Go · M · P · salas · Depende de D006

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja sala con anfitrión.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### A018 · Construir la interfaz para consultar mis comunidades

Paso 97 · Flutter · M · F · mis-comunidades · Depende de A017

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica tarjeta que abre la comunidad correcta.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C008 · Probar POST /v1/publicar contra PostgreSQL

Paso 98 · Prueba · S · R · publicar · Depende de C007

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «cuerpo vacío» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D008 · Probar POST /v1/salas contra PostgreSQL

Paso 99 · Prueba · S · R · salas · Depende de D007

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «usuario sin membresía» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### A019 · Gestionar recuperación de red al consultar mis comunidades

Paso 100 · Flutter · S · F · mis-comunidades · Depende de A018

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de mis-comunidades sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C009 · Implementar cliente Dart de POST /v1/publicar

Paso 101 · Flutter · S · F · publicar · Depende de C008

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa título, cuerpo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D009 · Implementar cliente Dart de POST /v1/salas

Paso 102 · Flutter · S · F · salas · Depende de D008

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa nombre, comunidad y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### A020 · Verificar en Android el flujo «Consultar mis comunidades»

Paso 103 · Integración · S · R · mis-comunidades · Depende de A019

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma tarjeta que abre la comunidad correcta. Se contrasta el caso «membresía revocada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C010 · Construir la interfaz para publicar texto

Paso 104 · Flutter · M · F · publicar · Depende de C009

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica entrada visible para miembros.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D010 · Construir la interfaz para crear sala pública

Paso 105 · Flutter · M · F · salas · Depende de D009

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica sala con anfitrión.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C011 · Gestionar recuperación de red al publicar texto

Paso 106 · Flutter · S · F · publicar · Depende de C010

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de publicar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D011 · Gestionar recuperación de red al crear sala pública

Paso 107 · Flutter · S · F · salas · Depende de D010

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de salas sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C012 · Verificar en Android el flujo «Publicar texto»

Paso 108 · Integración · S · R · publicar · Depende de C011

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma entrada visible para miembros. Se contrasta el caso «cuerpo vacío».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D012 · Verificar en Android el flujo «Crear sala pública»

Paso 109 · Integración · S · R · salas · Depende de D011

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma sala con anfitrión. Se contrasta el caso «usuario sin membresía».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.


## Pasos 110–139

### D013 · Definir GET /v1/directorio para leer salas públicas

Paso 110 · Contrato · XS · R · directorio · Depende de A007, A010, D012, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato de `GET /v1/chats` incluye nombre, participantes y un ejemplo con lista de salas accesibles.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C013 · Conectar botón flotante al editor

Paso 111 · Flutter · M · F · publicar · Depende de C012

Completa el recorrido de publicar texto. **Aceptación** — Se abre con la comunidad correcta y vuelve al feed tras guardar.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B027 · Definir GET /v1/recientes para leer feed reciente

Paso 112 · Contrato · XS · R · recientes · Depende de A007, A010, C013, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato de `GET /v1/recent` incluye fecha, autor y un ejemplo con entradas ordenadas por fecha e ID.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D014 · Preparar consulta de directorio por nombre, participantes

Paso 113 · DB · S · P · directorio · Depende de D013

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — sala privada.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### B028 · Preparar consulta de recientes por fecha, autor

Paso 114 · DB · S · P · recientes · Depende de B027

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — post eliminado.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D015 · Comprobar el plan de lectura de directorio

Paso 115 · DB · S · P · directorio · Depende de D014

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para nombre, participantes.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### B029 · Comprobar el plan de lectura de recientes

Paso 116 · DB · S · P · recientes · Depende de B028

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para fecha, autor.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D016 · Aplicar permisos a GET /v1/directorio

Paso 117 · Go · S · P · directorio · Depende de D015

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer salas públicas.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B030 · Aplicar permisos a GET /v1/recientes

Paso 118 · Go · S · P · recientes · Depende de B029

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer feed reciente.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D017 · Conectar GET /v1/directorio al servicio Go

Paso 119 · Go · M · P · directorio · Depende de D016

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja lista de salas accesibles.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### B031 · Conectar GET /v1/recientes al servicio Go

Paso 120 · Go · M · P · recientes · Depende de B030

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja entradas ordenadas por fecha e ID.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D018 · Probar GET /v1/directorio contra PostgreSQL

Paso 121 · Prueba · S · R · directorio · Depende de D017

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «sala privada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### B032 · Probar GET /v1/recientes contra PostgreSQL

Paso 122 · Prueba · S · R · recientes · Depende de B031

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «post eliminado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D019 · Implementar cliente Dart de GET /v1/directorio

Paso 123 · Flutter · S · F · directorio · Depende de D018

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa nombre, participantes y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B033 · Implementar cliente Dart de GET /v1/recientes

Paso 124 · Flutter · S · F · recientes · Depende de B032

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa fecha, autor y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D020 · Construir la interfaz para leer salas públicas

Paso 125 · Flutter · M · F · directorio · Depende de D019

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica lista de salas accesibles.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B034 · Construir la interfaz para leer feed reciente

Paso 126 · Flutter · M · F · recientes · Depende de B033

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica entradas ordenadas por fecha e ID.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D021 · Gestionar recuperación de red al leer salas públicas

Paso 127 · Flutter · S · F · directorio · Depende de D020

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de directorio sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### B035 · Gestionar recuperación de red al leer feed reciente

Paso 128 · Flutter · S · F · recientes · Depende de B034

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de recientes sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D022 · Verificar en Android el flujo «Leer salas públicas»

Paso 129 · Integración · S · R · directorio · Depende de D021

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma lista de salas accesibles. Se contrasta el caso «sala privada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### SEC011 · Delimitar suscripciones y eventos WSS

Paso 130 · Seguridad · M · R · seguridad · Depende de A007, A010, D022, G017, G018, G019, G020, G021, UI008

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — El modelo WSS identifica autenticación, permisos por mensaje, revocación, límites de conexión y cola, y riesgos residuales.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

### D023 · Definir POST /v1/entrar para entrar en sala

Paso 131 · Contrato · XS · R · entrar · Depende de SEC011

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato de `POST /v1/chats/{chat_id}/join` incluye sala, miembro y un ejemplo con participante activo.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### B036 · Verificar en Android el flujo «Leer feed reciente»

Paso 132 · Integración · S · R · recientes · Depende de B035

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma entradas ordenadas por fecha e ID. Se contrasta el caso «post eliminado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C014 · Definir GET /v1/detalle para leer publicación

Paso 133 · Contrato · XS · R · detalle · Depende de A007, A010, B036, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye autor, cuerpo y un ejemplo con texto íntegro y autor correcto.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D024 · Definir persistencia de entrar para sala, miembro

Paso 134 · DB · S · P · entrar · Depende de D023

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera sala, miembro sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C015 · Preparar consulta de detalle por autor, cuerpo

Paso 135 · DB · S · P · detalle · Depende de C014

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — post de otra comunidad privada.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D025 · Validar las condiciones para entrar en sala

Paso 136 · Go · S · P · entrar · Depende de D024

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «miembro expulsado» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C016 · Comprobar el plan de lectura de detalle

Paso 137 · DB · S · P · detalle · Depende de C015

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para autor, cuerpo.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D026 · Implementar la operación de dominio para entrar en sala

Paso 138 · Go · M · P · entrar · Depende de D025

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene participante activo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C017 · Aplicar permisos a GET /v1/detalle

Paso 139 · Go · S · P · detalle · Depende de C016

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer publicación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.


## Pasos 140–169

### D027 · Proteger la escritura de entrar ante reintentos

Paso 140 · Go · S · P · entrar · Depende de D026

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre sala, miembro.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C018 · Conectar GET /v1/detalle al servicio Go

Paso 141 · Go · M · P · detalle · Depende de C017

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja texto íntegro y autor correcto.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D028 · Aplicar permisos a POST /v1/entrar

Paso 142 · Go · S · P · entrar · Depende de D027

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para entrar en sala.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C019 · Probar GET /v1/detalle contra PostgreSQL

Paso 143 · Prueba · S · R · detalle · Depende de C018

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «post de otra comunidad privada» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D029 · Conectar POST /v1/entrar al servicio Go

Paso 144 · Go · M · P · entrar · Depende de D028

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja participante activo.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C020 · Implementar cliente Dart de GET /v1/detalle

Paso 145 · Flutter · S · F · detalle · Depende de C019

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa autor, cuerpo y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D030 · Probar POST /v1/entrar contra PostgreSQL

Paso 146 · Prueba · S · R · entrar · Depende de D029

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «miembro expulsado» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C021 · Construir la interfaz para leer publicación

Paso 147 · Flutter · M · F · detalle · Depende de C020

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica texto íntegro y autor correcto.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D031 · Implementar cliente Dart de POST /v1/entrar

Paso 148 · Flutter · S · F · entrar · Depende de D030

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sala, miembro y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C022 · Gestionar recuperación de red al leer publicación

Paso 149 · Flutter · S · F · detalle · Depende de C021

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de detalle sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D032 · Construir la interfaz para entrar en sala

Paso 150 · Flutter · M · F · entrar · Depende de D031

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica participante activo.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C023 · Verificar en Android el flujo «Leer publicación»

Paso 151 · Integración · S · R · detalle · Depende de C022

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma texto íntegro y autor correcto. Se contrasta el caso «post de otra comunidad privada».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C024 · Definir POST /v1/comentarios para comentar publicación

Paso 152 · Contrato · XS · R · comentarios · Depende de A007, A010, C023, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato de `POST /v1/posts/{post_id}/comments` incluye post, texto y un ejemplo con comentario vinculado al post.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D033 · Gestionar recuperación de red al entrar en sala

Paso 153 · Flutter · S · F · entrar · Depende de D032

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de entrar sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C025 · Definir persistencia de comentarios para post, texto

Paso 154 · DB · S · P · comentarios · Depende de C024

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera post, texto sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D034 · Verificar en Android el flujo «Entrar en sala»

Paso 155 · Integración · S · R · entrar · Depende de D033

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma participante activo. Se contrasta el caso «miembro expulsado».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C026 · Validar las condiciones para comentar publicación

Paso 156 · Go · S · P · comentarios · Depende de C025

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «comentarios cerrados» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D035 · Autenticar actualización WebSocket en Go

Paso 157 · Go · M · P · entrar · Depende de D034

Completa el recorrido de entrar en sala. **Aceptación** — Solo una sesión vigente obtiene 101 en /ws.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C027 · Implementar la operación de dominio para comentar publicación

Paso 158 · Go · M · P · comentarios · Depende de C026

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene comentario vinculado al post.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### G022 · Probar WSS público desde Flutter

Paso 159 · Servidor · M · P · entrar · Depende de D035

Completa el recorrido de entrar en sala. **Aceptación** — wss://amino.albertosolar.me/ws mantiene ping y pong detrás de Nginx.

**Seguridad** — Verificar mínimo privilegio, exposición, secretos y recuperación.

### D036 · Definir POST /v1/mensajes para enviar texto en sala

Paso 160 · Contrato · XS · R · mensajes · Depende de A007, A010, G017, G018, G019, G020, G021, G022, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato WSS documenta sala, texto, nonce y un ejemplo con mensaje persistido con secuencia.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C028 · Proteger la escritura de comentarios ante reintentos

Paso 161 · Go · S · P · comentarios · Depende de C027

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre post, texto.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D037 · Definir persistencia de mensajes para sala, texto, nonce

Paso 162 · DB · S · P · mensajes · Depende de D036

Establece el estado que debe conservarse. **Aceptación** — Una prueba guarda y recupera sala, texto, nonce sin pérdidas usando el esquema existente o una migración.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C029 · Aplicar permisos a POST /v1/comentarios

Paso 163 · Go · S · P · comentarios · Depende de C028

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para comentar publicación.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D038 · Validar las condiciones para enviar texto en sala

Paso 164 · Go · S · P · mensajes · Depende de D037

Evita efectos inválidos antes de escribir. **Aceptación** — La prueba cubre «usuario ajeno a la sala» sin producir cambios no autorizados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C030 · Conectar POST /v1/comentarios al servicio Go

Paso 165 · Go · M · P · comentarios · Depende de C029

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja comentario vinculado al post.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D039 · Implementar la operación de dominio para enviar texto en sala

Paso 166 · Go · M · P · mensajes · Depende de D038

Aísla la regla funcional del transporte. **Aceptación** — Con datos válidos se obtiene mensaje persistido con secuencia.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C031 · Probar POST /v1/comentarios contra PostgreSQL

Paso 167 · Prueba · S · R · comentarios · Depende de C030

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «comentarios cerrados» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D040 · Proteger la escritura de mensajes ante reintentos

Paso 168 · Go · S · P · mensajes · Depende de D039

Permite reintentar tras un corte de red. **Aceptación** — Repetir la misma petición con la misma clave no duplica efectos sobre sala, texto, nonce.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C032 · Implementar cliente Dart de POST /v1/comentarios

Paso 169 · Flutter · S · F · comentarios · Depende de C031

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa post, texto y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 170–199

### D041 · Aplicar permisos a POST /v1/mensajes

Paso 170 · Go · S · P · mensajes · Depende de D040

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para enviar texto en sala.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C033 · Construir la interfaz para comentar publicación

Paso 171 · Flutter · M · F · comentarios · Depende de C032

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica comentario vinculado al post.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D042 · Conectar POST /v1/mensajes al servicio Go

Paso 172 · Go · M · P · mensajes · Depende de D041

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja mensaje persistido con secuencia.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C034 · Gestionar recuperación de red al comentar publicación

Paso 173 · Flutter · S · F · comentarios · Depende de C033

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de comentarios sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D043 · Probar POST /v1/mensajes contra PostgreSQL

Paso 174 · Prueba · S · R · mensajes · Depende de D042

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «usuario ajeno a la sala» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### C035 · Verificar en Android el flujo «Comentar publicación»

Paso 175 · Integración · S · R · comentarios · Depende de C034

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma comentario vinculado al post. Se contrasta el caso «comentarios cerrados».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C036 · Definir GET /v1/hilo para consultar comentarios

Paso 176 · Contrato · XS · R · hilo · Depende de A007, A010, C035, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato de `GET /v1/posts/{post_id}/comments` incluye fecha, texto y un ejemplo con hilo cronológico sin duplicados.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### D044 · Implementar cliente Dart de POST /v1/mensajes

Paso 177 · Flutter · S · F · mensajes · Depende de D043

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa sala, texto, nonce y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C037 · Preparar consulta de hilo por fecha, texto

Paso 178 · DB · S · P · hilo · Depende de C036

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — comentario oculto.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D045 · Construir la interfaz para enviar texto en sala

Paso 179 · Flutter · M · F · mensajes · Depende de D044

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica mensaje persistido con secuencia.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C038 · Comprobar el plan de lectura de hilo

Paso 180 · DB · S · P · hilo · Depende de C037

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para fecha, texto.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### D046 · Gestionar recuperación de red al enviar texto en sala

Paso 181 · Flutter · S · F · mensajes · Depende de D045

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de mensajes sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### C039 · Aplicar permisos a GET /v1/hilo

Paso 182 · Go · S · P · hilo · Depende de C038

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para consultar comentarios.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D047 · Verificar en Android el flujo «Enviar texto en sala»

Paso 183 · Integración · S · R · mensajes · Depende de D046

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma mensaje persistido con secuencia. Se contrasta el caso «usuario ajeno a la sala».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### C040 · Conectar GET /v1/hilo al servicio Go

Paso 184 · Go · M · P · hilo · Depende de C039

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja hilo cronológico sin duplicados.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D048 · Distribuir eventos de sala por WebSocket

Paso 185 · Go · M · P · mensajes · Depende de D047

Completa el recorrido de enviar texto en sala. **Aceptación** — Dos clientes reciben el mismo ID y una tercera sala no recibe nada.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### D049 · Definir GET /v1/historial para leer historial de sala

Paso 186 · Contrato · XS · R · historial · Depende de A007, A010, D048, G017, G018, G019, G020, G021, UI008

Fija el intercambio entre Go y Flutter. **Aceptación** — El contrato incluye secuencia, mensaje y un ejemplo con página anterior sin saltos.

**Seguridad** — Registrar amenaza, actores, campos autorizados y límites de consumo.

### C041 · Probar GET /v1/hilo contra PostgreSQL

Paso 187 · Prueba · S · R · hilo · Depende de C040

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «comentario oculto» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D050 · Preparar consulta de historial por secuencia, mensaje

Paso 188 · DB · S · P · historial · Depende de D049

Delimita los datos visibles. **Aceptación** — La consulta excluye este caso — mensaje de sala distinta.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C042 · Implementar cliente Dart de GET /v1/hilo

Paso 189 · Flutter · S · F · hilo · Depende de C041

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa fecha, texto y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D051 · Comprobar el plan de lectura de historial

Paso 190 · DB · S · P · historial · Depende de D050

Detecta lecturas costosas con 2 GB de RAM. **Aceptación** — EXPLAIN sobre datos representativos documenta coste y filas para secuencia, mensaje.

**Seguridad** — Revisar privilegios, parámetros, aislamiento entre cuentas y retención.

### C043 · Construir la interfaz para consultar comentarios

Paso 191 · Flutter · M · F · hilo · Depende de C042

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica hilo cronológico sin duplicados.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D052 · Aplicar permisos a GET /v1/historial

Paso 192 · Go · S · P · historial · Depende de D051

Limita el alcance de la operación. **Aceptación** — Las pruebas distinguen al actor autorizado de una sesión sin permiso para leer historial de sala.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C044 · Gestionar recuperación de red al consultar comentarios

Paso 193 · Flutter · S · F · hilo · Depende de C043

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de hilo sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D053 · Conectar GET /v1/historial al servicio Go

Paso 194 · Go · M · P · historial · Depende de D052

Habilita la integración móvil. **Aceptación** — La respuesta real respeta el contrato y refleja página anterior sin saltos.

**Seguridad** — Verificar validación, permisos y fallo seguro sin divulgar datos.

### C045 · Verificar en Android el flujo «Consultar comentarios»

Paso 195 · Integración · S · R · hilo · Depende de C044

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma hilo cronológico sin duplicados. Se contrasta el caso «comentario oculto».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D054 · Probar GET /v1/historial contra PostgreSQL

Paso 196 · Prueba · S · R · historial · Depende de D053

Comprueba el límite entre API y datos. **Aceptación** — La prueba reproduce «mensaje de sala distinta» y verifica el resultado previsto sin filtrar datos.

**Seguridad** — Incluir regresión de denegación sin filtración ni cambios indebidos.

### D055 · Implementar cliente Dart de GET /v1/historial

Paso 197 · Flutter · S · F · historial · Depende de D054

Entrega datos tipados a la vista. **Aceptación** — El cliente procesa secuencia, mensaje y distingue un error de transporte de una respuesta válida.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D056 · Construir la interfaz para leer historial de sala

Paso 198 · Flutter · M · F · historial · Depende de D055

Completa el recorrido visible. **Aceptación** — Una prueba de widget verifica página anterior sin saltos.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### D057 · Gestionar recuperación de red al leer historial de sala

Paso 199 · Flutter · S · F · historial · Depende de D056

Cubre uso con conectividad intermitente. **Aceptación** — Tras un corte se recupera la vista de historial sin perder la selección ni duplicar acciones.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.


## Pasos 200–203

### D058 · Verificar en Android el flujo «Leer historial de sala»

Paso 200 · Integración · S · R · historial · Depende de D057

Cierra el flujo antes de habilitar sus dependientes. **Aceptación** — Con la API desplegada se confirma página anterior sin saltos. Se contrasta el caso «mensaje de sala distinta».

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### D059 · Reanudar desde última secuencia confirmada

Paso 201 · Flutter · M · F · historial · Depende de D058

Completa el recorrido de leer historial de sala. **Aceptación** — Tras cortar la red aparecen los mensajes perdidos una sola vez.

**Seguridad** — Revisar datos locales, permisos, registros y cambio de sesión según MASVS.

### UI009 · Ensayar recorrido completo de Ola 1

Paso 202 · Integración · M · R · historial · Depende de D059

Completa el recorrido de leer historial de sala. **Aceptación** — Dos cuentas completan ingreso, publicación, comentario y chat por WSS.

**Seguridad** — Contrastar caso permitido y abuso con cuentas sintéticas aisladas.

### SEC012 · Revisar seguridad y cerrar la Ola 1

Paso 203 · Seguridad · M · R · seguridad · Depende de A020, C045, UI009

Reduce el riesgo antes de habilitar el siguiente cambio. **Aceptación** — Se revisan evidencias, cambios de amenazas y regresiones. No quedan riesgos altos o críticos ni controles obligatorios pendientes.

**Seguridad** — Registrar amenaza, control, evidencia y riesgo residual en la matriz.

