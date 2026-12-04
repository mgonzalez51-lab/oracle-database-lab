-- scripts/lab6/08x-app-conecta.sql - validacion por el camino del consumidor (codigo de IA declarado en lab6-ia.md)
-- bash scripts/ops/app.sh scripts/lab6/08x-app-conecta.sql | tee "$EVID_LAB6/script/$(ts)_08x-app-incN.script.log"
SET TERMOUT OFF
SET SQLFORMAT DEFAULT
SET TERMOUT ON
SET FEEDBACK OFF
COLUMN usuario FORMAT A14
COLUMN servicio FORMAT A14
COLUMN estado_101 FORMAT A12
SELECT USER AS usuario, SYS_CONTEXT('USERENV', 'SERVICE_NAME') AS servicio,
       (SELECT estado FROM admin_academia.aca_estudiantes WHERE estudiante_id = 101) AS estado_101,
       TO_CHAR(SYSTIMESTAMP, 'HH24:MI:SS') AS hora
  FROM dual;
