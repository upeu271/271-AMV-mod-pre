# S1 - Análisis exploratorio de datos y supuestos del análisis multivariante



## 1. Introducción

Tiempo: 20 min.

### 1.1 Presentación de la sesión

Una cooperativa cafetalera quiere entender a sus productores, pero la base de datos llega con celdas vacías, valores imposibles y variables en escalas muy distintas. Antes de aplicar cualquier modelo multivariante hay que mirar los datos, decidir qué se hace con lo que falta y con lo que se aleja del resto, y comprobar si los supuestos del análisis se cumplen. Esta sesión te enseña a hacerlo de forma ordenada y reproducible, y a convertir esa revisión en requerimientos de análisis.

### 1.2 Índice

1. Análisis exploratorio y gráfico de datos.
2. Datos ausentes y valores atípicos.
3. Supuestos del análisis multivariante.

### 1.3 Propósito de aprendizaje

Al concluir la clase, estarás en condiciones de:

- **Explicar** qué es el análisis exploratorio de datos y cómo se organiza un EDA reproducible en R.
- **Diagnosticar** datos ausentes y valores atípicos con `naniar`, la regla del RIC y la distancia de Mahalanobis.
- **Comprobar** los supuestos del análisis multivariante y registrar sus resultados.
- **Definir** requerimientos de análisis para un caso descriptivo y exploratorio.

### 1.4 Producto de sesión

Un informe de EDA en RStudio (`s01_exploratorio.R` o R Markdown) sobre `cafe_productores.csv` o sobre el dataset del equipo, con el diagnóstico de datos ausentes y atípicos, la tabla de supuestos y un documento breve de **requerimientos de análisis** (objetivo, variables, preguntas y modelo previsto).

### 1.5 Metodología

**Tabla 1. Metodología de la sesión**

| Actividades a Realizar en el Periodo | Orientaciones generales (Orientaciones Metodológicas) | Material de estudio recomendado |
|---|---|---|
| Revisión previa individual | Instala R y RStudio, abre `portafolio/portafolio.Rproj` y ejecuta `instalar_paquetes.R`. Lee la sección 2 de esta guía. | Wickham y Grolemund (2017), cap. 7; Tabachnick y Fidell (2014), cap. 4. |
| Clase presencial | Explicación breve, taller guiado de EDA sobre el dataset de ejemplo y definición de requerimientos. | Pasos 3.1 a 3.3 de esta guía. |
| Evaluación formativa | Entrega del informe en PDF y revisión de la rúbrica 4.6 con retroalimentación. | Indicaciones de entrega (4.3), rúbrica de evaluación (4.6). |

### 1.6 Motivación de la sesión

#### 1.6.1 Caso: La base de productores que nadie se atrevía a usar (caso ilustrativo)

La *Cooperativa Café del Valle* (organización ficticia creada para este curso) reúne datos de 300 productores: altitud, área, costos, rendimiento, humedad del grano, puntaje en taza y precio de venta. La gerencia quiere agrupar a los productores para diseñar programas de apoyo, pero el analista descubre celdas vacías, un rendimiento de 40 000 kg/ha y variables en unidades muy distintas. Su primera reunión no es sobre modelos, sino sobre qué se puede afirmar con estos datos y qué no.

**Preguntas de análisis**

**Activación de conocimientos previos**

1. ¿Qué diferencia hay entre la media y la mediana, y cuándo conviene usar cada una?

**Comprensión**

1. ¿Qué riesgo corre el análisis si se eliminan todas las filas con algún dato ausente sin revisar por qué faltan?
2. ¿Por qué un valor puede ser normal en cada variable por separado y, aun así, ser atípico al considerar varias variables a la vez?

### 1.7 Ubicación en el curso

- Unidad: U1 - Modelos descriptivos y exploratorios.
- Producto del curso: PORTAFOLIO DE PROYECTOS DE ANÁLISIS MULTIVARIADO.
- Producto de unidad: CASO DE ESTUDIO MODELOS DESCRIPTIVOS.
- Avance del producto en esta sesión: requerimientos definidos y diagnóstico inicial del dataset.

**Figura 1. Roadmap del producto de la unidad**

```mermaid
flowchart TB
    P0["S1: Requerimientos y exploración"]
    P1["S2: Dataset limpio y descriptivo"]
    P2["S3: Modelo PCA"]
    P3["S4: Modelo de clustering"]
    P4["S5: Informe y sustentación"]
    P0 --> P1 --> P2 --> P3 --> P4
    classDef done fill:#e8f5e9,stroke:#2e7d32,color:#111;
    classDef today fill:#ffe08a,stroke:#9a6b00,stroke-width:2px,color:#111;
    class P0 today;
```

## 2. Explica

Tiempo: 25 min.

### 2.1 Arquitectura de la sesión

**Figura 2. Flujo del análisis exploratorio**

```mermaid
flowchart TB
    D[("Dataset CSV")] --> R["Lectura y estructura en R"]
    R --> A["Diagnóstico de ausentes"]
    R --> O["Detección de atípicos"]
    R --> S["Supuestos multivariantes"]
    A --> Q["Requerimientos de análisis"]
    O --> Q
    S --> Q
```

Lectura del diagrama: el dataset se lee una sola vez; de ahí salen tres diagnósticos independientes (ausentes, atípicos y supuestos) que convergen en el documento de requerimientos que guía las siguientes sesiones.

### 2.2 Análisis exploratorio y gráfico de datos

El **análisis exploratorio de datos** (EDA, por sus siglas en inglés) es el conjunto de técnicas que resumen y visualizan un conjunto de datos *antes* de modelarlo. Combina medidas numéricas (media, mediana, desviación estándar, cuartiles) con gráficos (histogramas, diagramas de caja, diagramas de dispersión y matrices de correlación). Su propósito es detectar la forma de las distribuciones, las relaciones entre variables y las anomalías.

En el caso guía de la cooperativa, el EDA de la base `cafe_productores.csv` (300 productores, 11 variables) revela que `rendimiento_kg_ha` es casi simétrica, que `costo_ha_soles` tiene cola a la derecha y que `altitud_msnm` y `puntaje_taza` se mueven juntas. Esa lectura inicial orienta qué transformaciones y qué modelos tendrán sentido.

### 2.3 Datos ausentes y valores atípicos

Un dato es **ausente** cuando falta su valor (`NA` en R). Según su mecanismo puede ser *MCAR* (faltan completamente al azar), *MAR* (faltan al azar condicionado a otras variables) o *MNAR* (faltan por una causa ligada al propio valor). Un **valor atípico** es una observación que se aleja del patrón del resto. En una variable se detecta con la regla del rango intercuartílico: es atípico el valor menor que $Q_1 - 1{,}5\,\mathrm{RIC}$ o mayor que $Q_3 + 1{,}5\,\mathrm{RIC}$, con $\mathrm{RIC}=Q_3-Q_1$. En varias variables a la vez se usa la distancia de Mahalanobis, $D^2_i=(\mathbf{x}_i-\bar{\mathbf{x}})^\top \mathbf{S}^{-1}(\mathbf{x}_i-\bar{\mathbf{x}})$, que compara cada observación con el centro de la nube considerando la covarianza $\mathbf{S}$.

En la base de la cooperativa faltan datos de `humedad_grano_pct` y `puntaje_taza` en algunos productores, y hay parcelas con rendimientos imposibles por error de digitación. Diagnosticar cuántos son, en qué variables y con qué patrón es el primer entregable del análisis.

### 2.4 Supuestos del análisis multivariante

Los métodos multivariantes suelen apoyarse en cuatro supuestos: **normalidad** (univariada con Shapiro-Wilk y gráficos Q-Q; multivariada con la prueba de Mardia), **linealidad** entre pares de variables, **homocedasticidad** (varianza homogénea) y **ausencia de multicolinealidad extrema**, que se revisa con la matriz de correlaciones o con el factor de inflación de la varianza, $\mathrm{VIF}_j = 1/(1-R_j^2)$. No todos los modelos exigen todos los supuestos: el PCA, por ejemplo, es descriptivo y tolera la no normalidad, pero se beneficia de correlaciones entre variables.

Con la base de la cooperativa se aplica `shapiro.test()` a cada variable numérica y se construye la matriz de correlaciones. Registrar qué supuestos se cumplen y cuáles no justifica, por escrito, qué modelo de las próximas sesiones es adecuado.

## 3. Aplica: actividad práctica guiada

Tiempo: 2h.

**Actividad:** Desarrollar un taller de análisis exploratorio de datos y definir los requerimientos para el análisis (Producto de la sesión en 1.4).

**Propósito de la actividad:** Practicar el flujo de EDA completo sobre datos reales o realistas y dejar por escrito qué problema se resolverá con los modelos de la unidad.

**Orientaciones metodológicas:** Trabaja en parejas con RStudio. Ejecuta cada bloque, interpreta la salida y anota en el informe qué decisión tomas y por qué.

**Actividades para realizar:**

- **3.1** Verificar el punto de partida.
- **3.2** Diagnosticar ausentes y atípicos.
- **3.3** Comprobar supuestos y definir requerimientos.

### 3.1 Verificar el punto de partida

Abre el proyecto, carga el dataset y revisa su estructura:

```r
library(tidyverse)
productores <- read_csv("datos-ejemplo/cafe_productores.csv")
glimpse(productores)
summary(productores)
```

Verifica el número de filas y columnas, el tipo de cada variable y cuántos `NA` hay en el resumen.

**Producto del paso:** `glimpse()` y `summary()` ejecutados, con una nota sobre variables y tipos.

**Error frecuente:** `read_csv` no encuentra el archivo; la causa suele ser que el directorio de trabajo no es `portafolio/` (abre el `.Rproj`).

### 3.2 Diagnosticar ausentes y atípicos

Cuantifica lo que falta y busca atípicos:

```r
library(naniar)
miss_var_summary(productores)
vis_miss(productores)

# Regla del RIC para una variable
x <- productores$rendimiento_kg_ha
q <- quantile(x, c(.25, .75), na.rm = TRUE); ric <- diff(q)
which(x < q[1] - 1.5*ric | x > q[2] + 1.5*ric)

# Atípicos multivariantes (Mahalanobis)
num <- productores |> select(where(is.numeric), -id, -acceso_credito) |> drop_na()
d2  <- mahalanobis(num, colMeans(num), cov(num))
which(d2 > qchisq(.999, df = ncol(num)))
```

Compara los índices detectados con el diagrama de caja de cada variable.

**Producto del paso:** tabla de ausentes por variable, lista de atípicos univariantes y multivariantes y una decisión justificada para cada caso.

**Error frecuente:** `mahalanobis` devuelve error de matriz singular; hay variables perfectamente correlacionadas o constantes que deben revisarse antes.

### 3.3 Comprobar supuestos y definir requerimientos

Prueba normalidad y correlaciones, y redacta los requerimientos:

```r
num |> summarise(across(everything(), ~ shapiro.test(.x)$p.value))
cor(num) |> round(2)
```

Con esos resultados completa en el informe una ficha de **requerimientos de análisis**: objetivo del negocio, pregunta de análisis, variables que se usarán, tratamiento previsto de ausentes y atípicos, modelo previsto (PCA y clustering) y criterios de éxito.

**Producto del paso:** tabla de supuestos (variable, prueba, p-valor, conclusión) y ficha de requerimientos de una página.

**Evidencia de aprendizaje:** Informe de EDA ejecutado con el diagnóstico de ausentes y atípicos, la tabla de supuestos y la ficha de requerimientos (refleja el 1.4).

## 4. Crea: actividad autónoma

Tiempo: 3h fuera del aula.

### 4.1 Actividad

Repite el flujo de EDA con el dataset de tu equipo y explica el funcionamiento de los modelos exploratorios y descriptivos usando software estadístico.

1. Carga el dataset del equipo y documenta variables, tipos y unidades (diccionario de datos).
2. Diagnostica ausentes y atípicos, y comprueba los supuestos con las mismas técnicas de la guía.
3. Redacta los requerimientos de análisis del caso y súbelos a la carpeta del equipo en GitHub.

### 4.2 Propósito

Que el equipo parta de un dataset conocido y de requerimientos escritos, que serán la base del Caso de Estudio de modelos descriptivos

Esta actividad autónoma se desarrolla sobre el proyecto de fin de curso del equipo. El producto de la unidad se construye por acumulación de los avances de cada sesión; por eso, la evidencia de esta sesión debe incorporarse a la documentación del proyecto.

### 4.3 Indicaciones

Entrega un PDF con el siguiente nombre:

```text
S01_Equipo##_ApellidoNombre.pdf
```

Cada captura de pantalla del informe debe mostrar, sin recortar, el reloj del sistema (fecha y hora) y tu usuario o foto de perfil (Windows, RStudio o navegador) visibles en pantalla.

#### 4.3.1 Estructura del informe

**Datos del estudiante:** nombre, equipo, sesión, rol o aporte realizado, link de GitHub.

**Evidencia técnica:** capturas con una breve explicación, organizadas en los mismos bloques de la rúbrica (4.6).

**Error o hallazgo:** un error real diagnosticado.

**Reflexión técnica breve** (5 a 8 líneas):

```text
¿Qué decisión sobre datos ausentes o atípicos tomó tu equipo y qué consecuencia tendría haber decidido lo contrario?
```

**Anexo: Feedback de la sesión** (última hoja del PDF)

1. ¿Cuál es el aprendizaje más importante que te llevas de la clase de hoy?
2. ¿Qué punto de la clase te resultó más confuso o te dejó con dudas?
3. ¿Tienes alguna pregunta que te gustaría que sea respondida la siguiente clase?
4. Sobre tu nivel de comprensión: ¡Entendido! / Más o menos / Necesito ayuda.
5. ¿Cómo puedo ayudarte a comprender mejor el tema?
6. ¿Cómo te autoevaluarías? Muy comprometido/a / Comprometido/a / Poco comprometido/a.
7. Mi satisfacción con la clase fue... (del 1 al 10).

### 4.4 Criterios mínimos de aceptación

- El archivo respeta el nombre solicitado.
- El diccionario de datos describe cada variable con su tipo y unidad.
- El diagnóstico de ausentes y atípicos usa al menos una técnica univariante y una multivariante.
- La ficha de requerimientos nombra el objetivo, las variables y el modelo previsto.
- Cada captura muestra reloj y usuario o perfil; las fechas son coherentes con los commits de GitHub.
- Incluye un error o hallazgo, la reflexión y el Anexo de feedback.

### 4.5 Preguntas de defensa

1. ¿Qué mecanismo de ausencia (MCAR, MAR o MNAR) sospechas en tu dataset y qué evidencia tienes?
2. ¿Qué supuesto no se cumplió y cómo condiciona el modelo que elegirás?

### 4.6 Rúbrica de evaluación

**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso (%) | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Nivel obtenido |
|---|---:|---|---|---|---|---:|
| 1. Diagnóstico de datos ausentes y atípicos* | 25 | El diagnóstico de ausentes y atípicos: completo y correcto, con código y resultados verificables en las capturas. | El diagnóstico de ausentes y atípicos: correcto, con una omisión o imprecisión menor. | El diagnóstico de ausentes y atípicos: parcial; faltan resultados o su justificación. | El diagnóstico de ausentes y atípicos: ausente, incorrecto o no reproducible. | |
| 2. Comprobación de supuestos multivariantes* | 25 | La tabla de supuestos con prueba, p-valor y conclusión: completo y correcto, con código y resultados verificables en las capturas. | La tabla de supuestos con prueba, p-valor y conclusión: correcto, con una omisión o imprecisión menor. | La tabla de supuestos con prueba, p-valor y conclusión: parcial; faltan resultados o su justificación. | La tabla de supuestos con prueba, p-valor y conclusión: ausente, incorrecto o no reproducible. | |
| 3. Definición de requerimientos de análisis* | 25 | La ficha de requerimientos (objetivo, variables, modelo): completo y correcto, con código y resultados verificables en las capturas. | La ficha de requerimientos (objetivo, variables, modelo): correcto, con una omisión o imprecisión menor. | La ficha de requerimientos (objetivo, variables, modelo): parcial; faltan resultados o su justificación. | La ficha de requerimientos (objetivo, variables, modelo): ausente, incorrecto o no reproducible. | |
| 4. Comprensión de el análisis exploratorio y los supuestos* | 25 | Explica con precisión y con ejemplos propios el análisis exploratorio y los supuestos, y responde las preguntas de defensa. | Explica correctamente el análisis exploratorio y los supuestos, con ejemplos genéricos. | Explica el análisis exploratorio y los supuestos de forma parcial o solo repite la guía. | No logra explicar el análisis exploratorio y los supuestos ni sustentar lo entregado. | |

\* Agregado manual (el criterio no es cita literal del sílabo).

Nota final = suma de (`Peso` / 100 × `Puntos del nivel obtenido`) = ____ / 20.

Para usar la rúbrica con IA, solicita:

```text
Evalúa el PDF usando la rúbrica de la sesión (A=20, B=15, C=10, D=5).
Justifica cada nivel, verifica reloj y usuario visibles y coherencia con los commits.
Calcula la nota: suma de (Peso/100 × Puntos). Indica 2 fortalezas y 2 recomendaciones.
```

## 5. Cierre

Tiempo: 5 min.

**Resumen breve:** El EDA es la etapa que decide qué se puede modelar. Aprendiste a cuantificar ausentes, detectar atípicos univariantes y multivariantes, comprobar supuestos y convertir todo eso en requerimientos.

**Dinámica participativa:** En parejas, cada integrante presenta en 1 minuto el hallazgo más sorprendente de su EDA y la pareja decide si cambia los requerimientos.

**Metacognición:** ¿Qué parte del diagnóstico te costó más interpretar y cómo la resolverías con otro dataset?

**Proyección:** En la S2 tratarás los ausentes y atípicos detectados, compararás grupos con la prueba t y medirás relaciones con correlaciones bivariadas.

## Bibliografía

- Hair, J. F., Jr., Black, W. C., Babin, B. J., & Anderson, R. E. (2010). *Multivariate data analysis* (7.ª ed.). Pearson Prentice Hall.
- Tabachnick, B. G., & Fidell, L. S. (2014). *Using multivariate statistics* (6.ª ed.). Pearson.
- Wickham, H., & Grolemund, G. (2017). *R for data science: Import, tidy, transform, visualize, and model data*. O’Reilly Media.
- Chang, W. (s. f.). *R graphics cookbook* (2.ª ed.). https://r-graphics.org/
