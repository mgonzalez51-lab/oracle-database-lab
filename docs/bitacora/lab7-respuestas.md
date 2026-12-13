# Laboratorio 7 · Respuestas · E007

<!--
CÓMO SE RELLENA
- Copia este archivo como docs/bitacora/lab7-respuestas.md y pon tu código en el título.
- Responde con TUS números: cada respuesta cita el archivo de evidencia de donde sale (docs/bitacora/lab7/evidencia/...).
  Una cifra sin evidencia no puntúa. Las cifras del PPTX son de referencia: las tuyas serán parecidas, no iguales.
- 3 a 6 líneas por pregunta. No pegues salidas enteras: el archivo de evidencia ya las tiene.
- No borres los títulos: scripts/lab7/09-verificacion-final.sh comprueba que están todos.
-->

Las rutas de las evidencias son dentro de la carpeta, es decir es la continuación `docs/bitacora/lab7/evidencia/`.

## Parte B · C01 · Más sesiones no es más rendimiento

**1. ¿Cuántas llamadas por segundo y qué p95 tuviste con 1, 2 y 8 sesiones? ¿Qué número de sesiones recomiendas y por qué?**

Después de realizarla vi que con 1 sesión eran 6,6 llamadas por segundo y con un p95 de 162,1 ms, para 8 sesiones 11,6 y 1144,9 respectivamente y con 2, 11,1 y 195. Mi recomendación es las 2 sesiones principalmente porque es casi lo mismo que 8 sesiones pero el p95 es mucho más bajo además es el CPU_COUNT de la base, es decir que a partir de 2 las demás no trabajan mucho solo dan más cola prácticamente. "casos/20261212T165256Z_C01_entender.txt", "casos/20261212T165615Z_C01_validar.txt"

**2. ¿Qué evento domina con 8 sesiones y qué significa en Oracle Free?**

Domina resmgr:cpu quantum con 237 de las 320 muestras que es el 74,1 %. Es la espera del Resource Manager que en Oracle Free limita la instancia a 2 CPU entonces cuando hay más sesiones listas que CPU las que no tienen turno se quedan esperando ahí. El AAS fue 7,8 con CPU_COUNT 2 y las 83 muestras en CPU en los ~41 s de la tanda dan unas 2 sesiones en CPU de media, es decir que la CPU estaba llena y lo demás era cola. "casos/20261212T165257Z_C01_diagnosticar.txt"

**3. Comprueba la ley de Little (N = X · R) con tus tres medidas.**

Con 1 sesión 6,6 · 0,149 s da 0,98, con 2 sesiones 11,1 · 0,178 s da 1,98 y con 8 sesiones 11,6 · 0,680 s da 7,88 así que se cumple en las tres. Lo que nos dice es que cuando X ya no sube porque la CPU está saturada cada sesión que se añade solo hace crecer R. "casos/20261212T165616Z_C01_observar.txt"

## Parte C · C03 · Literales y análisis completos

**1. Análisis completos y tiempo con literales, con variables de enlace y con CURSOR_SHARING = FORCE (tus cifras).**

Después de realizarla vi que con literales eran 5047 hard parses y 3050 ms para 5000 fichas con el 83 % del tiempo analizando, con variables de enlace 31 y 140 ms respectivamente y con FORCE 28 y 200 ms. Con variables va mucho más rápido y FORCE alivia bastante pero sigue siendo más lento que con variables porque Oracle tiene que recibir cada texto distinto y cambiar el literal por :SYS_B_0 antes de buscar el cursor. "casos/20261212T170324Z_C03_diagnosticar.txt", "casos/20261212T170601Z_C03_observar.txt"

**2. ¿Por qué FORCE es un puente y no la solución? ¿Qué ve el DBA en V$SQL que lo delata (FORCE_MATCHING_SIGNATURE)?**

Porque cambia todos los literales de la sesión, el servicio o la PDB incluso los que el optimizador necesita para elegir bien con un histograma además deja la aplicación igual de mal escrita, es decir que es un parche que se documenta y se quita cuando llega la versión con variables. En V$SQL lo que lo delata es una sola FORCE_MATCHING_SIGNATURE (14573098645096361820) con 1482 SQL_ID distintos ejecutados una vez cada uno. "casos/20261212T170324Z_C03_diagnosticar.txt"

## Parte C · C04 · El informe que se desborda a TEMP

**1. Bloques de TEMP, tipo de pasada y tiempo del informe antes y después. ¿Qué hacía el disparador de logon?**

Antes escribía y leía 5456 bloques de TEMP (42,6 MB) en una pasada (1 PASS) y tardaba 2090 ms, quitando el disparador el informe completo bajó a 660 ms sin tocar TEMP y con FETCH FIRST 100 a 80 ms en OPTIMAL. El disparador T6.C04_LEGADO al conectar T6_INF ponía workarea_size_policy = MANUAL y sort_area_size = 1 MB entonces la ordenación necesitaba 48 MB y solo tenía 1 MB aunque la instancia deja hasta 100 MB por área de trabajo. "casos/20261212T170700Z_C04_diagnosticar.txt", "casos/20261212T170955Z_C04_solucionar.txt"

**2. ¿Por qué el TOP 100 cabe en memoria y el informe completo no?**

Porque el completo tiene que tener el millón de filas ordenado antes de devolver la primera y eso son entre 48 y 64 MB, en cambio el TOP 100 usa SORT ORDER BY STOPKEY que va leyendo el millón pero solo guarda las 100 mejores que lleva y V$SQL_WORKAREA le da 0,0 MB. Los 80 ms que quedan son de leer la tabla no de ordenar. "casos/20261212T170956Z_C04_observar.txt"

## Parte D · C07 · EXPLAIN PLAN frente al plan real

**1. Copia el predicado que delata el problema en el plan real y explica de dónde sale.**

`filter(TO_NUMBER("CODIGO_POSTAL")=:B1)` con Peeked Binds `:B1 (NUMBER): 30038`. Sale de que la V1 pasa el código postal como NUMBER y la columna es VARCHAR2(5) entonces Oracle convierte la columna en cada fila para poder comparar y el índice IX_T6_PED_CP ya no sirve porque está sobre la columna y no sobre TO_NUMBER de la columna, además es un filter y no un access es decir que lee la fila y después comprueba. "casos/20261212T171532Z_C07_diagnosticar.txt"

**2. Lecturas y p95 de V1 y V2. ¿Por qué EXPLAIN PLAN no lo vio?**

La V1 hacía 5227 lecturas por búsqueda con un p95 de 65,7 ms y la V2 95 y 0,6 ms respectivamente, esas 95 son 3 bloques del índice y unos 91 de tabla porque el clustering factor de IX_T6_PED_CP es casi el número de filas. EXPLAIN PLAN no lo vio porque no ejecuta y trata la variable como texto así que predijo el índice con coste 94 sin saber que la aplicación mandaba un número. "casos/20261212T171531Z_C07_entender.txt", "casos/20261212T171803Z_C07_validar.txt"

## Parte D · C08 · E-Rows frente a A-Rows

**1. Estimación y filas reales antes y después del grupo de columnas. ¿En qué línea del plan se separan por primera vez?**

Se separan en la línea 3, el TABLE ACCESS de CLIENTE con `filter("C"."COMUNIDAD"='COM09')`, que estimaba 3 y salían 56 mientras que la línea 4 del índice de ciudad estaba bien con 50 frente a 56, y las de encima lo heredaban con 28 y 30 pedidos estimados frente a 599. Después del grupo de columnas la línea 3 estima 50 frente a 56 y las de encima suben solas a 496 y 500. "casos/20261212T185111Z_C08_diagnosticar.txt", "casos/20261212T185112Z_C08_solucionar.txt"

**2. ¿Por qué el optimizador multiplicaba mal las dos selectividades?**

Porque supone que CIUDAD y COMUNIDAD son independientes y hace 100 000 × 1/2000 × 1/18 ≈ 3 pero MAX_COMUNIDADES_POR_CIUDAD es 1, es decir que si ya sabes la ciudad la comunidad no filtra nada más. El grupo de columnas crea una columna virtual oculta SYS_STUBJHRJ63BYYQ61EBQAQU2TM_ que cuenta las combinaciones distintas (2000) y con eso la selectividad del par es 1/2000. "casos/20261212T185110Z_C08_entender.txt", "casos/20261212T185113Z_C08_observar.txt"

## Parte E · C12 · Estadísticas obsoletas

**1. Filas según las estadísticas y reales; método de unión y lecturas antes y después.**

Después de realizarla vi que las estadísticas decían 100 filas en CARRITO y había 200 100 con STALE = YES y 200 000 inserts en DBA_TAB_MODIFICATIONS, entonces el optimizador eligió NESTED LOOPS y fueron 200 000 visitas a la PK de PEDIDO y a la tabla con 211 376 lecturas lógicas. Después de recoger CARRITO pasó a HASH JOIN con 5923 lecturas aunque el A-Time no bajó (0,20 s y 0,27 s respectivamente) porque todo estaba en caché, por eso la medida que vale son las lecturas. "casos/20261212T185422Z_C12_diagnosticar.txt", "casos/20261212T185545Z_C12_solucionar.txt"

**2. ¿Por qué la tarea automática no lo habría arreglado a tiempo? ¿Quién debe recoger y cuándo?**

Porque la tarea automática aunque está activa recoge en la ventana de mantenimiento y solo las tablas con más del 10 % de cambios, entre semana desde las 22:00, así que una carga a las 3:00 espera a la noche siguiente y el informe de las 8:00 ya lo ha sufrido, de hecho el sábado con la ventana abierta CARRITO estaba STALE. Mi recomendación es que recoja el propio proceso de carga al terminar, solo la tabla que ha cargado y con no_invalidate => FALSE. "casos/20261212T185547Z_C12_observar.txt"

## Parte E · C13 · El ciclo de estadísticas con red

**1. Describe el ciclo que seguiste (pendientes, probar, publicar, restaurar, bloquear) con la vista que comprueba cada paso.**

Primero puse PUBLISH = FALSE y recogí con histograma en ESTADO y en DBA_TAB_PENDING_STATS vi las pendientes de las 18:57:44, luego las probé en mi sesión con optimizer_use_pending_statistics = TRUE y la estimación de 'E' fue 185 277 exacta. Publiqué con PUBLISH_PENDING_STATS, DBA_TAB_STATISTICS pasó a STALE = NO y volví a dejar PUBLISH = TRUE. DBA_TAB_STATS_HISTORY guardaba 3 versiones con 31 días de retención, RESTORE_TABLE_STATS a hace un minuto dejó ESTADO otra vez sin histograma y LOCK_TABLE_STATS dejó STATTYPE_LOCKED = ALL. "casos/20261212T185748Z_C13_solucionar.txt", "casos/20261212T185755Z_C13_observar.txt"

**2. ¿Qué error obtuviste al recoger sobre estadísticas bloqueadas y cómo se recoge si de verdad hace falta?**

ORA-20005: object statistics are locked (stattype = ALL), que sirve para proteger una tabla de trabajo de la tarea automática. Si de verdad hace falta se hace UNLOCK_TABLE_STATS o se recoge con force => TRUE pero sabiendo por qué estaban bloqueadas. "casos/20261212T185755Z_C13_observar.txt"

## Parte E · C14 · El índice invisible

**1. Lecturas por apertura del panel antes y después. ¿Cómo probaste el índice sin que lo viera nadie más?**

Antes eran 5266 lecturas y 15,6 ms por apertura para enseñar 2056 pedidos de un millón y después 118 y 0,28 ms respectivamente. Creé IX_T6_C14_PEND (estado, canal, fecha_pedido) INVISIBLE ONLINE, primero las igualdades y luego el rango, con el índice invisible el panel seguía en TABLE ACCESS FULL y solo en mi sesión con optimizer_use_invisible_indexes = TRUE salió INDEX RANGE SCAN con 116 buffers, entonces lo hice VISIBLE. "casos/20261212T185852Z_C14_entender.txt", "casos/20261212T190004Z_C14_solucionar.txt", "casos/20261212T190005Z_C14_validar.txt"

**2. Redo con el índice INVISIBLE y VISIBLE: ¿qué demuestra?**

Cambiar el canal de 20 000 pedidos generó 9009 KB de redo sin mantener el índice y 10 403 KB tanto con el índice INVISIBLE como VISIBLE, es decir que invisible no es gratis porque cada DML lo mantiene igual y solo cambia que el optimizador no lo usa. En este caso compensa porque el panel se abre 30 veces por hora. "casos/20261212T190008Z_C14_observar.txt"

## Parte F · C17 · INC-604 con AWR, ASH y ADDM

**1. SLI y SLO; p95 antes y después; instantáneas AWR que usaste.**

El SLI es el p95 de la búsqueda por código postal en T6.APP_LOG y el SLO p95 < 20 ms, con la V1 el p95 fue 77,4 ms así que incumplía y con la V2 0,35 ms. Para la V1 usé el intervalo AWR 197 → 198 (19:51 a 19:53 UTC) y para la V2 el 199 → 200 (20:01 a 20:03 UTC) tomados a mano para que cubrieran justo la carga, y la línea base pasó de 69,15 ms y 5248 lecturas por ejecución a 0,20 ms y 97 con MEJORA x345.8. "casos/20261212T195330Z_C17_entender.txt", "casos/20261212T200331Z_C17_validar.txt", "herramientas/20261212T200715Z_t6-awr.txt", "herramientas/20261212T200715Z_t6-base.txt"

**2. ¿Qué dijeron ASH, AWR y ADDM, y qué no podían decirte? ¿Cuál fue el ÚNICO cambio?**

ASH dijo que casi todo era 0dbx7196jdajy en CPU (243 muestras) con un AAS de 2,64, AWR que ese SQL hizo 3906 ejecuciones, 270 s y 5248 lecturas por ejecución en el intervalo y ADDM lo puso como el 100 % de la actividad recomendando SQL Tuning Advisor además de un 23,97 % de throttling de CPU. Ninguna de las tres me podía decir la causa, eso solo lo dio el plan real con `filter(TO_NUMBER("CODIGO_POSTAL")=:B1)`, y el único cambio fue desplegar la V2 con la variable VARCHAR2 sin índices ni estadísticas ni más CPU. "casos/20261212T195333Z_C17_diagnosticar.txt", "casos/20261212T200128Z_C17_solucionar.txt"

## Parte F · C18 · SQL Plan Management

**1. PLAN_HASH_VALUE y lecturas del lunes, del martes y con la línea base.**

Después de realizarla vi que el lunes era el plan 1767728868 con 194 lecturas y 5,6 ms, el martes el 2571571058 con 5227 y 17,1 ms respectivamente para el mismo SQL_ID 8hn59jfgw00y7 y con la línea base otra vez el 1767728868 con 210 y 10,9 ms. El plan del lunes lo cargué desde AWR (instantáneas 201 a 202) con LOAD_PLANS_FROM_AWR y quedó ACCEPTED con ORIGIN MANUAL-LOAD-FROM-AWR. "casos/20261212T200802Z_C18_provocar.txt", "casos/20261212T200901Z_C18_solucionar.txt"

**2. ¿Qué hizo la evolución con el plan nuevo y por qué? ¿Qué queda pendiente para que no vuelva a pasar?**

El plan FULL que quería el optimizador quedó como AUTO-CAPTURE no aceptado, la evolución lo ejecutó, lo comparó con la línea base y lo rechazó porque rendía 0,16 veces lo de la línea base, así que sigue con ACCEPTED = NO. Lo pendiente es la causa, la preferencia METHOD_OPT = FOR ALL COLUMNS SIZE 1 de PEDIDO que quita el histograma de ESTADO en cada recogida, porque SPM arregla el plan pero no la estimación y de hecho el plan con la línea base seguía estimando 250K filas. "casos/20261212T200903Z_C18_observar.txt"

## Parte G · Incidente 1 · INC-608
- **Síntoma (con números):** El informe por estado = 'D' estimaba 250 000 filas y había 28 007 así que recorría la tabla entera en vez de usar el índice de ESTADO. "incidentes/20261213T192823Z_INC-608_verificar.txt"
- **Playbook y pasos seguidos (herramientas y vistas):** PB-3. Con `t6 estad PEDIDO` vi que las estadísticas estaban recién recogidas (19:28:18, STALE = NO) pero ESTADO no tenía histograma (densidad 0,25) y la preferencia METHOD_OPT era FOR ALL COLUMNS SIZE 1, y con un GROUP BY por estado vi que la columna está muy sesgada con C 901 993 y D 28 007.
- **Causa raíz:** La preferencia de tabla METHOD_OPT = FOR ALL COLUMNS SIZE 1 hace que cada recogida incluida la nocturna tire el histograma de ESTADO, es decir que sin él el optimizador estima 1/4 de la tabla para cualquier estado.
- **Arreglo aplicado (órdenes exactas) y por qué ese:** `EXEC DBMS_STATS.SET_TABLE_PREFS('T6', 'PEDIDO', 'METHOD_OPT', 'FOR ALL COLUMNS SIZE 1 FOR COLUMNS ESTADO SIZE 254')` y después `EXEC DBMS_STATS.GATHER_TABLE_STATS('T6', 'PEDIDO', no_invalidate => FALSE)`. Primero la preferencia principalmente porque es la causa y si solo recogía con histograma la noche siguiente se volvía a romper, además la recogida sin method_opt ya usa la preferencia nueva y solo toqué ESTADO.
- **Verificación (archivo de evidencia con todo OK):** "incidentes/20261213T193239Z_INC-608_verificar.txt" con 4 OK, estimación de 'D' 28 007 exacta, histograma FREQUENCY y METHOD_OPT con FOR COLUMNS ESTADO SIZE 254.
- **Prevención (qué evitaría que se repita):** Mi recomendación es revisar las preferencias con DBMS_STATS.GET_PREFS después de cualquier cambio en el mantenimiento y vigilar la estimación de las columnas sesgadas después de la ventana nocturna, en producción lo haría con pendientes como en C13 en vez de publicar directamente.

## Parte G · Incidente 2 · INC-609
- **Síntoma (con números):** El informe de ventas por cliente de T6_APP se desbordaba a TEMP, la ordenación hacía 14 pasadas con 65 KB cuando necesitaba unos 2,6 MB y una sesión nueva de T6_APP trabajaba con workarea_size_policy = MANUAL. "incidentes/20261213T193330Z_INC-609_verificar.txt"
- **Playbook y pasos seguidos (herramientas y vistas):** PB-4. `t6 memoria` me dio pga_aggregate_target de 512 MB con un 99 % de acierto según el asesor así que la PGA no era y volví al paso 2 de la política de la sesión, en DBA_TRIGGERS encontré T6.TRG_SESION_APLICACION de LOGON y ENABLED y V$SQL_WORKAREA marcaba el SORT en 14 PASSES con política MANUAL. V$SYSSTAT tenía 50 481 áreas optimal frente a 2 multipass, es decir que el problema era solo de esa cuenta.
- **Causa raíz:** Un disparador de logon heredado de 2019 pone a todas las sesiones nuevas de T6_APP en MANUAL con sort_area_size de 64 KB y hash_area_size de 128 KB y con MANUAL la sesión ignora pga_aggregate_target, por eso subir la PGA no lo habría arreglado aunque fuera de 4 GB.
- **Arreglo aplicado (órdenes exactas) y por qué ese:** `DROP TRIGGER t6.trg_sesion_aplicacion;` que es el mismo arreglo que en C04, un solo cambio sobre la causa sin tocar la PGA ni el SQL del informe.
- **Verificación (archivo de evidencia con todo OK):** "incidentes/20261213T193731Z_INC-609_verificar.txt" con 4 OK, sesión nueva en AUTO, el informe sin pasadas a TEMP y ningún disparador de logon activo, y el SORT pasó a OPTIMAL con unos 3,4 MB.
- **Prevención (qué evitaría que se repita):** Mi recomendación es no fijar la memoria por sesión ni con disparadores ni con ALTER SESSION y revisar los disparadores de LOGON en cada cambio de versión de la aplicación, además las sesiones que ya estaban abiertas siguen en MANUAL así que habría que reciclar el pool de conexiones.

## Parte G · Incidente 3 · INC-611
- **Síntoma (con números):** El listado de Ciudad0471 / COM13 estimaba 3 clientes y había 45, y los NESTED LOOPS de encima estimaban 28 y 30 pedidos cuando salían 472, es decir que era un plan pensado para muy pocas filas. "incidentes/20261213T193917Z_INC-611_verificar.txt"
- **Playbook y pasos seguidos (herramientas y vistas):** PB-2, el paso de E-Rows frente a A-Rows. Con `t6 estad CLIENTE` vi que no había ninguna extensión y que CIUDAD (2000) y COMUNIDAD (18) solo tenían estadísticas por separado, comprobé que los 45 clientes de Ciudad0471 están en una sola comunidad y en el plan con GATHER_PLAN_STATISTICS la primera línea que se separaba era la de CLIENTE con `filter("C"."COMUNIDAD"='COM13')`, 3 frente a 45. El plan salía como adaptativo pero eso no corrige la estimación.
- **Causa raíz:** CIUDAD y COMUNIDAD están correlacionadas y sin grupo de columnas el optimizador multiplica las dos selectividades como si fueran independientes, 100 000 × 1/2000 × 1/18 ≈ 3.
- **Arreglo aplicado (órdenes exactas) y por qué ese:** `SELECT DBMS_STATS.CREATE_EXTENDED_STATS('T6', 'CLIENTE', '(CIUDAD, COMUNIDAD)') FROM dual;` y `EXEC DBMS_STATS.GATHER_TABLE_STATS('T6', 'CLIENTE', method_opt => 'FOR ALL COLUMNS SIZE 1 FOR COLUMNS SIZE 1 (CIUDAD, COMUNIDAD)', no_invalidate => FALSE)`. Hacen falta las dos porque la extensión sin recoger no tiene estadísticas y es la recogida la que cuenta las 2000 combinaciones, ni un índice ni un histograma lo arreglarían porque no describen la combinación.
- **Verificación (archivo de evidencia con todo OK):** "incidentes/20261213T194052Z_INC-611_verificar.txt" con 3 OK, estima 50 clientes frente a 45 reales y la extensión existe con estadísticas.
- **Prevención (qué evitaría que se repita):** Las recogidas siguientes con FOR ALL COLUMNS mantienen la extensión porque es una columna más de la tabla, lo importante es que ningún proceso de mantenimiento la borre. Para encontrar otras columnas correlacionadas sin adivinar usaría DBMS_STATS.SEED_COL_USAGE y REPORT_COL_USAGE.

## Parte H · Reflexión

**1. De todo el laboratorio, ¿qué cambio dio más mejora por menos riesgo? Justifícalo con tus números.**

Yo creo que la V2 de C17, pasar la variable con el mismo tipo que la columna, porque la línea base pasó de 69,15 ms y 5248 lecturas por ejecución a 0,20 ms y 97 respectivamente (x345.8), el p95 de 77,4 ms a 0,35 ms y con la misma carga se atendieron 34 452 búsquedas en vez de 3926. No toqué nada en la base ni índices ni estadísticas ni parámetros, solo el tipo de un argumento en la aplicación y con una prueba de humo antes. En mi experiencia laboral los cambios de este tipo son los que menos sustos dan porque si algo sale mal se vuelve a la versión anterior y ya está.

**2. Un caso no evaluable (sin ★) que hayas hecho y qué aprendiste de él (opcional, cuenta para la certificación).**

No he hecho ninguno de los casos sin estrella completo, lo más cercano fue en el INC-611 donde el plan salía con la nota «this is an adaptive plan» que es lo que trata C11, y ahí vi que aunque Oracle pueda cambiar de NESTED LOOPS a HASH JOIN a mitad de la ejecución la estimación seguía en 3 igual que avisaba C12 con optimizer_adaptive_plans.