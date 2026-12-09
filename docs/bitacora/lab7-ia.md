He leído la política de uso de IA de la asignatura.

# Declaración de uso de IA · Lab 7 · E007

<!--
CÓMO SE RELLENA (léelo y borra este comentario si quieres; el script de evaluación lo ignora)
- La PRIMERA línea es obligatoria y no se toca: «He leído la política de uso de IA de la asignatura.»
- Copia este archivo como docs/bitacora/lab7-ia.md (junto a lab7-respuestas.md) y pon tu código en el título.
  Cada laboratorio tiene el suyo: el del Lab 6 (lab6-ia.md) no se toca.
- Si NO has usado IA: deja solo la línea «No he usado IA.» y borra la entrada de ejemplo.
- Si la has usado: borra la línea «No he usado IA.» y escribe UNA entrada por cada uso, con los 7 campos.
  Un campo vacío es una entrada incompleta (D3: −0,5 por entrada).
- Preguntar a la IA como tutor o corregir la ortografía de un texto propio está permitido: decláralo también.
  Si no copiaste código, escribe «no aplica» en «Código recibido» y en «Evidencia de ejecución» (no cuentan como vacíos).
  Los demás campos son siempre obligatorios.
- Una entrada con TODOS los campos vacíos (la de ejemplo sin tocar) no cuenta: se ignora.
- El código copiado de una IA puntúa si lo EJECUTAS en tu contenedor, lo EXPLICAS con tus palabras,
  dices para qué lo usaste y adjuntas aquí el código y el prompt LITERAL.
-->

Si he usado IA.

## Entrada 1
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
vamos con esta práctica, esta vez nos vamos a dedicar a hacer lo que pone en ella porque según el profesor hay todo lo necesario para hacerla ahí, tu simplemente más a decir los pasos y a explicar a fondo que estamos haciendo y a entender los resultados de cara a las preguntas
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):** no aplica
- **Dónde lo usé (parte, script o pregunta):** Parte A (A.1 a A.5)
- **Propósito (para qué lo necesitaba):** Quería ir siguiendo la guía y las diapositivas paso a paso y entender qué hace cada orden de la Parte A antes de lanzarla, porque en el control preguntan por mis propias salidas.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Me fue explicando cada bloque. Qué copia el kit al repositorio, que instalar.sh solo comprueba la base y crea los alias, que la copia lab7-inicio es el punto al que vuelvo si rompo algo fuera del banco T6 y qué crea caso --preparar. No me dio código propio porque los comandos que ejecuté son los de la guía.
- **Evidencia de ejecución:** no aplica

## Entrada 2
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
me confirmas que la práctica se puede hacer solo con lo del pdf sin ningún problema?
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):** no aplica
- **Dónde lo usé (parte, script o pregunta):** Parte A, antes de empezar
- **Propósito (para qué lo necesitaba):** Saber si con la guía, las diapositivas y el kit tenía todo lo necesario o si faltaba algo antes de empezar.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Me confirmó que sí y me avisó de lo que la guía no deja claro. El Issue no es el #7 del ejemplo sino el que me dé GitHub, en la Parte G el arreglo lo escribo yo con los playbooks y runbooks del kit y hay errores en las salidas de referencia que no son fallos, como el ORA-01940 de caso --preparar.
- **Evidencia de ejecución:** no aplica

## Entrada 3
- **Herramienta:** Claude
- **Prompt (literal, copiado tal cual):**
```text
[OK]    zona de recuperación (FRA) al 0 %
FILE_TYPE               PCT_USADO   ARCHIVOS
ARCHIVED LOG                84.87         29
BACKUP PIECE                 1.81          4
 LIMITE_MB   USADO_MB        PCT
      4096       3550       86.7
```
- **Código recibido (el fragmento, o la ruta del archivo donde está):** no aplica
- **Dónde lo usé (parte, script o pregunta):** Parte A.2 y A.3
- **Propósito (para qué lo necesitaba):** instalar.sh me decía que la FRA estaba al 0 % pero t6 fra me daba un 86,7 % y quería saber cuál era la buena antes de hacer la copia.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Me explicó que la buena es la de t6 fra porque consulta V$RECOVERY_FILE_DEST en la CDB, y que instalar.sh la mira desde un sitio donde la vista no devuelve filas, entonces le sale 0. Casi todo eran archivelogs desde el Lab 5, así que lancé t6 fra --liberar antes de la copia y bajó al 2,3 %. Al borrarlos pierdo la recuperación a un punto en el tiempo con las copias RMAN, pero aquí da igual porque mi red son las copias en frío del volumen.
- **Evidencia de ejecución:** no aplica

