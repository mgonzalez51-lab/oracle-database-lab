# Laboratorio 8 · Respuestas · E007

<!--
CÓMO SE RELLENA
- Copia este archivo como docs/bitacora/lab8-respuestas.md y pon tu código en el título.
- Responde con TUS números: cada respuesta cita el archivo de evidencia de donde sale (docs/bitacora/lab8/evidencia/...).
  Una cifra sin evidencia no puntúa. Las cifras del PPTX son de referencia: las tuyas serán parecidas, no iguales.
- 3 a 6 líneas por pregunta. No pegues salidas enteras: el archivo de evidencia ya las tiene.
- No borres los títulos: scripts/lab8/09-verificacion-final.sh comprueba que están todos.
-->

## Parte B · C01 · La sesión bloqueadora
1. En el árbol de `t8 bloqueos`, ¿quién bloqueaba, en qué estado (STATUS) y cuántos segundos llevaba así? ¿Cuántas sesiones esperaban y qué evento?

Lo que he podido ver es que la sesión 46,55395 es la que estaba bloqueando con la acción o ACTION pantalla-ana y que estaba inactiva o INACTIVE hacia ya 141 segundos en mi diagnostico 124 porque lo he lanzaddo un poco antes además he visto que estaba esperando en SQL*Net message from client. Esta sesión estaba haciendo que 3 sesiones estubieran esperando en mi caso 56, 209 y 222 con enq: TX - row lock contention y para la fila de la cuenta 1, la primera que es la bloqueante tenía en V$LOCK el TX X(6) con BLOCK = 1 y esto generaba un conflicto con las otras que lanzaban la petición con REQUESTX(6). La última sentencia que he podido ver es un UPDATE de -10 sin su respectivo COMMIT. "casos/20261219T165954Z_C01_diagnosticar.txt", "casos/20261219T165805Z_C01_entender.txt"

2. ¿Por qué no se arregla subiendo el aislamiento ni reiniciando la base? ¿Qué hace MAX_IDLE_BLOCKER_TIME y qué valor pusiste?

Por un lado subir el aislamiento lo que hace es cambiar lo que se va a ver cuando se lea como READ ONLY o SERIALIZABLE pero luego cuando se vaya a hacer una actualización o update siempre que sea de la misma fila el tiempo de espera es el mismo y por otro lado reiniciar quitaria la operación del -10 pero eso afectaria a todos los usuarios además no cambia que sigue existiendo la causa de la pantalla que bloquea una transacción mientras el usuario la tiene abierta. En mi caso el valor que he puesto son 5 minutos y lo que hace es es finalizar una sesión que no esta activa y bloque otra despues de x minutos.
"casos/20261219T170213Z_C01_solucionar.txt", "casos/20261219T170214Z_C01_validar.txt"

## Parte B · C02 · El interbloqueo (ORA-00060)
1. Copia las dos filas del grafo (*deadlock graph*) y explica qué tenía y qué pedía cada sesión.

TX-000A0002-000005DE-CE1992F3-00000000   38  57  X  45293   84  61     X  8065
TX-00090015-000006F4-CE1992F3-00000000   84  61  X   8065   38  57     X 45293

como se puede ver en las columnas session, la del Blocker y la del Waiter ambas se estaban bloqueando la una a la otra porque en la sesión 57 podemos ver como el primer TX esta en X y además espera a 61 que es la segunda y con la segunda lo mimso a la inversa, en resumen un tenia la cuenta que la otra estaba pidiendo, L1 había bloqueado la 201 y L2 la 202 y eso hace que no acabe nunca el problema.
"casos/20261219T170432Z_C02_diagnosticar.txt"

2. ¿Qué deshizo Oracle exactamente (la sentencia o la transacción)? ¿Por qué el orden fijo de bloqueo lo evita?

Lo que se ha deshecho aqui es la sentencia, lo que ha pasado es que se produjo el ORA-00060 en la línea 5 del proceso L8_TRANSFERIR (segundo UPDATE). Luego el rollback del handler del lote revirtió este primer UPDATE. Al tener un ORDER fix (SELECT ... ORDER by id_cuenta for UPDATE), ambas transferencias van a bloquear siempre primero la cuenta 201 y luego 202. Por esto nunca se presenta un ciclo entre ambos procesos. La segunda transferencia sólo espera al término de la primera. En este caso L1 terminó a las 17:06:07 y L2 a las 17:06:09.
"casos/20261219T170431Z_C02_provocar.txt", "casos/20261219T170609Z_C02_validar.txt", "casos/20261219T170610Z_C02_observar.txt"

## Parte B · C03 · La clave ajena sin índice
1. ¿Qué evento y qué petición (REQUEST) tenía el DELETE en 26ai, y sobre qué tabla apuntaba ROW_WAIT_OBJ#?

Cuenta 10003 (Sesión 207). DELETE Bloqueado por la sesion 211 (la cafetería). Estado ENQ. En V$LOCK está solicitando REQUEST S(4) sobre el TX de la cuenta Cafetería. No solicita X(6), como ocurre en C01.ROW_WAIT_OBJ# señala la tabla MOVIMIENTO que es la tabla hija. En esta tabla no hay filas afectadas por el DELETE. La cuenta tiene 0 movimientos.
"casos/20261219T181336Z_C03_diagnosticar.txt", "casos/20261219T181335Z_C03_entender.txt"


2. Tiempo del DELETE antes y después del índice. ¿Por qué creaste el índice ONLINE?

El DELETE antes de crear el índice no tenía un tiempo fijo, esperaba sin límite hasta la confirmación de cafetería en este caso en mi caso 4 segundo y seguia y con el índice 0,01 segundos cuando la inserción o INSERT estaba todavía abierta. Se ha hecho con el índice ONLINE porque si no el CREATE INDEX necesita hacer uso de la tabla en modo compartición o SHARE y eso hace que los INSERT y los UPDATE esten bloqueados hasta que se haga es decir que un entorno productivo parar los movimientos lo cual no es buena práctica por lo tanto con OLINE conseguimos que solo se espere a las transacciones que ya estan abiertas.
"casos/20261219T181621Z_C03_solucionar.txt", "casos/20261219T181629Z_C03_validar.txt"


## Parte B · C04 · La actualización perdida
1. Saldo esperado y saldo obtenido. Dibuja (en texto) la secuencia de lecturas y escrituras que pierde el ingreso.

Esperabamos un saldo de 1300 y ha sido obtenido uno de 1100, mi secuencia ha sido la siguiente:
1- 0,3 s  I1 lee 1000
2- 0,7 s  I2 lee 1000
3- 1,1 s  I3 lee 1000
4- 1,3 s  I1 escribe 1000+100 y COMMIT   -> 1100
5- 1,7 s  I2 escribe 1000+100 y COMMIT   -> 1100 (pisa a I1)
6- 2,1 s  I3 escribe 1000+100 y COMMIT   -> 1100 (pisa a I2)

El problema aqui es que las lecturas se han hecho antes de que se hagan las operaciones por eso se van pisando unos a otros y eso hace que se pierdan dos.
"casos/20261219T181726Z_C04_entender.txt", "casos/20261219T181727Z_C04_diagnosticar.txt"

2. Compara SELECT ... FOR UPDATE, UPDATE atómico y control optimista con versión: qué ganas y qué pierdes con cada uno.

Con el primero lo que pasa es que siempre se lee el valor real primero pero si choca con otro en la misma fila entonces se esperan en la cola. Con el atómico funciona más rápido porque no hay tiempos entre la lectura y la escritura pero claro aqui hay el problema de que funciona si no se necesita el valor para una decisión previa. Con la optimista evitamos los tiempos de espera pero corres el riesgo de que alguien escriba antes del la operación de update y entonces se tiene que reintentar porque da 0 filas.
"casos/20261219T181827Z_C04_solucionar.txt", "casos/20261219T181831Z_C04_validar.txt"

## Parte B · C09 · ORA-00054 y la cola de pagos
1. ¿Qué sesión, MODULE/ACTION y modo (LOCKED_MODE) tenía la tabla cuando falló el ALTER TABLE? ¿Cuánto valía DDL_LOCK_TIMEOUT?

El que he visto en mi caso ha sido MODULE L8-C09, ACTION cobros, para la tabla PAGO_PENDIENTE en la sesión 61, se encontraba en estado inactivo y el LOCKE_MODE RX(3) es el que he visto, por otro lado el DDL_LOCK_TIMEOUT he podido ver que tenia un valor de 0 así que entiendo que no se esperaba para el DDL.
"casos/20261219T182053Z_C09_diagnosticar.txt", "casos/20261219T182053Z_C09_entender.txt"

2. ¿Qué filas cogió el segundo cobrador con SKIP LOCKED y cuántos segundos esperó el ALTER TABLE con DDL_LOCK_TIMEOUT = 60? ¿Qué diferencia hay entre NOWAIT, WAIT n y SKIP LOCKED?

Las que ha cogido son la 3, 4, 5 y 6 con una espera de 5,06 segundos con esa configuración. LO que he podido ver es que SKIP LOCKED como hemos dicho al principio solo coger las filas libres por ejemplo ha saltdado la 1 y 2 en el segundo cobrador, NOWAIT falla directamente y WAIT espera x segudno que se hayan configurado y luego falla.
"casos/20261219T182303Z_C09_solucionar.txt", "casos/20261219T182304Z_C09_validar.txt"

## Parte B · C13 · SAVEPOINT y LOCK TABLE
1. Saldos de 501, 502 y 503 antes y después del arreglo. ¿Qué deshace ROLLBACK TO SAVEPOINT, qué deja y por qué la transacción sigue abierta?

El fallo que he encontrado en esta práctica es un ORA-02290, al principio los saldos estaban a 1000 en 501, 1000 en 502 y 0 en 503, más tarde con el fallo resuelto se quedan en 900, 1100 y 0 siguiendo el mismo orden lo que si vi es que hay una comision que estaba pendiente. Si ejecuto eso lo único que se deshace es lo que se ha hecho después de savepoint y en este caso lo que se ve es como la 501 se queda con 900 es decir no vuelve atrás y la 502 si que vuelve al saldo de 1000 eso nos quiere decir que la transacción sigue abierta en mi caso con ID 8.22.1787 y solo la vamos a poder finalizar con un COMMIT o un ROLLBACK.
"casos/20261219T164734Z_C13_entender.txt", "casos/20261219T165123Z_C13_diagnosticar.txt", "casos/20261219T165411Z_C13_validar.txt"

2. ¿Por qué S2, que ya esperaba la fila 502, siguió esperando tras el ROLLBACK TO, y S3 sí la obtuvo? ¿Qué modo TM tenía la tabla y por qué SHARE NOWAIT dio ORA-00054 y ROW SHARE no?

En esta pregunta hay un error de concepto porque lo que se muestras es "enq: TX" y eso lo que nos quiere decir es que lo que se esta esperando en S2 no es la fila si no la transacción de S1 por eso como hemos explicado en la pregunta anterior el ROLLBACK TO no lo soluciona, hasta que no hemos hecho un ROLLBACK en mi caso fué en el segundo 10,6 no finaliza esa transacción, por otro lado S3 al ser una sesión nueva cuando va a coger la fila 502 ya esta libre además de que hay un NOWAIT. Lo que he podido observar es que la tabla se encontraba en RX(3) por una actualización o UPDATE y el ora que vemos en SHARE (S4) es porque esa tabla se estaba modificando e impide que la modifiquen mientras se hace, además con el ROW SHARE no pasa porque va a (RS2) y eso puede convivir con RX.
"casos/20261219T165123Z_C13_diagnosticar.txt"

## Parte B · C14 · Lectura consistente del cuadre
1. DIFERENCIA con READ COMMITTED, con SERIALIZABLE y con READ ONLY. ¿Por qué cambia, si cada consulta es consistente por sí sola?

El tema principal en este apartado es que SERIALIZABLE y READ ONLY usan la imagen del principio de la transacción y por eso la diferencia es de 0 además el undo reconstruye la versión anterior de la cuenta 1, por otr lado con READ COMMITTED funciona por cada sentencia es decir, la consistencia va en cada operación entonces cada suma ve lo que se ha confirmado antes de empezar la sentencia entonces el ingreso de 500 ya es visible en la segunda por eso la diferencia que sale en ese caso es de 500.
"casos/20261219T182343Z_C14_entender.txt", "casos/20261219T182347Z_C14_diagnosticar.txt", "casos/20261219T182426Z_C14_validar.txt"

2. ¿Qué error dio el UPDATE dentro de READ ONLY? ¿Qué precio tiene alargar una transacción de solo lectura (piensa en el undo y en ORA-01555)?

Se ha visto un ORA-01456: may not perform insert, delete, update operation inside a READ ONLY transaction. Creo por lo que he visto que más se alarga la foto y por lo tanto más undo se necesita para volver a construirla y nos podria salir un ORA-01555 como en C05 si se reutiliza antes el undo(yo tenía UNDOTBS1 con undo_retention 900).
"casos/20261219T182347Z_C14_diagnosticar.txt"


## Parte C · C05 · ORA-01555
1. Tamaño del undo, AUTOEXTENSIBLE, UNDO_RETENTION y a qué segundo falló el informe. ¿Qué dicen MAXQUERYLEN y SSOLDERRCNT de V$UNDOSTAT?

He visto un UNDO_L8 de 10 MB, un UNDO_RETENTION 900, un AUTOEXTENSIBLE NO y también que el informe me falla a los 20,13 segundos depués de que se lea la primera fila. MAXQUERYLEN he visto que habia 0 y entiendo que es porque la franja esta aún abierta y el informe no se termina, se aborta antes, en V$UNDOSTAT SSOLDERRCNT que visto 1 que en mi caso es el ORA-01555.
"casos/20261219T182619Z_C05_provocar.txt", "casos/20261219T182640Z_C05_entender.txt", "casos/20261219T182734Z_C05_diagnosticar.txt"


2. ¿Quién sufre el error y quién lo provoca? ¿Por qué RETENTION GUARANTEE no es gratis?

En el caso que hemos visto el que sufre el fallo es la lectura es decir el informe y nos viene a causa de los escritores es decir los lotes de 1000 filas sobre la tabla que se esta leyendo en el informe además estan dejando su undo libre para que se vuelva a utilizar. Porque lo que hace es asegura que el lector estre protegido pero el costo en este caso es que los escritores sie el undo se llena no puede pisar lo UNEXPIRED y una transacción que fuera grande falla con un ORA-30036.
"casos/20261219T182640Z_C05_entender.txt", "casos/20261219T182937Z_C05_observar.txt"


## Parte C · C06 · ORA-30036
1. Bloques y MB de undo que necesitaba la carga (USED_UBLK) y tamaño del undo cuando falló.

He visto que eran unos 5651 bloques, 44,1 MB de undo y falló a los 10 MB sin una autoextensión.
"casos/20261219T183018Z_C06_provocar.txt", "casos/20261219T183254Z_C06_validar.txt"

2. ¿Qué pasaría con la atomicidad si partieras la carga en lotes con COMMIT? ¿Cuándo lo aceptarías?

Básicamente se perderia esa atomicidad porque si fallara un lote los anteriores ya estarian confirmados y eso haría que la tabla pudiera quedar a medias, nos podriamos encontrar con el mismo porblema que hemos visto en C05 es decir un ORA-01555. Esto lo podriamos aceptar en el caso de que se pudiera guardar un punto de control, es decir, que se puede relanzar o continuar desde un punto de control que avitara los daños y también es importante que nadie intente leer la tabla o esperando una imagen consistente.
"casos/20261219T183020Z_C06_entender.txt", "casos/20261219T183255Z_C06_observar.txt"


## Parte C · C12 · Recuperación de la instancia
1. ¿Qué valores tenían las cuentas 1 y 2 tras la caída y por qué una sobrevive y la otra no? Copia las líneas del alert log que lo prueban.

En mi laboratorio he visto la cuenta 1 con 1111 y la 2 con 1000 (esta vuelve atrás), esto es porque la primera ya tenia su COMMIT hecho y entonces existe una redo ya en el disco en cambio como la 2 no ues se deshizo con el undo. Las líneas del alert log son "Shutting down Oracle instance (abort)" e "Instance terminated by USER, PID = 11382" de la caída, y "Started redo application at", "Completed redo application of 85.14MB" y "Completed crash recovery at" del arranque. 
"casos/20261219T183408Z_C12_diagnosticar.txt", "casos/20261219T183523Z_C12_solucionar.txt", "casos/20261219T183525Z_C12_validar.txt"

2. ¿Qué parte hace el roll forward (redo) y qué parte el rollback (undo)? ¿Por qué no hubo que restaurar nada?

El primero que es el roll forward (redo) rehacer todo des el último checkpoint para rehacer todo con el redo incluso lo que no estaba confirmado en cambio el rollback (undo) lo único que deshace es lo que no tenia un COMMIT como ha pasado con la cuenta 2 además se abre la base antes de que termine el rollback. Porque en este caso no ha habido perdidas de ficheros solo ha muerto la instancia entonces con los redo en línea ha sido suficiente.
"casos/20261219T183523Z_C12_solucionar.txt", "casos/20261219T183525Z_C12_observar.txt"

## Parte C · C15 · Flashback, undo temporal y cambio de undo
1. SCN anotado, filas de la cuenta 77 antes del borrado, después y recuperadas con AS OF SCN. ¿Hasta cuándo habrías podido recuperarlas?

El SCN que he visto ha sido 13300903, la cuenta 77 tenía 20 movimientos antes del borrado, 0 después del DELETE con COMMIT y 20 con AS OF SCN 13300903. Habría podido recuperarlas mientras el undo de ese DELETE siguiera en UNDOTBS1 así que creo que 900 segundos de undo_retention pero como es NOGUARANTEE si el undo se llena podría perderse antes y daría ORA-01555.
"casos/20261219T183718Z_C15_provocar.txt", "casos/20261219T183721Z_C15_diagnosticar.txt", "casos/20261219T183928Z_C15_validar.txt"

2. Redo generado por la carga en la tabla temporal con TEMP_UNDO_ENABLED = FALSE y = TRUE. Al cambiar UNDO_TABLESPACE, ¿qué estado tenían los segmentos del undo antiguo y del nuevo?

El INSERT de 20000 filas en la tabla temporal generó 124708 bytes de redo con TEMP_UNDO_ENABLED = FALSE y 280 con TRUE, porque con TRUE el undo de la tabla temporal va a TEMP y no se protege con redo. Al cambiar UNDO_TABLESPACE a UNDO_L8B los 10 segmentos de UNDOTBS1 quedaron OFFLINE y los 10 de UNDO_L8B ONLINE, y no salió PENDING OFFLINE porque en ese momento ninguna transacción usaba UNDOTBS1. 
"casos/20261219T183721Z_C15_diagnosticar.txt"

## Parte D · Incidente 1 · INC-801
- **Síntoma (con números):** las transferencias de la cuenta 107 no terminaban. Había 3 sesiones en enq: TX y el saldo seguía en 1000 cuando tenía que ser 1015, sin ningún error.
- **Pasos del PB-8 seguidos (herramientas y vistas):** por el síntoma («no termina», sin error) fui al apartado A. Con t8 bloqueos vi la raíz del árbol, la sesión 218,7886 con MODULE INC-801 y ACTION pantalla, INACTIVE desde hacía 33 segundos en "SQL*Net message from client" y debajo las sesiones 55, 220 y 223 en "enq: TX - row lock contention" sobre CUENTA.
- **Causa raíz:** una pantalla de ajustes con un UPDATE de la cuenta 107 sin confirmar que se quedó abierta (el ticket dice que el compañero se fue a una reunión) es decir que la transacción estaba abierta mientras nadie la usaba.
- **Arreglo aplicado (órdenes exactas) y por qué ese:** "ALTER SYSTEM KILL SESSION '218,7886' IMMEDIATE;" y "ALTER SYSTEM SET max_idle_blocker_time = 5;". La solución la saqué del caso C01 porque es el mismo problema en el que vi una sesión abandonada que bloquea una fila y otras que esperan. Antes de matarla comprobé que estaba abandonada porque estaba INACTIVE es decir era una pantalla interactiva y no un lote y el ticket lo confirma. Usé SID y SERIAL# porque el SID se reutiliza.
- **Verificación (archivo de evidencia con todo OK):** 0 sesiones esperando, saldo 1015 y MAX_IDLE_BLOCKER_TIME = 5 minutos. "incidentes/20261219T190851Z_INC-801_verificar.txt" (antes "incidentes/20261219T185628Z_INC-801_verificar.txt" con 3 FALLOS)
- **Prevención (qué evitaría que se repita) y qué precio aceptas:** MAX_IDLE_BLOCKER_TIME = 5 hace que Oracle termine solo a una sesión INACTIVE que bloquea a otra más de 5 minutos. El precio es que quien deje una pantalla abierta más de 5 minutos bloqueando a alguien pierde lo que no haya confirmado, pero las sesiones inactivas que no bloquean a nadie no se tocan. Lo mejor sería además que la aplicación no deje la transacción abierta mientras el usuario piensa.

## Parte D · Incidente 2 · INC-804
- **Síntoma (con números):** el informe de cierre fallaba a los 20,7 segundos con un ORA-01555 en el segmento "_SYSSMU19_" mientras los lotes terminaban bien además los informes duran hasta 27 minutos.
- **Pasos del PB-8 seguidos (herramientas y vistas):** por el ORA-01555 fui al apartado E (el lector) en el que con t8 undo vi que la PDB usaba UNDO_L8 de 10 MB con AUTOEXTENSIBLE NO y undo_retention 300,en V$UNDOSTAT SSOLDERRCNT 1 y TUNED_UNDORETENTION 43 segundos. Con t8 parametros comprobé que undo_retention se puede cambiar desde la PDB y que max_idle_blocker_time seguía en 5 del incidente anterior.
- **Causa raíz:** sistemas «optimizó» el undo dejando 10 MB fijos y una retención de 300 segundos, entonces el undo que dejan los lotes al confirmar se reutiliza enseguida y el informe ya no puede reconstruir su foto.
- **Arreglo aplicado (órdenes exactas) y por qué ese:** "ALTER DATABASE DATAFILE 34 RESIZE 200M;", "ALTER DATABASE DATAFILE 34 AUTOEXTEND ON NEXT 50M MAXSIZE 2G;" y "ALTER SYSTEM SET undo_retention = 1800;" (el 34 es el fichero de UNDO_L8 que saqué de DBA_DATA_FILES). La solución la saqué del caso C05 porque es el mismo ORA-01555 con un undo pequeño y fijo, además aplica las mismas tres órdenes. Hacían falta las dos cosas porque la retención sola no se cumple sin espacio (NOGUARANTEE) y el espacio solo con 300 segundos se queda corto para 27 minutos. Puse 1800 para tener margen por encima de los 1620 segundos.
- **Verificación (archivo de evidencia con todo OK):** INFORME OK con 200000 filas a los 21 segundos, UNDO_RETENTION = 1800 y undo autoextensible. "incidentes/20261219T192832Z_INC-804_verificar.txt" (antes "incidentes/20261219T191728Z_INC-804_verificar.txt" con 3 FALLOS)
- **Prevención (qué evitaría que se repita) y qué precio aceptas:** la retención por encima del informe más largo y el undo autoextensible hasta 2 GB. El precio es más disco para el undo y no tocarlo sin medir antes con V$UNDOSTAT. No puse RETENTION GUARANTEE porque protegería al informe pero las cargas grandes podrían fallar con ORA-30036 como en C06.

## Parte E · Reflexión
1. De los once casos ★, ¿cuál se parece más a algo que hayas visto en una aplicación real o en tus prácticas? ¿Qué harías distinto ahora?

El que más se parece a lo que me puedo encontrar trabajando es el C04, porque en Salesforce también hay procesos que leen un registro, calculan algo y lo vuelven a escribir además lo que pasa  es que si dos lo hacen a la vez uno pisa al otro sin dar ningún error. Antes habría pensado que si no hay error está bien, ahora revisaría el código buscando ese patrón de leer, calcular fuera y escribir un valor absoluto, y usaría el bloqueo al leer o el UPDATE atómico según si hace falta el valor para decidir. También el C01 me parece muy real porque una pantalla que deja la transacción abierta es fácil que pase.

2. Un caso sin ★ (C07, C08, C10 o C11) que hayas hecho y qué aprendiste de él (opcional, cuenta para la certificación).

Yo no he hecho esos casos me los guardo para cuando finalice la asigantura para estudio propio.