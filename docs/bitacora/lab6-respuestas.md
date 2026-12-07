# Respuestas de comprobación · Lab 6 · E007

## Partes A-C · Rol operativo, parámetros y estados

### 1. ¿Cuántos errores ORA- tenía tu alert log en 24 h en la Parte B y a qué se debían? ¿Por qué ese número no es una alarma por sí solo?

script/20261202T165135Z_01-turno.script.log
Me dio 2 errores que en este caso fueron ORA-00800 los dos y es algo típico que pasa en los contenedores como el que hemos estado usando que linux no deja subir la prioridad del LGWR y VKTM. No me preocupa ese número porque estamos hablando de 24h y por el motivo que he dicho antes.

### 2. ¿A qué hora empieza y cuánto dura la ventana de mantenimiento de un miércoles en tu base? ¿Qué tareas automáticas corren en ella?

20261202T165224Z_01-automatizacion.spool.log
empieza a las 22:00 y su duración es de 4 horas. Pues los diferentes clientes de AutoTask que creo que son 3, el optimizador que captura estadísticas, Segment Advisor y SQL Tuning.

### 3. Explica con tu salida de la Parte C la diferencia entre lo que mostraban V$SPPARAMETER y V$PARAMETER tras el SCOPE = SPFILE. ¿Qué habría pasado en el siguiente reinicio sin el RESET?

script/20261202T175006Z_02-parametros.script.log
El tema aquí es que cuando se ha hecho el ALTER SYSTEM de db_files el SPFILE tenia 250 y la memoria aun estaba en 200 porque el primero nos habla del archivo y el segundo de las instancia que se esta usando. Que ese 250 que hemos dicho se habría aplicado sin que nadie tenga constancia y además podria haber hecho fallar el arranque de la instancia.

### 4. ¿Por qué RESET fue la vuelta atrás correcta para db_files y no lo habría sido para processes? Cita la línea de tu PFILE que lo demuestra.

20261202T174850Z_02x-spfile-previo.script.log
Lo primero que hay que saber aquí es que RESET deveuelve un valor que esta por defecto no uno anterior entonces como processes tenia 200 "*.processes=200" antes lo que habría hecho es poner el valor por defecto no ese 200.

### 5. Tras el reinicio sin estado guardado, ¿qué error obtuvo C##OPS_RO y por qué la instancia decía «Database opened»?

script/20261202T175227Z_02-estados-pdb.script.log
Fue un ORA-01109: database not open. porque estamos hablando de que el error es cuando se entra desde FREEPDB1 y cuando te refieres a ese mensaje estas hablado de CDB es decir la raíz. LO que pasaba es que la PDB no estaba abierta aunque el listener sabia que servicio era y hacia entrega de la conexión es decir la aplicación pensaba que estaba caida la base de datos.

## Partes D-E · Servicios, sesiones y diccionario

### 6. ¿Qué SID, SPID y evento tenía la sesión de la aplicación en tu ejecución? ¿Qué te dicen MODULE, ACTION y CLIENT_IDENTIFIER que no te diría USERNAME?

script/20261202T191114Z_03-sesiones.script.log
SID 21 (SERIAL# 58771), SPID 15862 (oracleFREE (LOCAL=NO)), evento PL/SQL lock timer. Había una espera de la sesión no porque estuviera bloqueada si no porque habia un DBMS_SESSION.SLEEP que estaba corriendo. Module nos dice a que modulo pertenece, username nos da conocimento del usuario, action que acción esta realizando y CLIENT_IDENTIFIER que usuario esta trabando, el tema es que username solo nos dice que es de APP_ACADEMIA pero nada más.

### 7. Tras CANCEL SQL, ¿cuántas transacciones abiertas tenía la aplicación? ¿Y tras KILL SESSION? ¿En qué estado quedó la fila 101 y por qué?

script/20261202T190944Z_03x-previo.script.log
Lo primero que hay que saber aqui es que ese comando solo cierra o cancela la que se esta ejecutando en ese momento y después de cancelar esa quedó una abierta. Después del kill se cerro la sessión que no se habia cerrado con el anterior así que la que estaba aún también, es decir 0. Como no se hizo un COMMIT el undo deshizo el cambio así que se quedo como ACTIVO.

### 8. ¿Qué valor tiene common_user_prefix en tu imagen? ¿Qué implica para el nombre de una cuenta común?

script/20261202T191013Z_03-cuenta-app.script.log
En mi práctica tenia C##. Pues que las que son comunes tendrán que emprezar por C##.

### 9. Completa con tus cifras la tabla de las tres miradas (ALL_TABLES, DBA_USERS, CDB_USERS, V$DATAFILE) y explica una diferencia.

script/20261202T193046Z_04-tres-miradas.script.log
| Vista | C##OPS_RO en la raíz | C##OPS_RO en FREEPDB1 | APP_ACADEMIA |
|---|---:|---:|---:|
| ALL_TABLES de ADMIN_ACADEMIA | 0 | 0 | 1 |
| DBA_USERS | 37 | 47 | ORA-00942 |
| CDB_USERS | CON_ID 1: 37 · 3: 47 | CON_ID 3: 47 | ORA-00942 |
| V$DATAFILE | 17 | 10 | ORA-00942 |

Una diferencia que se puede ver es que APP_ACADEMIA no dispone de permisos para consultar algunas de las vistas además eso da pie a que aparezca el ORA-00942

### 10. Con tu salida de 04-deltas: ¿cuántas lecturas lógicas por recorrido y cuánto DB time costó la carga? ¿Qué indica la relación entre DB time y DB CPU?

script/20261202T193310Z_04-deltas.script.log, script/20261202T193330Z_04x-bloques-pedido.script.log
Fueron 5383 lecturas lógicas en cada recorrido y el DB time unos 0,4 segundos. Para eso primero tenemos que fijarnos en que  DB CPU fue 0,4 segundos también y en reloj 0,39 segundos y ahí lo que vemos es que es casi igual así que casi todo el tiempo se ha usado en la CPU.

## Partes F-G · Espacio y acceso

### 11. Da las tres medidas (asignado, libre, máximo) de TBS_ACADEMIA_HIST antes de la carga y explica cuál usarías para alertar.

script/20261202T195848Z_05-almacenamiento.script.log
asignado 10 mb, libre 3,9 mb y máximo 40 mb. en mi práctica o laboratorio se estaba usando 776 de los bloques máximos 5120 que habia. Usaria el que se esta ocupando respecto el máximo como alerta porque tabién puede crecer el máximo así evitamos falsas alertas de que queda poco espacio.

### 12. ¿Quién insertó y quién «pagó» en el ORA-01950? ¿Por qué ampliar el tablespace no habría resuelto el ORA-01536?

El que insertó fué SYS y quien apagó en este caso el propiertario de la tabla fue CARGA_HIST. Porque no era un tema del espacio de la tabla total o tablaspace que aún tenia espacio si no que la cuota que tenia el usuario eran 2 MB.

### 13. ¿Cuánto tiempo estuvo suspendida la carga reanudable y qué evidencia de ello dejó Oracle en el alert log?

script/20261202T200152Z_05x-resumable-alert.script.log
fueron unos 14 segundos si hacemos la diferencia entre las 20:00:44 y las 20:00:59. Podemos ver en el alert log que nos marca suspended y luego resumed en carga-historico comparando esas dos es como hemos obtenido el tiempo de diferencia.

### 14. Antes y después del SHRINK: filas, bloques y cuota consumida. ¿Por qué un DELETE no devolvió el espacio?

script/20261202T200223Z_05-hwm-shrink.script.log
| Momento | Filas | Bloques | Cuota consumida |
|---|---:|---:|---:|
| Antes del DELETE | 20 000 | 2944 | 23 MB |
| Después del DELETE | 2000 | 2944 | 23 MB |
| Después del SHRINK | 2000 | 304 | 2,4 MB |

Porque como aprendimos en la teoria el delete no libera bloques solo elimina los datos que contienen es decir se eliman las filas pero no se reorganizan los bloques y siguen usando el mismo espacio.

### 15. ¿Qué valores tenía tu perfil DEFAULT? Justifica dos de los límites de PRF_PERSONAS para una persona de secretaría.

script/20261203T155551Z_06-gobierno-acceso.script.log
FAILED_LOGIN_ATTEMPTS: 10
PASSWORD_LIFE_TIME: 180 
INACTIVE_ACCOUNT_TIME: 365 
PASSWORD_GRACE_TIME: 7 
PASSWORD_LOCK_TIME: 1 
PASSWORD_REUSE_MAX: UNLIMITED 
PASSWORD_REUSE_TIME: UNLIMITED 
PASSWORD_VERIFY_FUNCTION: NULL 

INACTIVE_ACCOUNT_TIME que en este caso de 365 dias incluso me parece excesivo porque en mi experiencia laboral un año sin usar una cuenta es demasiado pero si que es verdad que si lo requiere el negocio es razonable por bajas y otros motivos el hecho es que haya un límite para que no queden cuentas fantasma

PASSWORD_LOCK_TIME hace que una cuenta se bloque al intentar varios intentos fallidos muy importante hoy en dia con los mecanismo que hay de fuerza bruta por seguridad en este caso es un dia, podria ser menos por no bloquear usuarios tanto tiempo pero es razonable según mi experiencia deberia ser menor pero es razonable.


### 16. ¿Por qué Ana pudo leer ACA_MATRICULAS si nadie se la concedió por nombre? ¿Qué error obtuvo al cambiar el nombre de un alumno?

script/20261203T155704Z_06-probar-acceso.script.log
Porque el rol que tiene asignado contiente el rol ROL_LECTURA_ACADEMIA en este caso ROL_SECRETARIA_ACADEMIA y como el que contiene deja ver todas las tablas de ADMIN_ACADEMIA pues puede hacer esa consulta. El ORA-41900 que obtuvo es porque solo es de lectura el permiso el unico de escritura es para estado.

## Partes H-I · Objetos, diagnóstico y guardia

### 17. ¿Qué objetos se invalidaron en cada uno de los tres cambios de columna y por qué no se invalidó nada con la columna nueva?

script/20261203T162318Z_07-objetos.script.log
| Cambio realizado | Objetos que se invalidaron |
|---|---|
| Añadir TELEFONO | Ninguno |
| Ampliar EMAIL_INSTITUCIONAL | V_CONTACTO_LAB6 |
| Ampliar NOMBRES | V_ACTIVOS_LAB6 y F_TOTAL_ACTIVOS_LAB6 |

Al ampliar EMAIL_INSTITUCIONAL la vista V_CONTACTO_LAB6 queda inválida por usar esa columna. V_ACTIVOS_LAB6 se invalida al ampliar NOMBRES pues depende de dicha columna igual que F_TOTAL_ACTIVOS_LAB6 la cual utiliza esa vista. V_CONTACTO_LAB6 ya estaba inválida del cambio pasado. Ningún objeto se invalida al añadir TELEFONO dado que antes nadie utilizaba esa columna.

### 18. Según tus advisors, ¿mejoraría el DB time duplicar la SGA? ¿Y por debajo de qué tamaño la PGA tendría sobreasignaciones?

20261203T162451Z_07-memoria.spool.log
No lo creo porque la mejora seria muy pequeña y no sale a cuenta. A partir de 512 MB yo creo que se empezaria ver y de ahi para abajo crecerian bastante.

### 19. ¿Cuántas lecturas lógicas necesitó la consulta de la aplicación según la traza (o tkprof)? ¿Qué línea de la traza lo dice?

script/20261203T162652Z_07-adr-trazas.script.log
Fueron unas 247 hasta que devolvio una fila. `FETCH #…:c=0,e=1369,p=0,cr=247,cu=0,mis=0,r=1,dep=0,…`

### 20. Para cada incidente de la guardia: evidencia clave, intervención y validación (una línea por cada uno).

Detalles completos en docs/bitacora/lab6-guardia.md

- **INC-601:** Evidencia: Ana parece que esta en espera porque hay una fila que ella necesita y esta bloqueada, la otra sesión parece que no esta realizando trabajo activo porque es Idle. Vemos que la sesión 209 tiene el bloqueo es decir LMODE 6 y las 210 esta solicitando el bloqueo REQUEST 6. Intervención: se podría terminar la sesión que eso deshace la pendiente transacción y se liberan bloqueos. Validación: Cuando he terminado mi intervención he comprobado que ya no existe el bloqueo y asegurado el acceso a los datos de ese alumno el cual esta en estado activo. Se ha validado la conexión a las 20:26:15 UTC.

- **INC-602:** Evidencia: No creo que la base este caida porque funciona correctamente y el error lo esta devolviendo el listener entonces tiene que ir por ahí el fallo. Intervención: EXEC DBMS_SERVICE.START_SERVICE('academia_app'); porque lo que hace es arrancar el servicio para que se pueda conectar la aplicación. ALTER PLUGGABLE DATABASE FREEPDB1 SAVE STATE; guarda el estado. Validación: Hemos comprobado que el servicio academia_app esta arrancado correctamente y sobretodo que esta registrado en el listener, además que se puede conectar la aplicación y tiene acceso al alumno 101 a las 20:51:38 UTC.

- **INC-603:** Evidencia: antes salía locked(timed) y ahora solo Locked eso nos dice que ha sido por una sentencia administrativa ahora y no por la contraseña. Parece que fue SYS quien bloqueo la cuenta con ALTER USER app_academia ACCOUNT LOCK; y encaja con la nota del turno. Intervención: ALTER USER APP_ACADEMIA ACCOUNT UNLOCK; La intervención mínima consiste en desbloquear la cuenta sin modificar su contraseña. Validación: Cuando ya hemos desbloqueado la cuenta hemos verificado que esta en estado open y que se puede conectar la app sin que se tenga que cambiar la contraseña a las 18:19:05 UTC hemo validado la conexión y que alumno 101 sigue activo.
