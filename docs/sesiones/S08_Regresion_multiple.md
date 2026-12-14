# S8 - Regresión múltiple: modelo, mínimos cuadrados y coeficiente de determinación



## 1. Introducción

Tiempo: 20 min.

### 1.1 Presentación de la sesión

Pronosticar con la propia serie dice *cuánto*, pero no *por qué*. La gerencia quiere saber cómo influyen el precio, la lluvia, la temperatura y el tipo de cambio sobre las ventas, para simular escenarios. La regresión lineal múltiple explica una variable respuesta con varias variables explicativas. En esta sesión desarrollarás su álgebra y la aplicarás en R.

### 1.2 Índice

1. El modelo de regresión lineal múltiple.
2. Método de mínimos cuadrados ordinarios.
3. Coeficiente de determinación y proceso de regresión.

### 1.3 Propósito de aprendizaje

Al concluir la clase, estarás en condiciones de:

- **Formular** un modelo de regresión múltiple en forma escalar y matricial.
- **Desarrollar** las ecuaciones normales y calcular $\hat{\boldsymbol{\beta}}$ a mano y con `lm()`.
- **Interpretar** coeficientes, $R^2$ y $R^2$ ajustado.
- **Aplicar** el proceso de regresión multilineal al caso de estudio.

### 1.4 Producto de sesión

El script `s08_regresion.R` con el modelo de regresión múltiple de `ventas_kg`, la verificación matricial de $\hat{\boldsymbol{\beta}}$, la interpretación de cada coeficiente y el $R^2$ ajustado, listo para validarse en la S9.

### 1.5 Metodología

**Tabla 1. Metodología de la sesión**

| Actividades a Realizar en el Periodo | Orientaciones generales (Orientaciones Metodológicas) | Material de estudio recomendado |
|---|---|---|
| Revisión previa individual | Repasa multiplicación e inversión de matrices y lee la sección 2 de esta guía. | McGibney (2023), cap. 3; Hernández (s. f.), capítulo de regresión múltiple. |
| Clase presencial | Deducción de las ecuaciones normales en pizarra y taller guiado de ajuste en RStudio. | Pasos 3.1 a 3.3 de esta guía. |
| Evaluación formativa | Entrega del informe en PDF y revisión de la rúbrica 4.6. | Indicaciones de entrega (4.3), rúbrica de evaluación (4.6). |

### 1.6 Motivación de la sesión

#### 1.6.1 Caso: ¿Qué mueve las ventas? (caso ilustrativo)

La *Cooperativa Café del Valle* (organización ficticia) quiere decidir si baja el precio un 5 % para vender más, pero también sabe que la lluvia y el tipo de cambio afectan sus ventas. Un modelo de regresión múltiple puede separar el efecto de cada factor, siempre que se interprete con cuidado y no se confunda correlación con causalidad.

**Preguntas de análisis**

**Activación de conocimientos previos**

1. ¿Qué representa la pendiente en una recta de regresión simple?

**Comprensión**

1. ¿Qué significa interpretar un coeficiente "manteniendo constantes las demás variables"?
2. ¿Por qué el $R^2$ ajustado es más adecuado que el $R^2$ para comparar modelos con distinto número de variables?

### 1.7 Ubicación en el curso

- Unidad: U2 - Modelos de proyección.
- Producto del curso: PORTAFOLIO DE PROYECTOS DE ANÁLISIS MULTIVARIADO.
- Producto de unidad: CASO DE ESTUDIO MODELOS DE PROYECCIÓN.
- Avance del producto en esta sesión: modelo de regresión multilineal estimado para el caso de estudio.

**Figura 1. Roadmap del producto de la unidad**

```mermaid
flowchart TB
    P0["S6: Series de tiempo"]
    P1["S7: Pronósticos"]
    P2["S8: Regresión múltiple"]
    P3["S9: Validación de la regresión"]
    P4["S10: Informe y sustentación"]
    P0 --> P1 --> P2 --> P3 --> P4
    classDef done fill:#e8f5e9,stroke:#2e7d32,color:#111;
    classDef today fill:#ffe08a,stroke:#9a6b00,stroke-width:2px,color:#111;
    class P0,P1 done;
    class P2 today;
```

## 2. Explica

Tiempo: 25 min.

### 2.1 Arquitectura de la sesión

**Figura 2. Del dataset al modelo de regresión múltiple**

```mermaid
flowchart TB
    V[("Dataset de ventas")] --> X["Matriz X y vector y"]
    X --> N["Ecuaciones normales"]
    N --> B["Coeficientes estimados"]
    B --> R2["R² y R² ajustado"]
    R2 --> I["Interpretación para el negocio"]
```

Lectura del diagrama: los datos se organizan en la matriz $\mathbf{X}$ y el vector $\mathbf{y}$; las ecuaciones normales entregan los coeficientes, que se evalúan con $R^2$ y se interpretan en términos del negocio.

### 2.2 El modelo de regresión lineal múltiple

El modelo es $y_i=\beta_0+\beta_1x_{i1}+\dots+\beta_kx_{ik}+\varepsilon_i$, o en forma matricial $\mathbf{y}=\mathbf{X}\boldsymbol{\beta}+\boldsymbol{\varepsilon}$, con $\mathbf{X}$ de dimensión $n\times(k+1)$ (la primera columna son unos). Cada $\beta_j$ se interpreta como el cambio esperado en $y$ por una unidad de $x_j$ *manteniendo constantes las demás variables*. El error $\varepsilon_i$ recoge todo lo que el modelo no explica.

En el caso guía, `ventas_kg ~ precio_kg_soles + lluvia_mm + temperatura_c + tipo_cambio` plantea cuatro variables explicativas. Un coeficiente negativo en precio sería coherente con la teoría de la demanda; si saliera positivo habría que revisar el modelo.

### 2.3 Método de mínimos cuadrados ordinarios

El estimador de **mínimos cuadrados** minimiza la suma de cuadrados de los residuos $\mathrm{SSE}=\lVert\mathbf{y}-\mathbf{X}\boldsymbol{\beta}\rVert^2$. Derivando e igualando a cero se obtienen las **ecuaciones normales** $\mathbf{X}^\top\mathbf{X}\,\hat{\boldsymbol{\beta}}=\mathbf{X}^\top\mathbf{y}$, de donde $\hat{\boldsymbol{\beta}}=(\mathbf{X}^\top\mathbf{X})^{-1}\mathbf{X}^\top\mathbf{y}$, siempre que $\mathbf{X}^\top\mathbf{X}$ sea invertible (sin multicolinealidad perfecta). Los valores ajustados son $\hat{\mathbf{y}}=\mathbf{X}\hat{\boldsymbol{\beta}}$ y los residuos $\mathbf{e}=\mathbf{y}-\hat{\mathbf{y}}$.

En R se verifica que `solve(t(X) %*% X) %*% t(X) %*% y` reproduce `coef(lm(...))`, con `X <- model.matrix(modelo)`. Esa igualdad muestra que `lm()` no es una caja negra.

### 2.4 Coeficiente de determinación y proceso de regresión

La variación total se descompone en $\mathrm{SST}=\mathrm{SSR}+\mathrm{SSE}$. El **coeficiente de determinación** es $R^2=1-\mathrm{SSE}/\mathrm{SST}$, la proporción de variación de $y$ explicada por el modelo. Como $R^2$ nunca baja al agregar variables, se usa el **$R^2$ ajustado**, $R^2_{aj}=1-(1-R^2)\dfrac{n-1}{n-k-1}$, que penaliza la complejidad. El proceso de regresión es: definir la pregunta, seleccionar variables, estimar, validar supuestos (S9), evaluar con datos de prueba y recién entonces interpretar y predecir.

`summary(lm(...))` muestra $R^2$ y $R^2_{aj}$. Un $R^2$ alto con coeficientes sin sentido de negocio es una señal de alerta, no de éxito.

## 3. Aplica: actividad práctica guiada

Tiempo: 2h.

**Actividad:** Desarrollar un caso aplicando el proceso de regresión multilineal para comprender la metodología del modelo (Producto de la sesión en 1.4).

**Propósito de la actividad:** Comprender la metodología de regresión múltiple desde su álgebra hasta su interpretación.

**Orientaciones metodológicas:** Trabaja en parejas; una persona calcula $\hat{\boldsymbol{\beta}}$ con matrices y la otra con `lm()`, y verifican que coinciden.

**Actividades para realizar:**

- **3.1** Verificar el punto de partida.
- **3.2** Estimar el modelo con matrices y con lm().
- **3.3** Interpretar coeficientes y $R^2$.

### 3.1 Verificar el punto de partida

Carga los datos y revisa relaciones previas:

```r
library(tidyverse)
v <- read_csv("datos-ejemplo/cafe_ventas_mensuales.csv")
glimpse(v)
pairs(v |> select(-fecha))
cor(v |> select(-fecha)) |> round(2)
```

**Producto del paso:** matriz de dispersión y de correlaciones con las relaciones esperadas anotadas.

### 3.2 Estimar el modelo con matrices y con lm()

```r
mod <- lm(ventas_kg ~ precio_kg_soles + lluvia_mm + temperatura_c + tipo_cambio, data = v)
X <- model.matrix(mod); y <- v$ventas_kg
beta <- solve(t(X) %*% X) %*% t(X) %*% y
cbind(matriz = beta, lm = coef(mod))
summary(mod)
```

**Producto del paso:** tabla que compara coeficientes por ambos métodos y salida de `summary()`.

**Error frecuente:** `solve` indica matriz singular; hay variables perfectamente colineales y debe retirarse una.

### 3.3 Interpretar coeficientes y $R^2$

Si el signo de un coeficiente contradice la teoría (por ejemplo, un efecto positivo del precio sobre las ventas), no lo ocultes: anótalo, porque en la S9 verás que una tendencia omitida o la autocorrelación de los residuos pueden explicarlo. Para cada coeficiente escribe una frase del tipo: *"Si el precio sube un sol por kg, manteniendo lo demás constante, las ventas cambian en $\hat{\beta}_1$ kg"*. Explica $R^2$ y $R^2$ ajustado:

```r
summary(mod)$r.squared; summary(mod)$adj.r.squared
confint(mod)
```

**Producto del paso:** interpretación de cada coeficiente con su intervalo de confianza y lectura de $R^2$ ajustado.

**Evidencia de aprendizaje:** Modelo estimado por dos vías, coeficientes interpretados y $R^2$ ajustado explicado (refleja el 1.4).

## 4. Crea: actividad autónoma

Tiempo: 3h fuera del aula.

### 4.1 Actividad

Aplica el modelo de regresión multilineal al caso asociado al producto de la unidad para analizar el comportamiento futuro de las variables.

1. Define la variable respuesta y las explicativas de tu caso con justificación de negocio.
2. Estima el modelo con `lm()` y verifica $\hat{\boldsymbol{\beta}}$ con álgebra matricial.
3. Interpreta cada coeficiente y el $R^2$ ajustado en el lenguaje del negocio.

### 4.2 Propósito

Obtener el modelo de regresión del Caso de Estudio de modelos de proyección, listo para validarse

Esta actividad autónoma se desarrolla sobre el proyecto de fin de curso del equipo. El producto de la unidad se construye por acumulación de los avances de cada sesión; por eso, la evidencia de esta sesión debe incorporarse a la documentación del proyecto.

### 4.3 Indicaciones

Entrega un PDF con el siguiente nombre:

```text
S08_Equipo##_ApellidoNombre.pdf
```

Cada captura de pantalla del informe debe mostrar, sin recortar, el reloj del sistema (fecha y hora) y tu usuario o foto de perfil (Windows, RStudio o navegador) visibles en pantalla.

#### 4.3.1 Estructura del informe

**Datos del estudiante:** nombre, equipo, sesión, rol o aporte realizado, link de GitHub.

**Evidencia técnica:** capturas con una breve explicación, organizadas en los mismos bloques de la rúbrica (4.6).

**Error o hallazgo:** un error real diagnosticado.

**Reflexión técnica breve** (5 a 8 líneas):

```text
¿Qué coeficiente de tu modelo contradice tu intuición de negocio y qué explicaciones posibles existen?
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
- Se declara la variable respuesta y cada explicativa con su unidad.
- Se verifica $\hat{\boldsymbol{\beta}}$ con álgebra matricial.
- Cada coeficiente se interpreta con las demás variables constantes.
- Cada captura muestra reloj y usuario o perfil; las fechas son coherentes con los commits de GitHub.
- Incluye un error o hallazgo, la reflexión y el Anexo de feedback.

### 4.5 Preguntas de defensa

1. Deduce las ecuaciones normales a partir de la suma de cuadrados de residuos.
2. ¿Qué diferencia hay entre $R^2$ y $R^2$ ajustado en tu modelo?

### 4.6 Rúbrica de evaluación

**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso (%) | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Nivel obtenido |
|---|---:|---|---|---|---|---:|
| 1. Formulación del modelo* | 25 | La formulación del modelo escalar y matricial con justificación de variables: completo y correcto, con código y resultados verificables en las capturas. | La formulación del modelo escalar y matricial con justificación de variables: correcto, con una omisión o imprecisión menor. | La formulación del modelo escalar y matricial con justificación de variables: parcial; faltan resultados o su justificación. | La formulación del modelo escalar y matricial con justificación de variables: ausente, incorrecto o no reproducible. | |
| 2. Estimación por mínimos cuadrados* | 25 | La estimación con matrices y con `lm()`: completo y correcto, con código y resultados verificables en las capturas. | La estimación con matrices y con `lm()`: correcto, con una omisión o imprecisión menor. | La estimación con matrices y con `lm()`: parcial; faltan resultados o su justificación. | La estimación con matrices y con `lm()`: ausente, incorrecto o no reproducible. | |
| 3. Interpretación de coeficientes y $R^2$* | 25 | La interpretación de coeficientes y del coeficiente de determinación: completo y correcto, con código y resultados verificables en las capturas. | La interpretación de coeficientes y del coeficiente de determinación: correcto, con una omisión o imprecisión menor. | La interpretación de coeficientes y del coeficiente de determinación: parcial; faltan resultados o su justificación. | La interpretación de coeficientes y del coeficiente de determinación: ausente, incorrecto o no reproducible. | |
| 4. Comprensión de la regresión múltiple y los mínimos cuadrados* | 25 | Explica con precisión y con ejemplos propios la regresión múltiple y los mínimos cuadrados, y responde las preguntas de defensa. | Explica correctamente la regresión múltiple y los mínimos cuadrados, con ejemplos genéricos. | Explica la regresión múltiple y los mínimos cuadrados de forma parcial o solo repite la guía. | No logra explicar la regresión múltiple y los mínimos cuadrados ni sustentar lo entregado. | |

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

**Resumen breve:** La regresión múltiple explica una variable con varias otras. Los mínimos cuadrados dan $\hat{\boldsymbol{\beta}}=(\mathbf{X}^\top\mathbf{X})^{-1}\mathbf{X}^\top\mathbf{y}$ y el $R^2$ ajustado resume cuánto explica el modelo.

**Dinámica participativa:** Cada pareja lee en voz alta la interpretación de un coeficiente y el resto señala si falta alguna condición ("manteniendo constante...").

**Metacognición:** ¿Qué parte del álgebra de mínimos cuadrados te costó más y cómo la reforzarías?

**Proyección:** En la S9 validarás el modelo: significancia, supuestos sobre los residuos y predicciones con intervalos.

## Bibliografía

- McGibney, D. P. (2023). *Applied linear regression for business analytics with R*. Springer.
- Hernández, F. (s. f.). *Modelos de regresión con R*. https://fhernanb.github.io/libro_regresion/index.html
- Hair, J. F., Jr., Black, W. C., Babin, B. J., & Anderson, R. E. (2010). *Multivariate data analysis* (7.ª ed.). Pearson Prentice Hall.
- Tabachnick, B. G., & Fidell, L. S. (2014). *Using multivariate statistics* (6.ª ed.). Pearson.
