# Estrategia vigente: communities first

La prioridad de producto es que una persona pueda crear una comunidad reconocible, atraer miembros, mantener actividad y gestionarla con seguridad. El roadmap numérico sigue siendo el registro oficial de entregas; esta estrategia determina qué trabajo pendiente se elige a continuación. No se cuentan propuestas nuevas hasta incorporarlas al CSV con IDs y dependencias propios.

## Prioridad de beta

1. **Identidad de comunidad.** Añadir descripción, imagen/portada y color o tema por comunidad; mostrar una ficha coherente en exploración, lista de comunidades y feed. Mantener el esquema actual de nombre, slug y privacidad.
2. **Descubrir y entrar.** Completar el directorio de miembros `B037–B046`, mejorar búsqueda de comunidades (`A091` y dependientes) y hacer claro el estado de pertenencia y la privacidad.
3. **Participar.** Consolidar feed, categorías, comentarios, respuestas, likes y salas. Priorizar recorridos completos y estados vacíos, carga y reintento.
4. **Administrar con seguridad.** Completar curadores (`F001` y dependientes), reportes, ocultación y registro de moderación; luego bloqueo/desbloqueo (`D094+`). Cada acción de moderación debe indicar quién puede usarla y qué cambia.
5. **Validar con la comunidad.** Entregar APKs pequeñas y frecuentes a un grupo cerrado. Registrar feedback y corregir primero bloqueos de registro, creación/unión, publicación, comentarios, likes y salas. No esperar al roadmap entero para empezar a recibir feedback.

## Regla de selección diaria

Al terminar un micromilestone, escoger el siguiente pendiente que desbloquee uno de esos cinco puntos y tenga dependencias resueltas. Aceptar tareas de cuenta, infraestructura o gamificación cuando desbloqueen, protejan o mejoren los recorridos comunitarios; el resto queda después del corte de beta. El contador oficial se actualiza solo con entregables reales y evidencia, nunca con el orden elegido.

## Estado de partida

La APK 53 permite crear/unirse a comunidades, publicar, comentar y responder, reaccionar con likes, participar en chats y usar rachas. Explorar muestra el color y descripción de cada comunidad, explica búsquedas vacías y permite reintentar; la ficha previa a unirse incluye reglas y evita solicitudes duplicadas. El directorio se puede ordenar por comunidades recientes o por número de miembros. Las búsquedas rápidas conservan solo el resultado de la consulta más reciente y permiten reintentar ante errores. El arranque limita las esperas iniciales y termina el splash ante errores. El inbox de líderes filtra feedback por estado y categoría con recuentos; cada autor ve el estado de sus envíos. Los cambios de triage quedan auditados con estado anterior y nuevo. Propietarios y líderes pueden crear y revocar invitaciones, y los miembros pueden abrir un enlace, revisar la comunidad y aceptarlo desde Flutter. Las invitaciones usan tokens con hash en el servidor y enlaces Android `amino://invite/...`.
