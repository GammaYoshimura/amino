# APKs de prueba

Instala la versión ARM64 reciente con `adb install -r amino-community-52.apk`.

La aplicación apunta a `https://amino.albertosolar.me`. La versión 52 añade a Explorar el orden «Recientes» o «Más miembros». La ficha previa a unirse muestra nombre, dirección, descripción, reglas y miembros. También bloquea solicitudes duplicadas y conserva la salida del splash ante fallos de red o sesión.

`amino-community-52.apk` se compiló con `flutter build apk --release` y firma local de depuración para instalar pruebas. Las pruebas en dispositivos se dejan al usuario. Los APK se conservan por versión.
