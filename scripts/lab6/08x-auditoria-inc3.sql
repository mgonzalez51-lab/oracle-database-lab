-- scripts/lab6/08x-auditoria-inc3.sql - paso adicional del incidente 3 (codigo de IA declarado en lab6-ia.md)
-- SYSDBA, solo lectura: bash scripts/ops/sysdba.sh scripts/lab6/08x-auditoria-inc3.sql "$EVID_LAB6/script/$(ts)_08x-auditoria-inc3.script.log"
SET LINESIZE 190 PAGESIZE 60 FEEDBACK OFF
COLUMN hora FORMAT A10
COLUMN dbusername FORMAT A14
COLUMN action_name FORMAT A12
COLUMN object_name FORMAT A14
COLUMN os_username FORMAT A10
COLUMN userhost FORMAT A14
COLUMN client_program_name FORMAT A30
COLUMN sql_text FORMAT A50
ALTER SESSION SET CONTAINER = FREEPDB1;
PROMPT == 1. Intentos de conexion de APP_ACADEMIA en las ultimas 2 horas (1017 = contrasena erronea, 28000 = bloqueada) ==
SELECT TO_CHAR(event_timestamp_utc, 'HH24:MI:SS') AS hora, return_code, os_username, userhost, client_program_name
  FROM unified_audit_trail
 WHERE dbusername = 'APP_ACADEMIA' AND action_name = 'LOGON'
   AND event_timestamp_utc > SYS_EXTRACT_UTC(SYSTIMESTAMP) - INTERVAL '2' HOUR
 ORDER BY event_timestamp_utc;
PROMPT == 2. Cambios sobre la cuenta APP_ACADEMIA en las ultimas 2 horas: quien, desde donde y con que sentencia ==
SELECT TO_CHAR(event_timestamp_utc, 'HH24:MI:SS') AS hora, dbusername, action_name, os_username, userhost,
       client_program_name, SUBSTR(sql_text, 1, 50) AS sql_text
  FROM unified_audit_trail
 WHERE action_name = 'ALTER USER' AND object_name = 'APP_ACADEMIA'
   AND event_timestamp_utc > SYS_EXTRACT_UTC(SYSTIMESTAMP) - INTERVAL '2' HOUR
 ORDER BY event_timestamp_utc;
EXIT
