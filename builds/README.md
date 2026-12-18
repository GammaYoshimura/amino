# APKs de prueba

Instala el APK ARM64 más reciente en un teléfono Android con:
`adb install -r amino-community-20.apk`

La app apunta a `https://amino.albertosolar.me`. Crea una cuenta desde la pantalla inicial. Desde Mis comunidades puedes crear una comunidad, explorar y unirte a comunidades públicas, abrir el feed, publicar y comentar. El icono de salir cierra y revoca la sesión.

`amino-community-20.apk` conserva el formulario de publicación cuando falla la red y reutiliza la misma clave idempotente al reintentar, evitando publicaciones duplicadas. También incluye el selector para crear o unirse a comunidades y confirma la membresía activa. Los APK son artefactos locales de depuración y no están firmados para distribución. Cada versión se conserva con su número en esta carpeta.
