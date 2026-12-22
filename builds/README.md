# APKs de prueba

Instala la versión ARM64 reciente con `adb install -r amino-community-47.apk`.

La aplicación apunta a `https://amino.albertosolar.me`. La versión 47 completa el flujo de invitaciones de comunidad: líderes crean, copian y revocan enlaces; miembros abren el enlace, revisan la comunidad y aceptan la invitación. Incluye gestión de invitaciones, enlaces Android `amino://invite/...` y apertura tras iniciar sesión.

`amino-community-47.apk` se compiló con `flutter build apk --release` y se firma con la clave local de depuración para permitir su instalación. No es una firma de distribución. Las pruebas funcionales se omitieron por instrucción y los APK se conservan por versión.
