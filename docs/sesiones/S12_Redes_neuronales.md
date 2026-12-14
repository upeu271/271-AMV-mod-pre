# S12 - Redes neuronales: neurona artificial, funciones de transferencia y arquitecturas



## 1. Introducción

Tiempo: 20 min.

### 1.1 Presentación de la sesión

Una red neuronal artificial es una composición de operaciones simples: multiplicar entradas por pesos, sumar un sesgo y aplicar una función. La potencia sale de repetir esa unidad muchas veces en capas. En esta sesión entenderás el cálculo de una neurona, las funciones de transferencia que le dan no linealidad y cómo se organizan las arquitecturas de una y varias capas, para poder definir la topología de tu caso.

### 1.2 Índice

1. Modelo de neurona artificial.
2. Funciones de transferencia.
3. Arquitecturas de red: una capa y varias capas.

### 1.3 Propósito de aprendizaje

Al concluir la clase, estarás en condiciones de:

- **Calcular** la salida de una neurona y de una capa con notación matricial.
- **Comparar** funciones de transferencia y elegir la adecuada según la variable objetivo.
- **Describir** arquitecturas de una y varias capas y contar sus parámetros.
- **Definir** la topología de la red del caso aplicando la metodología CRISP-DM.

### 1.4 Producto de sesión

El script `s12_neurona.R` con una neurona y una red $2-3-1$ calculadas a mano con matrices, el gráfico de las funciones de transferencia, la tabla de parámetros por capa y la definición de la topología de la red del equipo con las fases iniciales de CRISP-DM.

### 1.5 Metodología

**Tabla 1. Metodología de la sesión**

| Actividades a Realizar en el Periodo | Orientaciones generales (Orientaciones Metodológicas) | Material de estudio recomendado |
|---|---|---|
| Revisión previa individual | Repasa producto matriz-vector y lee la sección 2 de esta guía. | Hagan et al. (2014), caps. 2 y 3; Russell y Norvig (2004), cap. de redes neuronales. |
| Clase presencial | Cálculo en pizarra de una neurona y una red pequeña, y taller guiado en R con matrices. | Pasos 3.1 a 3.3 de esta guía. |
| Evaluación formativa | Entrega del informe en PDF y revisión de la rúbrica 4.6. | Indicaciones de entrega (4.3), rúbrica de evaluación (4.6). |

### 1.6 Motivación de la sesión

#### 1.6.1 Caso: Elegir la función de salida correcta (caso ilustrativo)

En la *Cooperativa Café del Valle* (organización ficticia), un practicante entrena una red para predecir la humedad del grano (un número entre 8 % y 16 %) usando una sigmoide en la salida. La red nunca predice por encima de 1. Corregirlo exige entender qué hace cada función de transferencia y qué rango produce.

**Preguntas de análisis**

**Activación de conocimientos previos**

1. ¿Qué es una función no lineal y por qué la composición de funciones lineales sigue siendo lineal?

**Comprensión**

1. ¿Qué rango de salida tiene cada función de transferencia y cómo condiciona su uso?
2. ¿Cuántos parámetros tiene una red $12-5-3$ y qué riesgo implica tener muchos con pocos datos?

### 1.7 Ubicación en el curso

- Unidad: U3 - Pronóstico con redes neuronales.
- Producto del curso: PORTAFOLIO DE PROYECTOS DE ANÁLISIS MULTIVARIADO.
- Producto de unidad: CASO DE ESTUDIO MODELOS DE REDES NEURONALES.
- Avance del producto en esta sesión: modelo de neurona, funciones de transferencia y topología de la red del caso.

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
    class P0 done;
    class P1 today;
```

## 2. Explica

Tiempo: 25 min.

### 2.1 Arquitectura de la sesión

**Figura 2. De la neurona a la red multicapa**

```mermaid
flowchart TB
    P["Entradas p"] --> N["Neurona: n = w·p + b"]
    N --> T["Función de transferencia f"]
    T --> C1["Capa oculta"]
    C1 --> C2["Capa de salida"]
    C2 --> Y["Predicción"]
```

Lectura del diagrama: cada neurona calcula una combinación lineal y aplica una función; una capa agrupa varias neuronas y una red encadena capas hasta producir la predicción.

### 2.2 Modelo de neurona artificial

Una neurona recibe un vector de entradas $\mathbf{p}$ (de dimensión $R$), calcula la **entrada neta** $n=\mathbf{w}^\top\mathbf{p}+b$ con pesos $\mathbf{w}$ y sesgo $b$, y produce la salida $a=f(n)$, donde $f$ es la **función de transferencia**. Una neurona con entradas múltiples es simplemente un producto punto más un sesgo, seguido de $f$.

Una neurona con entradas $\mathbf{p}=(0{,}8;\,0{,}3)$, pesos $\mathbf{w}=(1{,}2;\,-0{,}5)$ y $b=0{,}1$ tiene $n=1{,}2(0{,}8)-0{,}5(0{,}3)+0{,}1=0{,}91$. Con $f=\text{logsig}$, $a=1/(1+e^{-0{,}91})\approx 0{,}71$.

### 2.3 Funciones de transferencia

Las más usadas son: **límite duro** (`hardlim`), $a=1$ si $n\ge0$ y $0$ en otro caso, para clasificación binaria; **lineal** (`purelin`), $a=n$, para regresión en la capa de salida; **sigmoide logística** (`logsig`), $a=1/(1+e^{-n})$, con salida en $(0,1)$; **tangente hiperbólica** (`tansig`), $a=(e^{n}-e^{-n})/(e^{n}+e^{-n})$, con salida en $(-1,1)$; y **ReLU**, $a=\max(0,n)$, habitual en redes profundas. Sin funciones no lineales, una red de varias capas equivaldría a una sola transformación lineal.

En un problema de clasificación de lotes en tres clases, la capa de salida suele usar *softmax*; en un problema de pronóstico de una cantidad, `purelin`. Elegir la función de salida según el tipo de variable objetivo es una decisión de diseño que se justifica por escrito.

### 2.4 Arquitecturas de red: una capa y varias capas

Una **capa** de $S$ neuronas se calcula en forma matricial como $\mathbf{a}=f(\mathbf{W}\mathbf{p}+\mathbf{b})$, con $\mathbf{W}$ de dimensión $S\times R$. En una **red multicapa**, la salida de una capa es la entrada de la siguiente: $\mathbf{a}^{1}=f^{1}(\mathbf{W}^{1}\mathbf{p}+\mathbf{b}^{1})$, $\mathbf{a}^{2}=f^{2}(\mathbf{W}^{2}\mathbf{a}^{1}+\mathbf{b}^{2})$. La notación $R-S^1-S^2$ resume la topología (entradas, neuronas en la capa oculta y neuronas en la capa de salida). El número de parámetros de una capa es $S(R+1)$.

Una red $12-5-3$ para clasificar lotes tiene $5(12+1)+3(5+1)=83$ parámetros. Con 600 lotes disponibles, 83 parámetros ya es una cifra a vigilar por riesgo de sobreajuste.

## 3. Aplica: actividad práctica guiada

Tiempo: 2h.

**Actividad:** Desarrollar el caso de negocio con el modelo de perceptrón multicapa, definiendo la topología con la metodología CRISP-DM (Producto de la sesión en 1.4).

**Propósito de la actividad:** Comprender el cálculo hacia adelante de una red y definir la topología de la red del caso.

**Orientaciones metodológicas:** Trabaja en parejas; una persona calcula con papel y la otra con R, y comparan los resultados.

**Actividades para realizar:**

- **3.1** Verificar el punto de partida.
- **3.2** Calcular una red 2-3-1 con matrices y comparar funciones.
- **3.3** Definir la topología del caso con CRISP-DM.

### 3.1 Verificar el punto de partida

Calcula una neurona a mano y en R:

```r
p <- c(0.8, 0.3); w <- c(1.2, -0.5); b <- 0.1
n <- sum(w * p) + b
logsig <- function(n) 1 / (1 + exp(-n))
c(n = n, a = logsig(n))
```

**Producto del paso:** cálculo de $n$ y $a$ con la función logsig, coincidente con el cálculo a mano.

### 3.2 Calcular una red 2-3-1 con matrices y comparar funciones

```r
W1 <- matrix(c(0.5, -0.4, 0.3, 0.8, -0.6, 0.2), nrow = 3, byrow = TRUE); b1 <- c(0.1, -0.1, 0.05)
W2 <- matrix(c(0.7, -0.5, 0.9), nrow = 1);                              b2 <- 0.2
tansig <- function(n) tanh(n)
a1 <- tansig(W1 %*% p + b1)
a2 <- W2 %*% a1 + b2          # salida lineal (purelin)
a2

n <- seq(-5, 5, .1)
matplot(n, cbind(logsig(n), tanh(n), pmax(0, n)), type = "l", lty = 1)
legend("topleft", c("logsig", "tansig", "ReLU"), col = 1:3, lty = 1)
```

**Producto del paso:** salida de la red 2-3-1 y gráfico de tres funciones de transferencia.

**Error frecuente:** `non-conformable arguments` al multiplicar; las dimensiones de $\mathbf{W}$ y $\mathbf{p}$ no coinciden ($S\times R$ por $R\times1$).

### 3.3 Definir la topología del caso con CRISP-DM

Completa la tabla de las dos primeras fases de **CRISP-DM** (*Cross-Industry Standard Process for Data Mining*) para el caso de tu equipo: *comprensión del negocio* (objetivo y métrica de éxito) y *comprensión de los datos* (variables, calidad, tamaño). Con eso fija la topología $R-S^1-S^2$, la función de transferencia de cada capa y el número de parámetros.

**Producto del paso:** tabla de CRISP-DM (negocio y datos) y ficha de topología con función de transferencia y conteo de parámetros por capa.

**Evidencia de aprendizaje:** Cálculos de neurona y red, gráfico de funciones y ficha de topología del caso con CRISP-DM (refleja el 1.4).

## 4. Crea: actividad autónoma

Tiempo: 3h fuera del aula.

### 4.1 Actividad

Aplica el modelo de perceptrón multicapa al caso de negocio de tu proyecto usando la metodología CRISP-DM.

1. Documenta las fases de comprensión del negocio y de los datos de tu caso.
2. Define la topología y las funciones de transferencia justificando cada decisión.
3. Prepara el dataset de entrenamiento y prueba con una semilla fija.

### 4.2 Propósito

Dejar listo el diseño de la red y la partición de datos del Caso de Estudio de redes neuronales

Esta actividad autónoma se desarrolla sobre el proyecto de fin de curso del equipo. El producto de la unidad se construye por acumulación de los avances de cada sesión; por eso, la evidencia de esta sesión debe incorporarse a la documentación del proyecto.

### 4.3 Indicaciones

Entrega un PDF con el siguiente nombre:

```text
S12_Equipo##_ApellidoNombre.pdf
```

Cada captura de pantalla del informe debe mostrar, sin recortar, el reloj del sistema (fecha y hora) y tu usuario o foto de perfil (Windows, RStudio o navegador) visibles en pantalla.

#### 4.3.1 Estructura del informe

**Datos del estudiante:** nombre, equipo, sesión, rol o aporte realizado, link de GitHub.

**Evidencia técnica:** capturas con una breve explicación, organizadas en los mismos bloques de la rúbrica (4.6).

**Error o hallazgo:** un error real diagnosticado.

**Reflexión técnica breve** (5 a 8 líneas):

```text
¿Qué evidencia de tus datos justifica el número de neuronas ocultas que elegiste?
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
- La topología se expresa en notación $R-S^1-S^2$ con conteo de parámetros.
- La función de salida es coherente con el tipo de variable objetivo.
- La partición entrenamiento y prueba se declara con semilla.
- Cada captura muestra reloj y usuario o perfil; las fechas son coherentes con los commits de GitHub.
- Incluye un error o hallazgo, la reflexión y el Anexo de feedback.

### 4.5 Preguntas de defensa

1. ¿Por qué la función de salida de tu red es la que elegiste?
2. ¿Qué pasaría si usaras funciones lineales en todas las capas?

### 4.6 Rúbrica de evaluación

**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso (%) | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Nivel obtenido |
|---|---:|---|---|---|---|---:|
| 1. Cálculo de neurona y red* | 25 | El cálculo de la neurona y de la red con matrices: completo y correcto, con código y resultados verificables en las capturas. | El cálculo de la neurona y de la red con matrices: correcto, con una omisión o imprecisión menor. | El cálculo de la neurona y de la red con matrices: parcial; faltan resultados o su justificación. | El cálculo de la neurona y de la red con matrices: ausente, incorrecto o no reproducible. | |
| 2. Funciones de transferencia* | 25 | La comparación y elección de funciones de transferencia: completo y correcto, con código y resultados verificables en las capturas. | La comparación y elección de funciones de transferencia: correcto, con una omisión o imprecisión menor. | La comparación y elección de funciones de transferencia: parcial; faltan resultados o su justificación. | La comparación y elección de funciones de transferencia: ausente, incorrecto o no reproducible. | |
| 3. Topología con CRISP-DM* | 25 | La definición de la topología con CRISP-DM: completo y correcto, con código y resultados verificables en las capturas. | La definición de la topología con CRISP-DM: correcto, con una omisión o imprecisión menor. | La definición de la topología con CRISP-DM: parcial; faltan resultados o su justificación. | La definición de la topología con CRISP-DM: ausente, incorrecto o no reproducible. | |
| 4. Comprensión de la neurona artificial y las arquitecturas de red* | 25 | Explica con precisión y con ejemplos propios la neurona artificial y las arquitecturas de red, y responde las preguntas de defensa. | Explica correctamente la neurona artificial y las arquitecturas de red, con ejemplos genéricos. | Explica la neurona artificial y las arquitecturas de red de forma parcial o solo repite la guía. | No logra explicar la neurona artificial y las arquitecturas de red ni sustentar lo entregado. | |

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

**Resumen breve:** Una neurona es un producto punto, un sesgo y una función de transferencia; una red encadena capas con notación matricial. Definir la topología es una decisión de diseño que se justifica con el negocio y los datos.

**Dinámica participativa:** Cada pareja dibuja su topología en la pizarra y el resto calcula cuántos parámetros tiene.

**Metacognición:** ¿Qué decisión de diseño de tu red te genera más dudas y qué experimento la resolvería?

**Proyección:** En la S13 entrenarás perceptrones, ADALINE y un perceptrón multicapa con retropropagación.

## Bibliografía

- Hagan, M. T., Demuth, H. B., Beale, M. H., & De Jesús, O. (2014). *Neural network design* (2.ª ed.). Hagan and Demuth.
- Russell, S., & Norvig, P. (2004). *Inteligencia artificial: Un enfoque moderno*. Pearson Educación.
- Flach, P. (2012). *Machine learning: The art and science of algorithms that make sense of data*. Cambridge University Press.
- Crovetto, C. (2005). *Inteligencia artificial e introducción a la robótica*. Megabyte.
