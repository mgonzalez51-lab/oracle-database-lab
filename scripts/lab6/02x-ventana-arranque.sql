-- scripts/lab6/02x-ventana-arranque.sql - paso adicional de la Parte C (codigo de IA declarado en lab6-ia.md)
-- Solo lectura (C##OPS_RO) desde la raiz: bash scripts/ops/ro.sh scripts/lab6/02x-ventana-arranque.sql
SET LINESIZE 150 PAGESIZE 100 FEEDBACK OFF
COLUMN zona_sesion FORMAT A14
COLUMN zona_bd FORMAT A10
COLUMN arranque FORMAT A20
COLUMN ahora_servidor FORMAT A28
COLUMN hora FORMAT A28
COLUMN error FORMAT A10
PROMPT == 1. Zona horaria de la sesion y del servidor ==
SELECT SESSIONTIMEZONE AS zona_sesion, DBTIMEZONE AS zona_bd,
       TO_CHAR(startup_time, 'YYYY-MM-DD HH24:MI:SS') AS arranque,
       TO_CHAR(SYSTIMESTAMP, 'YYYY-MM-DD HH24:MI:SS TZH:TZM') AS ahora_servidor
  FROM v$instance;
PROMPT == 2. Errores ORA- de los ultimos 30 minutos con su hora exacta y su zona ==
SELECT TO_CHAR(originating_timestamp, 'YYYY-MM-DD HH24:MI:SS TZH:TZM') AS hora,
       REGEXP_SUBSTR(message_text, 'ORA-[0-9]{5}') AS error
  FROM v$diag_alert_ext
 WHERE originating_timestamp > SYSTIMESTAMP - INTERVAL '30' MINUTE
   AND message_text LIKE '%ORA-%'
 ORDER BY originating_timestamp;
