# S13 - Perceptrones: perceptrón simple, ADALINE y perceptrón multicapa



## 1. Introducción

Tiempo: 20 min.

### 1.1 Presentación de la sesión

Ya sabes calcular una red; ahora hay que lograr que aprenda. El perceptrón fue el primer modelo con una regla de aprendizaje; ADALINE introdujo la minimización del error cuadrático medio; y el perceptrón multicapa, entrenado con retropropagación, resolvió problemas que los modelos de una capa no pueden. En esta sesión recorrerás esa evolución y entrenarás un perceptrón multicapa para clasificar la calidad de lotes de café.

### 1.2 Índice

1. Perceptrón y regla de aprendizaje.
2. ADALINE y MADALINE: regla LMS.
3. Perceptrón multicapa y retropropagación.

### 1.3 Propósito de aprendizaje

Al concluir la clase, estarás en condiciones de:

- **Entrenar** un perceptrón y reconocer el límite de la separabilidad lineal.
- **Implementar** la regla LMS de un ADALINE y relacionarla con el descenso por gradiente.
- **Explicar** la retropropagación como propagación de sensibilidades.
- **Entrenar** y evaluar un perceptrón multicapa con CRISP-DM para el caso de negocio.

### 1.4 Producto de sesión

El script `s13_perceptron.R` con un perceptrón (AND y XOR), un ADALINE con la regla LMS y un perceptrón multicapa con `nnet` sobre `cafe_lotes_calidad.csv`, con la tabla de confusión en datos de prueba y la fase de modelado y evaluación de CRISP-DM documentada.

### 1.5 Metodología

**Tabla 1. Metodología de la sesión**

| Actividades a Realizar en el Periodo | Orientaciones generales (Orientaciones Metodológicas) | Material de estudio recomendado |
|---|---|---|
| Revisión previa individual | Repasa la regla de la cadena y lee la sección 2 de esta guía. | Hagan et al. (2014), caps. 4, 10 y 11; Duda et al. (2000), cap. 6. |
| Clase presencial | Desarrollo de una época de perceptrón y de una iteración de retropropagación en pizarra, y taller guiado en R. | Pasos 3.1 a 3.3 de esta guía. |
| Evaluación formativa | Entrega del informe en PDF y revisión de la rúbrica 4.6. | Indicaciones de entrega (4.3), rúbrica de evaluación (4.6). |

### 1.6 Motivación de la sesión

#### 1.6.1 Caso: Clasificar lotes antes de la catación (caso ilustrativo)

La catación de cada lote de la *Cooperativa Café del Valle* (organización ficticia) es lenta y costosa. La cooperativa quiere un modelo que, a partir de mediciones de laboratorio, anticipe si un lote será *Especial*, *Comercial* o *Descarte*. Un perceptrón simple no alcanza porque las clases no se separan con una recta; un perceptrón multicapa sí puede captar la relación no lineal.

**Preguntas de análisis**

**Activación de conocimientos previos**

1. ¿Qué es la regla de la cadena y para qué sirve al derivar una composición de funciones?

**Comprensión**

1. ¿Por qué el perceptrón simple no puede resolver XOR y qué aporta una capa oculta?
2. ¿Qué relación hay entre la regla LMS y el descenso más pronunciado de la S11?

### 1.7 Ubicación en el curso

- Unidad: U3 - Pronóstico con redes neuronales.
- Producto del curso: PORTAFOLIO DE PROYECTOS DE ANÁLISIS MULTIVARIADO.
- Producto de unidad: CASO DE ESTUDIO MODELOS DE REDES NEURONALES.
- Avance del producto en esta sesión: perceptrones y perceptrón multicapa entrenados sobre el caso de negocio.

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
    class P0,P1 done;
    class P2 today;
```

## 2. Explica

Tiempo: 25 min.

### 2.1 Arquitectura de la sesión

**Figura 2. Modelos de aprendizaje de la sesión**

```mermaid
flowchart TB
    P["Perceptrón: separación lineal"] --> A["ADALINE: error cuadrático y LMS"]
    A --> M["MLP: capas ocultas"]
    M --> B["Retropropagación"]
    B --> E["Evaluación: tabla de confusión"]
```

Lectura del diagrama: cada modelo corrige una limitación del anterior: el ADALINE agrega minimización del error y el MLP agrega no linealidad; la retropropagación entrena el MLP y la tabla de confusión lo evalúa.

### 2.2 Perceptrón y regla de aprendizaje

El **perceptrón** calcula $a=\text{hardlim}(\mathbf{w}^\top\mathbf{p}+b)$ y aprende con la regla $\mathbf{w}_{nuevo}=\mathbf{w}+e\,\mathbf{p}$, $b_{nuevo}=b+e$, donde $e=t-a$ es el error respecto al objetivo $t$. Converge en un número finito de pasos si las clases son **linealmente separables**; no puede resolver, por ejemplo, el problema XOR. La **red Hamming** es otra red de clasificación: una capa de proximidad a prototipos y una capa competitiva recurrente que deja activa solo la neurona ganadora.

Entrenar un perceptrón con la función lógica AND converge en pocas épocas; con XOR nunca converge. Esa diferencia justifica pasar a redes multicapa.

### 2.3 ADALINE y MADALINE: regla LMS

**ADALINE** (*Adaptive Linear Neuron*) usa salida lineal, $a=\mathbf{w}^\top\mathbf{p}+b$, y minimiza el error cuadrático medio con la regla **LMS** (*Least Mean Squares*, de Widrow-Hoff): $\mathbf{w}_{nuevo}=\mathbf{w}+2\alpha\,e\,\mathbf{p}$, $b_{nuevo}=b+2\alpha\,e$. Es un descenso por gradiente estocástico sobre una cuadrática, por lo que aplica el límite de estabilidad de la S11. **MADALINE** combina varias unidades ADALINE en capas.

En R, un ADALINE de 2 entradas entrena en un bucle de 30 líneas y su error cuadrático baja en cada época si $\alpha$ es pequeño; si es grande, el error diverge, como en la S11.

### 2.4 Perceptrón multicapa y retropropagación

El **perceptrón multicapa** (MLP, *Multilayer Perceptron*) tiene capas ocultas con funciones no lineales y se entrena con **retropropagación** (*backpropagation*): se calcula la salida (paso hacia adelante), el error $e=t-a^M$ y las **sensibilidades** $\boldsymbol{\delta}^M=-2\dot{\mathbf{F}}^M(\mathbf{n}^M)\,\mathbf{e}$ que se propagan hacia atrás, $\boldsymbol{\delta}^m=\dot{\mathbf{F}}^m(\mathbf{n}^m)(\mathbf{W}^{m+1})^\top\boldsymbol{\delta}^{m+1}$. Los pesos se actualizan con $\mathbf{W}^m\leftarrow\mathbf{W}^m-\alpha\,\boldsymbol{\delta}^m(\mathbf{a}^{m-1})^\top$. Las capas de alimentación hacia adelante (*feedforward*) no tienen ciclos. Para evitar el sobreajuste se usan datos de validación, regularización (`decay`) o parada temprana.

`nnet::nnet(clase ~ ., data = entr, size = 5, decay = 0.01, maxit = 500)` entrena un MLP $R-5-3$ con una capa oculta. Se evalúa con la tabla de confusión sobre los lotes de prueba.

## 3. Aplica: actividad práctica guiada

Tiempo: 2h.

**Actividad:** Desarrollar el caso de negocio usando el modelo de perceptrón multicapa y el modelo ADALINE-MADALINE (Producto de la sesión en 1.4).

**Propósito de la actividad:** Comprender cómo aprenden las redes y entrenar un modelo que clasifique el caso de negocio.

**Orientaciones metodológicas:** Trabaja en parejas; una persona implementa el perceptrón y el ADALINE y la otra el MLP, y comparan el desempeño.

**Actividades para realizar:**

- **3.1** Verificar el punto de partida.
- **3.2** Implementar un ADALINE con la regla LMS.
- **3.3** Entrenar y evaluar un perceptrón multicapa.

### 3.1 Verificar el punto de partida

Implementa el perceptrón para AND y XOR:

```r
perceptron <- function(P, t, epocas = 20) {
  w <- rep(0, ncol(P)); b <- 0
  for (e in 1:epocas) for (i in seq_len(nrow(P))) {
    a <- as.numeric(sum(w * P[i, ]) + b >= 0)
    err <- t[i] - a
    w <- w + err * P[i, ]; b <- b + err
  }
  list(w = w, b = b)
}
P <- as.matrix(expand.grid(0:1, 0:1))
perceptron(P, c(0, 0, 0, 1))   # AND
perceptron(P, c(0, 1, 1, 0))   # XOR: no converge
```

**Producto del paso:** pesos finales del perceptrón para AND y evidencia de que XOR no converge.

### 3.2 Implementar un ADALINE con la regla LMS

```r
adaline <- function(P, t, alpha = 0.05, epocas = 30) {
  w <- rep(0, ncol(P)); b <- 0; ecm <- numeric(epocas)
  for (e in 1:epocas) {
    for (i in seq_len(nrow(P))) {
      a <- sum(w * P[i, ]) + b; err <- t[i] - a
      w <- w + 2 * alpha * err * P[i, ]; b <- b + 2 * alpha * err
    }
    ecm[e] <- mean((t - (P %*% w + b))^2)
  }
  list(w = w, b = b, ecm = ecm)
}
plot(adaline(P, c(0, 0, 0, 1))$ecm, type = "o")
```

Prueba $\alpha=0{,}05$ y $\alpha=0{,}8$ y explica la diferencia con la S11.

**Producto del paso:** curva de error por época para dos tasas de aprendizaje y su explicación.

**Error frecuente:** el error crece en cada época; la tasa $\alpha$ supera el límite de estabilidad.

### 3.3 Entrenar y evaluar un perceptrón multicapa

```r
library(tidyverse); library(nnet)
lotes <- read_csv("datos-ejemplo/cafe_lotes_calidad.csv") |> mutate(clase = factor(clase))
set.seed(123)
idx  <- sample(nrow(lotes), 0.7 * nrow(lotes))
esc  <- scale(lotes |> select(-lote_id, -clase))
entr <- data.frame(esc[idx, ],  clase = lotes$clase[idx])
prue <- data.frame(esc[-idx, ], clase = lotes$clase[-idx])
mlp  <- nnet(clase ~ ., data = entr, size = 5, decay = 0.01, maxit = 500, trace = FALSE)
pred <- predict(mlp, prue, type = "class")
table(real = prue$clase, predicho = pred)
mean(pred == prue$clase)
```

Documenta la fase de **modelado** y **evaluación** de CRISP-DM: parámetros probados, métrica y decisión.

**Producto del paso:** tabla de confusión, exactitud en prueba y registro de las fases de modelado y evaluación de CRISP-DM.

**Error frecuente:** el MLP clasifica todo en una sola clase; faltó estandarizar las variables de entrada.

**Evidencia de aprendizaje:** Perceptrón, ADALINE y MLP entrenados, con curvas de error, tabla de confusión y registro CRISP-DM (refleja el 1.4).

## 4. Crea: actividad autónoma

Tiempo: 3h fuera del aula.

### 4.1 Actividad

Aplica el modelo de perceptrón multicapa al caso de negocio de tu proyecto usando la metodología CRISP-DM, y explica ADALINE y MADALINE.

1. Entrena un MLP con los datos de tu caso, probando al menos tres tamaños de capa oculta.
2. Evalúa cada configuración en datos de prueba y elige una con criterio.
3. Documenta modelado y evaluación de CRISP-DM y guarda el código y los datos en GitHub.

### 4.2 Propósito

Avanzar el Caso de Estudio de redes neuronales con un modelo entrenado y evaluado

Esta actividad autónoma se desarrolla sobre el proyecto de fin de curso del equipo. El producto de la unidad se construye por acumulación de los avances de cada sesión; por eso, la evidencia de esta sesión debe incorporarse a la documentación del proyecto.

### 4.3 Indicaciones

Entrega un PDF con el siguiente nombre:

```text
S13_Equipo##_ApellidoNombre.pdf
```

Cada captura de pantalla del informe debe mostrar, sin recortar, el reloj del sistema (fecha y hora) y tu usuario o foto de perfil (Windows, RStudio o navegador) visibles en pantalla.

#### 4.3.1 Estructura del informe

**Datos del estudiante:** nombre, equipo, sesión, rol o aporte realizado, link de GitHub.

**Evidencia técnica:** capturas con una breve explicación, organizadas en los mismos bloques de la rúbrica (4.6).

**Error o hallazgo:** un error real diagnosticado.

**Reflexión técnica breve** (5 a 8 líneas):

```text
¿Cómo detectaste si tu MLP estaba sobreajustando y qué hiciste para controlarlo?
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
- Los datos de entrada se estandarizan y la partición usa semilla.
- Se prueban al menos tres configuraciones y se comparan.
- La tabla de confusión se interpreta clase por clase.
- Cada captura muestra reloj y usuario o perfil; las fechas son coherentes con los commits de GitHub.
- Incluye un error o hallazgo, la reflexión y el Anexo de feedback.

### 4.5 Preguntas de defensa

1. ¿Por qué el perceptrón simple no resuelve XOR y qué lo resuelve?
2. ¿Cómo se propaga el error hacia atrás en una red de dos capas?

### 4.6 Rúbrica de evaluación

**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso (%) | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Nivel obtenido |
|---|---:|---|---|---|---|---:|
| 1. Perceptrón y ADALINE* | 25 | La implementación del perceptrón y del ADALINE con regla LMS: completo y correcto, con código y resultados verificables en las capturas. | La implementación del perceptrón y del ADALINE con regla LMS: correcto, con una omisión o imprecisión menor. | La implementación del perceptrón y del ADALINE con regla LMS: parcial; faltan resultados o su justificación. | La implementación del perceptrón y del ADALINE con regla LMS: ausente, incorrecto o no reproducible. | |
| 2. Entrenamiento del perceptrón multicapa* | 25 | El entrenamiento del MLP con partición y semilla: completo y correcto, con código y resultados verificables en las capturas. | El entrenamiento del MLP con partición y semilla: correcto, con una omisión o imprecisión menor. | El entrenamiento del MLP con partición y semilla: parcial; faltan resultados o su justificación. | El entrenamiento del MLP con partición y semilla: ausente, incorrecto o no reproducible. | |
| 3. Evaluación con CRISP-DM* | 25 | La tabla de confusión y el registro de las fases de CRISP-DM: completo y correcto, con código y resultados verificables en las capturas. | La tabla de confusión y el registro de las fases de CRISP-DM: correcto, con una omisión o imprecisión menor. | La tabla de confusión y el registro de las fases de CRISP-DM: parcial; faltan resultados o su justificación. | La tabla de confusión y el registro de las fases de CRISP-DM: ausente, incorrecto o no reproducible. | |
| 4. Comprensión de los perceptrones y la retropropagación* | 25 | Explica con precisión y con ejemplos propios los perceptrones y la retropropagación, y responde las preguntas de defensa. | Explica correctamente los perceptrones y la retropropagación, con ejemplos genéricos. | Explica los perceptrones y la retropropagación de forma parcial o solo repite la guía. | No logra explicar los perceptrones y la retropropagación ni sustentar lo entregado. | |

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

**Resumen breve:** Del perceptrón al ADALINE y al MLP, cada modelo corrige una limitación del anterior. La retropropagación entrena redes multicapa, y la evaluación en datos de prueba decide si el modelo sirve.

**Dinámica participativa:** Cada pareja explica en 60 segundos qué haría si su red sobreajusta, y el resto vota la mejor estrategia.

**Metacognición:** ¿Qué parte de la retropropagación sigues sin poder explicar sin mirar apuntes?

**Proyección:** En la S14 usarás redes convolucionales y evaluarás con matriz de confusión y métricas de desempeño.

## Bibliografía

- Hagan, M. T., Demuth, H. B., Beale, M. H., & De Jesús, O. (2014). *Neural network design* (2.ª ed.). Hagan and Demuth.
- Duda, R. O., Hart, P. E., & Stork, D. G. (2000). *Pattern classification* (2.ª ed.). Wiley-Interscience.
- Harrington, P. (2012). *Machine learning in action*. Manning Publications.
- Russell, S., & Norvig, P. (2004). *Inteligencia artificial: Un enfoque moderno*. Pearson Educación.
