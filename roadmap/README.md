# Amino · Roadmap de desarrollo

**2.289 micromilestones en siete olas** · 186 recorridos funcionales · El estado vigente está en [seguimiento.csv](seguimiento.csv).

Lee la [política de seguridad obligatoria](../SECURITY.md) antes de empezar. Cada ID incluye su control mínimo y requiere evidencia. Los 24 ID SEC añaden controles específicos y revisiones de cierre.

Empieza por [la Ola 0](ola-0.md). El número de paso da el orden recomendado. Para trabajar en paralelo, elige cualquier ID de la ola activa con todas sus dependencias completas. Las referencias como C.4 corresponden a la especificación. Los ID como C004 identifican trabajo individual.

[Índice maestro por dominio](indice.md) · [Seguimiento en CSV](seguimiento.csv) · [Especificación original ampliada](../especificacion.md)

## Prioridad de producto vigente

La estrategia es **communities first**: prioriza identidad y personalización de comunidades, descubrimiento y pertenencia, participación, y herramientas seguras de gestión. El roadmap numérico sigue siendo el registro oficial; el orden de los pasos no obliga a terminar funciones menos importantes antes de entregar una beta. Consulta la [estrategia communities first](communities-first.md) para el corte de beta y las prioridades de selección.

| Ola | Alcance | Pasos | Cantidad | Horas estimadas |
|---|---|---:|---:|---:|
| 0 | [Cimientos y diseño](ola-0.md) | 1–49 | 49 | 126 |
| 1 | [Primer recorrido de extremo a extremo](ola-1.md) | 50–203 | 154 | 381 |
| 2 | [Estabilidad y moderación](ola-2.md) | 204–548 | 345 | 841 |
| 3 | [Identidad y comunidades](ola-3.md) | 549–1499 | 951 | 2290 |
| 4 | [Retención y gamificación](ola-4.md) | 1500–2040 | 541 | 1310 |
| 5 | [Multimedia y economía opcional](ola-5.md) | 2041–2231 | 191 | 470 |
| 6 | [Corte beta communities first](ola-6.md) | 2232–2289 | 58 | 190 |

## Registro de avance obligatorio

- `seguimiento.csv` es el único registro oficial y versionado. No uses copias locales ni archivos ignorados para contar avance. Cada ID aparece una sola vez.
- Después de cada micromilestone, actualiza su fila en `seguimiento.csv` con estado, SHA del commit de implementación en GitHub y evidencia breve, comprobable y sin secretos. Sube también esa actualización al repositorio. El registro del avance va en un commit posterior al commit cuyo SHA documenta.
- Marca `Hecho` cuando el entregable esté implementado, su commit esté publicado y la compilación o despliegue requerido por `Entrega` esté confirmado. Si el usuario limita la verificación a compilar, no ejecutes otras pruebas: anota en Evidencia que se omitieron por instrucción. Mantén `Pendiente` los IDs cuyo entregable sea exclusivamente una prueba, integración, revisión o ensayo que no se haya realizado.
- Un ID de implementación puede completarse aunque una comprobación independiente de integración siga pendiente, si el código y sus dependencias funcionales existen y la compilación/despliegue requeridos se confirmaron. No marques como completados los ensayos, revisiones de seguridad ni restauraciones omitidos; registra esos bloqueos en sus propios IDs.
- Cuenta el avance desde `seguimiento.csv`, nunca desde memoria, número de commits, builds o pasos alcanzados. Ejecuta `python roadmap/resumen.py` para validar IDs únicos, campos y que toda fila `Hecho` tenga un SHA que resuelva a un commit local y evidencia. Informa por separado micromilestones completados y commits, porque no son la misma medida.
- Para reconstruir el estado, exige evidencia trazable. No marques como hecho código que ya existía antes del trabajo registrado ni infieras tareas completadas por similitud o por estar en un paso posterior.

## Cómo cerrar cada ID

1. Aplica la política de seguridad y registra la evidencia del control en Evidencia. Ejecuta las pruebas del cambio y comprueba su criterio de aceptación cuando estén autorizadas. XS estima 1 hora, S 2 horas y M 4 horas. Incluye la entrega. Si supera cuatro horas, divide el trabajo antes de empezar.
2. Crea un commit propio con el formato `[ID] descripción` y haz push a [GammaYoshimura/amino](https://github.com/GammaYoshimura/amino) en main. El repositorio parte vacío. Verifica el SHA en el remoto antes de cerrar cada ID, también para documentación. No acumules cambios hasta el fin de la ola.
3. **P** implica instalar o desplegar el cambio aplicable mediante `ssh amino`. Durante la preparación, verifica cada componente por separado. Desde que exista servicio, comprueba la revisión activa, su salud y la función modificada. **F** requiere la prueba pertinente en Flutter. **R** requiere guardar el resultado de la revisión o prueba. Si un ID de cualquier tipo modifica el servidor, aplica también P.
4. Registra el SHA y una evidencia sin secretos en `seguimiento.csv` después de confirmar el commit de implementación remoto. Sube la actualización del registro en un commit posterior. Un fallo de aceptación, push o despliegue deja la tarea pendiente.

## Decisiones de planificación

- Frontend íntegramente en Flutter y Dart con Android primero. Flutter ya está instalado. Ejecuta las pruebas necesarias sin reinstalarlo ni hacer diagnósticos rutinarios.
- Go y PostgreSQL en Ubuntu 26.04 recién instalado con 2 vCPU y 2 GB de RAM. Instala en el servidor las dependencias de ejecución, Nginx, systemd y Certbot para Let's Encrypt. El dominio es `amino.albertosolar.me`. Mantén PostgreSQL local y usa disco con cuotas. Redis queda condicionado a mediciones.
- Las rutas /v1 son propuestas de contrato. Las operaciones de mensajería comparten la lógica Go con WebSocket. Usa WSS para la entrega en vivo. En lecturas paginadas usa cursor estable. En operaciones locales como descargas, el servidor solo autoriza la lectura y Flutter guarda el archivo. Nunca persistas códigos de recuperación, contraseñas ni tokens en claro.
- Los pasos de correo, push y retransmisión externa requieren configurar un proveedor antes de probar envíos reales. Usa cuentas y dispositivos de prueba. La Ola 5 plantea puntos virtuales sin dinero real y limita los directos a la capacidad medida.
- Las tareas se han generado a partir de recorridos con patrones comunes para consultas y cambios. Ajusta los contratos y estimaciones al implementar. Las dependencias se han comprobado por ID y orden, sin ejecutar la aplicación.

