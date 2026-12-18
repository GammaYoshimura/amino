"""Reglas de seguridad del roadmap. Conservan los ID funcionales."""
from collections import defaultdict

# ID de la primera tarea que necesita el control, entregable y evidencia.
PREVIOS = [
    ('UI001', 'Modelar amenazas y límites de confianza', 'El diagrama cubre Android, API, datos, despliegue y terceros con amenazas, controles y responsables'),
    ('UI001', 'Establecer la matriz ASVS y MASVS', 'La matriz identifica versión, superficie, pruebas, responsables y criterios para justificar exclusiones'),
    ('UI001', 'Automatizar la detección de secretos', 'Un dato sintético activa el rechazo y la revisión pasa sobre el árbol limpio'),
    ('G004', 'Delimitar la administración de Ubuntu', 'Se verifica SSH por clave, acceso de recuperación y política de puertos antes de activar servicios'),
    ('G006', 'Separar roles de aplicación y de migración', 'El diseño impide que el proceso Go administre el esquema o usuarios de PostgreSQL'),
    ('G011', 'Verificar la cadena de compilación', 'La integración continua revisa secretos, dependencias, pruebas Go y Flutter y vincula el artefacto con su SHA'),
    ('G013', 'Restringir la exposición inicial del proxy', 'La política solo publica desafíos ACME y salud mínima hasta validar TLS y autorizaciones'),
    ('G017', 'Condicionar despliegues al resultado de CI', 'Una revisión sin pruebas válidas no llega al servidor ni recibe credenciales'),
    ('B002', 'Definir pruebas entre comunidades', 'La matriz cruza propietario, miembro, invitado y usuario revocado con contenido público y privado'),
    ('D023', 'Delimitar suscripciones y eventos WSS', 'El contrato identifica autenticación, permisos por mensaje, revocación y límites de cola'),
    ('A033', 'Proteger la recuperación de identidad', 'Se documentan respuestas indistinguibles, vigencia, uso único y revocación de sesiones'),
    ('F001', 'Exigir segundo factor para roles privilegiados', 'La prueba de un rol privilegiado sin segundo factor resistente al phishing deniega la operación'),
    ('A091', 'Diseñar aislamiento de archivos y destinos externos', 'El diseño impide servir ficheros sin validar y contactar destinos internos desde vistas previas'),
    ('D224', 'Delimitar privacidad de conversaciones', 'Bloqueos y bajas se aplican también a metadatos, adjuntos, notificaciones y reconexión'),
    ('F331', 'Restringir avisos push', 'Un dispositivo desvinculado no recibe avisos y los eventos omiten texto privado'),
    ('E135', 'Definir límites de abuso de recompensas', 'El plan cubre repeticiones, concurrencia, reloj local alterado y topes diarios por actor'),
    ('D293', 'Presupuestar recursos y privacidad de medios en vivo', 'Se fijan criterios de parada, consentimiento, aforo y liberación de recursos por sesión'),
    ('A305', 'Especificar invariantes de cartera virtual', 'La especificación exige autorización, conservación de puntos, idempotencia y ausencia de saldos negativos'),
]

def control(row):
    area = row[5]
    return {
        'Contrato': 'Registrar amenaza, actores, campos autorizados y límites de consumo.',
        'DB': 'Revisar privilegios, parámetros, aislamiento entre cuentas y retención.',
        'Go': 'Verificar validación, permisos y fallo seguro sin divulgar datos.',
        'Servidor': 'Verificar mínimo privilegio, exposición, secretos y recuperación.',
        'Flutter': 'Revisar datos locales, permisos, registros y cambio de sesión según MASVS.',
        'Integración': 'Contrastar caso permitido y abuso con cuentas sintéticas aisladas.',
        'Prueba': 'Incluir regresión de denegación sin filtración ni cambios indebidos.',
        'Repo': 'Revisar datos sensibles, permisos y procedencia antes del push.',
        'Seguridad': 'Registrar amenaza, control, evidencia y riesgo residual en la matriz.',
    }[area]

def proteger(rows, ids):
    before = defaultdict(list)
    for anchor, title, test in PREVIOS:
        before[anchor].append((title, test))
    result = []
    previous = None
    def sec(w, title, test, deps):
        ids['SEC'] += 1
        code = f"SEC{ids['SEC']:03}"
        result.append([0,w,code,'G.7','seguridad','Seguridad','M',title,
                       'Reduce el riesgo antes de habilitar el siguiente cambio',
                       test,', '.join(sorted(deps)),'R','Pendiente','',''])
        return code
    for wave in range(6):
        batch = [r for r in rows if r[1]==wave]
        leaves = set()
        for row in batch:
            deps = set(row[10].split(', ')) - {'—'}
            if previous and not (deps & {r[2] for r in batch}):
                deps.add(previous)
            for title, test in before.pop(row[2], []):
                leaves.difference_update(deps)
                deps = {sec(wave, title, test, deps)}
            row[10] = ', '.join(sorted(deps)) or '—'
            leaves.difference_update(deps)
            leaves.add(row[2])
            result.append(row)
        previous = sec(wave, f'Revisar seguridad y cerrar la Ola {wave}',
            'Se revisan evidencias, cambios de amenazas y regresiones. No quedan riesgos altos o críticos ni controles obligatorios pendientes', leaves)
    assert not before
    for row in result:
        row.append(control(row))
    return result
