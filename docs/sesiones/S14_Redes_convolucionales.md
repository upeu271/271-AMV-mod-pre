# S14 - Redes neuronales convolucionales, matriz de confusión y métricas de desempeño


## 1. Introducción

Tiempo: 20 min.

### 1.1 Presentación de la sesión

Cuando los datos tienen estructura espacial o secuencial (imágenes, señales, curvas), un perceptrón multicapa ignora el orden de las entradas. Las redes convolucionales aprovechan esa estructura con filtros que se desplazan sobre los datos y detectan patrones locales. Además, para evaluar un clasificador no basta la exactitud: necesitas la matriz de confusión y métricas como precisión, sensibilidad y F1. Eso es lo que aprenderás hoy.

### 1.2 Índice

1. Modelo de red neuronal convolucional.
2. Matriz de confusión.
3. Métricas de desempeño.

### 1.3 Propósito de aprendizaje

Al concluir la clase, estarás en condiciones de:

- **Describir** la arquitectura de una CNN: convolución, agrupamiento, aplanado y capas densas.
- **Entrenar** una CNN unidimensional en R con `keras3` sobre curvas de secado.
- **Construir** e interpretar la matriz de confusión de un clasificador de varias clases.
- **Calcular** exactitud, precisión, sensibilidad, especificidad y F1, y elegir la métrica adecuada al negocio.

### 1.4 Producto de sesión

El script `s14_cnn.R` con una CNN 1D entrenada sobre `cafe_secado_curvas.csv` (o su alternativa con `nnet` si `keras3` no está instalado), la matriz de confusión en datos de prueba, las métricas por clase y su interpretación para el negocio.

### 1.5 Metodología

**Tabla 1. Metodología de la sesión**

| Actividades a Realizar en el Periodo | Orientaciones generales (Orientaciones Metodológicas) | Material de estudio recomendado |
|---|---|---|
| Revisión previa individual | Instala `keras3` siguiendo `portafolio/instalar_paquetes.R` (o prepara la alternativa con `nnet`) y lee la sección 2 de esta guía. | Hagan et al. (2014) para la teoría de redes; Flach (2012), cap. de evaluación de clasificadores. |
| Clase presencial | Explicación de la convolución con un ejemplo numérico, y taller guiado de entrenamiento y evaluación. | Pasos 3.1 a 3.3 de esta guía. |
| Evaluación formativa | Entrega del informe en PDF y revisión de la rúbrica 4.6. | Indicaciones de entrega (4.3), rúbrica de evaluación (4.6). |

### 1.6 Motivación de la sesión

#### 1.6.1 Caso: Detectar un secado defectuoso a tiempo (caso ilustrativo)

La *Cooperativa Café del Valle* (organización ficticia) mide la humedad del grano cada hora durante el secado. Un secado demasiado lento favorece hongos y uno excesivo quiebra el grano. Hoy un técnico revisa las curvas a ojo. Un modelo que clasifique la curva en *correcto*, *lento* o *excesivo* permitiría alertar a tiempo, pero solo es útil si detecta bien los secados lentos.

**Preguntas de análisis**

**Activación de conocimientos previos**

1. ¿Qué diferencia hay entre exactitud y sensibilidad de un clasificador?

**Comprensión**

1. ¿Por qué los pesos compartidos de una capa convolucional reducen el número de parámetros?
2. ¿Qué clase del caso guía debería tener mayor sensibilidad según el costo de equivocarse?

### 1.7 Ubicación en el curso

- Unidad: U3 - Pronóstico con redes neuronales.
- Producto del curso: PORTAFOLIO DE PROYECTOS DE ANÁLISIS MULTIVARIADO.
- Producto de unidad: CASO DE ESTUDIO MODELOS DE REDES NEURONALES.
- Avance del producto en esta sesión: red neuronal convolucional y evaluación con matriz de confusión para el caso de negocio.

**Figura 1. Roadmap del producto de la unidad**

```mermaid
flowchart TB
    P0["S11: Optimización"]
    P1["S12: Redes neuronales"]
    P2["S13: Perceptrones"]
    P3["S14: Redes convolucionales"]
    P4["S15: Examen final y sustentación"]
    P0 --> P1 --> P2 --> P3 --> P4
    classDef done fill:#e8f5e9,stroke:#2e7d32,color:#111;
    classDef today fill:#ffe08a,stroke:#9a6b00,stroke-width:2px,color:#111;
    class P0,P1,P2 done;
    class P3 today;
```

## 2. Explica

Tiempo: 25 min.

### 2.1 Arquitectura de la sesión

**Figura 2. Arquitectura de una CNN unidimensional**

```mermaid
flowchart TB
    X["Curva de 24 puntos"] --> C["Convolución 1D + ReLU"]
    C --> M["Max pooling"]
    M --> F["Aplanado"]
    F --> D["Capa densa"]
    D --> S["Softmax: 3 clases"]
    S --> MC["Matriz de confusión y métricas"]
```

Lectura del diagrama: la curva de entrada pasa por filtros convolucionales y de agrupamiento, se aplana y se clasifica con capas densas; la salida se evalúa con la matriz de confusión.

### 2.2 Modelo de red neuronal convolucional

Una **red neuronal convolucional** (CNN, *Convolutional Neural Network*) alterna capas de **convolución**, que aplican filtros (núcleos) $\mathbf{w}$ que se desplazan sobre la entrada, y capas de **agrupamiento** (*pooling*), que resumen vecindades. En una dimensión, $(\mathbf{x}*\mathbf{w})_i=\sum_{k=1}^{K}x_{i+k-1}\,w_k+b$, seguido de una función (por ejemplo ReLU). Las ventajas son los **pesos compartidos** (el mismo filtro se usa en toda la entrada) y la **conectividad local**, que reducen los parámetros. Después de las capas convolucionales se *aplana* la salida y se conectan capas densas con salida *softmax* para clasificar.

En `cafe_secado_curvas.csv` cada lote tiene 24 mediciones horarias de humedad durante el secado y una etiqueta (*correcto*, *lento*, *excesivo*). Un filtro convolucional de tamaño 3 puede detectar pendientes locales de la curva, que es justo lo que distingue un secado correcto de uno lento.

### 2.3 Matriz de confusión

La **matriz de confusión** cruza la clase real (filas) con la predicha (columnas). En un problema binario sus celdas son verdaderos positivos (VP), falsos positivos (FP), verdaderos negativos (VN) y falsos negativos (FN). En problemas de varias clases se lee clase por clase, tomando cada clase como "positiva" frente al resto. Muestra *dónde* se equivoca el modelo, algo que un solo número como la exactitud oculta.

Si el modelo confunde a menudo *lento* con *correcto*, la cooperativa tendría lotes mal secados que aparentan estar bien; ese error es más costoso que confundir *correcto* con *excesivo*. La matriz permite ponderar esos costos.

### 2.4 Métricas de desempeño

A partir de la matriz se calculan: **exactitud** $=\dfrac{VP+VN}{VP+VN+FP+FN}$; **precisión** $=\dfrac{VP}{VP+FP}$ (de lo que el modelo marca como positivo, cuánto lo es); **sensibilidad** o *recall* $=\dfrac{VP}{VP+FN}$ (de lo realmente positivo, cuánto detecta); **especificidad** $=\dfrac{VN}{VN+FP}$; y **F1** $=\dfrac{2\cdot\text{precisión}\cdot\text{sensibilidad}}{\text{precisión}+\text{sensibilidad}}$. Con clases desbalanceadas la exactitud engaña: un modelo que siempre dice "correcto" puede tener alta exactitud y ser inútil.

`caret::confusionMatrix(pred, real)` entrega exactitud, sensibilidad y especificidad por clase. Reportar las métricas por clase, y no solo la exactitud global, es parte del entregable.

## 3. Aplica: actividad práctica guiada

Tiempo: 2h.

**Actividad:** Desarrollar el caso de negocio usando el modelo de redes neuronales convolucionales y evaluarlo con matriz de confusión (Producto de la sesión en 1.4).

**Propósito de la actividad:** Entrenar una CNN y evaluar un clasificador de forma completa, más allá de la exactitud.

**Orientaciones metodológicas:** Trabaja en parejas; una persona entrena el modelo y la otra calcula e interpreta las métricas desde la matriz.

**Actividades para realizar:**

- **3.1** Verificar el punto de partida.
- **3.2** Definir y entrenar la CNN.
- **3.3** Evaluar con matriz de confusión y métricas.

### 3.1 Verificar el punto de partida

Carga las curvas y prepara las entradas:

```r
library(tidyverse); library(keras3)
cur <- read_csv("datos-ejemplo/cafe_secado_curvas.csv")
clases <- levels(factor(cur$clase))
y <- as.integer(factor(cur$clase)) - 1L
x <- as.matrix(cur |> select(starts_with("h")))
x <- (x - mean(x)) / sd(x)
set.seed(123); set_random_seed(123)
idx <- sample(nrow(x), 0.7 * nrow(x))
x_tr <- array(x[idx, ],  c(length(idx), 24, 1)); y_tr <- y[idx]
x_te <- array(x[-idx, ], c(nrow(x) - length(idx), 24, 1)); y_te <- y[-idx]
table(cur$clase)
```

**Producto del paso:** dimensiones de los tensores de entrenamiento y prueba y distribución de clases.

**Error frecuente:** `array` con dimensiones incorrectas; la CNN 1D espera (muestras, pasos, canales).

### 3.2 Definir y entrenar la CNN

```r
modelo <- keras_model_sequential(input_shape = c(24, 1)) |>
  layer_conv_1d(filters = 8, kernel_size = 3, activation = "relu") |>
  layer_max_pooling_1d(pool_size = 2) |>
  layer_flatten() |>
  layer_dense(units = 16, activation = "relu") |>
  layer_dense(units = 3, activation = "softmax")
modelo |> compile(optimizer = "adam", loss = "sparse_categorical_crossentropy", metrics = "accuracy")
hist <- modelo |> fit(x_tr, y_tr, epochs = 40, batch_size = 32, validation_split = 0.2, verbose = 0)
plot(hist)
```

Si `keras3` no está disponible, usa la alternativa con `nnet` del script y documenta la limitación.

**Producto del paso:** resumen del modelo (`summary(modelo)`) y curvas de entrenamiento y validación.

### 3.3 Evaluar con matriz de confusión y métricas

```r
prob <- modelo |> predict(x_te, verbose = 0)
pred <- factor(clases[max.col(prob)], levels = clases)
real <- factor(clases[y_te + 1],      levels = clases)
library(caret)
confusionMatrix(pred, real)
```

Calcula a mano la precisión y la sensibilidad de la clase *lento* a partir de la matriz y verifica que coinciden con `caret`. Redacta una recomendación: ¿qué clase conviene priorizar y por qué?

**Producto del paso:** matriz de confusión, métricas por clase y verificación manual de una clase.

**Error frecuente:** `confusionMatrix` falla porque los factores tienen niveles distintos; define `levels = clases` en ambos.

**Evidencia de aprendizaje:** CNN entrenada, matriz de confusión interpretada y métricas por clase verificadas (refleja el 1.4).

## 4. Crea: actividad autónoma

Tiempo: 3h fuera del aula.

### 4.1 Actividad

Aplica el modelo de redes neuronales convolucionales al caso de negocio de tu proyecto usando la metodología CRISP-DM.

1. Entrena y evalúa una CNN (o la mejor alternativa disponible) con los datos de tu caso.
2. Construye la matriz de confusión y calcula las métricas por clase.
3. Redacta las conclusiones de negocio y completa la fase de despliegue de CRISP-DM.

### 4.2 Propósito

Completar el modelo y la evaluación del Caso de Estudio de redes neuronales

Esta actividad autónoma se desarrolla sobre el proyecto de fin de curso del equipo. El producto de la unidad se construye por acumulación de los avances de cada sesión; por eso, la evidencia de esta sesión debe incorporarse a la documentación del proyecto.

### 4.3 Indicaciones

Entrega un PDF con el siguiente nombre:

```text
S14_Equipo##_ApellidoNombre.pdf
```

Cada captura de pantalla del informe debe mostrar, sin recortar, el reloj del sistema (fecha y hora) y tu usuario o foto de perfil (Windows, RStudio o navegador) visibles en pantalla.

#### 4.3.1 Estructura del informe

**Datos del estudiante:** nombre, equipo, sesión, rol o aporte realizado, link de GitHub.

**Evidencia técnica:** capturas con una breve explicación, organizadas en los mismos bloques de la rúbrica (4.6).

**Error o hallazgo:** un error real diagnosticado.

**Reflexión técnica breve** (5 a 8 líneas):

```text
¿Qué métrica elegirías como principal en tu caso y qué error de clasificación es más costoso para el negocio?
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
- La entrada de la CNN tiene las dimensiones correctas y está estandarizada.
- Se reportan métricas por clase, no solo la exactitud global.
- Se justifica la métrica principal con el costo de los errores.
- Cada captura muestra reloj y usuario o perfil; las fechas son coherentes con los commits de GitHub.
- Incluye un error o hallazgo, la reflexión y el Anexo de feedback.

### 4.5 Preguntas de defensa

1. Explica qué hace una capa convolucional y una de agrupamiento.
2. ¿Qué te dice tu matriz de confusión que la exactitud no muestra?

### 4.6 Rúbrica de evaluación

**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso (%) | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Nivel obtenido |
|---|---:|---|---|---|---|---:|
| 1. Arquitectura y entrenamiento de la CNN* | 25 | La definición y el entrenamiento de la red convolucional: completo y correcto, con código y resultados verificables en las capturas. | La definición y el entrenamiento de la red convolucional: correcto, con una omisión o imprecisión menor. | La definición y el entrenamiento de la red convolucional: parcial; faltan resultados o su justificación. | La definición y el entrenamiento de la red convolucional: ausente, incorrecto o no reproducible. | |
| 2. Matriz de confusión* | 25 | La construcción e interpretación de la matriz de confusión: completo y correcto, con código y resultados verificables en las capturas. | La construcción e interpretación de la matriz de confusión: correcto, con una omisión o imprecisión menor. | La construcción e interpretación de la matriz de confusión: parcial; faltan resultados o su justificación. | La construcción e interpretación de la matriz de confusión: ausente, incorrecto o no reproducible. | |
| 3. Métricas de desempeño* | 25 | El cálculo y la elección de métricas por clase: completo y correcto, con código y resultados verificables en las capturas. | El cálculo y la elección de métricas por clase: correcto, con una omisión o imprecisión menor. | El cálculo y la elección de métricas por clase: parcial; faltan resultados o su justificación. | El cálculo y la elección de métricas por clase: ausente, incorrecto o no reproducible. | |
| 4. Comprensión de las redes convolucionales y las métricas de desempeño* | 25 | Explica con precisión y con ejemplos propios las redes convolucionales y las métricas de desempeño, y responde las preguntas de defensa. | Explica correctamente las redes convolucionales y las métricas de desempeño, con ejemplos genéricos. | Explica las redes convolucionales y las métricas de desempeño de forma parcial o solo repite la guía. | No logra explicar las redes convolucionales y las métricas de desempeño ni sustentar lo entregado. | |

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

**Resumen breve:** Las CNN usan filtros que comparten pesos para detectar patrones locales. La evaluación seria de un clasificador requiere la matriz de confusión y métricas por clase elegidas según el costo de los errores.

**Dinámica participativa:** Cada pareja recibe una matriz de confusión ficticia y debe decidir en 2 minutos si desplegaría el modelo y por qué.

**Metacognición:** ¿Qué error de clasificación tolerarías menos en tu proyecto y cómo lo verificaste?

**Proyección:** En la S15 sustentarás el Caso de Estudio de redes neuronales y rendirás el examen final de la unidad.

## Bibliografía

- Hagan, M. T., Demuth, H. B., Beale, M. H., & De Jesús, O. (2014). *Neural network design* (2.ª ed.). Hagan and Demuth.
- Flach, P. (2012). *Machine learning: The art and science of algorithms that make sense of data*. Cambridge University Press.
- Harrington, P. (2012). *Machine learning in action*. Manning Publications.
- Wickham, H., & Grolemund, G. (2017). *R for data science: Import, tidy, transform, visualize, and model data*. O’Reilly Media.
