from pathlib import Path
from seguridad import proteger
from collections import Counter,defaultdict
import re,csv
base,data,extra=[Path(x+'.txt').read_text(encoding='utf-8-sig').strip() for x in ('base','funciones','extras')]
out=Path('roadmap')
out.mkdir(exist_ok=True)
rows=[];ids=Counter();done={};spec={};hooks=defaultdict(list)
def add(d,key,task,test,area,why,deps='',size='S',ref=None):
    ids[d]+=1
    i=f'{d}{ids[d]:03}'
    deps=list(dict.fromkeys(done[x] for x in deps.split()))
    assert task and test and i not in deps
    delivery='P' if area in ('DB','Go','Servidor') else 'F' if area=='Flutter' else 'R'
    rows.append([len(rows)+1,w,i,ref or d,key,area,size,task,why,test,', '.join(deps) or '—',delivery,'Pendiente','',''])
    done[key]=i
    return i
w=0
for j,line in enumerate(base.splitlines()):
    d,k,t=line.split(' ',2);t,v=t.split('|')
    deps=['','git','git','shell','git','shell','host','tokens','host','paquetes','go','pg identidad','shell','migrar','rutas tema','pool','go','servicio pg','shell','paquetes go health','hash migrar','config compilar','unit','migrar','proxy','dns','shell tls','tls','alta-api tokens-db','unit tls','login','deploy','auth-ui alta-api http deploy','shell','alta seguro acceso','migrar','inicio','acceso','inicio contenedor','unit'][j]
    area='Flutter' if d in ('UI','B') or k in ('auth-ui','alta','inicio','logout') else 'Repo' if k=='git' else 'DB' if k in ('identidad','tokens-db') else 'Go' if d=='A' or k in ('go','pool','health','limites','migrar') else 'Servidor'
    add(d,k,t,v,area,'Prepara '+dict(git='las entregas trazables',host='la instalación remota',dns='la emisión del certificado',tls='las conexiones seguras',pg='la persistencia',migrar='los cambios de esquema',unit='el servicio persistente',deploy='las actualizaciones por SHA',rollback='la recuperación ante fallos',copias='la recuperación de datos').get(k,{'Flutter':'la navegación y las pruebas móviles','Go':'la API autenticada','DB':'la persistencia de cuentas','Servidor':'el despliegue en Ubuntu'}[area] if area!='Repo' else 'GitHub'),deps,'M' if k in ('deploy','rollback','copias','migrar','login') else 'S')
for line in extra.splitlines():
    wave,d,k,t=line.split(' ',3);t,v=t.split('|')
    hooks[k].append((d,t,v))
for line in data.splitlines():
    a,*b=line.split('|');wave,ref,k,title=a.split(' ',3)
    assert k not in spec and k not in done,k
    spec[k]=(int(wave),ref,title,*b[:3],b[3] if len(b)>3 else '')
def build(k):
    wave,ref,title,fields,bad,good,dep=spec[k]
    ref=ref[0]+"."+ref[1:];d=ref[0];read=title.split()[0] in ('Leer','Consultar','Buscar')
    url='/v1/'+k
    method='GET' if read else 'POST'
    route=method+' '+url
    scope=title.lower()
    parents=dep+' '+{'avatar':'buscar','reportar':'curadores','wallet':'proyeccion','activas':'panel','comunidades':'contenedor','ban':'mensajes','enviar-dm':'mensajes'}.get(k,'')+' pruebas deploy acceso rollback limites logs copias logout'
    def step(area,t,v,why,size='S',deps=None):
        add(d,k,t,v,area,why,parents if deps is None and k not in done else k if deps is None else deps,size,ref)
    step('Contrato',f'Definir {route} para {scope}',f'El contrato incluye {fields} y un ejemplo con {good}','Fija el intercambio entre Go y Flutter','XS')
    if read:
        step('DB',f'Preparar consulta de {k} por {fields}',f'La consulta excluye este caso — {bad}','Delimita los datos visibles')
        step('DB',f'Comprobar el plan de lectura de {k}',f'EXPLAIN sobre datos representativos documenta coste y filas para {fields}','Detecta lecturas costosas con 2 GB de RAM')
    else:
        step('DB',f'Definir persistencia de {k} para {fields}',f'Una prueba guarda y recupera {fields} sin pérdidas usando el esquema existente o una migración','Establece el estado que debe conservarse')
        step('Go',f'Validar las condiciones para {scope}',f'La prueba cubre «{bad}» sin producir cambios no autorizados','Evita efectos inválidos antes de escribir')
        step('Go',f'Implementar la operación de dominio para {scope}',f'Con datos válidos se obtiene {good}','Aísla la regla funcional del transporte','M')
        step('Go',f'Proteger la escritura de {k} ante reintentos',f'Repetir la misma petición con la misma clave no duplica efectos sobre {fields}','Permite reintentar tras un corte de red')
    step('Go',f'Aplicar permisos a {route}',f'Las pruebas distinguen al actor autorizado de una sesión sin permiso para {scope}','Limita el alcance de la operación')
    step('Go',f'Conectar {route} al servicio Go',f'La respuesta real respeta el contrato y refleja {good}','Habilita la integración móvil','M')
    step('Prueba',f'Probar {route} contra PostgreSQL',f'La prueba reproduce «{bad}» y verifica el resultado previsto sin filtrar datos','Comprueba el límite entre API y datos')
    step('Flutter',f'Implementar cliente Dart de {route}',f'El cliente procesa {fields} y distingue un error de transporte de una respuesta válida','Entrega datos tipados a la vista')
    step('Flutter',f'Construir la interfaz para {scope}',f'Una prueba de widget verifica {good}','Completa el recorrido visible','M')
    step('Flutter',f'Gestionar recuperación de red al {scope}',f'Tras un corte se recupera la vista de {k} sin perder la selección ni duplicar acciones','Cubre uso con conectividad intermitente')
    step('Integración',f'Verificar en Android el flujo «{title}»',f'Con la API desplegada se confirma {good}. Se contrasta el caso «{bad}»','Cierra el flujo antes de habilitar sus dependientes','S')
    for dom,t,v in hooks.pop(k,[]):
        area='Servidor' if dom=='G' else 'Go' if t.startswith(('Autenticar','Distribuir','Emitir','Aislar','Limitar','Definir')) else 'Integración' if t.startswith(('Probar','Ensayar','Verificar')) else 'Flutter'
        add(dom,k,t,v,area,'Completa el recorrido de '+scope,k,'M',ref)
for w in range(1,6):
    todo=[k for k,s in spec.items() if s[0]==w]
    prev=''
    while todo:
        ready=[k for k in todo if all(x in done for x in spec[k][-1].split()) and (k!='activas' or 'panel' in done) and (k!='reportar' or 'curadores' in done) and (k!='avatar' or 'buscar' in done) and (k!='wallet' or 'proyeccion' in done)]
        assert ready,todo
        k=next((x for x in ready if spec[x][1][0]!=prev),ready[0])
        build(k);prev=spec[k][1][0];todo.remove(k)
assert not hooks
# Alternar áreas entre recorridos independientes respetando el grafo.
ordered=[];seen=set()
for wave in range(6):
    pending=[r for r in rows if r[1]==wave]
    active={}
    while pending:
        available=[r for r in pending if r[10]=='—' or set(r[10].split(', '))<=seen]
        assert available
        if wave:
            choices=[r for r in available if r[4] in active or len(active)<3]
            r=min(choices or available,key=lambda x:(active.get(x[4],0),x[0]))
            active[r[4]]=len(ordered)+1
        else:r=available[0]
        pending.remove(r)
        if not any(x[4]==r[4] for x in pending):active.pop(r[4],None)
        seen.add(r[2]);ordered.append(r)
# Go se instala y prueba en el servidor ARM64 antes de crear el módulo.
go = next(r for r in ordered if r[2]=='G002')
ordered.remove(go)
go[10] = 'G004'
ordered.insert(1+next(j for j,r in enumerate(ordered) if r[2]=='G004'),go)
rows=proteger(ordered,ids)
seen=set()
for r in rows:
    assert r[2] not in seen and set(r[10].split(', ')) - {'—'} <= seen, r
    seen.add(r[2])
for j,r in enumerate(rows,1):r[0]=j
cols=['Paso','Ola','ID','Referencia','Flujo','Área','Tamaño','Entregable','Motivo','Criterio de aceptación','Dependencias','Entrega','Estado','SHA GitHub','Evidencia','Control de seguridad']
if (out/'seguimiento.csv').exists():
    with (out/'seguimiento.csv').open(encoding='utf-8-sig') as old:
        assert all(r[12:15]==['Pendiente','',''] for r in list(csv.reader(old,delimiter=';'))[1:]),'Hay seguimiento registrado. Presérvalo antes de regenerar.'
with (out/'seguimiento.csv').open('w',encoding='utf-8-sig',newline='') as f:
    writer=csv.writer(f,delimiter=';');writer.writerow(cols);writer.writerows(rows)
names=['Cimientos y diseño','Primer recorrido de extremo a extremo','Estabilidad y moderación','Identidad y comunidades','Retención y gamificación','Multimedia y economía opcional']
def save(name,lines):
    (out/name).write_text('\n'.join(lines)+'\n',encoding='utf8')
n=len(rows)
intro=f"""# Amino · Roadmap de desarrollo

**{n:,} micromilestones en seis olas** · 186 recorridos funcionales · Todo pendiente de ejecución.

Lee la [política de seguridad obligatoria](../SECURITY.md) antes de empezar. Cada ID incluye su control mínimo y requiere evidencia. Los 24 ID SEC añaden controles específicos y revisiones de cierre.

Empieza por [la Ola 0](ola-0.md). El número de paso da el orden recomendado. Para trabajar en paralelo, elige cualquier ID de la ola activa con todas sus dependencias completas. Las referencias como C.4 corresponden a la especificación. Los ID como C004 identifican trabajo individual.

[Índice maestro por dominio](indice.md) · [Seguimiento en CSV](seguimiento.csv) · [Especificación original ampliada](../especificacion.md)

| Ola | Alcance | Pasos | Cantidad | Horas estimadas |
|---|---|---:|---:|---:|""".replace(f'{n:,}',f'{n:,}'.replace(',','.'))
main=[intro];index=['# Índice maestro','', '[Roadmap](README.md) · [Seguimiento](seguimiento.csv)','']
for wave,title in enumerate(names):
    batch=[r for r in rows if r[1]==wave]
    main.append(f'| {wave} | [{title}](ola-{wave}.md) | {batch[0][0]}–{batch[-1][0]} | {len(batch)} | {sum(dict(XS=1,S=2,M=4)[r[6]] for r in batch)} |')
    lines=[f'# Ola {wave} · {title}','','[Guía y reglas de entrega](README.md) · [Índice](indice.md) · [Seguimiento](seguimiento.csv)','',f'{len(batch)} pasos. Cada ID aplica la [política de seguridad](../SECURITY.md) y requiere pruebas, commit propio y push verificado. P añade despliegue y verificación en el servidor una vez habilitado. F incluye prueba Flutter. R registra la evidencia correspondiente.','']
    for j,(num,w,i,ref,k,a,z,t,why,v,dep,delivery,estado,sha,evidencia,control) in enumerate(batch):
        if j%30==0:lines+=['',f'## Pasos {num}–{min(num+29,batch[-1][0])}','']
        lines += [f'### {i} · {t}', '',f'Paso {num} · {a} · {z} · {delivery} · {k} · Depende de {dep}', '',f'{why}. **Aceptación** — {v}.', '', f'**Seguridad** — {control}','']
    save(f'ola-{wave}.md',lines)
main+=['',"""## Cómo cerrar cada ID

1. Aplica la política de seguridad y registra la prueba del control en Evidencia. Ejecuta las pruebas del cambio y comprueba su criterio de aceptación. XS estima 1 hora, S 2 horas y M 4 horas. Incluye la entrega. Si supera cuatro horas, divide el trabajo antes de empezar.
2. Crea un commit propio con el formato `[ID] descripción` y haz push a [GammaYoshimura/amino](https://github.com/GammaYoshimura/amino) en main. El repositorio parte vacío. Verifica el SHA en el remoto antes de cerrar cada ID, también para documentación. No acumules cambios hasta el fin de la ola.
3. **P** implica instalar o desplegar el cambio aplicable mediante `ssh amino`. Durante la preparación, verifica cada componente por separado. Desde que exista servicio, comprueba la revisión activa, su salud y la función modificada. **F** requiere la prueba pertinente en Flutter. **R** requiere guardar el resultado de la revisión o prueba. Si un ID de cualquier tipo modifica el servidor, aplica también P.
4. Registra el SHA y una evidencia sin secretos en la copia de trabajo del CSV. Un fallo de prueba, push o despliegue deja la tarea pendiente. Conserva el seguimiento fuera del commit cuyo SHA se registra.

## Decisiones de planificación

- Frontend íntegramente en Flutter y Dart con Android primero. Flutter ya está instalado. Ejecuta las pruebas necesarias sin reinstalarlo ni hacer diagnósticos rutinarios.
- Go y PostgreSQL en Ubuntu 26.04 recién instalado con 2 vCPU y 2 GB de RAM. Instala en el servidor las dependencias de ejecución, Nginx, systemd y Certbot para Let's Encrypt. El dominio es `amino.albertosolar.me`. Mantén PostgreSQL local y usa disco con cuotas. Redis queda condicionado a mediciones.
- Las rutas /v1 son propuestas de contrato. Las operaciones de mensajería comparten la lógica Go con WebSocket. Usa WSS para la entrega en vivo. En lecturas paginadas usa cursor estable. En operaciones locales como descargas, el servidor solo autoriza la lectura y Flutter guarda el archivo. Nunca persistas códigos de recuperación, contraseñas ni tokens en claro.
- Los pasos de correo, push y retransmisión externa requieren configurar un proveedor antes de probar envíos reales. Usa cuentas y dispositivos de prueba. La Ola 5 plantea puntos virtuales sin dinero real y limita los directos a la capacidad medida.
- Las tareas se han generado a partir de recorridos con patrones comunes para consultas y cambios. Ajusta los contratos y estimaciones al implementar. Las dependencias se han comprobado por ID y orden, sin ejecutar la aplicación.
"""]
save('README.md',main)
for d,name in zip(['A','B','C','D','E','F','G','UI','SEC'],['Global','Comunidad','Contenido','Chat','Perfil y reputación','Moderación','Infraestructura','Diseño','Seguridad transversal']):
    index += [f'## {d} · {name} ({ids[d]})','','| ID | Referencia | Paso | Ola | Tamaño | Entregable |','|---|---|---:|---:|---|---|']
    for num,w,i,ref,k,a,z,t,*_ in sorted(rows,key=lambda x:x[2]):
        if re.sub('[0-9]','',i)!=d:continue
        anchor=re.sub(r'[^\w -]','',i.lower()+' · '+t.lower()).replace(' ','-')
        index.append(f'| [{i}](ola-{w}.md#{anchor}) | {ref} | {num} | {w} | {z} | {t} |')
    index.append('')
save('indice.md',index)
print(n,ids,Counter(r[1] for r in rows))

