/*
No creo por lo que se ve la base de datos funciona correctamente
El error lo esta devolviendo el listener. Porque no esta bien arrancado el servicio entonces es un tema de que la conexión falla antes de la autenticación
EXEC DBMS_SERVICE.START_SERVICE('academia_app'); porque lo que hace es arrancar el servicio para que se pueda conectar la aplicación. ALTER PLUGGABLE DATABASE FREEPDB1 SAVE STATE; guarda el estado por lo tanto no vuelve a pasar. Es necesario porque si no se guarda y vuelve a pasar volveria a pasar
*/

WHENEVER SQLERROR EXIT SQL.SQLCODE

ALTER SESSION SET CONTAINER = FREEPDB1;

EXEC DBMS_SERVICE.START_SERVICE('academia_app');

ALTER SESSION SET CONTAINER = CDB$ROOT;

ALTER PLUGGABLE DATABASE FREEPDB1 SAVE STATE;

ALTER SYSTEM REGISTER;

EXIT;