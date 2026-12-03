-- scripts/lab6/06x-deuda-antes.sql - paso previo de la Parte G (codigo de IA declarado en lab6-ia.md)
-- SYSDBA, solo lectura: bash scripts/ops/sysdba.sh scripts/lab6/06x-deuda-antes.sql "$EVID_LAB6/script/$(ts)_06x-deuda-antes.script.log"
SET LINESIZE 150 PAGESIZE 50 FEEDBACK OFF
COLUMN granted_role FORMAT A24
COLUMN owner FORMAT A16
COLUMN table_name FORMAT A18
COLUMN privilege FORMAT A16
COLUMN tipo FORMAT A8
COLUMN nombre FORMAT A26
ALTER SESSION SET CONTAINER = FREEPDB1;
PROMPT == 1. Roles de APP_ACADEMIA antes de la Parte G (vacio = ninguno) ==
SELECT granted_role FROM dba_role_privs WHERE grantee = 'APP_ACADEMIA';
PROMPT == 2. Privilegios de objeto DIRECTOS de APP_ACADEMIA (la deuda) ==
SELECT owner, table_name, privilege FROM dba_tab_privs WHERE grantee = 'APP_ACADEMIA' ORDER BY owner, table_name, privilege;
PROMPT == 3. Privilegios de sistema DIRECTOS de APP_ACADEMIA ==
SELECT privilege FROM dba_sys_privs WHERE grantee = 'APP_ACADEMIA' ORDER BY privilege;
PROMPT == 4. Existen ya los roles, el perfil o los usuarios de la Parte G? (vacio = no) ==
SELECT 'ROL' AS tipo, role AS nombre FROM dba_roles WHERE role LIKE 'ROL\_%ACADEMIA' ESCAPE '\'
UNION ALL SELECT DISTINCT 'PERFIL', profile FROM dba_profiles WHERE profile = 'PRF_PERSONAS'
UNION ALL SELECT 'USUARIO', username FROM dba_users WHERE username IN ('ANA_GARCIA', 'U6_A', 'U6_B');
PROMPT == 5. La tabla que usa la cascada de G.3 ==
SELECT owner, table_name, num_rows FROM dba_tables WHERE owner = 'ADMIN_ACADEMIA' AND table_name = 'ACA_ASIGNATURAS';
EXIT
