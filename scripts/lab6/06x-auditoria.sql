-- scripts/lab6/06x-auditoria.sql - paso adicional de la Parte G (codigo de IA declarado en lab6-ia.md)
-- SYSDBA, solo lectura: bash scripts/ops/sysdba.sh scripts/lab6/06x-auditoria.sql "$EVID_LAB6/script/$(ts)_06x-auditoria.script.log"
SET LINESIZE 190 PAGESIZE 60 FEEDBACK OFF
COLUMN policy_name FORMAT A26
COLUMN entity_name FORMAT A12
COLUMN hora FORMAT A12
COLUMN dbusername FORMAT A12
COLUMN action_name FORMAT A12
COLUMN object_name FORMAT A12
COLUMN os_username FORMAT A10
COLUMN userhost FORMAT A14
COLUMN client_program_name FORMAT A30
ALTER SESSION SET CONTAINER = FREEPDB1;
PROMPT == 1. Politicas de auditoria unificada activas en FREEPDB1 ==
SELECT policy_name, enabled_option, entity_name, success, failure FROM audit_unified_enabled_policies ORDER BY policy_name;
PROMPT == 2. Conexiones de ANA_GARCIA en la ultima hora (1017 = contrasena erronea, 28000 = cuenta bloqueada) ==
SELECT TO_CHAR(event_timestamp_utc, 'HH24:MI:SS') AS hora, dbusername, action_name, return_code,
       os_username, userhost, client_program_name
  FROM unified_audit_trail
 WHERE dbusername = 'ANA_GARCIA' AND action_name = 'LOGON'
   AND event_timestamp_utc > SYS_EXTRACT_UTC(SYSTIMESTAMP) - INTERVAL '1' HOUR
 ORDER BY event_timestamp_utc;
PROMPT == 3. Cambios sobre la cuenta ANA_GARCIA en la ultima hora (alta, desbloqueo) ==
SELECT TO_CHAR(event_timestamp_utc, 'HH24:MI:SS') AS hora, dbusername, action_name, object_name, return_code
  FROM unified_audit_trail
 WHERE action_name IN ('CREATE USER', 'ALTER USER') AND object_name = 'ANA_GARCIA'
   AND event_timestamp_utc > SYS_EXTRACT_UTC(SYSTIMESTAMP) - INTERVAL '1' HOUR
 ORDER BY event_timestamp_utc;
EXIT
