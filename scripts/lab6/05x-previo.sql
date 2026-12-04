-- scripts/lab6/05x-previo.sql - paso previo de la Parte F (codigo de IA declarado en lab6-ia.md)
-- SYSDBA, solo lectura: bash scripts/ops/sysdba.sh scripts/lab6/05x-previo.sql "$EVID_LAB6/script/$(ts)_05x-previo.script.log"
SET LINESIZE 150 PAGESIZE 50 FEEDBACK OFF
COLUMN name FORMAT A26
COLUMN file_name FORMAT A60
COLUMN tablespace_name FORMAT A20
COLUMN username FORMAT A12
PROMPT == 1. FRA antes de la Parte F (desde la raiz) ==
SELECT name, ROUND(space_limit / 1048576) AS limite_mb, ROUND(space_used / 1048576) AS usado_mb,
       ROUND(space_used * 100 / space_limit, 1) AS pct_usado, ROUND(space_reclaimable / 1048576) AS recuperable_mb
  FROM v$recovery_file_dest;
ALTER SESSION SET CONTAINER = FREEPDB1;
PROMPT == 2. Existe ya TBS_ACADEMIA_HIST o su datafile? (vacio = no) ==
SELECT tablespace_name, file_name FROM dba_data_files
 WHERE tablespace_name = 'TBS_ACADEMIA_HIST' OR file_name LIKE '%academia_hist%';
PROMPT == 3. Existe ya CARGA_HIST? (el script lo borraria y lo crearia de nuevo; vacio = no) ==
SELECT username, created FROM dba_users WHERE username = 'CARGA_HIST';
EXIT
