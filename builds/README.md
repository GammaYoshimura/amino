# APKs de prueba

Instala la versión ARM64 reciente con `adb install -r amino-community-48.apk`.

La aplicación apunta a `https://amino.albertosolar.me`. La versión 48 mejora Explorar: muestra identidad y descripción de cada comunidad, explica cuándo no hay resultados y permite reintentar o actualizar al recuperar la conexión. Mantiene el flujo de invitaciones de la versión 47.

`amino-community-48.apk` se compiló con `flutter build apk --release`, firma local de depuración e INTERNET declarado en el manifest. La firma permite instalar pruebas; no es una firma de distribución. Las pruebas funcionales se omitieron por instrucción y los APK se conservan por versión.
