-- scripts/lab6/03x-previo.sql - paso previo de la Parte D (codigo de IA declarado en lab6-ia.md)
-- SYSDBA, solo lectura: bash scripts/ops/sysdba.sh scripts/lab6/03x-previo.sql "$EVID_LAB6/script/$(ts)_03x-previo.script.log"
SET LINESIZE 160 PAGESIZE 50 FEEDBACK OFF
COLUMN name FORMAT A16
COLUMN network_name FORMAT A16
COLUMN username FORMAT A14
COLUMN account_status FORMAT A16
COLUMN estado FORMAT A12
COLUMN constraint_name FORMAT A28
COLUMN regla FORMAT A90
ALTER SESSION SET CONTAINER = FREEPDB1;
PROMPT == 1. Servicios que ya existen en FREEPDB1 ==
SELECT name, network_name FROM dba_services ORDER BY name;
PROMPT == 2. Existe ya APP_ACADEMIA? (vacio = no) ==
SELECT username, account_status FROM dba_users WHERE username = 'APP_ACADEMIA';
PROMPT == 3. Fila 101 antes de la Parte D ==
SELECT estudiante_id, estado FROM admin_academia.aca_estudiantes WHERE estudiante_id = 101;
PROMPT == 4. Reglas CHECK de ACA_ESTUDIANTES (admite EGRESADO?) ==
SELECT constraint_name, search_condition_vc AS regla
  FROM dba_constraints
 WHERE owner = 'ADMIN_ACADEMIA' AND table_name = 'ACA_ESTUDIANTES' AND constraint_type = 'C'
   AND search_condition_vc NOT LIKE '%IS NOT NULL';
EXIT
