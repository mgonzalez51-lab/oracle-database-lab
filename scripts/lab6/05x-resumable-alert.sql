-- scripts/lab6/05x-resumable-alert.sql - paso adicional de la Parte F (codigo de IA declarado en lab6-ia.md)
-- Solo lectura (C##OPS_RO) desde la raiz: bash scripts/ops/ro.sh scripts/lab6/05x-resumable-alert.sql
SET LINESIZE 170 PAGESIZE 50 FEEDBACK OFF
COLUMN hora FORMAT A28
COLUMN mensaje FORMAT A120
PROMPT == Suspension y reanudacion de la carga en el alert log, con su hora exacta ==
SELECT TO_CHAR(originating_timestamp, 'YYYY-MM-DD HH24:MI:SS.FF3 TZH:TZM') AS hora,
       SUBSTR(REPLACE(message_text, CHR(10), ' '), 1, 120) AS mensaje
  FROM v$diag_alert_ext
 WHERE LOWER(message_text) LIKE '%resumable%'
   AND originating_timestamp > SYSTIMESTAMP - INTERVAL '30' MINUTE
 ORDER BY originating_timestamp;
