# APKs de prueba

Instala la versión ARM64 reciente con `adb install -r amino-community-49.apk`.

La aplicación apunta a `https://amino.albertosolar.me`. La versión 49 incluye el arreglo del splash: las llamadas iniciales y el almacenamiento de sesión tienen tiempos límite y un fallo siempre muestra la pantalla de acceso en vez de dejar el spinner indefinidamente. Conserva la mejora de Explorar de la versión 48 y el flujo de invitaciones.

`amino-community-49.apk` se compiló con `flutter build apk --release` y firma local de depuración para instalar pruebas. Las pruebas en dispositivos se dejan al usuario. Los APK se conservan por versión.
