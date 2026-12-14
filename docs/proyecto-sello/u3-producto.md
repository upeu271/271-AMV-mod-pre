# Análisis Multivariado - Producto de Unidad 3

**Plantilla-ejemplo del producto.** La estructura es exigible; el contenido se adapta al caso de negocio del equipo.

## Producto

**CASO DE ESTUDIO MODELOS DE REDES NEURONALES**

Los entregables del Caso de Estudio son:

1. Requerimientos bien definidos.
2. El Dataset considerando las variables del caso de estudio.
3. Desarrollo del proceso algebraico de los modelos de redes neuronales.
4. Resultados del análisis del dataset bajo los modelos de redes neuronales usando un software estadístico.

Estos entregables deben estar organizados en un informe académico adjuntando los archivos que se han utilizado. Nota: Para presentar su Caso de Estudio debe grabar un video no más de 10 minutos y subirlo a YouTube.

## 1. Componentes del producto

**Tabla 1. Componentes mínimos**

| Componente | Rol | Sesión |
|---|---|---|
| Requerimientos del caso | Define objetivo, variables y métrica con CRISP-DM | S11 |
| Dataset del caso | Datos preparados para entrenamiento y prueba | S12 |
| Desarrollo algebraico | Optimización, cálculo de la red y retropropagación explicados | S11-S13 |
| Resultados con software estadístico | MLP y CNN evaluados con matriz de confusión | S13-S14 |
| Informe académico y video | Integra los cuatro entregables, los archivos y el video de máximo 10 minutos | S15 |

**Figura 1. Producto de la unidad completo**

```mermaid
flowchart TB
    A["Requerimientos (S11)"] --> B["Dataset de entrenamiento (S12)"]
    B --> C["Desarrollo algebraico (S11-S13)"]
    C --> D["MLP y CNN (S13-S14)"]
    D --> E["Informe académico + video (S15)"]
```

## 2. Rúbrica de evaluación

<!-- Los criterios se copian del sílabo; las desviaciones (erratas corregidas) se justifican en la sección 3. -->
**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso | CE / Nivel | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Calificación obtenida |
|---|---:|---|---|---|---|---|---:|
| 1. Define requerimientos y las variables para el caso de negocio en coherencia con los modelos de redes neuronales | 20 | CDIA 1.1 | Los requerimientos y las variables del caso en coherencia con redes neuronales: completos, correctos y verificables en el informe y los archivos. | Los requerimientos y las variables del caso en coherencia con redes neuronales: correctos, con una omisión menor. | Los requerimientos y las variables del caso en coherencia con redes neuronales: parciales; faltan resultados o su justificación. | Los requerimientos y las variables del caso en coherencia con redes neuronales: ausentes, incorrectos o no reproducibles. | |
| 2. Prepara el data set para el caso de análisis en coherencia con los modelos de pronóstico de redes neuronales | 20 | CDIA 1.1 | El dataset preparado (escala, partición y semilla) para los modelos de redes neuronales: completos, correctos y verificables en el informe y los archivos. | El dataset preparado (escala, partición y semilla) para los modelos de redes neuronales: correctos, con una omisión menor. | El dataset preparado (escala, partición y semilla) para los modelos de redes neuronales: parciales; faltan resultados o su justificación. | El dataset preparado (escala, partición y semilla) para los modelos de redes neuronales: ausentes, incorrectos o no reproducibles. | |
| 3. Desarrolla los modelos de pronóstico para el caso de negocio | 25 | CDIA 1.1 | Los modelos de pronóstico con redes neuronales y su desarrollo algebraico: completos, correctos y verificables en el informe y los archivos. | Los modelos de pronóstico con redes neuronales y su desarrollo algebraico: correctos, con una omisión menor. | Los modelos de pronóstico con redes neuronales y su desarrollo algebraico: parciales; faltan resultados o su justificación. | Los modelos de pronóstico con redes neuronales y su desarrollo algebraico: ausentes, incorrectos o no reproducibles. | |
| 4. Valida el modelo a través de reportes y gráficos usando software estadístico | 20 | CDIA 1.1 | La validación con reportes y gráficos (curvas de error, matriz de confusión y métricas): completos, correctos y verificables en el informe y los archivos. | La validación con reportes y gráficos (curvas de error, matriz de confusión y métricas): correctos, con una omisión menor. | La validación con reportes y gráficos (curvas de error, matriz de confusión y métricas): parciales; faltan resultados o su justificación. | La validación con reportes y gráficos (curvas de error, matriz de confusión y métricas): ausentes, incorrectos o no reproducibles. | |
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

- **Fuente de los criterios:** sílabo 2026-2, sección V, Unidad 3 ([ver sílabo](../silabo_curso_2026_2.md)). Se corrigieron erratas del texto original ("software estadísticos" pasa a "software estadístico"); el significado no cambia.
- **Competencia técnica (CDIA 1.1):** *Ciencia de Datos e Inteligencia Artificial*, dimensión 1.1 (define requerimientos de inteligencia analítica, construye dataset, genera modelos, analiza los datos y define estrategias).
- **Competencia general (INV 1.1):** *Investigación e Innovación*, dimensión 1.1; se observa en la sustentación y en el informe académico.
- **Pesos de la rúbrica:** son una propuesta del docente dentro del producto; el sílabo solo fija el peso del producto en la nota final (ver [Evaluación del sílabo](../silabo_curso_2026_2.md#vii-evaluacion)).
- **Matriz:** ver [matriz de competencias](matriz-competencias.md).
