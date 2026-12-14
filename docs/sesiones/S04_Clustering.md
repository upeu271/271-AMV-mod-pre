# S4 - Modelos de clustering: jerárquicos y no jerárquicos



## 1. Introducción

Tiempo: 20 min.

### 1.1 Presentación de la sesión

Con las puntuaciones factoriales ya tienes una descripción compacta de cada productor. La pregunta de negocio es ahora otra: ¿existen grupos naturales de productores que justifiquen programas de apoyo diferenciados? El análisis de conglomerados (clustering) agrupa observaciones parecidas entre sí y distintas de las demás, sin etiquetas previas. Verás dos familias: jerárquicos y no jerárquicos.

### 1.2 Índice

1. Medidas de similitud y preparación de los datos.
2. Métodos de agrupamiento jerárquico.
3. Métodos no jerárquicos: k-means y validación.

### 1.3 Propósito de aprendizaje

Al concluir la clase, estarás en condiciones de:

- **Calcular** distancias entre observaciones sobre variables estandarizadas o componentes.
- **Construir** e interpretar un dendrograma con distintos métodos de enlace.
- **Aplicar** k-means y elegir el número de grupos con codo y silueta.
- **Perfilar** los grupos obtenidos y redactar reportes para el negocio.

### 1.4 Producto de sesión

El script `s04_clustering.R` con un modelo jerárquico (dendrograma con Ward) y uno no jerárquico (k-means), la elección justificada de $k$, la tabla de perfiles por grupo y un reporte de una página con recomendaciones para la cooperativa.

### 1.5 Metodología

**Tabla 1. Metodología de la sesión**

| Actividades a Realizar en el Periodo | Orientaciones generales (Orientaciones Metodológicas) | Material de estudio recomendado |
|---|---|---|
| Revisión previa individual | Repasa el concepto de distancia y lee la sección 2 de esta guía. | Hair et al. (2010), cap. 8; Cuadras (2019), cap. de clasificación. |
| Clase presencial | Explicación breve, taller guiado de clustering con las puntuaciones del PCA y redacción del reporte. | Pasos 3.1 a 3.4 de esta guía. |
| Evaluación formativa | Entrega del informe en PDF y revisión de la rúbrica 4.6. | Indicaciones de entrega (4.3), rúbrica de evaluación (4.6). |

### 1.6 Motivación de la sesión

#### 1.6.1 Caso: Tres tipos de productor, tres programas de apoyo (caso ilustrativo)

La *Cooperativa Café del Valle* (organización ficticia) tiene presupuesto para tres programas de asistencia técnica, pero no sabe cuántos tipos de productor existen realmente. Si el analista crea cinco grupos que no se distinguen entre sí, la cooperativa repartirá mal sus recursos; si crea dos grupos demasiado heterogéneos, los programas serán genéricos.

**Preguntas de análisis**

**Activación de conocimientos previos**

1. ¿Qué diferencia hay entre un modelo supervisado y uno no supervisado?

**Comprensión**

1. ¿Por qué el clustering es sensible a la escala de las variables?
2. ¿Qué ventaja y qué limitación tiene k-means frente al agrupamiento jerárquico?

### 1.7 Ubicación en el curso

- Unidad: U1 - Modelos descriptivos y exploratorios.
- Producto del curso: PORTAFOLIO DE PROYECTOS DE ANÁLISIS MULTIVARIADO.
- Producto de unidad: CASO DE ESTUDIO MODELOS DESCRIPTIVOS.
- Avance del producto en esta sesión: modelos de clustering aplicados y reportes de resultados del caso.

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
    class P0,P1,P2 done;
    class P3 today;
```

## 2. Explica

Tiempo: 25 min.

### 2.1 Arquitectura de la sesión

**Figura 2. Del PCA al perfil de grupos**

```mermaid
flowchart TB
    P[("Puntuaciones PCA")] --> D["Matriz de distancias"]
    D --> H["Jerárquico: dendrograma"]
    P --> K["No jerárquico: k-means"]
    H --> C{"Elección de k"}
    K --> C
    C --> G["Perfil de grupos y reporte"]
```

Lectura del diagrama: las puntuaciones del PCA alimentan dos modelos de agrupamiento; ambos convergen en la elección de $k$, que se valida y se traduce en el perfil de cada grupo.

### 2.2 Medidas de similitud y preparación de los datos

Agrupar exige definir qué significa "parecido". La distancia **euclidiana** entre dos observaciones es $d(\mathbf{x}_i,\mathbf{x}_j)=\sqrt{\sum_k (x_{ik}-x_{jk})^2}$; la **Manhattan** suma diferencias absolutas, y la de **Mahalanobis** corrige por las correlaciones. Como estas distancias dependen de la escala, se **estandarizan** las variables (o se usan puntuaciones de componentes) antes de agrupar. Con variables mixtas se usa la distancia de Gower.

En el caso guía se agrupa con las dos primeras puntuaciones del PCA, que ya están en una escala comparable. `dist(scores, method = "euclidean")` produce la matriz de distancias entre los 300 productores.

### 2.3 Métodos de agrupamiento jerárquico

El **agrupamiento aglomerativo** parte de $n$ grupos de un solo elemento y fusiona en cada paso los dos más cercanos, hasta formar uno solo. Cómo se mide la distancia entre grupos define el método: **enlace simple** (mínima), **completo** (máxima), **promedio** y **Ward** (minimiza el aumento de varianza intragrupo). El resultado se lee en un **dendrograma**; cortando a una altura se obtienen $k$ grupos. Su calidad se resume con el coeficiente de correlación cofenética.

`hclust(dist(scores), method = "ward.D2")` y `cutree(h, k = 3)` producen tres grupos. Se compara el dendrograma de Ward con el de enlace completo para ver si la estructura es estable.

### 2.4 Métodos no jerárquicos: k-means y validación

**k-means** fija el número de grupos $k$ y busca los centroides $\boldsymbol{\mu}_1,\dots,\boldsymbol{\mu}_k$ que minimizan la suma de cuadrados intragrupo, $\mathrm{WCSS}=\sum_{c=1}^{k}\sum_{\mathbf{x}_i\in C_c}\lVert\mathbf{x}_i-\boldsymbol{\mu}_c\rVert^2$. Para elegir $k$ se usan el **método del codo** sobre la WCSS y el **coeficiente de silueta**, $s_i=\dfrac{b_i-a_i}{\max(a_i,b_i)}$, donde $a_i$ es la distancia media al propio grupo y $b_i$ la distancia media al grupo más cercano; valores cercanos a 1 indican grupos bien separados. Como k-means depende de la inicialización, se usa `nstart` alto y una semilla.

En el caso guía, el codo y la silueta sugieren $k=3$. Cada grupo se perfila con las medias de las variables originales, por ejemplo: productores de altura con alto puntaje en taza, productores tecnificados de alto rendimiento y un grupo intermedio.

## 3. Aplica: actividad práctica guiada

Tiempo: 2h.

**Actividad:** Desarrollar reportes e informes a partir de los resultados de los modelos de análisis de clustering (Producto de la sesión en 1.4).

**Propósito de la actividad:** Agrupar observaciones, validar la elección de $k$ y comunicar los grupos en un reporte útil para decidir.

**Orientaciones metodológicas:** Trabaja en parejas; una persona construye el modelo jerárquico y otra el k-means, y comparan sus resultados.

**Actividades para realizar:**

- **3.1** Verificar el punto de partida.
- **3.2** Modelo jerárquico.
- **3.3** Modelo k-means y elección de k.
- **3.4** Redactar el reporte.

### 3.1 Verificar el punto de partida

Carga las puntuaciones guardadas en la S3 y comprueba su escala:

```r
library(tidyverse); library(factoextra); library(cluster)
dat <- read_csv("datos-ejemplo/cafe_productores_pca.csv")
scores <- dat |> select(PC1, PC2)
summary(scores)
```

**Producto del paso:** confirmación de que las puntuaciones existen y están centradas.

**Error frecuente:** `PC1` y `PC2` no existen porque no se ejecutó la S3; corre `s03_pca.R` para regenerar el archivo.

### 3.2 Modelo jerárquico

Construye el dendrograma y compara enlaces:

```r
d  <- dist(scores)
hw <- hclust(d, method = "ward.D2")
hc <- hclust(d, method = "complete")
fviz_dend(hw, k = 3, rect = TRUE)
cor(d, cophenetic(hw)); cor(d, cophenetic(hc))
grupo_h <- cutree(hw, k = 3)
```

**Producto del paso:** dendrograma con el corte elegido y coeficientes cofenéticos comparados.

### 3.3 Modelo k-means y elección de k

Elige $k$ y valida:

```r
fviz_nbclust(scores, kmeans, method = "wss")
fviz_nbclust(scores, kmeans, method = "silhouette")
set.seed(123)
km <- kmeans(scores, centers = 3, nstart = 25)
mean(silhouette(km$cluster, d)[, 3])
dat$grupo <- factor(km$cluster)
dat |> group_by(grupo) |> summarise(across(where(is.numeric), mean)) |> print(width = Inf)
```

**Producto del paso:** gráficos de codo y silueta, silueta media y tabla de perfiles por grupo.

**Error frecuente:** el resultado cambia en cada ejecución; falta `set.seed()` o `nstart` es demasiado bajo.

### 3.4 Redactar el reporte

Escribe un reporte de una página: cuántos grupos, cómo se llaman, qué los distingue (con 3 o 4 variables clave), cuántos productores hay en cada uno y qué programa de apoyo propondrías para cada grupo. Incluye un gráfico `fviz_cluster(km, data = scores)`.

**Producto del paso:** reporte de una página con el gráfico de grupos y las recomendaciones.

**Evidencia de aprendizaje:** Modelos jerárquico y k-means ejecutados, elección de $k$ justificada, perfiles y reporte de una página (refleja el 1.4).

## 4. Crea: actividad autónoma

Tiempo: 3h fuera del aula.

### 4.1 Actividad

Aplica los modelos de clustering al caso de negocio de tu equipo e identifica patrones o grupos usando software estadístico.

1. Agrupa los datos de tu equipo con un modelo jerárquico y uno no jerárquico.
2. Justifica $k$ con el método del codo y la silueta, y compara ambos modelos.
3. Perfila los grupos y redacta recomendaciones de negocio.

### 4.2 Propósito

Completar el análisis de agrupamiento del Caso de Estudio y su reporte, listo para integrarse al informe académico de la unidad

Esta actividad autónoma se desarrolla sobre el proyecto de fin de curso del equipo. El producto de la unidad se construye por acumulación de los avances de cada sesión; por eso, la evidencia de esta sesión debe incorporarse a la documentación del proyecto.

### 4.3 Indicaciones

Entrega un PDF con el siguiente nombre:

```text
S04_Equipo##_ApellidoNombre.pdf
```

Cada captura de pantalla del informe debe mostrar, sin recortar, el reloj del sistema (fecha y hora) y tu usuario o foto de perfil (Windows, RStudio o navegador) visibles en pantalla.

#### 4.3.1 Estructura del informe

**Datos del estudiante:** nombre, equipo, sesión, rol o aporte realizado, link de GitHub.

**Evidencia técnica:** capturas con una breve explicación, organizadas en los mismos bloques de la rúbrica (4.6).

**Error o hallazgo:** un error real diagnosticado.

**Reflexión técnica breve** (5 a 8 líneas):

```text
¿Qué evidencia te hace confiar (o desconfiar) de que los grupos que encontraste existen realmente y no son un artefacto del método?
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
- Se usan variables estandarizadas o puntuaciones de componentes.
- Se justifica $k$ con al menos dos criterios.
- El reporte describe cada grupo con variables concretas y una recomendación.
- Cada captura muestra reloj y usuario o perfil; las fechas son coherentes con los commits de GitHub.
- Incluye un error o hallazgo, la reflexión y el Anexo de feedback.

### 4.5 Preguntas de defensa

1. ¿Por qué elegiste ese $k$ y qué pasaría con $k+1$?
2. ¿Qué diferencia observaste entre el resultado jerárquico y el de k-means?

### 4.6 Rúbrica de evaluación

**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso (%) | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Nivel obtenido |
|---|---:|---|---|---|---|---:|
| 1. Preparación de datos y medida de distancia* | 25 | La preparación de datos y la medida de distancia: completo y correcto, con código y resultados verificables en las capturas. | La preparación de datos y la medida de distancia: correcto, con una omisión o imprecisión menor. | La preparación de datos y la medida de distancia: parcial; faltan resultados o su justificación. | La preparación de datos y la medida de distancia: ausente, incorrecto o no reproducible. | |
| 2. Modelos jerárquico y no jerárquico* | 25 | Los dos modelos de agrupamiento y su validación (codo, silueta, cofenética): completo y correcto, con código y resultados verificables en las capturas. | Los dos modelos de agrupamiento y su validación (codo, silueta, cofenética): correcto, con una omisión o imprecisión menor. | Los dos modelos de agrupamiento y su validación (codo, silueta, cofenética): parcial; faltan resultados o su justificación. | Los dos modelos de agrupamiento y su validación (codo, silueta, cofenética): ausente, incorrecto o no reproducible. | |
| 3. Perfil de grupos y reporte* | 25 | El perfil de los grupos y el reporte con recomendaciones: completo y correcto, con código y resultados verificables en las capturas. | El perfil de los grupos y el reporte con recomendaciones: correcto, con una omisión o imprecisión menor. | El perfil de los grupos y el reporte con recomendaciones: parcial; faltan resultados o su justificación. | El perfil de los grupos y el reporte con recomendaciones: ausente, incorrecto o no reproducible. | |
| 4. Comprensión de los modelos de clustering* | 25 | Explica con precisión y con ejemplos propios los modelos de clustering, y responde las preguntas de defensa. | Explica correctamente los modelos de clustering, con ejemplos genéricos. | Explica los modelos de clustering de forma parcial o solo repite la guía. | No logra explicar los modelos de clustering ni sustentar lo entregado. | |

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

**Resumen breve:** Agrupaste observaciones con un modelo jerárquico y otro no jerárquico, elegiste $k$ con criterios objetivos y convertiste los grupos en un reporte de negocio.

**Dinámica participativa:** Cada pareja presenta en 60 segundos el perfil de un grupo sin decir su número; el resto adivina de cuál se trata.

**Metacognición:** ¿Qué decisión de la unidad (limpieza, componentes o $k$) crees que más influye en el resultado final?

**Proyección:** En la S5 integrarás los entregables de la unidad en un informe académico y sustentarás el Caso de Estudio de modelos descriptivos.

## Bibliografía

- Hair, J. F., Jr., Black, W. C., Babin, B. J., & Anderson, R. E. (2010). *Multivariate data analysis* (7.ª ed.). Pearson Prentice Hall.
- Cuadras, C. M. (2019). *Nuevos métodos de análisis multivariante*. CMC Editions.
- Wilke, C. O. (s. f.). *Fundamentals of data visualization*. https://clauswilke.com/dataviz/
- Harrington, P. (2012). *Machine learning in action*. Manning Publications.
