# Análisis Multivariado - Producto de Unidad 2

**Plantilla-ejemplo del producto.** La estructura es exigible; el contenido se adapta al caso de negocio del equipo.

## Producto

**CASO DE ESTUDIO MODELOS DE PROYECCIÓN**

Los entregables del Caso de Estudio son:

1. Requerimientos bien definidos.
2. El Dataset considerando las variables del caso de estudio.
3. Desarrollo del proceso algebraico de los modelos de proyección.
4. Resultados del análisis del dataset bajo los modelos de proyección usando un software estadístico.

Estos entregables deben estar organizados en un informe académico adjuntando los archivos que se han utilizado. Nota: Para presentar su Caso de Estudio debe grabar un video no más de 10 minutos y subirlo a YouTube.

## 1. Componentes del producto

**Tabla 1. Componentes mínimos**

| Componente | Rol | Sesión |
|---|---|---|
| Requerimientos del caso | Define la variable a proyectar, el horizonte y la métrica | S6 |
| Dataset del caso | Serie de tiempo y variables explicativas preparadas | S6-S7 |
| Desarrollo algebraico | Suavizamiento, descomposición y ecuaciones normales explicadas | S6-S8 |
| Resultados con software estadístico | Pronósticos y regresión validados en R | S7-S9 |
| Informe académico y video | Integra los cuatro entregables, los archivos y el video de máximo 10 minutos | S10 |

**Figura 1. Producto de la unidad completo**

```mermaid
flowchart TB
    A["Requerimientos (S6)"] --> B["Dataset temporal (S6-S7)"]
    B --> C["Desarrollo algebraico (S6-S8)"]
    C --> D["Pronóstico y regresión (S7-S9)"]
    D --> E["Informe académico + video (S10)"]
```

## 2. Rúbrica de evaluación

<!-- Los criterios se copian del sílabo; las desviaciones (erratas corregidas) se justifican en la sección 3. -->
**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso | CE / Nivel | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Calificación obtenida |
|---|---:|---|---|---|---|---|---:|
| 1. Define requerimientos para casos de análisis de proyección o forecasting | 20 | CDIA 1.1 | Los requerimientos del caso de proyección (variable a proyectar, horizonte y métrica): completos, correctos y verificables en el informe y los archivos. | Los requerimientos del caso de proyección (variable a proyectar, horizonte y métrica): correctos, con una omisión menor. | Los requerimientos del caso de proyección (variable a proyectar, horizonte y métrica): parciales; faltan resultados o su justificación. | Los requerimientos del caso de proyección (variable a proyectar, horizonte y métrica): ausentes, incorrectos o no reproducibles. | |
| 2. Prepara el data set para el caso de análisis de forecasting | 20 | CDIA 1.1 | El dataset temporal y explicativo preparado para forecasting, con partición entrenamiento y prueba: completos, correctos y verificables en el informe y los archivos. | El dataset temporal y explicativo preparado para forecasting, con partición entrenamiento y prueba: correctos, con una omisión menor. | El dataset temporal y explicativo preparado para forecasting, con partición entrenamiento y prueba: parciales; faltan resultados o su justificación. | El dataset temporal y explicativo preparado para forecasting, con partición entrenamiento y prueba: ausentes, incorrectos o no reproducibles. | |
| 3. Desarrolla los modelos de PROYECCIÓN al caso de negocio | 25 | CDIA 1.1 | Los modelos de proyección (series de tiempo y regresión múltiple) con su desarrollo algebraico: completos, correctos y verificables en el informe y los archivos. | Los modelos de proyección (series de tiempo y regresión múltiple) con su desarrollo algebraico: correctos, con una omisión menor. | Los modelos de proyección (series de tiempo y regresión múltiple) con su desarrollo algebraico: parciales; faltan resultados o su justificación. | Los modelos de proyección (series de tiempo y regresión múltiple) con su desarrollo algebraico: ausentes, incorrectos o no reproducibles. | |
| 4. Valida el modelo a través de reportes y gráficos | 20 | CDIA 1.1 | La validación con reportes y gráficos (residuos, error en prueba e intervalos): completos, correctos y verificables en el informe y los archivos. | La validación con reportes y gráficos (residuos, error en prueba e intervalos): correctos, con una omisión menor. | La validación con reportes y gráficos (residuos, error en prueba e intervalos): parciales; faltan resultados o su justificación. | La validación con reportes y gráficos (residuos, error en prueba e intervalos): ausentes, incorrectos o no reproducibles. | |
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

- **Fuente de los criterios:** sílabo 2026-2, sección V, Unidad 2 ([ver sílabo](../silabo_curso_2026_2.md)). Se corrigieron erratas del texto original ("requerimientos de para casos" pasa a "requerimientos para casos"); el significado no cambia.
- **Competencia técnica (CDIA 1.1):** *Ciencia de Datos e Inteligencia Artificial*, dimensión 1.1 (define requerimientos de inteligencia analítica, construye dataset, genera modelos, analiza los datos y define estrategias).
- **Competencia general (INV 1.1):** *Investigación e Innovación*, dimensión 1.1; se observa en la sustentación y en el informe académico.
- **Pesos de la rúbrica:** son una propuesta del docente dentro del producto; el sílabo solo fija el peso del producto en la nota final (ver [Evaluación del sílabo](../silabo_curso_2026_2.md#vii-evaluacion)).
- **Matriz:** ver [matriz de competencias](matriz-competencias.md).
