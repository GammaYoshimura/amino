# Amino

Aplicación de comunidades con cliente Flutter para Android, API Go, PostgreSQL y chat por WebSocket. En desarrollo.

- [Especificación funcional](especificacion.md)
- [Roadmap por olas](roadmap/README.md)
- [Seguridad y criterios de entrega](SECURITY.md)

La secuencia y el índice se generan con Python 3 desde la raíz mediante `python generar.py`. Las entradas son base.txt, funciones.txt, extras.txt y seguridad.py. El CSV publicado es una plantilla. Para registrar los SHA y las pruebas usa una copia local en `roadmap/progreso.csv`, excluida de Git. No publiques credenciales ni informes de vulnerabilidades en incidencias públicas.

## Protección de secretos

Con Gitleaks 8.30.1 instalado y tras revisar los dos scripts, activa los controles locales con `git config --local core.hooksPath .githooks`. El primero revisa el contenido preparado y el segundo revisa los commits locales antes de subirlos. Ambos requieren que el escáner funcione. Para probar el rechazo usa una cadena sintética fuera del repositorio. La revisión local se complementará con CI en SEC006.
