# Versiones de Amino

La línea `version` en `mobile/pubspec.yaml` sigue el formato `semver+build` de Flutter: el texto antes de `+` es la versión visible y el número después es `versionCode` de Android.

- Incrementa `build` en cada APK publicada. Desde la APK 54, coincide con el número del archivo `amino-community-N.apk`; nunca se reutiliza.
- Incrementa el parche (`0.2.1`) para correcciones compatibles.
- Incrementa la versión menor (`0.3.0`) cuando se añaden funciones compatibles con datos y clientes anteriores.
- También incrementa la versión menor cuando una revisión amplia de la experiencia visual cambia de forma visible varias pantallas principales.
- Incrementa la versión mayor (`1.0.0`) si cambia de forma incompatible el contrato, el almacenamiento local o la migración requerida.

La APK 54 inició esta convención con `0.2.0+54`; la APK 55 aplica `0.3.0+55` al comenzar una revisión amplia de la experiencia visual. Las APK anteriores conservan sus bytes; el `0.1.0+1` repetido fue una configuración inicial incorrecta.
