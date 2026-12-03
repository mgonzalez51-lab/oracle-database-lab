-- scripts/lab6/07x-previo.sql - paso previo de la Parte H (codigo de IA declarado en lab6-ia.md)
-- SYSDBA, solo lectura: bash scripts/ops/sysdba.sh scripts/lab6/07x-previo.sql "$EVID_LAB6/script/$(ts)_07x-previo.script.log"
SET LINESIZE 150 PAGESIZE 50 FEEDBACK OFF
COLUMN owner FORMAT A16
COLUMN object_type FORMAT A14
COLUMN username FORMAT A16
COLUMN default_tablespace FORMAT A16
COLUMN cuota FORMAT A14
COLUMN privilege FORMAT A22
ALTER SESSION SET CONTAINER = FREEPDB1;
PROMPT == 1. Papelera activa en FREEPDB1? ==
SELECT value AS recyclebin FROM v$parameter WHERE name = 'recyclebin';
PROMPT == 2. Objetos que ADMIN_ACADEMIA ya tiene en la papelera ==
SELECT COUNT(*) AS en_papelera_antes FROM dba_recyclebin WHERE owner = 'ADMIN_ACADEMIA';
PROMPT == 3. Invalidos en los esquemas de negocio ANTES de la Parte H (vacio = ninguno) ==
SELECT owner, object_type, COUNT(*) AS invalidos FROM dba_objects
 WHERE status = 'INVALID' AND owner IN ('ADMIN_ACADEMIA', 'ADMIN_CLINICA', 'ADMIN_RETAIL', 'ADMIN_LOGISTICA', 'ADMIN_FINTECH', 'TIENDASUR', 'CARGA_HIST')
 GROUP BY owner, object_type ORDER BY owner;
PROMPT == 4. Donde ira la copia y quien la paga: tablespace por defecto y cuota de ADMIN_ACADEMIA ==
SELECT u.username, u.default_tablespace,
       CASE WHEN q.max_bytes = -1 THEN 'ILIMITADA' WHEN q.max_bytes IS NULL THEN '(sin cuota)' ELSE ROUND(q.max_bytes / 1048576) || ' MB' END AS cuota
  FROM dba_users u LEFT JOIN dba_ts_quotas q ON q.username = u.username AND q.tablespace_name = u.default_tablespace
 WHERE u.username = 'ADMIN_ACADEMIA';
SELECT privilege FROM dba_sys_privs WHERE grantee = 'ADMIN_ACADEMIA' AND privilege = 'UNLIMITED TABLESPACE';
EXIT
