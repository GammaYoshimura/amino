# Amino · Roadmap de desarrollo

**2.231 micromilestones en seis olas** · 186 recorridos funcionales · Todo pendiente de ejecución.

Lee la [política de seguridad obligatoria](../SECURITY.md) antes de empezar. Cada ID incluye su control mínimo y requiere evidencia. Los 24 ID SEC añaden controles específicos y revisiones de cierre.

Empieza por [la Ola 0](ola-0.md). El número de paso da el orden recomendado. Para trabajar en paralelo, elige cualquier ID de la ola activa con todas sus dependencias completas. Las referencias como C.4 corresponden a la especificación. Los ID como C004 identifican trabajo individual.

[Índice maestro por dominio](indice.md) · [Seguimiento en CSV](seguimiento.csv) · [Especificación original ampliada](../especificacion.md)

| Ola | Alcance | Pasos | Cantidad | Horas estimadas |
|---|---|---:|---:|---:|
| 0 | [Cimientos y diseño](ola-0.md) | 1–49 | 49 | 126 |
| 1 | [Primer recorrido de extremo a extremo](ola-1.md) | 50–203 | 154 | 381 |
| 2 | [Estabilidad y moderación](ola-2.md) | 204–548 | 345 | 841 |
| 3 | [Identidad y comunidades](ola-3.md) | 549–1499 | 951 | 2290 |
| 4 | [Retención y gamificación](ola-4.md) | 1500–2040 | 541 | 1310 |
| 5 | [Multimedia y economía opcional](ola-5.md) | 2041–2231 | 191 | 470 |

## Cómo cerrar cada ID

1. Aplica la política de seguridad y registra la prueba del control en Evidencia. Ejecuta las pruebas del cambio y comprueba su criterio de aceptación. XS estima 1 hora, S 2 horas y M 4 horas. Incluye la entrega. Si supera cuatro horas, divide el trabajo antes de empezar.
2. Crea un commit propio con el formato `[ID] descripción` y haz push a [GammaYoshimura/amino](https://github.com/GammaYoshimura/amino) en main. El repositorio parte vacío. Verifica el SHA en el remoto antes de cerrar cada ID, también para documentación. No acumules cambios hasta el fin de la ola.
3. **P** implica instalar o desplegar el cambio aplicable mediante `ssh amino`. Durante la preparación, verifica cada componente por separado. Desde que exista servicio, comprueba la revisión activa, su salud y la función modificada. **F** requiere la prueba pertinente en Flutter. **R** requiere guardar el resultado de la revisión o prueba. Si un ID de cualquier tipo modifica el servidor, aplica también P.
4. Registra el SHA y una evidencia sin secretos en la copia de trabajo del CSV. Un fallo de prueba, push o despliegue deja la tarea pendiente. Conserva el seguimiento fuera del commit cuyo SHA se registra.

## Decisiones de planificación

- Frontend íntegramente en Flutter y Dart con Android primero. Flutter ya está instalado. Ejecuta las pruebas necesarias sin reinstalarlo ni hacer diagnósticos rutinarios.
- Go y PostgreSQL en Ubuntu 26.04 recién instalado con 2 vCPU y 2 GB de RAM. Instala en el servidor las dependencias de ejecución, Nginx, systemd y Certbot para Let's Encrypt. El dominio es `amino.albertosolar.me`. Mantén PostgreSQL local y usa disco con cuotas. Redis queda condicionado a mediciones.
- Las rutas /v1 son propuestas de contrato. Las operaciones de mensajería comparten la lógica Go con WebSocket. Usa WSS para la entrega en vivo. En lecturas paginadas usa cursor estable. En operaciones locales como descargas, el servidor solo autoriza la lectura y Flutter guarda el archivo. Nunca persistas códigos de recuperación, contraseñas ni tokens en claro.
- Los pasos de correo, push y retransmisión externa requieren configurar un proveedor antes de probar envíos reales. Usa cuentas y dispositivos de prueba. La Ola 5 plantea puntos virtuales sin dinero real y limita los directos a la capacidad medida.
- Las tareas se han generado a partir de recorridos con patrones comunes para consultas y cambios. Ajusta los contratos y estimaciones al implementar. Las dependencias se han comprobado por ID y orden, sin ejecutar la aplicación.

