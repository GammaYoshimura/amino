# APKs de prueba

Instala el APK ARM64 más reciente con `adb install -r amino-community-30.apk`.

La app apunta a `https://amino.albertosolar.me`. Desde Inicio se consultan las salas unidas y se puede abandonar una sala. La pantalla de comentarios permite responder un comentario raíz. Los APK son artefactos de prueba sin firma de distribución; se conservan por versión en esta carpeta.

`amino-community-30.apk` incorpora el flujo de salas unidas, respuesta a comentarios y abandono de salas. Se compiló con `flutter build apk --release`; las pruebas funcionales se omitieron por instrucción.
