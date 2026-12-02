-- scripts/lab6/01x-turno-detalle.sql - pasos adicionales de la Parte B (codigo de IA declarado en lab6-ia.md)
-- Solo lectura (C##OPS_RO) desde la raiz: bash scripts/ops/ro.sh scripts/lab6/01x-turno-detalle.sql
SET LINESIZE 170 PAGESIZE 100 FEEDBACK OFF
COLUMN codigo FORMAT A10
COLUMN ultimo FORMAT A16
COLUMN ejemplo FORMAT A90
COLUMN name FORMAT A28
COLUMN file_type FORMAT A22
COLUMN job_name FORMAT A30
COLUMN status FORMAT A10
COLUMN inicio FORMAT A16
PROMPT == 1. Errores ORA- de las ultimas 24 h, agrupados por codigo ==
SELECT REGEXP_SUBSTR(message_text, 'ORA-[0-9]{5}') AS codigo,
       COUNT(*) AS veces,
       TO_CHAR(MAX(originating_timestamp), 'YYYY-MM-DD HH24:MI') AS ultimo,
       MAX(SUBSTR(REPLACE(message_text, CHR(10), ' '), 1, 90)) AS ejemplo
  FROM v$diag_alert_ext
 WHERE originating_timestamp > SYSTIMESTAMP - INTERVAL '1' DAY
   AND message_text LIKE '%ORA-%'
 GROUP BY REGEXP_SUBSTR(message_text, 'ORA-[0-9]{5}')
 ORDER BY veces DESC;
PROMPT == 2. Fast Recovery Area: limite, uso y reparto por tipo de archivo ==
SELECT name, ROUND(space_limit / 1048576) AS limite_mb, ROUND(space_used / 1048576) AS usado_mb,
       ROUND(space_reclaimable / 1048576) AS recuperable_mb, number_of_files AS archivos
  FROM v$recovery_file_dest;
SELECT file_type, percent_space_used AS pct_usado, percent_space_reclaimable AS pct_recuperable,
       number_of_files AS archivos
  FROM v$recovery_area_usage
 WHERE number_of_files > 0
 ORDER BY percent_space_used DESC;
PROMPT == 3. Ultimas 5 ejecuciones reales de AutoTask en FREEPDB1 ==
SELECT j.job_name, j.status, TO_CHAR(j.actual_start_date, 'YYYY-MM-DD HH24:MI') AS inicio,
       EXTRACT(HOUR FROM j.run_duration) * 60 + EXTRACT(MINUTE FROM j.run_duration) AS minutos
  FROM cdb_scheduler_job_run_details j
  JOIN v$containers c ON c.con_id = j.con_id
 WHERE c.name = 'FREEPDB1' AND j.job_name LIKE 'ORA$AT%'
 ORDER BY j.actual_start_date DESC
 FETCH FIRST 5 ROWS ONLY;
PROMPT (vacio en la 3 = AutoTask aun no ha corrido en FREEPDB1 dentro del historial guardado)
