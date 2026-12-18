# Aislamiento de PostgreSQL

PostgreSQL escucha únicamente en el host. La identidad de sistema `amino` se autentica mediante peer como el rol de aplicación, sin contraseña ni conexión remota. El rol de aplicación no hereda privilegios administrativos, no crea bases ni roles, no ejecuta migraciones ni posee objetos de esquema.

Las migraciones se ejecutan como un rol diferente, `amino_migrator`, mediante su identidad de sistema homónima. Ese rol posee la base y el esquema y puede conceder únicamente los permisos de datos necesarios al rol de aplicación. La identidad de la aplicación no pertenece al rol de migración. Las operaciones de bootstrap de roles necesitan el administrador local postgres, disponible solo al operador mediante sudo. Las credenciales y los datos de las cuentas nunca se escriben en el repositorio.

Antes de habilitar tráfico, comprobar en PostgreSQL que el rol de aplicación conecta por socket, no puede crear tablas ni roles y puede acceder solo a las tablas y columnas que requiere. Revisar permisos después de cada migración y probar el rechazo con una cuenta sin privilegios.
