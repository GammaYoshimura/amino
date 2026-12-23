# APKs de prueba

Instala la versión ARM64 reciente con `adb install -r amino-community-53.apk`.

La aplicación apunta a `https://amino.albertosolar.me`. La versión 53 mantiene Explorar ordenado por recientes o miembros, la ficha con descripción y reglas antes de unirse, y evita solicitudes duplicadas. Las búsquedas rápidas no permiten que una respuesta vieja reemplace la actual; los errores inesperados muestran un reintento.

`amino-community-53.apk` se compiló con `flutter build apk --release` y firma local de depuración para instalar pruebas. Las pruebas en dispositivos se dejan al usuario. Los APK se conservan por versión.
