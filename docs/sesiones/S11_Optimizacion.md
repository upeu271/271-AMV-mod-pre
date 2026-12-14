# S11 - Optimización: puntos óptimos y algoritmos de descenso



## 1. Introducción

Tiempo: 20 min.

### 1.1 Presentación de la sesión

Entrenar una red neuronal es, en el fondo, resolver un problema de optimización: encontrar los pesos que hacen mínimo el error. Antes de usar redes conviene entender cómo se localiza el mínimo de una función, qué condiciones lo caracterizan y por qué algunos algoritmos convergen en pocos pasos y otros oscilan o divergen. Esta sesión desarrolla la teoría y la implementa en R sobre una función de dos variables.

### 1.2 Índice

1. Puntos óptimos y condiciones de optimalidad.
2. Descenso más pronunciado.
3. Método de Newton y gradiente conjugado.

### 1.3 Propósito de aprendizaje

Al concluir la clase, estarás en condiciones de:

- **Aplicar** las condiciones de optimalidad (gradiente y hessiano) para identificar mínimos.
- **Implementar** el descenso más pronunciado, el método de Newton y el gradiente conjugado en R.
- **Analizar** el efecto de la tasa de aprendizaje y de la condición del hessiano en la convergencia.
- **Definir** objetivos y requerimientos de optimización para un caso de redes neuronales.

### 1.4 Producto de sesión

El script `s11_optimizacion.R` con tres algoritmos de optimización implementados y comparados sobre $F(\mathbf{x})=x_1^2+25x_2^2$, el gráfico de trayectorias sobre las curvas de nivel y una tabla de iteraciones hasta converger, más los objetivos y requerimientos del caso de redes neuronales del equipo.

### 1.5 Metodología

**Tabla 1. Metodología de la sesión**

| Actividades a Realizar en el Periodo | Orientaciones generales (Orientaciones Metodológicas) | Material de estudio recomendado |
|---|---|---|
| Revisión previa individual | Repasa derivadas parciales, gradiente y valores propios, y lee la sección 2 de esta guía. | Hagan et al. (2014), caps. 8 y 9 (optimización de desempeño). |
| Clase presencial | Desarrollo en pizarra de las condiciones de optimalidad y de una iteración de cada algoritmo, y taller guiado en R. | Pasos 3.1 a 3.3 de esta guía. |
| Evaluación formativa | Entrega del informe en PDF y revisión de la rúbrica 4.6. | Indicaciones de entrega (4.3), rúbrica de evaluación (4.6). |

### 1.6 Motivación de la sesión

#### 1.6.1 Caso: Por qué el entrenamiento a veces no converge (caso ilustrativo)

El analista de la *Cooperativa Café del Valle* (organización ficticia) entrena un modelo para clasificar la calidad de los lotes. Con una tasa de aprendizaje el error baja; con otra, un poco mayor, el error explota hacia infinito. Nadie en el equipo sabe por qué. La explicación está en la curvatura de la función de error y en el límite $2/\lambda_{\max}$ que aprenderás hoy.

**Preguntas de análisis**

**Activación de conocimientos previos**

1. ¿Qué indica el signo de la segunda derivada de una función en un punto crítico?

**Comprensión**

1. ¿Qué ocurre con el descenso más pronunciado si la tasa de aprendizaje supera $2/\lambda_{\max}$?
2. ¿Por qué Newton converge en un paso en una cuadrática y, aun así, no se usa siempre?

### 1.7 Ubicación en el curso

- Unidad: U3 - Pronóstico con redes neuronales.
- Producto del curso: PORTAFOLIO DE PROYECTOS DE ANÁLISIS MULTIVARIADO.
- Producto de unidad: CASO DE ESTUDIO MODELOS DE REDES NEURONALES.
- Avance del producto en esta sesión: fundamentos de optimización y requerimientos del caso de redes neuronales.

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
    class P0 today;
```

## 2. Explica

Tiempo: 25 min.

### 2.1 Arquitectura de la sesión

**Figura 2. Algoritmos de optimización comparados**

```mermaid
flowchart TB
    F["Índice de desempeño F(x)"] --> G["Gradiente y hessiano"]
    G --> SD["Descenso más pronunciado"]
    G --> NW["Newton"]
    G --> CG["Gradiente conjugado"]
    SD --> C["Comparación de trayectorias"]
    NW --> C
    CG --> C
```

Lectura del diagrama: el índice de desempeño define el gradiente y el hessiano; de ellos parten tres algoritmos cuya trayectoria y número de iteraciones se comparan.

### 2.2 Puntos óptimos y condiciones de optimalidad

Se busca el punto $\mathbf{x}^*$ que minimiza un **índice de desempeño** $F(\mathbf{x})$. Una condición necesaria es que el **gradiente** sea cero, $\nabla F(\mathbf{x}^*)=\mathbf{0}$. Una condición suficiente de **mínimo fuerte** es que, además, la **matriz hessiana** $\mathbf{H}=\nabla^2F(\mathbf{x}^*)$ sea definida positiva (todos sus valores propios son positivos). Para una función cuadrática $F(\mathbf{x})=\tfrac12\mathbf{x}^\top\mathbf{A}\mathbf{x}+\mathbf{d}^\top\mathbf{x}+c$, el gradiente es $\mathbf{A}\mathbf{x}+\mathbf{d}$ y el hessiano es $\mathbf{A}$.

Con $F(\mathbf{x})=x_1^2+25x_2^2$, el gradiente es $(2x_1,\,50x_2)$ y el hessiano es $\mathrm{diag}(2,50)$, con valores propios 2 y 50, ambos positivos. El mínimo único está en el origen, y la gran diferencia entre 2 y 50 anticipa que el problema es difícil para algunos algoritmos.

### 2.3 Descenso más pronunciado

El **descenso más pronunciado** (*steepest descent*) actualiza $\mathbf{x}_{k+1}=\mathbf{x}_k-\alpha\,\mathbf{g}_k$, con $\mathbf{g}_k=\nabla F(\mathbf{x}_k)$ y $\alpha$ la **tasa de aprendizaje**. En una función cuadrática converge solo si $\alpha<2/\lambda_{\max}$, donde $\lambda_{\max}$ es el mayor valor propio del hessiano; si $\alpha$ es mayor, el algoritmo diverge. Si los valores propios son muy distintos, el avance zigzaguea. La tasa óptima puede obtenerse por **búsqueda lineal**, minimizando $F$ a lo largo de la dirección de descenso.

Para $F=x_1^2+25x_2^2$, $\lambda_{\max}=50$, así que $\alpha<0{,}04$. Con $\alpha=0{,}035$ el algoritmo converge oscilando en $x_2$; con $\alpha=0{,}05$ diverge. Probarlo con ambos valores es la mejor forma de ver el criterio en acción.

### 2.4 Método de Newton y gradiente conjugado

El **método de Newton** usa la curvatura: $\mathbf{x}_{k+1}=\mathbf{x}_k-\mathbf{H}_k^{-1}\mathbf{g}_k$. En una función cuadrática llega al mínimo en **un solo paso**, pero requiere calcular e invertir el hessiano, lo que es costoso en redes grandes. El **gradiente conjugado** evita el hessiano: elige direcciones $\mathbf{p}_k$ conjugadas, con $\mathbf{p}_0=-\mathbf{g}_0$ y $\mathbf{p}_k=-\mathbf{g}_k+\beta_k\mathbf{p}_{k-1}$, donde en la variante de Fletcher-Reeves $\beta_k=\dfrac{\mathbf{g}_k^\top\mathbf{g}_k}{\mathbf{g}_{k-1}^\top\mathbf{g}_{k-1}}$. En una cuadrática de $n$ variables, con búsqueda lineal exacta, converge en a lo sumo $n$ pasos.

En `s11_optimizacion.R` se implementan los tres algoritmos y se comparan con `optim(method = "CG")` y `optim(method = "BFGS")`. Newton llega en 1 iteración; el gradiente conjugado en 2 (por ser $n=2$); el descenso más pronunciado necesita decenas.

## 3. Aplica: actividad práctica guiada

Tiempo: 2h.

**Actividad:** Analizar los modelos de redes neuronales y sus aplicaciones a los diversos casos de negocio para definir requerimientos y objetivos, implementando los algoritmos de optimización (Producto de la sesión en 1.4).

**Propósito de la actividad:** Entender por qué y cómo convergen los algoritmos que luego entrenan redes neuronales, y traducirlo a requerimientos del caso.

**Orientaciones metodológicas:** Trabaja en parejas; una persona implementa el descenso más pronunciado y la otra Newton, y luego intercambian para el gradiente conjugado.

**Actividades para realizar:**

- **3.1** Verificar el punto de partida.
- **3.2** Implementar descenso más pronunciado y Newton.
- **3.3** Gradiente conjugado, comparación y requerimientos.

### 3.1 Verificar el punto de partida

Define la función, su gradiente y su hessiano, y comprueba la optimalidad en el origen:

```r
f  <- function(x) x[1]^2 + 25 * x[2]^2
gr <- function(x) c(2 * x[1], 50 * x[2])
H  <- diag(c(2, 50))
eigen(H)$values        # ambos positivos: mínimo fuerte
gr(c(0, 0))            # gradiente cero
```

**Producto del paso:** verificación de gradiente cero y hessiano definido positivo.

### 3.2 Implementar descenso más pronunciado y Newton

```r
descenso <- function(x0, alpha, n = 60) {
  tray <- matrix(x0, 1)
  for (k in 1:n) { x <- tray[k, ] - alpha * gr(tray[k, ]); tray <- rbind(tray, x) }
  tray
}
newton <- function(x0, n = 3) {
  tray <- matrix(x0, 1)
  for (k in 1:n) { x <- tray[k, ] - solve(H, gr(tray[k, ])); tray <- rbind(tray, x) }
  tray
}
x0 <- c(0.5, 0.5)
t1 <- descenso(x0, 0.035); t2 <- descenso(x0, 0.05); t3 <- newton(x0)
```

Observa que `t2` (con $\alpha=0{,}05>2/50$) diverge y que `t3` llega al origen en una iteración.

**Producto del paso:** trayectorias de tres corridas y explicación del límite $2/\lambda_{\max}$.

**Error frecuente:** la trayectoria produce `Inf` o `NaN`; la tasa de aprendizaje supera el límite de estabilidad.

### 3.3 Gradiente conjugado, comparación y requerimientos

Implementa el gradiente conjugado (Fletcher-Reeves, con búsqueda lineal exacta para una cuadrática), compara con los optimizadores de R y grafica las trayectorias:

```r
conjugado <- function(x0, n = 2) {
  x <- x0; g <- gr(x); p <- -g; tray <- matrix(x, 1)
  for (k in 1:n) {
    alpha <- -sum(g * p) / drop(t(p) %*% H %*% p)
    x <- x + alpha * p; g_nuevo <- gr(x)
    beta <- sum(g_nuevo^2) / sum(g^2)
    p <- -g_nuevo + beta * p; g <- g_nuevo
    tray <- rbind(tray, x)
  }
  tray
}
conjugado(x0)

optim(x0, f, gr, method = "CG")$counts
optim(x0, f, gr, method = "BFGS")$counts

contour(seq(-1, 1, .02), seq(-1, 1, .02),
        outer(seq(-1, 1, .02), seq(-1, 1, .02), Vectorize(function(a, b) f(c(a, b)))))
lines(t1, type = "o", col = "blue")
```

Cierra con los **objetivos y requerimientos** de tu caso de redes neuronales: variable a predecir o clasificar, variables de entrada, métrica de éxito y restricciones.

**Producto del paso:** gráfico de trayectorias, tabla de iteraciones por algoritmo y ficha de objetivos y requerimientos del caso.

**Evidencia de aprendizaje:** Tres algoritmos implementados y comparados, análisis de convergencia y requerimientos del caso de redes neuronales (refleja el 1.4).

## 4. Crea: actividad autónoma

Tiempo: 3h fuera del aula.

### 4.1 Actividad

Identifica y define objetivos y requerimientos para los diversos casos de negocio que han utilizado modelos de redes neuronales artificiales y define la topología preliminar de la red.

1. Revisa dos casos reales de redes neuronales en el área de tu proyecto y resume su objetivo y variables.
2. Define el objetivo, las variables de entrada y salida y la métrica de éxito de tu caso.
3. Propón una topología preliminar (capas y neuronas) y justifícala.

### 4.2 Propósito

Dejar definidos los requerimientos y la topología inicial del Caso de Estudio de redes neuronales

Esta actividad autónoma se desarrolla sobre el proyecto de fin de curso del equipo. El producto de la unidad se construye por acumulación de los avances de cada sesión; por eso, la evidencia de esta sesión debe incorporarse a la documentación del proyecto.

### 4.3 Indicaciones

Entrega un PDF con el siguiente nombre:

```text
S11_Equipo##_ApellidoNombre.pdf
```

Cada captura de pantalla del informe debe mostrar, sin recortar, el reloj del sistema (fecha y hora) y tu usuario o foto de perfil (Windows, RStudio o navegador) visibles en pantalla.

#### 4.3.1 Estructura del informe

**Datos del estudiante:** nombre, equipo, sesión, rol o aporte realizado, link de GitHub.

**Evidencia técnica:** capturas con una breve explicación, organizadas en los mismos bloques de la rúbrica (4.6).

**Error o hallazgo:** un error real diagnosticado.

**Reflexión técnica breve** (5 a 8 líneas):

```text
¿Cómo cambiaría tu elección de algoritmo si tu modelo tuviera miles de parámetros en lugar de dos?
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
- Se verifica la optimalidad con gradiente y hessiano.
- Se comparan al menos tres algoritmos con número de iteraciones.
- La ficha de requerimientos define objetivo, variables y métrica.
- Cada captura muestra reloj y usuario o perfil; las fechas son coherentes con los commits de GitHub.
- Incluye un error o hallazgo, la reflexión y el Anexo de feedback.

### 4.5 Preguntas de defensa

1. ¿Por qué existe un límite superior para la tasa de aprendizaje?
2. ¿Qué ventaja del gradiente conjugado sobre Newton es relevante al entrenar redes?

### 4.6 Rúbrica de evaluación

**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso (%) | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Nivel obtenido |
|---|---:|---|---|---|---|---:|
| 1. Condiciones de optimalidad* | 25 | La verificación de gradiente cero y hessiano definido positivo: completo y correcto, con código y resultados verificables en las capturas. | La verificación de gradiente cero y hessiano definido positivo: correcto, con una omisión o imprecisión menor. | La verificación de gradiente cero y hessiano definido positivo: parcial; faltan resultados o su justificación. | La verificación de gradiente cero y hessiano definido positivo: ausente, incorrecto o no reproducible. | |
| 2. Implementación y comparación de algoritmos* | 25 | La implementación y comparación de los algoritmos de descenso: completo y correcto, con código y resultados verificables en las capturas. | La implementación y comparación de los algoritmos de descenso: correcto, con una omisión o imprecisión menor. | La implementación y comparación de los algoritmos de descenso: parcial; faltan resultados o su justificación. | La implementación y comparación de los algoritmos de descenso: ausente, incorrecto o no reproducible. | |
| 3. Requerimientos del caso de redes neuronales* | 25 | Los objetivos, las variables y la topología preliminar: completo y correcto, con código y resultados verificables en las capturas. | Los objetivos, las variables y la topología preliminar: correcto, con una omisión o imprecisión menor. | Los objetivos, las variables y la topología preliminar: parcial; faltan resultados o su justificación. | Los objetivos, las variables y la topología preliminar: ausente, incorrecto o no reproducible. | |
| 4. Comprensión de la optimización y sus algoritmos* | 25 | Explica con precisión y con ejemplos propios la optimización y sus algoritmos, y responde las preguntas de defensa. | Explica correctamente la optimización y sus algoritmos, con ejemplos genéricos. | Explica la optimización y sus algoritmos de forma parcial o solo repite la guía. | No logra explicar la optimización y sus algoritmos ni sustentar lo entregado. | |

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

**Resumen breve:** Entrenar una red es minimizar un índice de desempeño. El gradiente y el hessiano caracterizan los mínimos; el descenso más pronunciado, Newton y el gradiente conjugado los localizan con distinto costo y velocidad.

**Dinámica participativa:** Cada pareja predice cuántas iteraciones necesitará su algoritmo antes de ejecutarlo y luego compara con el resultado.

**Metacognición:** ¿Qué parte de la teoría de optimización crees que más afecta el entrenamiento de tu red?

**Proyección:** En la S12 conocerás el modelo de neurona artificial, las funciones de transferencia y las arquitecturas de red.

## Bibliografía

- Hagan, M. T., Demuth, H. B., Beale, M. H., & De Jesús, O. (2014). *Neural network design* (2.ª ed.). Hagan and Demuth.
- Russell, S., & Norvig, P. (2004). *Inteligencia artificial: Un enfoque moderno*. Pearson Educación.
- Flach, P. (2012). *Machine learning: The art and science of algorithms that make sense of data*. Cambridge University Press.
- Liu, J. (2018). *Intelligent control design and MATLAB simulation*. Springer Nature.
