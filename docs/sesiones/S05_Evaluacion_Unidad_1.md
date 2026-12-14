# S5 - Evaluación de la Unidad I

## 1. Propósito de la evaluación

Esta sesión no enseña contenido nuevo: cierra la Unidad I de **Análisis Multivariado**. El sílabo (sesión 5, del 14/04/2024 al 20/04/2024) define dos actividades:

1. Resolver la evaluación teórico-práctica de los temas de la Unidad I (sesiones S1-S4).
2. Presentar y sustentar el **CASO DE ESTUDIO MODELOS DESCRIPTIVOS**.

Pesos en la nota final: evaluación de sesiones 5 % y evaluación del producto 10 %.

## 2. Producto evaluado

Del sílabo, el producto de la Unidad I es:

> **CASO DE ESTUDIO MODELOS DESCRIPTIVOS.** Los entregables del Caso de Estudio son: 1. Requerimientos bien definidos; 2. El Dataset considerando las variables del caso de estudio; 3. Desarrollo del proceso algebraico de los modelos descriptivos; 4. Resultados del análisis del dataset bajo los modelos descriptivos y exploratorios usando un software estadístico. Estos entregables deben estar organizados en un informe académico adjuntando los archivos que se han utilizado. Nota: Para presentar su Caso de Estudio debe grabar un video no más de 10 minutos y subirlo a YouTube.

El producto completo vive en [`u1-producto.md`](../proyecto-sello/u1-producto.md).

### Lo que acumulaste sesión por sesión

**Tabla 1. De la sesión al producto evaluado**

| Sesión | Qué produjiste en tu proyecto | Dónde queda en el producto |
|---|---|---|
| S1 | Requerimientos de análisis y diagnóstico exploratorio del dataset | Secciones 1 y 2 del informe (requerimientos y dataset) |
| S2 | Dataset limpio, prueba t y correlaciones | Sección 2 (dataset) y anexo de decisiones de limpieza |
| S3 | PCA y análisis factorial con su desarrollo algebraico | Sección 3 (proceso algebraico) y sección 4 (resultados) |
| S4 | Clustering jerárquico y no jerárquico con perfiles | Sección 4 (resultados) y sección 5 (validación con reportes y gráficos) |

## 3. Evaluación teórico-práctica (S1-S4)

El docente puede tomarla escrita, oral o mixta.

**Tabla 2. Temario**

| Sesión | Tema | Qué puede evaluar el docente |
|---|---|---|
| S1 | Análisis exploratorio, ausentes, atípicos y supuestos | Diagnóstico de datos y comprobación de supuestos con interpretación |
| S2 | Tratamiento de datos, prueba t y correlaciones | Decisiones de limpieza, lectura de la prueba t y de una matriz de correlaciones |
| S3 | Análisis factorial y PCA | Valores y vectores propios, número de componentes, Bartlett y KMO, rotación |
| S4 | Modelos de clustering | Medidas de distancia, dendrograma, k-means, elección de $k$ y perfiles |

Preguntas de referencia:

1. Con el scree plot y la varianza acumulada de tu caso, ¿cuántos componentes retienes y con qué criterios?
2. ¿Qué concluye la prueba de Bartlett en tu dataset y qué pasaría si el KMO fuera 0,4?
3. ¿Qué cambia en tu clustering si no estandarizas las variables?

## 4. Sustentación

**Tabla 3. Distribución de tiempo por integrante**

| Momento | Tiempo | Propósito |
|---|---:|---|
| Presentación técnica | 8 min | Explicar el producto, las decisiones y su evolución. |
| Demo técnica | 5 min | Ejecutar en vivo el análisis en RStudio, con un caso de éxito y uno de error. |
| Preguntas individuales | 5 min | Verificar dominio y aporte propio (Tabla 2). |

**Tabla 4. Entregables obligatorios**

| Entregable | Evidencia mínima | Criterio de aceptación |
|---|---|---|
| Producto de unidad | `u1-producto.md` adaptado al caso del equipo, en un informe académico | Coherente con el sílabo y con lo ejecutable. |
| Repositorio y documentación | Código R, dataset, topics académicos y documentación publicada | Reproducible por otra persona. |
| Sustentación individual | Video del Caso de Estudio (máximo 10 minutos, en YouTube) y defensa | Autoría demostrada. |

Criterios mínimos de aceptación:

- El informe contiene las cuatro entregas del sílabo: requerimientos, dataset, desarrollo algebraico y resultados con software estadístico.
- Cada integrante responde individualmente al menos una pregunta de la Tabla 2.

## 5. Rúbrica de evaluación

La rúbrica (criterios cita literal del sílabo) vive en [`u1-producto.md`](../proyecto-sello/u1-producto.md); no se duplica aquí.
