# Análisis Multivariado - Producto de Unidad 1

**Plantilla-ejemplo del producto.** La estructura es exigible; el contenido se adapta al caso de negocio del equipo.

## Producto

**CASO DE ESTUDIO MODELOS DESCRIPTIVOS**

Los entregables del Caso de Estudio son:

1. Requerimientos bien definidos.
2. El Dataset considerando las variables del caso de estudio.
3. Desarrollo del proceso algebraico de los modelos descriptivos.
4. Resultados del análisis del dataset bajo los modelos descriptivos y exploratorios usando un software estadístico.

Estos entregables deben estar organizados en un informe académico adjuntando los archivos que se han utilizado. Nota: Para presentar su Caso de Estudio debe grabar un video no más de 10 minutos y subirlo a YouTube.

## 1. Componentes del producto

**Tabla 1. Componentes mínimos**

| Componente | Rol | Sesión |
|---|---|---|
| Requerimientos del caso | Define el problema, las variables y el modelo previsto | S1 |
| Dataset del caso | Datos limpios, con diccionario y decisiones documentadas | S1-S2 |
| Desarrollo algebraico | Valores y vectores propios, distancias y agrupamiento explicados | S3-S4 |
| Resultados con software estadístico | PCA, factores y clustering en R con reportes y gráficos | S3-S4 |
| Informe académico y video | Integra los cuatro entregables, los archivos y el video de máximo 10 minutos | S5 |

**Figura 1. Producto de la unidad completo**

```mermaid
flowchart TB
    A["Requerimientos (S1)"] --> B["Dataset limpio (S2)"]
    B --> C["Desarrollo algebraico PCA y clustering (S3-S4)"]
    C --> D["Resultados en R (S3-S4)"]
    D --> E["Informe académico + video (S5)"]
```

## 2. Rúbrica de evaluación

<!-- Los criterios se copian del sílabo; las desviaciones (erratas corregidas) se justifican en la sección 3. -->
**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso | CE / Nivel | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Calificación obtenida |
|---|---:|---|---|---|---|---|---:|
| 1. Define requerimientos de IA para casos de análisis descriptivo y exploratorio | 20 | CDIA 1.1 | Los requerimientos de IA del caso (objetivo, variables, métrica y modelo previsto): completos, correctos y verificables en el informe y los archivos. | Los requerimientos de IA del caso (objetivo, variables, métrica y modelo previsto): correctos, con una omisión menor. | Los requerimientos de IA del caso (objetivo, variables, métrica y modelo previsto): parciales; faltan resultados o su justificación. | Los requerimientos de IA del caso (objetivo, variables, métrica y modelo previsto): ausentes, incorrectos o no reproducibles. | |
| 2. Prepara el data set para el caso de análisis | 20 | CDIA 1.1 | El dataset preparado (ausentes, atípicos y supuestos) con sus decisiones documentadas: completos, correctos y verificables en el informe y los archivos. | El dataset preparado (ausentes, atípicos y supuestos) con sus decisiones documentadas: correctos, con una omisión menor. | El dataset preparado (ausentes, atípicos y supuestos) con sus decisiones documentadas: parciales; faltan resultados o su justificación. | El dataset preparado (ausentes, atípicos y supuestos) con sus decisiones documentadas: ausentes, incorrectos o no reproducibles. | |
| 3. Aplica el modelo de PCA al caso de negocio | 25 | CDIA 1.1 | El modelo PCA con su desarrollo algebraico, la decisión de componentes y la interpretación: completos, correctos y verificables en el informe y los archivos. | El modelo PCA con su desarrollo algebraico, la decisión de componentes y la interpretación: correctos, con una omisión menor. | El modelo PCA con su desarrollo algebraico, la decisión de componentes y la interpretación: parciales; faltan resultados o su justificación. | El modelo PCA con su desarrollo algebraico, la decisión de componentes y la interpretación: ausentes, incorrectos o no reproducibles. | |
| 4. Valida el modelo a través de reportes y gráficos | 20 | CDIA 1.1 | La validación del modelo con reportes y gráficos (incluido el clustering): completos, correctos y verificables en el informe y los archivos. | La validación del modelo con reportes y gráficos (incluido el clustering): correctos, con una omisión menor. | La validación del modelo con reportes y gráficos (incluido el clustering): parciales; faltan resultados o su justificación. | La validación del modelo con reportes y gráficos (incluido el clustering): ausentes, incorrectos o no reproducibles. | |
| 5. Sustentación | 15 | INV 1.1 | Cada integrante demuestra su aporte con claridad, responde con precisión, respeta el tiempo y la demo se ejecuta sin errores. | Demuestra su aporte y responde la mayoría de preguntas, con pequeñas imprecisiones o de tiempo. | Su aporte individual es poco claro o responde solo parte de las preguntas. | No logra demostrar su aporte individual ni responder las preguntas de la defensa. | |

Nota final = suma de (`Peso` / 100 × `Puntos de la calificación obtenida`) = ____ / 20.

**Tabla 3. Subaspectos de la sustentación**

| Subaspecto | Qué observa |
|---|---|
| 1. Aporte individual | Cada integrante demuestra lo que construyó. |
| 2. Comunicación y orden | Claridad, estructura, tiempo y lenguaje técnico. |
| 3. Presentación personal y actitud | Puntualidad, vestimenta adecuada, actitud profesional, honestidad y coherencia con los valores institucionales. |
| 4. Repositorio y estándares | Topics académicos, organización y commits ([guía](index.md)). |
| 5. MkDocs o equivalente | Documentación publicada, navegable y alineada. |
| 6. Pitch o demo ejecutiva | Introducción breve del producto y su avance, y video de máximo 10 minutos en YouTube. |

## 3. Trazabilidad

- **Fuente de los criterios:** sílabo 2026-2, sección V, Unidad 1 ([ver sílabo](../silabo_curso_2026_2.md)). Se corrigieron erratas del texto original; el significado no cambia.
- **Competencia técnica (CDIA 1.1):** *Ciencia de Datos e Inteligencia Artificial*, dimensión 1.1 (define requerimientos de inteligencia analítica, construye dataset, genera modelos, analiza los datos y define estrategias).
- **Competencia general (INV 1.1):** *Investigación e Innovación*, dimensión 1.1; se observa en la sustentación y en el informe académico.
- **Pesos de la rúbrica:** son una propuesta del docente dentro del producto; el sílabo solo fija el peso del producto en la nota final (ver [Evaluación del sílabo](../silabo_curso_2026_2.md#vii-evaluacion)).
- **Matriz:** ver [matriz de competencias](matriz-competencias.md).
