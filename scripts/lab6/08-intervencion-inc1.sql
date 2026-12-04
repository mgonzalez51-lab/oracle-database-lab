/*se ven dos sesiones, en este caso Ana parece que esta en espera porque hay una fila que ella necesita y esta bloqueada, la otra sesión parece que no esta realizando trabajo activo porque es Idle
Parece que ayuda con el ticket de Ana porque se ve la ficha que ella modificar bloqueada
Vemos que la sesión 209 tiene el bloqueo es decir LMODE 6 y las 210 esta solicitando el bloqueo REQUEST 6
parece que seria poca cosa porque sale 1 USED_UBLK y 1 USED_UREC
Creo que el proceso de cierre ha podido modificar una fila y mantiene la transacción sin realizar commit o rollback

La intervencio que que yo haria es cancelar la sentencia en que esta ahora mismo en ejecución pero podría dejar abierta la anterior o se podría terminar la sesión que eso deshace la pendiente transacción y se liberan bloqueos, la segunda es mejor y eso haremos */

ALTER SESSION SET CONTAINER = FREEPDB1;

ALTER SYSTEM KILL SESSION '210,20564' IMMEDIATE;

EXIT;
