# S2 - Análisis descriptivo: tratamiento de datos, prueba t y correlaciones



## 1. Introducción

Tiempo: 20 min.

### 1.1 Presentación de la sesión

Ya sabes qué falta y qué se aleja del patrón en tu dataset. Ahora hay que decidir qué hacer: eliminar, imputar, transformar o conservar, y dejar esa decisión documentada. Con los datos tratados se comparan grupos (por ejemplo, productores con y sin acceso a crédito) y se miden relaciones entre variables. Esta sesión cierra la preparación del dataset que usarás en el PCA y el clustering.

### 1.2 Índice

1. Tratamiento de datos ausentes y atípicos.
2. Prueba t para muestras independientes.
3. Correlaciones bivariadas.

### 1.3 Propósito de aprendizaje

Al concluir la clase, estarás en condiciones de:

- **Aplicar** criterios de eliminación, imputación y transformación a datos ausentes y atípicos.
- **Comparar** dos grupos con la prueba t de Welch e interpretar el tamaño del efecto.
- **Calcular** e interpretar correlaciones de Pearson y Spearman con `corrplot`.
- **Producir** un dataset limpio y documentado para los modelos de la unidad.

### 1.4 Producto de sesión

El dataset limpio `cafe_productores_limpio.csv` (o el del equipo), una tabla de decisiones de limpieza, el resultado de la prueba t con tamaño del efecto y la matriz de correlaciones graficada con `corrplot`, en `s02_descriptivo.R`.

### 1.5 Metodología

**Tabla 1. Metodología de la sesión**

| Actividades a Realizar en el Periodo | Orientaciones generales (Orientaciones Metodológicas) | Material de estudio recomendado |
|---|---|---|
| Revisión previa individual | Repasa tu diagnóstico de la S1 y lee la sección 2 de esta guía. | Denis (2019), caps. de pruebas t y correlación; Wickham y Grolemund (2017), cap. 12. |
| Clase presencial | Explicación breve, taller guiado de limpieza y análisis descriptivo, y registro de decisiones. | Pasos 3.1 a 3.3 de esta guía. |
| Evaluación formativa | Entrega del informe en PDF y revisión de la rúbrica 4.6. | Indicaciones de entrega (4.3), rúbrica de evaluación (4.6). |

### 1.6 Motivación de la sesión

#### 1.6.1 Caso: ¿El crédito cambia el rendimiento? (caso ilustrativo)

En la *Cooperativa Café del Valle* (organización ficticia), la gerencia sospecha que los productores con acceso a crédito obtienen mayor rendimiento. El analista debe responder con datos, pero primero tiene que tratar los valores faltantes y corregir el rendimiento imposible. Un informe que compara medias sin limpiar la base podría atribuir al crédito una diferencia que en realidad se debe a un error de digitación.

**Preguntas de análisis**

**Activación de conocimientos previos**

1. ¿Qué significa que una diferencia sea estadísticamente significativa?

**Comprensión**

1. ¿Por qué conviene guardar el dataset limpio como un archivo nuevo y no sobrescribir el original?
2. ¿Qué información agrega el tamaño del efecto que no da el p-valor?

### 1.7 Ubicación en el curso

- Unidad: U1 - Modelos descriptivos y exploratorios.
- Producto del curso: PORTAFOLIO DE PROYECTOS DE ANÁLISIS MULTIVARIADO.
- Producto de unidad: CASO DE ESTUDIO MODELOS DESCRIPTIVOS.
- Avance del producto en esta sesión: dataset limpio y análisis descriptivo con comparación de grupos y correlaciones.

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
    class P0 done;
    class P1 today;
```

## 2. Explica

Tiempo: 25 min.

### 2.1 Arquitectura de la sesión

**Figura 2. De los datos crudos al dataset limpio y descriptivo**

```mermaid
flowchart TB
    C[("Dataset crudo")] --> T["Tratamiento de ausentes y atípicos"]
    T --> L[("Dataset limpio")]
    L --> P["Prueba t por grupo"]
    L --> K["Matriz de correlaciones"]
    P --> I["Hallazgos descriptivos"]
    K --> I
```

Lectura del diagrama: el dataset crudo nunca se modifica: el tratamiento produce un dataset limpio, y de este salen los dos análisis descriptivos que alimentan los hallazgos.

### 2.2 Tratamiento de datos ausentes y atípicos

Las opciones habituales son: **eliminación por casos completos** (*listwise*), válida solo si el porcentaje de ausentes es pequeño y MCAR; **imputación simple** por mediana o media; e **imputación basada en vecinos** (kNN) o múltiple (MICE), que conserva mejor la estructura de correlación. Los atípicos se tratan con corrección si son errores de digitación, **winsorización** (recortar a un percentil), transformación (por ejemplo, logaritmo en variables con cola a la derecha) o se conservan si son casos reales y relevantes. Toda decisión se registra y se aplica al dataset limpio, nunca al original.

En `cafe_productores.csv`, los `NA` de `humedad_grano_pct` se imputan con la mediana por ser pocos, y `costo_ha_soles` se transforma con logaritmo para reducir su asimetría. El resultado se guarda como `cafe_productores_limpio.csv` junto a una tabla de decisiones.

### 2.3 Prueba t para muestras independientes

Contrasta si las medias de una variable numérica difieren entre dos grupos independientes. Con $H_0:\mu_1=\mu_2$, el estadístico de Welch es $t=\dfrac{\bar{x}_1-\bar{x}_2}{\sqrt{s_1^2/n_1+s_2^2/n_2}}$, que no exige varianzas iguales y es la opción por defecto de `t.test()` en R. Se complementa con el tamaño del efecto, $d=\dfrac{\bar{x}_1-\bar{x}_2}{s_p}$, porque un p-valor pequeño no dice cuán grande es la diferencia. Supuestos: observaciones independientes y distribuciones aproximadamente normales (o muestras grandes).

Se compara `rendimiento_kg_ha` entre productores con y sin `acceso_credito`. Si la diferencia es significativa y el efecto es moderado, el crédito pasa a ser una variable de interés para describir a los grupos que luego formará el clustering.

### 2.4 Correlaciones bivariadas

La correlación de **Pearson**, $r=\dfrac{\sum (x_i-\bar{x})(y_i-\bar{y})}{\sqrt{\sum (x_i-\bar{x})^2\sum (y_i-\bar{y})^2}}$, mide la relación *lineal* entre dos variables y va de $-1$ a $1$. La de **Spearman** usa rangos y sirve para relaciones monótonas o datos con atípicos. Una correlación alta no implica causalidad. La matriz de correlaciones es además el insumo directo del análisis de componentes principales.

La matriz de `cafe_productores_limpio.csv` mostrará, por ejemplo, correlación positiva entre `altitud_msnm` y `puntaje_taza`, y entre `fertilizante_kg_ha` y `rendimiento_kg_ha`. Esos bloques de variables correlacionadas anticipan los componentes que aparecerán en la S3.

## 3. Aplica: actividad práctica guiada

Tiempo: 2h.

**Actividad:** Desarrollar un taller de análisis descriptivo de datos con tratamiento de ausentes y atípicos, prueba t y correlaciones, y definir los requerimientos para el análisis (Producto de la sesión en 1.4).

**Propósito de la actividad:** Obtener un dataset confiable y describir diferencias y relaciones antes de construir los modelos.

**Orientaciones metodológicas:** Trabaja por parejas en RStudio y registra cada decisión de limpieza en una tabla (variable, problema, decisión, justificación).

**Actividades para realizar:**

- **3.1** Verificar el punto de partida.
- **3.2** Tratar los datos y guardar el dataset limpio.
- **3.3** Comparar grupos y medir correlaciones.

### 3.1 Verificar el punto de partida

Recupera el diagnóstico de la S1 y confirma qué variables tienen ausentes y atípicos:

```r
library(tidyverse); library(naniar)
productores <- read_csv("datos-ejemplo/cafe_productores.csv")
miss_var_summary(productores) |> filter(n_miss > 0)
```

**Producto del paso:** lista de variables a tratar con el número de casos afectados.

### 3.2 Tratar los datos y guardar el dataset limpio

Aplica las decisiones y guarda un archivo nuevo:

```r
limpio <- productores |>
  mutate(
    humedad_grano_pct = replace_na(humedad_grano_pct, median(humedad_grano_pct, na.rm = TRUE)),
    puntaje_taza      = replace_na(puntaje_taza, median(puntaje_taza, na.rm = TRUE)),
    rendimiento_kg_ha = ifelse(rendimiento_kg_ha > 5000, NA, rendimiento_kg_ha),
    log_costo         = log(costo_ha_soles)
  ) |>
  drop_na()
write_csv(limpio, "datos-ejemplo/cafe_productores_limpio.csv")
```

El umbral de 5000 kg/ha es una decisión del caso guía; en tu dataset justifícalo con conocimiento del negocio.

**Producto del paso:** `cafe_productores_limpio.csv` y tabla de decisiones de limpieza.

**Error frecuente:** `drop_na()` deja muy pocas filas; hay una variable con demasiados ausentes que debe imputarse o excluirse en lugar de eliminar filas.

### 3.3 Comparar grupos y medir correlaciones

Prueba t con tamaño del efecto y matriz de correlaciones:

```r
limpio <- limpio |> mutate(acceso_credito = factor(acceso_credito, labels = c("Sin crédito", "Con crédito")))
t.test(rendimiento_kg_ha ~ acceso_credito, data = limpio)

library(effectsize); cohens_d(rendimiento_kg_ha ~ acceso_credito, data = limpio)

library(corrplot)
num <- limpio |> select(where(is.numeric), -id, -acceso_credito, -costo_ha_soles)
corrplot(cor(num), method = "color", type = "upper", addCoef.col = "black", number.cex = .6)
cor.test(limpio$altitud_msnm, limpio$puntaje_taza, method = "spearman")
```

Interpreta el signo, la magnitud y la significancia, y recuerda que correlación no es causalidad.

**Producto del paso:** tabla con estadístico t, p-valor, intervalo de confianza y d de Cohen, y gráfico de la matriz de correlaciones.

**Evidencia de aprendizaje:** Dataset limpio, tabla de decisiones, resultado de la prueba t con tamaño del efecto y matriz de correlaciones interpretada (refleja el 1.4).

## 4. Crea: actividad autónoma

Tiempo: 3h fuera del aula.

### 4.1 Actividad

Aplica el análisis exploratorio y descriptivo al caso de negocio de tu equipo e identifica patrones o grupos usando software estadístico.

1. Trata los ausentes y atípicos de tu dataset y guarda la versión limpia con su tabla de decisiones.
2. Elige una variable de agrupación del caso, compara los grupos con la prueba t y reporta el tamaño del efecto.
3. Grafica e interpreta la matriz de correlaciones e identifica bloques de variables relacionadas.

### 4.2 Propósito

Dejar listo el dataset del Caso de Estudio y anticipar los patrones que el PCA y el clustering deberán confirmar

Esta actividad autónoma se desarrolla sobre el proyecto de fin de curso del equipo. El producto de la unidad se construye por acumulación de los avances de cada sesión; por eso, la evidencia de esta sesión debe incorporarse a la documentación del proyecto.

### 4.3 Indicaciones

Entrega un PDF con el siguiente nombre:

```text
S02_Equipo##_ApellidoNombre.pdf
```

Cada captura de pantalla del informe debe mostrar, sin recortar, el reloj del sistema (fecha y hora) y tu usuario o foto de perfil (Windows, RStudio o navegador) visibles en pantalla.

#### 4.3.1 Estructura del informe

**Datos del estudiante:** nombre, equipo, sesión, rol o aporte realizado, link de GitHub.

**Evidencia técnica:** capturas con una breve explicación, organizadas en los mismos bloques de la rúbrica (4.6).

**Error o hallazgo:** un error real diagnosticado.

**Reflexión técnica breve** (5 a 8 líneas):

```text
¿Qué decisión de limpieza cambió más tus resultados descriptivos y cómo lo comprobaste?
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
- El dataset limpio se guarda como archivo nuevo y el original no se modifica.
- Cada decisión de limpieza tiene su justificación escrita.
- La prueba t informa estadístico, p-valor, intervalo de confianza y tamaño del efecto.
- Cada captura muestra reloj y usuario o perfil; las fechas son coherentes con los commits de GitHub.
- Incluye un error o hallazgo, la reflexión y el Anexo de feedback.

### 4.5 Preguntas de defensa

1. ¿Por qué usaste imputación (o eliminación) en cada variable y qué sesgo podría introducir?
2. ¿Qué correlación de tu matriz te sorprendió y qué explicación de negocio tiene?

### 4.6 Rúbrica de evaluación

**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso (%) | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Nivel obtenido |
|---|---:|---|---|---|---|---:|
| 1. Tratamiento y documentación de datos* | 25 | El dataset limpio y la tabla de decisiones: completo y correcto, con código y resultados verificables en las capturas. | El dataset limpio y la tabla de decisiones: correcto, con una omisión o imprecisión menor. | El dataset limpio y la tabla de decisiones: parcial; faltan resultados o su justificación. | El dataset limpio y la tabla de decisiones: ausente, incorrecto o no reproducible. | |
| 2. Prueba t con tamaño del efecto* | 25 | La prueba t de Welch y su tamaño del efecto: completo y correcto, con código y resultados verificables en las capturas. | La prueba t de Welch y su tamaño del efecto: correcto, con una omisión o imprecisión menor. | La prueba t de Welch y su tamaño del efecto: parcial; faltan resultados o su justificación. | La prueba t de Welch y su tamaño del efecto: ausente, incorrecto o no reproducible. | |
| 3. Correlaciones bivariadas* | 25 | La matriz de correlaciones interpretada: completo y correcto, con código y resultados verificables en las capturas. | La matriz de correlaciones interpretada: correcto, con una omisión o imprecisión menor. | La matriz de correlaciones interpretada: parcial; faltan resultados o su justificación. | La matriz de correlaciones interpretada: ausente, incorrecto o no reproducible. | |
| 4. Comprensión de el tratamiento de datos, la prueba t y la correlación* | 25 | Explica con precisión y con ejemplos propios el tratamiento de datos, la prueba t y la correlación, y responde las preguntas de defensa. | Explica correctamente el tratamiento de datos, la prueba t y la correlación, con ejemplos genéricos. | Explica el tratamiento de datos, la prueba t y la correlación de forma parcial o solo repite la guía. | No logra explicar el tratamiento de datos, la prueba t y la correlación ni sustentar lo entregado. | |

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

**Resumen breve:** Un análisis descriptivo confiable exige datos tratados con decisiones documentadas. Aplicaste imputación y transformación, comparaste grupos con la prueba t de Welch y mediste relaciones con correlaciones.

**Dinámica participativa:** Cada pareja lee en voz alta una de sus decisiones de limpieza y el resto vota si la aceptaría o pediría otra justificación.

**Metacognición:** ¿Qué decisión tomaste hoy sin estar completamente seguro y qué información la haría más sólida?

**Proyección:** En la S3 usarás la matriz de correlaciones para reducir dimensiones con el análisis de componentes principales y el análisis factorial.

## Bibliografía

- Denis, D. J. (2019). *SPSS data analysis for univariate, bivariate, and multivariate statistics*. John Wiley & Sons.
- Hair, J. F., Jr., Black, W. C., Babin, B. J., & Anderson, R. E. (2010). *Multivariate data analysis* (7.ª ed.). Pearson Prentice Hall.
- Wickham, H., & Grolemund, G. (2017). *R for data science: Import, tidy, transform, visualize, and model data*. O’Reilly Media.
- Wilke, C. O. (s. f.). *Fundamentals of data visualization*. https://clauswilke.com/dataviz/
