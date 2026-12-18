# Modelo de amenazas · Ola 0

Estado de diseño. Se revisa al cambiar una frontera de confianza o un proveedor. Los responsables se identifican por función.

```mermaid
flowchart LR
  subgraph Dispositivo
    A[Flutter] --> K[Almacén protegido]
  end
  subgraph Ubuntu
    N[Nginx] -->|loopback| G[API Go]
    G -->|socket local| P[(PostgreSQL)]
    G --> M[Medios aislados]
  end
  A -->|HTTPS y WSS| N
  G -->|mínimos datos| T[Correo, push y multimedia]
  R[GitHub] --> C[CI sin secretos de producción]
  C --> V[Artefacto verificado]
  V -->|despliegue autorizado| G
  P --> B[Copias cifradas separadas]
```

| Activo y frontera | Abuso o fallo | Medida y prueba | Responsable | Riesgo residual |
|---|---|---|---|---|
| Sesión en Android | Teléfono compartido o manipulado | Keystore, caducidad y revocación. Probar cambio de cuenta y cierre remoto. | Cliente | Un dispositivo comprometido puede mostrar una sesión activa. |
| Identidad en red | Suplantación o recuperación abusiva | TLS validado, límites y MFA privilegiada. Rechazar reutilización de códigos. | API | Ingeniería social contra usuarios legítimos. |
| Privacidad entre comunidades | Lectura, edición o inferencia desde otra comunidad | Autorizar objeto, campos y acción en el servidor. Comparar dos cuentas y una baja. | API | Un participante puede redistribuir contenido visto. |
| Chat y notificaciones | Suscripción vigente tras expulsión | Autorizar eventos y cortar al revocar. Reconectar con sesión vencida y observar cero entregas. | Tiempo real | Copias locales anteriores a la baja. |
| Base de datos y cartera | Entrada manipulada o doble crédito | Consultas parametrizadas y transacciones. Simular reintento concurrente en base aislada. | Datos | Fallo de migración o conciliación. |
| Medios y terceros | Fichero hostil, fuga de ubicación o petición interna | Aislar, limitar, eliminar metadatos y restringir destinos. Ensayar rechazo con datos sintéticos. | API | Fallos de bibliotecas y proveedores. |
| Servicio de 2 GB | Agotamiento por tareas simultáneas | Límites de memoria, conexiones y colas. Medir degradación controlada fuera de producción. | Operaciones | Saturación del enlace externo. |
| Fuente y despliegue | Sustitución de dependencia, clave publicada o artefacto alterado | Escaneo antes del push, revisiones fijadas, privilegio mínimo y comprobación del SHA. Rechazar un artefacto no aprobado. | Entrega | Compromiso de mantenedor autorizado. |
| Copias y auditoría | Pérdida o divulgación de datos | Separar claves, limitar accesos, restaurar una copia de prueba y comprobar borrados. | Operaciones | Indisponibilidad del custodio de claves. |

Prioridad inicial alta para acceso entre cuentas, toma de cuentas, credenciales y despliegue. Mantener servicios sin acceso público hasta disponer de las pruebas requeridas. Los escenarios pendientes se siguen en la matriz. Notificar al responsable de seguridad ante una exposición y aplicar [la política de incidentes](../../SECURITY.md).
