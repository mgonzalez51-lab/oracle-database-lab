--1. antes salía locked(timed) y ahora solo Locked eso nos dice que ha sido por una sentencia administrativa ahora y no por la contraseña
--2. No ha aparecido un error relacionado con eso es decir un 1017 así que no hay una evidencia de que hayan sido 10 intentos y sale el 28000 así que la cuenta estaba bloqueada cuando se quiso conectar la aplicación
--3. Parece que fue SYS quien bloqueo la cuenta con ALTER USER app_academia ACCOUNT LOCK; a las 18:02:01 y encaja con la nota del turno
--4. ALTER USER APP_ACADEMIA ACCOUNT UNLOCK;
--5. Lo que creo es que el script trimestral de bajas ha bloqueado de forma incorrecta la cuenta de aplicación APP_ACADEMIA. La auditoría muestra que SYS ejecutó un ALTER USER ACCOUNT LOCK a las 18:02:01 y no se pueden ver intentos con contraseñas que no son correctas en el lapso de tiempo consultado. La intervención mínima consiste en desbloquear la cuenta sin modificar su contraseña. Lo que haría para prevenir es revisar el script de bajas para distinguir las cuentas personales de las cuentas de aplicación mediante su clasificación y sus perfiles.
ALTER SESSION SET CONTAINER = FREEPDB1;
SET FEEDBACK ON
ALTER USER APP_ACADEMIA ACCOUNT UNLOCK;
EXIT