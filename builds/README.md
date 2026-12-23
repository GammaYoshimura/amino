# APKs de prueba

Instala la versión ARM64 reciente con `adb install -r amino-community-51.apk`.

La aplicación apunta a `https://amino.albertosolar.me`. La versión 51 permite abrir una ficha pública desde Explorar para ver nombre, dirección, descripción, reglas y miembros antes de unirse. Mientras se confirma una membresía, bloquea solicitudes duplicadas. Incluye la salida del splash ante fallos de red o sesión de la versión 49.

`amino-community-51.apk` se compiló con `flutter build apk --release` y firma local de depuración para instalar pruebas. Las pruebas en dispositivos se dejan al usuario. Los APK se conservan por versión.
