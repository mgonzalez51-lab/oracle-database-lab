## Guardia Nocturna Lab6 E007

# INC-601 La pantalla de secretaría se queda colgada

- Detección: Con el ticket que ha hecho Ana a las 20:22 UTC que nos dice que cuando intenta guardar la ficha del alumno 101 se le queda la pantalla colgada aun si reinicia su ordenador.

- Impacto: El usuario en este caso Ana no puede guardar esa ficha para el alumno 101 porque existe otra sesión que esta bloqueando lo que se quiere cambiar y no puede realizar su trabajo.

- Diagnóstico: se ven dos sesiones, en este caso Ana parece que esta en espera porque hay una fila que ella necesita y esta bloqueada, la otra sesión parece que no esta realizando trabajo activo porque es Idle. Parece que ayuda con el ticket de Ana porque se ve la ficha que ella modificar bloqueada. Vemos que la sesión 210 tiene el bloqueo es decir LMODE 6 y las 212 esta solicitando el bloqueo REQUEST 6. parece que seria poca cosa porque sale 1 USED_UBLK y 1 USED_UREC

- Causa raíz: Creo que el proceso de cierre ha podido modificar una fila y mantiene la transacción sin realizar commit o rollback

- Intervención: La intervencio que que yo haria es cancelar la sentencia en que esta ahora mismo en ejecución pero podría dejar abierta la anterior o se podría terminar la sesión que eso deshace la pendiente transacción y se liberan bloqueos

- Validación: Cuando he terminado mi intervención he comprobado que ya no existe el bloqueo y asegurado el acceso a los datos de ese alumno el cual esta en estado activo. Se ha validado la conexión a las 20:26:15 UTC.

- Acción preventiva: Hay que asegurar el proceso de cierre del periodo de matrículas para que esas terminen bien con un COMMIT o ROLLBACK también que no queden abiertas que bloquean a otros usuarios

# INC-602 La aplicación no conecta: ORA-12514

- Detección: Cuando se intenta replicar el error al intentar conectarse a la cuenta de la aplicación APP_ACADEMIA con el servicio academia_app nos da un ORA-12514 a las 20:26 UTC.

- Impacto: Esta aplicación que he mencionado no puede conectarse a la base de datos durante 25 minutos usando su servicio auqnue funcionan tanto la instancia como FREEPDB1.

- Diagnóstico: No creo que la base este caida porque funciona correctamente y el error lo esta devolviendo el listener entonces tiene que ir por ahí el fallo.

- Causa raíz: La conexión esta fallando antes de que autentifique el usuario y por eso lo da el listener pero no sabes que error es.

- Intervención: EXEC DBMS_SERVICE.START_SERVICE('academia_app'); porque lo que hace es arrancar el servicio para que se pueda conectar la aplicación.

- Validación: Hemos comprobado que el servicio academia_app esta arrancado correctamente y sobretodo que esta registrado en el listener, además que se puede conectar la aplicación y tiene acceso al alumno 101 a las 20:51:38 UTC.

- Acción preventiva: ALTER PLUGGABLE DATABASE FREEPDB1 SAVE STATE; guarda el estado por lo tanto no vuelve a pasar. Es necesario porque si no se guarda y vuelve a pasar volveria a pasar

# INC-603 La aplicación no entra: ORA-28000

- Detección: Con el ticket que ha abierto el equipo de matrículas 18:02 UTC y que después hemos comprbado la conexión con la cuenta APP_ACADEMIA.

- Impacto: Esta aplicación que he mencionado no puede conectarse a la base de datos usando su servicio auqnue funcionan tanto la instancia como FREEPDB1.

- Diagnóstico: antes salía locked(timed) y ahora solo Locked eso nos dice que ha sido por una sentencia administrativa ahora y no por la contraseña. No ha aparecido un error relacionado con eso es decir un 1017 así que no hay una evidencia de que hayan sido 10 intentos y sale el 28000 así que la cuenta estaba bloqueada cuando se quiso conectar la aplicación. Parece que fue SYS quien bloqueo la cuenta con ALTER USER app_academia ACCOUNT LOCK; a las 18:02:07 y encaja con la nota del turno

- Causa raíz: Mi hipótesis es que el script trimestral de bajas ha bloqueado incorrectamente la cuenta de aplicación APP_ACADEMIA. La auditoría muestra que SYS ejecutó un ALTER USER ACCOUNT LOCK a las 18:02:01 y no se observan intentos con contraseñas incorrectas en el periodo consultado.

- Intervención: ALTER USER APP_ACADEMIA ACCOUNT UNLOCK; La intervención mínima consiste en desbloquear la cuenta sin modificar su contraseña.

- Validación: Cuando ya hemos desbloqueado la cuenta hemos verificado que esta en estado open y que se puede conectar la app sin que se tenga que cambiar la contraseña a las 18:19:05 UTC hemo validado la conexión y que alumno 101 sigue activo

- Acción preventiva: Como medida preventiva, se debe revisar el script de bajas para distinguir las cuentas personales de las cuentas de aplicación mediante su clasificación y sus perfiles.