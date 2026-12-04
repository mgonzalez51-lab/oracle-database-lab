He leído la política de uso de IA de la asignatura.

# Declaración de uso de IA · Lab 6 · E007

<!--
CÓMO SE RELLENA (léelo y borra este comentario si quieres; el script de evaluación lo ignora)
- La PRIMERA línea es obligatoria y no se toca: «He leído la política de uso de IA de la asignatura.»
- Copia este archivo como docs/bitacora/lab6-ia.md (junto a lab6-respuestas.md) y pon tu código en el título.
  Cada laboratorio tiene el suyo: en el Lab 7 será docs/bitacora/lab7-ia.md.
- Si NO has usado IA: deja solo la línea «No he usado IA.» y borra la entrada de ejemplo.
- Si la has usado: borra la línea «No he usado IA.» y escribe UNA entrada por cada uso, con los 7 campos.
  Un campo vacío es una entrada incompleta (D3: −0,5 por entrada).
- Preguntar a la IA como tutor o corregir la ortografía de un texto propio está permitido: decláralo también.
  Si no copiaste código, escribe «no aplica» en «Código recibido» y en «Evidencia de ejecución» (no cuentan como vacíos).
  Los demás campos son siempre obligatorios.
- Una entrada con TODOS los campos vacíos (la de ejemplo sin tocar) no cuenta: se ignora.
- El código copiado de una IA puntúa si lo EJECUTAS en tu contenedor, lo EXPLICAS con tus palabras,
  dices para qué lo usaste y adjuntas aquí el código y el prompt LITERAL.
-->

Si he usado IA.

# Apartado A

## Entrada 1
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
vamos a empezar la práctica desde 0 quiero que tengamos en cuenta lo que se comenta en la rúbrica de evaluación, lo que vamos a hacer es que me vas a guiar en la práctica siguiendo los pasado del pdf y explicándome lo pasos adicionales que harías para entender todo lo que se esta haciendo con el comando que se podría ejecutar y el porque luego yo decidiré como hago esos pasos adicionales ya que siguiendo lo que se dice sobre el uso de la ia es como se tiene que hacer pero así lo hago de forma interactiva.

```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
git log --oneline --decorate -5
docker ps --filter name=oralab-26ai --format '{{.Names}} {{.Status}}'
ls -1d backups/*

```
- **Dónde lo usé (parte, script o pregunta): ** A.1
- **Propósito (para qué lo necesitaba):** He querido ir un poco más allá en las comprobaciones iniciales y he usado esos 3 comandos para comprobar que la práctica en git esta en el punto de partida, que el contenedor docker esta sano y para cumplir con lo requerimientos de seguridad saber que posible backup tendria.
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 1.hace un confirmación de que la rama main esta situada en merge de Lab5, 2.únicamente verifica que el contenedor esta sano, 3.me devuelve los diferentes puntos de guardado por si tuviera que volver a atrás por algún fallo o perdida importante por seguridad.
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261201T075700Z_00x-punto-partida.script.log

## Entrada 2
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié las capturas)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
cp -r ~/kit-lab6/repo-kit/{scripts,config,docs} .
git status --short
git diff --stat
git diff scripts/ops/ro.sh
echo "$EVID_LAB6"; type ts
```
- **Dónde lo usé (parte, script o pregunta): ** A.2
- **Propósito (para qué lo necesitaba):** El primero para copiar el contenido del kit mediante comando, los demás comprobaciones previas y posteriores de los commits que van un poco más alla de la práctica.
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 1. copia todo el contenido del kit y lo pone en el repositorio, 2. es información sobre lo que va a quitar o modificar el kit antes de que se realice el commit, 3. sobre cada archivo dice las lineas que se eliminan y las que se añaden, es decir los cambios, 4. comando que usaremos bastante ya que genera la carpeta spool en la que se almacenan los cambios pendientes de procesar y así se ven los cambios más linea por linea, 5. el primero se usa para verificar que la variable contiene las evidencias y el segundo para comprobar que se carga sobre la sesión actual
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261201T075700Z_00x-punto-partida.script.log

## Entrada 3
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié las capturas)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
git check-ignore -v config/.env
git check-ignore login.sql || echo "login.sql SÍ se versiona"
docker exec oralab-26ai tail -6 /opt/oracle/product/26ai/dbhomeFree/sqlplus/admin/glogin.sql
( . config/.env; for v in APP_ACADEMIA_PWD ANA_GARCIA_PWD; do p="${!v}"; [[ ${#p} -ge 12 && $p =~ [A-Z] && $p =~ [a-z] && $p =~ [0-9] && $p =~ [^A-Za-z0-9] && $p != *\"* ]] && echo "$v: cumple" || echo "$v: REVISAR"; done )
```
- **Dónde lo usé (parte, script o pregunta): ** A.3
- **Propósito (para qué lo necesitaba):** verificación de que la contraseña cumple con la estructura de seguridad, verificar que no hay credenciales en .env como dicen las buenas prácticas, asegurar que no haya archivos en ignore que se tienen que versionar y ver que se ha escrito en glogin.sql
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 1. es mejor saber si los credenciales que he puesto cumplen antes de avanzar en la práctica, 2. importante por seguridad que no se suba ningún credencial a github (buenas prácticas), 3. hay que asegurar que se deplegan los archivos y carpetas importantes, 4. se va a usar glogin así que es importante saber lo que escribe en docker
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261201T080025Z_00x-secretos.script.log

## Entrada 4
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié las capturas)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
head -3 docs/bitacora/lab6-ia.md
git ls-files | grep -E '^(\.claude/|CLAUDE\.md|AGENTS\.md|\.cursor/)' || echo "Ninguno versionado"
git log --all --format='%(trailers:key=Co-authored-by)' | grep -i -E 'claude|copilot|codex|cursor|gpt' || echo "Historial sin coautores de IA"
python3 scripts/ops/autoria.py --alumno "$(set -a; . config/.env >/dev/null 2>&1; printf '%s' "$ESTUDIANTE")"
```
- **Dónde lo usé (parte, script o pregunta): ** A.4
- **Propósito (para qué lo necesitaba):** comprobar que le cabezado se ha redactado bien en la bitacora de uso de ia, comprobar existencia archivos de ia nativos, asegurar que no hay coautores, pasar el corrector. Comprobaciones iniciales básicamente.
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 1. Lo uso para verificar que se ha cambiado correctamente el cabecero con mi código E007 como se me dio en el campus, 2. asegurarme de que no existe ningún archivo de IA nativo tipo .claude, claude.md etc..., 3. asegurarme de que no hay coautores de IA aunque no los he usado como tal, 4. Pasar el script que se ha facilitado de autoria para asegurame de que este todo correcto.
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261202T151423Z_00x-agentes.script.log

## Entrada 5
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié las capturas)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
B=$(ls -d backups/*_lab6-inicio | tail -1)
(cd "$B" && sha256sum --check SHA256SUMS)
du -sh backups/*_lab6-inicio
grep -c '^FILE' "$B/inventario.txt"
docker exec oralab-26ai du -sh /opt/oracle/oradata/* /opt/oracle/oradata/FREE/* 2>/dev/null | sort -h | tail -8
```
- **Dónde lo usé (parte, script o pregunta): ** A.5
- **Propósito (para qué lo necesitaba):** hacer un comprobación general de la copia de docker y dar una explicación de su creciemiento.
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 1. hace un listado de las copias que hay pero no entra en ellas y se guarda en la variable la más reciente porque le nombre empieza por fecha, 2. se comprueba la huella SHA-256 que tiene cada archivo y lo compara con la anterior, 3. es una comparación del tamaño y com ha crecido, 4. se usa para ver la cantidad de veces que que hay una linea que empieza por FILE en el inventario, 5. es para comprobar el tamaño de las carpetas y archivos se miran los 8 mayores para saber donde esta el crecimiento en el contenedor y ver si tiene sentido que en ese caso si porque es el archivelog
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261202T163547Z_00x-verificar-copia.script.log

# Apartado B

## Entrada 6
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
Si, dame el sql
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```sql
scripts/lab6/01x-turno-detalle.sql

```
- **Dónde lo usé (parte, script o pregunta): ** B.1 y B.2
- **Propósito (para qué lo necesitaba):** Lo importante es conocer el porque de los errores y así poder dar una explicación al crecimiento así sabemos que automatización se procesa.
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
1. Comprueba que la evidencia tenga el nombre que deberia.
2. hace una lectura del alert log es decir de la tabla que tenemos V$DIAG_ALERT_EXT y recoge las últimas 24 horas de ahí saca los ORA para comprobar los errores y con un regex se imprime el mensaje.
3. Primero V$RECOVERY_FILE_DEST mira cual es el límite de FRA, lo que se puede usar y lo que se puede recuperar y luego V$RECOVERY_AREA_USAGE hace una repartición por tipo.
4. hace un comprobación para saber cuando se han ejecutado las tareas de mantenimiento automaticas y si han finalizado bien.
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261202T165552Z_01x-turno-detalle.script.log

# Apartado C

## Entrada 7
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié la captura del commit de la Parte B)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
{ bash scripts/ops/cabecera.sh 02x-spfile-previo; printf '%s\n' "SET LINESIZE 120 PAGESIZE 50 FEEDBACK OFF" "COLUMN name FORMAT A28" "COLUMN value FORMAT A20" "SELECT name, NVL(value, '(sin fijar)') AS value, isspecified FROM v\$spparameter WHERE name IN ('db_files', 'processes', 'sort_area_size', 'undo_retention', 'resumable_timeout') ORDER BY name;" | docker exec -i oralab-26ai sqlplus -s / as sysdba; } | tee "$EVID_LAB6/script/$(ts)_02x-spfile-previo.script.log"
```
- **Dónde lo usé (parte, script o pregunta): ** C.1
- **Propósito (para qué lo necesitaba):** hacer una comprobación antes de lanzar el script para verificar que se cumple con la base que deberia tener, porque viene de los Labs 3 a 5 y no de una imagen nueva.
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
1. Comprueba los nombres exactos de las cuatro evidencias de la Parte C con ls "$EVID_LAB6"/script/*_02*. Los he puesto a partir de la hora de la cabecera y pueden variar en un segundo.
2. printf '%s\n' "…" "…" imprime cada argumento en una línea: así se genera un pequeño script SQL sin crear un archivo, y se pasa por tubería a sqlplus -s / as sysdba dentro del contenedor (-s silencioso, / as sysdba autenticación del sistema operativo, sin contraseña).
3. v\$spparameter: es para evitar que se expanda el parametro.
4. V$SPPARAMETER muestra lo que hay en el SPFILE y ISSPECIFIED = TRUE significa que alguien lo ha dejado fijado. NVL(value, '(sin fijar)') deja un texto que se puede leer cuando el texto es nulo.
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261202T174850Z_02x-spfile-previo.script.log

## Entrada 8
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié la captura de la salida de 02x-spfile-previo)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
bash scripts/lab6/02-pfile-so.sh comparar | tee "$EVID_LAB6/script/$(ts)_02-pfile-comparar.script.log"
```
- **Dónde lo usé (parte, script o pregunta): ** C.1
- **Propósito (para qué lo necesitaba):** Solo se ha ñadido el tee para que se guarde la salida
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
es para que además de guardar los PFILE haga un recuento de las lineas y un listado de los PFILE del SPFILE
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261202T175006Z_02-pfile-comparar.script.log

## Entrada 9
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié las capturas de 02-parametros y de 02-pfile-so.sh comparar)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
{ bash scripts/ops/cabecera.sh 02x-estados-previo; printf '%s\n' "SET LINESIZE 120 PAGESIZE 50 FEEDBACK OFF" "COLUMN con_name FORMAT A12" "COLUMN state FORMAT A10" "SELECT con_name, state FROM cdb_pdb_saved_states;" "SELECT COUNT(*) AS sesiones_usuario_freepdb1 FROM v\$session s JOIN v\$containers c ON c.con_id = s.con_id WHERE c.name = 'FREEPDB1' AND s.type = 'USER';" | docker exec -i oralab-26ai sqlplus -s / as sysdba; } | tee "$EVID_LAB6/script/$(ts)_02x-estados-previo.script.log"
```
- **Dónde lo usé (parte, script o pregunta): ** C.2
- **Propósito (para qué lo necesitaba):** comprobar en que afecta si se reinicia la base de datos
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
es para comprobar si es posible cerrar y luego reiniciar la base de datos sin que afecte a los clientes. La primera se comprueba que este guardado el estado de apertura, la segunda que no hay usuarios conectados.
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261202T175220Z_02x-estados-previo.script.log

## Entrada 10
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié las capturas de la salida de 02-estados-pdb.sh)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
bash scripts/ops/ro.sh scripts/lab6/02x-ventana-arranque.sql | tee "$EVID_LAB6/script/$(ts)_02x-ventana-arranque.script.log"
```
- **Dónde lo usé (parte, script o pregunta): ** C.3
- **Propósito (para qué lo necesitaba):** Es una segunda comprobación a la validación 
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
1. SESSIONTIMEZONE zona en la que se encuentra la sesión, DBTIMEZONE la zona de la db o la base,STARTUP_TIME fecha sin hora y STARTUP_TIME la zona en la que esta el servidor
2. Errores de los últmimos 30 minutos

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261202T181154Z_02x-ventana-arranque.script.log

# Apartado D

## Entrada 11
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié la captura de autoria.py y del commit --amend de la Parte C)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
bash scripts/ops/sysdba.sh scripts/lab6/03x-previo.sql "$EVID_LAB6/script/$(ts)_03x-previo.script.log"
```
- **Dónde lo usé (parte, script o pregunta): ** D
- **Propósito (para qué lo necesitaba):** Hacer una comprobación de que la base cumple con lo suponen que tiene los scripts además saber el estado de la fila 101 antes
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
1. ls "$EVID_LAB6"/script/*_03* nombre del script como en los demás aprtados
2. ALTER SESSION SET CONTAINER = FREEPDB1: como dice el comando altera osea que cambiamos la PDB para ver sus servicios, usuarios y tablas porque SYSDBA entra ne la raíz
3. ver el estado de la fila 101
4. DBA_CONSTRAINTS con CONSTRAINT_TYPE = 'C' son las reglas CHECK; SEARCH_CONDITION_VC es su condición en texto, se excluyen las de IS NOT NULL.

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261202T190944Z_03x-previo.script.log

# Apartado E

## Entrada 12
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié la captura del commit de la Parte D)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
bash scripts/ops/sysdba.sh scripts/lab6/04x-bloques-pedido.sql "$EVID_LAB6/script/$(ts)_04x-bloques-pedido.script.log"
```
- **Dónde lo usé (parte, script o pregunta): ** E.3, interpretar el delta
- **Propósito (para qué lo necesitaba):** En vez de copiar sin explicar el número de lecturas por recorrido he preferido comprobar de donde sale
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
1. ls "$EVID_LAB6"/script/*_04* nombre del script como en los demás aprtados
2. DBA_TABLES.BLOCKS: cantidad de bloques que estan po debajo de la HWM según los números de las estadisticas
3. NUM_ROWS: filas
4. LAST_ANALYZED: en que momento han sido analizadas
5. DBA_SEGMENTS.BLOCKS: los difrentes bloques que estan asignados al segmento, se unen por propietario y por el nombre.

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261202T193330Z_04x-bloques-pedido.script.log

# Apartado F

## Entrada 13
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié la captura del commit de la Parte E)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
bash scripts/ops/sysdba.sh scripts/lab6/05x-previo.sql "$EVID_LAB6/script/$(ts)_05x-previo.script.log"
```
- **Dónde lo usé (parte, script o pregunta): ** F, antes de scripts/lab6/05-almacenamiento.sql
- **Propósito (para qué lo necesitaba):** Lo he usado para crear una datafile con una ruta fija y borrar CARGA_HIST si existiera porque en la parte F si se crea un redo y un FRA lleno daba un ora que no esperabamos
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
1. ls "$EVID_LAB6"/script/*_05* nombre del script como en los demás aprtados
2. La primera consulta con V$RECOVERY_FILE_DEST nos dice el límite, el uso y lo que se puede recuperar de la FRA
3. La segunda y la tercera que esta dentro de FREEPDB1 mira si un datafile con academia_hist en el nombre (DBA_DATA_FILES) o si existiera el tablaspace además mira si hay CARGA_HIST (DBA_USERS)

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261202T195835Z_05x-previo.script.log

## Entrada 14
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié las capturas de 05x-previo y de 05-almacenamiento)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
bash scripts/ops/ro.sh scripts/lab6/05x-resumable-alert.sql | tee "$EVID_LAB6/script/$(ts)_05x-resumable-alert.script.log"
```
- **Dónde lo usé (parte, script o pregunta): ** F, antes de scripts/lab6/05-almacenamiento.sql
- **Propósito (para qué lo necesitaba):** Ver un poco más alla en los logs que es lo que ha pasado
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
Lo que hace es leer la tabla que contiene el alert log V$DIAG_ALERT_EXT y toma los mensajes solo de los últimos 30 minutos.

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261202T200152Z_05x-resumable-alert.script.log

## Apartado G

## Entrada 15
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié la captura de autoria.py y del commit --amend de la Parte F)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
bash scripts/ops/sysdba.sh scripts/lab6/06x-deuda-antes.sql "$EVID_LAB6/script/$(ts)_06x-deuda-antes.script.log"
```
- **Dónde lo usé (parte, script o pregunta): ** G.1, antes de scripts/lab6/06-gobierno-acceso.sh
- **Propósito (para qué lo necesitaba):** Saber antes de hacer nada la deuda de acceso para poder comparlo
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
1. ls "$EVID_LAB6"/script/*_06* nombre del script como en los demás aprtados
2. Se consultan los roles, los sitemas directos y los privilegios de APP_ACADEMIA antes de hacer el apartado
3. Saber si existian los roles ya de antes
4. comprobar si existe ADMIN_ACADEMIA.ACA_ASIGNATURAS que luego se usará para la cascada

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261203T155537Z_06x-deuda-antes.script.log

## Entrada 16
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié las capturas de 06x-deuda-antes, 06-gobierno-acceso y 06-probar-acceso)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
bash scripts/ops/sysdba.sh scripts/lab6/06x-auditoria.sql "$EVID_LAB6/script/$(ts)_06x-auditoria.script.log"
```
- **Dónde lo usé (parte, script o pregunta): ** G.1, antes de scripts/lab6/06-gobierno-acceso.sh
- **Propósito (para qué lo necesitaba):** realizar una auditoria para saber que todo esta como se esperaba en la anterior.
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
1. se hace una lista de las políticas de auditoría que hay activas y se registran los exitos y los fallos
2. se hace un filtro con ANA_GARCIA para comparar
3. Alteraciones sobre ANA_GARCIA
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261203T155948Z_06x-auditoria.script.log

# Apartado H

## Entrada 17
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié la captura del commit de la Parte G)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
bash scripts/ops/sysdba.sh scripts/lab6/07x-previo.sql "$EVID_LAB6/script/$(ts)_07x-previo.script.log"
```
- **Dónde lo usé (parte, script o pregunta): ** H.1, antes de scripts/lab6/07-objetos.sql
- **Propósito (para qué lo necesitaba):** Asegurarme de que se conoce el estado actual del entorno y que esta preparado as`´i se que cambios ha hehco el apartado
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
1. ls "$EVID_LAB6"/script/*_07* nombre del script como en los demás apartados
2. el parametro de la papelera es decir recyclebin que hay en el FREEPDB1
3. ver que objetos estaban ya en la papelera de ADMIN_ACADEMIA 
4. que objetos es decir cantidad de objetos son invalidos en el esquema
5. ver si el propietario es de la tabla (ADMIN_ACADEMIA) es capaz de usar el espacio necesario para hacer una copia para ello lo vemos y sio tiene el provilegio.
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261203T162252Z_07x-previo.script.log

## Entrada 18
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié las capturas de 07x-previo y de 07-objetos)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
{ bash scripts/ops/cabecera.sh 07x-rman-politica; docker exec -i oralab-26ai rman target / <<'RMAN'
SHOW RETENTION POLICY;
SHOW ARCHIVELOG DELETION POLICY;
LIST BACKUP SUMMARY;
EXIT
RMAN
} | tee "$EVID_LAB6/script/$(ts)_07x-rman-politica.script.log"
```
- **Dónde lo usé (parte, script o pregunta): ** H.3, inventario de archivos críticos (FRA y copias)
- **Propósito (para qué lo necesitaba):** Saber  porque esta aumentando el tamaño ocupado en la FRA y también la política de seguridad de Oracle
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
1. rman target /: Conecta a la herramienta de recuperación para saber como se están gestionando las copias de seguridad
2. SHOW y LIST: son comandos de lectura para ver y listar
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261203T162607Z_07x-rman-politica.script.log

## Entrada 19
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié las capturas de 07-memoria, 07-archivos-criticos, 07x-rman-politica y 07-adr-trazas)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
{ bash scripts/ops/cabecera.sh 07x-rman-copias; docker exec oralab-26ai ls -ld /opt/oracle/product/26ai/dbhomeFree/dbs; docker exec -i oralab-26ai rman target / <<'RMAN'
SHOW CONTROLFILE AUTOBACKUP;
LIST BACKUP OF DATABASE SUMMARY;
LIST BACKUP OF ARCHIVELOG ALL SUMMARY;
LIST BACKUP OF CONTROLFILE SUMMARY;
EXIT
RMAN
} | tee "$EVID_LAB6/script/$(ts)_07x-rman-copias.script.log"
```
- **Dónde lo usé (parte, script o pregunta): ** H.3, interpretación de «¿Hay copia RMAN reciente?» y del ls de dbs
- **Propósito (para qué lo necesitaba):** quiero tener conocimiento de donde están almacenados los archivos criticos de Oracle y saber ver la diferencia entre la copia de seguridad de toda la base de datos y la de archivos de configuración y control
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
1. ls -ld: enseña solo la entrada de dbs no su contenido
2. SHOW CONTROLFILE AUTOBACKUP: después de cada cam,bio se hace una copia de seguridad minutos después, esto la muestra
3. LIST BACKUP OF DATABASE SUMMARY: resumen de las copias de seguridad que tiene la base de datos
4. LIST BACKUP OF ARCHIVELOG ALL SUMMARY: te deja ve rlas copias de seguridad que tienen los archivelogs
5. LIST BACKUP OF CONTROLFILE SUMMARY: copias de seguridad del controlfile
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261203T162846Z_07x-rman-copias.script.log

# Apartado I

## Entrada 20
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié la captura de autoria.py y del commit de la Parte H)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
bash scripts/lab6/08-guardia.sh incidente N | tee "$EVID_LAB6/script/$(ts)_08-incN-ticket.script.log"
bash scripts/ops/app.sh scripts/lab6/08x-app-conecta.sql | tee "$EVID_LAB6/script/$(ts)_08x-app-incN.script.log"
for f in "$EVID_LAB6"/script/*_08-incN-turno.script.log; do mv "$f" "${f/incN-turno/base-turno}"; done
for f in "$EVID_LAB6"/script/*_08-diagnostico-incN.script.log; do mv "$f" "${f/diagnostico-incN/diagnostico-base}"; done
```
- **Dónde lo usé (parte, script o pregunta): ** H.3, interpretación de «¿Hay copia RMAN reciente?» y del ls de dbs
- **Propósito (para qué lo necesitaba):** Es para guardar una evidencia de y poder docuemtar los incidentes así puedo demostrar que se han solucionado correctamente y reproducir los problemas desde la pespectiva d ela aplicación
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
Lo que he añadido aqui es simplemente el tee en esos scripts para guardar la evidencia.
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261203T202612Z_08x-app-inc1.script.log, docs/bitacora/lab6/evidencia/script/20261203T205136Z_08x-app-inc2.script.log, docs/bitacora/lab6/evidencia/script/20261204T181903Z_08x-app-inc3.script.log, docs/bitacora/lab6/evidencia/script/20261203T202156Z_08-inc1-ticket.script.log, docs/bitacora/lab6/evidencia/script/20261203T195810Z_08-base-turno.script.log

## Entrada 21
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié las capturas de la validación del incidente 1 y del ticket y el diagnóstico del incidente 2)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
{ bash scripts/ops/cabecera.sh 08-inc2-listener; docker exec oralab-26ai lsnrctl status; } | tee "$EVID_LAB6/script/$(ts)_08-inc2-listener.script.log"
```
- **Dónde lo usé (parte, script o pregunta): ** I.3, diagnóstico del incidente 2 (INC-602)
- **Propósito (para qué lo necesitaba):** Ver si el problema que teniamos era por el listener o el servicio
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
lsnrctl status: le hace la pregunta directamente al listener sobre que servicios conoce del contenedor y para que instancia y se guarda con tee como antes.
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261203T202802Z_08-inc2-listener.script.log

## Entrada 22
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
(sin texto: envié las capturas del ticket, el diagnóstico y el síntoma del incidente 3)
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
bash scripts/ops/sysdba.sh scripts/lab6/08x-auditoria-inc3.sql "$EVID_LAB6/script/$(ts)_08x-auditoria-inc3.script.log"
```
- **Dónde lo usé (parte, script o pregunta): ** I.4, diagnóstico del incidente 3 (INC-603)
- **Propósito (para qué lo necesitaba):** Saber sobre el porque esta bloqueada la cuenta, cuando se ha hecho y quien ha sido antes de hacer nada
- **Qué hace (con mis palabras; línea a línea si es SQL corto): ** 
1. hace lo mismo que 06x-auditoria pero en las últimas 2 horas de APP_ACADEMIA
2. la conexiones LOGON que ha tenido la app en las últimas dos horas
3. Alteraciones de los usuarios en la app
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** docs/bitacora/lab6/evidencia/script/20261203T202802Z_08-inc2-listener.script.log