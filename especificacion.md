# Especificación Base: Clon Espiritual de Amino + Instrucciones para Roadmap No Lineal

Este documento sirve como **fuente de verdad** de todas las pantallas y funciones de la aplicación original **Amino**, y contiene al final las **instrucciones exactas (prompt)** para que una IA avanzada genere un roadmap de desarrollo con cientos o miles de **micromilestones** ejecutables en orden **no lineal**.

---

## Parte 1: Registro Completo de Pantallas y Funciones (Base Original)

### A. Capa Global (Fuera de una comunidad)
- **A.1 My Communities (Home Global):** Lista de comunidades unidas, acceso rápido a *Explore*, botón `+` (crear o unirse), notificaciones globales y ajustes.
- **A.2 Explore / Discovery:** Búsqueda global, categorías temáticas, *Featured / Trending Communities*, carruseles editoriales.
- **A.3 Global Profile:** Avatar, marco cosmético, handle único (*ID*), biografía global, contador de comunidades, *Wallet* global (opcional).
- **A.4 Global Chats / Activity:** Invitaciones, menciones globales, avisos de sistema, solicitudes de staff (*Leader/Curator*).
- **A.5 Auth / Onboarding:** Registro/login, selección inicial de intereses, enlace y recuperación de cuenta.

### B. Shell de Comunidad (Contenedor Principal)
- **B.1 Left Drawer (Panel Lateral):** Cabecera personalizada (banner + color de acento), nivel/REP del usuario, navegación a *Home, Chats, Quizzes, Shared Folder, Members, Leaderboard, Moderation, Settings* y salida.
- **B.2 Community Home (Feed):** *Pinned posts* (anuncios/reglas), pestañas *Featured / Latest / Following* (y categorías), botón flotante de creación.
- **B.3 Side Panel Derecho (Chats Activos):** Acceso rápido a *Public Chats* y salas en curso sin perder el contexto de lectura.

### C. Contenido y Publicaciones
- **C.1 Blog / Post Reader:** Texto enriquecido por bloques, imágenes intercaladas, *headers/footers*, fondo de post personalizable, likes, repost, *Props* (propinas) y comentarios anidados.
- **C.2 Post Editor:** Composer modular (foto, galería, enlace/vídeo, encuesta, categoría, vista previa) y guardado local de borradores.
- **C.3 Wiki / Catalog (Favorites):** Fichas estructuradas (personajes, builds, reglas, plantillas), flujo *Submit to Wiki* para aprobación del staff y fijado en perfil.
- **C.4 Polls (Encuestas):** Clásica (voto único) y *Bracket* (eliminatorias), fecha de cierre y conteo en tiempo real.
- **C.5 Quizzes:** Preguntas con temporizador, opciones, *High Scores / Hall of Fame* y modo *Hell Mode*.
- **C.6 Image / Link Posts:** Publicación rápida de galería o enlace con tarjeta (modelo unificado `Post` con `type`).
- **C.7 Shared Folder (Carpeta Compartida):** Álbumes por temática, subida colaborativa, guardado/descarga y moderación por álbum.

### D. Social, Chat y Tiempo Real
- **D.1 Chat List:** *Joined Chats*, *Public Chats* filtrables y *Chat Requests*.
- **D.2 Chat Room:** Texto, imágenes, stickers, respuestas, menciones, mensaje fijado (*Pinned*), co-anfitriones (*Co-hosts*), expulsión y silencio en sala.
- **D.3 Screening Room / Voice / Live:** Reproducción sincronizada de vídeo/audio en sala, chat lateral y turnos de voz *(alto coste de red: diferir)*.
- **D.4 Direct Messages (1:1):** Chat privado, bloqueo, reporte e historial paginado por cursor.

### E. Perfil Local, Gamificación y Rankings
- **E.1 Local Member Profile:** Avatar, marco, *Titles* (etiquetas asignadas por Líderes), bio local, *Wall* (muro de comentarios), *Following/Followers* y pestañas de *Posts / Wiki / Saved*.
- **E.2 Leaderboard (Clasificación):** *Hall of Fame*, *Most Active (24h)*, *Most Active (7d)*, *Quizzes* y *Check-in Streak*.
- **E.3 Check-in & Streaks:** Registro diario con racha y recompensas cosméticas/puntos.
- **E.4 Reputation / Levels:** XP por lectura, posts, quizzes y check-in; niveles con nombres configurables y *rate limits* anti-farm.

### F. Moderación, Staff y Gestión (ACM)
- **F.1 Moderation Menu (Staff):** *Flag Center* (reportes), *Moderation History* (log auditable), *Disabled Content*, gestión de *Strikes* y *Bans*.
- **F.2 Curator / Leader Tools:** *Feature / Unfeature* posts, aprobar *Wiki*, asignar *Titles*, gestionar *Categories* y editar *Guidelines*.
- **F.3 ACM (Community Manager):** Apariencia (icono, logo, colores, pantalla de lanzamiento), privacidad (pública/aprobación/privada), *Broadcasts* (push masivas) y términos.

### G. Infraestructura Base y Transversal (Stack Técnico)
- **G.1 Frontend** — Toda la interfaz se desarrolla en Flutter y Dart, con prioridad para Android. Flutter ya está instalado en el equipo de desarrollo. Usa directamente los comandos necesarios para desarrollar, compilar y probar. Omite la reinstalación, los diagnósticos rutinarios y las comprobaciones repetidas del entorno. Investiga el entorno solo ante un fallo concreto.
- **G.2 Backend** — Implementa la API, los WebSockets y los procesos de aplicación en Go. El servidor de destino es una instalación limpia de Ubuntu 26.04 con 2 vCPU y 2 GB de RAM. Accede mediante el alias configurado `ssh amino`.
- **G.3 Datos y Tiempo Real:** PostgreSQL (relacional + paginación por cursor), Redis (caché/presencia/rankings opcional), WebSockets (chat en tiempo real con reconexión), almacenamiento de objetos (S3/MinIO o disco local controlado).

- **G.4 Instalación y despliegue** — Instala y configura en el servidor todo lo necesario para ejecutar el servicio desde cero. Incluye Go, PostgreSQL, las migraciones, el almacenamiento, un servicio systemd con usuario sin privilegios y un proxy inverso compatible con WebSockets. Ajusta la concurrencia y las conexiones a la memoria disponible. Empieza con disco local y añade servicios opcionales solo cuando hagan falta.
- **G.5 Dominio y TLS** — Publica la API en `https://amino.albertosolar.me` y el chat por `wss://amino.albertosolar.me`. Antes de emitir el certificado, confirma que el DNS apunta al servidor y que los puertos necesarios son accesibles. Instala y configura un cliente ACME, emite el certificado de Let's Encrypt, redirige HTTP a HTTPS y prueba la renovación automática.
- **G.6 Entrega por micromilestone** — Usa [GammaYoshimura/amino](https://github.com/GammaYoshimura/amino), inicialmente vacío, como repositorio remoto `origin`. Inicializa Git y la rama `main` en la primera entrega. Para cada micromilestone, ejecuta las pruebas pertinentes, crea un commit propio con el formato `[ID] descripción`, haz push y confirma que el SHA está en GitHub antes de continuar. No agrupes las subidas al final de una ola. Versiona los scripts de instalación y despliegue y las plantillas de configuración. Excluye secretos, claves privadas, certificados y datos de usuarios.

- **G.7 Seguridad transversal** — Aplica la [política de seguridad](SECURITY.md) desde el diseño hasta la operación. Objetivo OWASP ASVS 5.0.0 nivel 3 para servicios y MASVS con pruebas MASTG para Flutter. Reevalúa técnicas de ataque conocidas y emergentes, incluidas las específicas de la lógica social, con pruebas defensivas autorizadas en entornos aislados. Exige evidencia de cada control y detén la entrega ante fallos obligatorios o riesgos altos o críticos.

---

## Parte 2: Instrucciones (Prompt) para la IA Generadora del Roadmap

Copia y pega el siguiente bloque en tu IA más potente junto con la **Parte 1**:

```text
Actúa como un Principal Software Architect y Technical Producer especializado en apps sociales móviles en tiempo real (Flutter + Go + PostgreSQL + WebSockets).

Tu tarea es diseñar un ROADMAP DE DESARROLLO EXHAUSTIVO Y NO LINEAL basado en la especificación de pantallas y funciones (A hasta G) adjunta.

### Requisitos de ejecución que debe incorporar el roadmap
Aplica G.1–G.7 a todas las olas. Distingue las tareas que se ejecutarán en el equipo de desarrollo de las que se ejecutarán en el servidor mediante `ssh amino`.

- Abre la Ola 0 con la primera entrega al repositorio vacío. Intercala el trabajo de Flutter con micromilestones explícitos para preparar Ubuntu 26.04, instalar las dependencias, configurar PostgreSQL, desplegar el servicio Go y habilitar el dominio con Let's Encrypt. Respeta el límite de 2 vCPU y 2 GB de RAM.
- Incluye en la Ola 0 una prueba pública de `https://amino.albertosolar.me/health` y una prueba de renovación del certificado. Cuando se implemente el chat, verifica la conexión WSS desde Flutter. No dediques micromilestones a instalar Flutter ni a comprobar por rutina su instalación.
- Exige un commit y un push verificado a GitHub por cada ID, también para documentación, diseño e infraestructura. Si cambia el servicio, la base de datos o la configuración del servidor, despliega esa revisión en `amino` y comprueba el comportamiento afectado. Si falla la subida o una verificación requerida, deja el ID pendiente hasta resolverlo.
- Al planificar, especifica las pruebas y evidencias que deberá aportar quien ejecute cada paso. Los SHA y resultados reales se registran durante la ejecución.

- Incluye tareas SEC desde la Ola 0 y una revisión al cierre de cada ola. Para cada ID evalúa amenazas, controles OWASP aplicables, un caso de abuso y evidencia sin secretos. Actualiza el análisis ante cambios, incidentes y nuevas amenazas. No declares conformidad sin verificación.

### Reglas Estrictas de Estructura
1. **Codificación por Dominio:** Agrupa todos los requisitos en Milestones principales (`A`, `B`, `C`, `D`, `E`, `F`, `G`, y añade sub-bloques técnicos si hace falta como `SEC` seguridad, `UI` sistema de diseño, `INFRA` despliegue).
2. **Micromilestones Atómicos:** Divide cada Milestone en micromilestones pequeños y verificables (`A1`, `A2`, `A3`... `C24`...). Cada micromilestone debe poder completarse en 1 a 4 horas de trabajo enfocado y tener un entregable concreto (un endpoint, una tabla, un widget, una migración, un test).
3. **ORDEN DE EJECUCIÓN NO LINEAL (REGLA DE ORO):**
   - ESTÁ PROHIBIDO completar un módulo entero (ej. terminar todo `A` antes de pasar a `B`).
   - En su lugar, diseña una **Secuencia de Ejecución Intercalada (Cortes Verticales / Vertical Slices)** que priorice primero el diseño base, la navegación y el uso mínimo viable de punta a punta, y luego vaya expandiendo la profundidad de cada módulo.
   - Ejemplo del estilo de orden esperado: `G1 -> UI1 -> A1 -> B1 -> C1 -> D1 -> A2 -> C24 -> D2 -> F1 -> B2 -> ...`
4. **Priorización por Valor y Riesgo:**
   - **Ola 0 (Cimientos y Diseño Base):** Tokens de diseño, tema dinámico por comunidad, esquema inicial de DB, auth mínima y shell de navegación vacío.
   - **Ola 1 (Vertical Slice Jugable):** Entrar a una comunidad, ver feed simple, crear post básico, comentar, y enviar un mensaje de texto en chat por WebSocket.
   - **Ola 2 (Supervivencia y Moderación):** Reportes, borrado, log de moderación básico, perfiles locales simples, paginación y estabilidad de red.
   - **Ola 3 (Identidad Amino):** Polls, Wiki básica, Featured manual, Left/Right Drawer completos, Titles y personalización visual de comunidad.
   - **Ola 4 (Retención y Gamificación):** Quizzes, Leaderboards, Check-in, REP/niveles, Shared Folder.
   - **Ola 5 (Expansión / Alto Coste):** Screening Room, voz/live, economía avanzada o cosméticos complejos.

### Formato de Salida Requerido
Para no perder rigor ni caer en resúmenes vagos, divide tu respuesta en:
1. **Índice Maestro de Milestones y Micromilestones** (agrupados por letra `A`..`G` con título breve y tamaño estimado `XS/S/M`).
2. **Secuencia de Ejecución Recomendada (El Roadmap No Lineal Real):** Una lista ordenada por Olas (Ola 0, Ola 1, ...) donde cada paso indique:
   - `[ID]` (ej. `C24`)
   - **Qué se construye** (concreto: Backend / Flutter / DB / UI)
   - **Por qué va aquí** (qué desbloquea o por qué no se espera al resto de su letra)
   - **Criterio de terminado (DoD)** en 1 línea verificable.
   - **Entrega** — Indica la prueba específica, el commit con ID, la verificación del push y, cuando corresponda, el despliegue y su comprobación en el servidor.
   - **Dependencias exactas** (ej. `Depende de: A3, G4`).

Si el volumen de micromilestones es muy grande para una sola respuesta, NO resumas ni omitas profundidad: entrega primero el Índice Maestro completo + Ola 0 y Ola 1 con máximo detalle, e indica claramente el comando para continuar generando Ola 2, Ola 3, etc. con el mismo nivel granular.
```

---

## Parte 3. Roadmap desarrollado

El [roadmap de 2.231 micromilestones](roadmap/README.md) desarrolla 186 recorridos en seis olas. Consulta el [índice por dominio](roadmap/indice.md), empieza por la [Ola 0](roadmap/ola-0.md) y registra las entregas en el [CSV de seguimiento](roadmap/seguimiento.csv).
