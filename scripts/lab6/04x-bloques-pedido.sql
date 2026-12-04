-- scripts/lab6/04x-bloques-pedido.sql - paso adicional de la Parte E (codigo de IA declarado en lab6-ia.md)
-- SYSDBA, solo lectura: bash scripts/ops/sysdba.sh scripts/lab6/04x-bloques-pedido.sql "$EVID_LAB6/script/$(ts)_04x-bloques-pedido.script.log"
SET LINESIZE 150 PAGESIZE 50 FEEDBACK OFF
ALTER SESSION SET CONTAINER = FREEPDB1;
PROMPT == Bloques de TIENDASUR.PEDIDO: estadisticas (hasta la HWM) y segmento (asignados) ==
SELECT t.num_rows, t.blocks AS bloques_hasta_hwm, s.blocks AS bloques_segmento,
       TO_CHAR(t.last_analyzed, 'YYYY-MM-DD HH24:MI') AS estadisticas_del
  FROM dba_tables t JOIN dba_segments s ON s.owner = t.owner AND s.segment_name = t.table_name
 WHERE t.owner = 'TIENDASUR' AND t.table_name = 'PEDIDO';
EXIT
