# S6 - Análisis de series de tiempo: patrones, suavizamiento y exactitud del pronóstico



## 1. Introducción

Tiempo: 20 min.

### 1.1 Presentación de la sesión

Una cooperativa necesita saber cuánto café va a vender en los próximos meses para planificar acopio, transporte y caja. Los datos que tiene son ventas mensuales de diez años: una serie de tiempo. En ella el orden importa, porque lo que ocurrió en un mes influye en el siguiente y se repiten estaciones. Esta sesión te enseña a reconocer los patrones de una serie, a suavizarla y a medir qué tan buenos son los pronósticos.

### 1.2 Índice

1. Patrones de una serie de tiempo.
2. Promedios móviles y suavizamiento exponencial.
3. Exactitud del pronóstico.

### 1.3 Propósito de aprendizaje

Al concluir la clase, estarás en condiciones de:

- **Identificar** tendencia, variación cíclica, estacional e irregular en una serie.
- **Aplicar** promedios móviles y suavizamiento exponencial (simple, Holt y Holt-Winters).
- **Medir** la exactitud de un pronóstico con MAE, RMSE y MAPE sobre datos de prueba.
- **Justificar** qué método de suavizamiento conviene para el caso de estudio.

### 1.4 Producto de sesión

El script `s06_series.R` con la serie `ts` del caso, el gráfico de sus patrones, un promedio móvil y un modelo Holt-Winters ajustados con los primeros 108 meses, y la tabla de exactitud (MAE, RMSE, MAPE) sobre los últimos 12 meses.

### 1.5 Metodología

**Tabla 1. Metodología de la sesión**

| Actividades a Realizar en el Periodo | Orientaciones generales (Orientaciones Metodológicas) | Material de estudio recomendado |
|---|---|---|
| Revisión previa individual | Lee la sección 2 y revisa cómo se crea un objeto `ts` en R. | Hair et al. (2010) y Hernández (s. f.); documentación del paquete `forecast`. |
| Clase presencial | Explicación de componentes y de los métodos de suavizamiento, y taller guiado en RStudio sobre las ventas mensuales. | Pasos 3.1 a 3.3 de esta guía. |
| Evaluación formativa | Entrega del informe en PDF y revisión de la rúbrica 4.6. | Indicaciones de entrega (4.3), rúbrica de evaluación (4.6). |

### 1.6 Motivación de la sesión

#### 1.6.1 Caso: Planificar la cosecha sin adivinar (caso ilustrativo)

La *Cooperativa Café del Valle* (organización ficticia) alquila camiones y contrata acopiadores según lo que espera vender. Hasta ahora usa el promedio del año anterior y se queda corta en los meses de cosecha y sobra en los demás. Gerencia pide un método que capte la estacionalidad y que se pueda evaluar con datos que el modelo no haya visto.

**Preguntas de análisis**

**Activación de conocimientos previos**

1. ¿Qué diferencia hay entre un dato transversal y un dato de serie de tiempo?

**Comprensión**

1. ¿Por qué no basta con medir el error sobre los mismos datos con que se ajustó el modelo?
2. ¿Qué efecto tiene aumentar el valor de $\alpha$ en el suavizamiento exponencial?

### 1.7 Ubicación en el curso

- Unidad: U2 - Modelos de proyección.
- Producto del curso: PORTAFOLIO DE PROYECTOS DE ANÁLISIS MULTIVARIADO.
- Producto de unidad: CASO DE ESTUDIO MODELOS DE PROYECCIÓN.
- Avance del producto en esta sesión: análisis de la serie de tiempo del caso y primeros modelos de suavizamiento.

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
    class P0 today;
```

## 2. Explica

Tiempo: 25 min.

### 2.1 Arquitectura de la sesión

**Figura 2. Flujo del análisis de una serie de tiempo**

```mermaid
flowchart TB
    D[("Ventas mensuales CSV")] --> T["Objeto ts"]
    T --> P["Patrones: tendencia y estacionalidad"]
    T --> S["Suavizamiento: MM y Holt-Winters"]
    S --> E["Exactitud en datos de prueba"]
    P --> E
```

Lectura del diagrama: la tabla se convierte en un objeto `ts`; se examinan sus patrones y se ajustan métodos de suavizamiento, cuyo desempeño se mide sobre meses reservados como prueba.

### 2.2 Patrones de una serie de tiempo

Una **serie de tiempo** es una secuencia de observaciones $y_1,\dots,y_T$ tomadas a intervalos regulares. Sus componentes clásicos son la **tendencia** ($T_t$, movimiento de largo plazo), la **variación cíclica** ($C_t$, oscilaciones de varios años sin periodo fijo), la **variación estacional** ($S_t$, patrón que se repite cada año, trimestre o semana) y la **variación irregular** ($I_t$, ruido). Pueden combinarse de forma aditiva, $y_t=T_t+S_t+I_t$, o multiplicativa, $y_t=T_t\cdot S_t\cdot I_t$; la multiplicativa corresponde a series cuya amplitud estacional crece con el nivel.

En `cafe_ventas_mensuales.csv` (120 meses, 2016-2025), `ts(ventas_kg, start = c(2016, 1), frequency = 12)` y `autoplot()` muestran una tendencia creciente y un pico recurrente en los meses de cosecha. El primer paso es nombrar esos patrones antes de elegir método.

### 2.3 Promedios móviles y suavizamiento exponencial

El **promedio móvil** de orden $k$ promedia las últimas $k$ observaciones, $\hat{y}_{t+1}=\dfrac{1}{k}\sum_{i=0}^{k-1}y_{t-i}$, y suaviza el ruido a costa de reaccionar con retraso. El **suavizamiento exponencial simple** pondera más lo reciente: $\hat{y}_{t+1}=\alpha y_t+(1-\alpha)\hat{y}_t$, con $0<\alpha<1$. El método de **Holt** agrega una ecuación para la tendencia y el de **Holt-Winters** otra para la estacionalidad. Cuanto mayor es $\alpha$, más peso tiene el dato más reciente.

Con `stats::HoltWinters(serie)` se estiman $\alpha$, $\beta$ y $\gamma$ por mínimos cuadrados. Comparar un promedio móvil de 3 meses con Holt-Winters sobre la misma serie permite ver cuál sigue mejor la estacionalidad de la cosecha.

### 2.4 Exactitud del pronóstico

Un pronóstico se evalúa con el **error** $e_t=y_t-\hat{y}_t$ calculado sobre datos que el modelo *no vio* (conjunto de prueba). Las medidas más usadas son el **MAE** $=\dfrac{1}{n}\sum|e_t|$, el **RMSE** $=\sqrt{\dfrac{1}{n}\sum e_t^2}$, que penaliza más los errores grandes, y el **MAPE** $=\dfrac{100}{n}\sum\left|\dfrac{e_t}{y_t}\right|$, comparable entre series pero inestable si hay valores cercanos a cero. Ajustar bien los datos pasados no garantiza pronosticar bien.

Se reservan los últimos 12 meses como prueba, se ajusta con los primeros 108 y `forecast::accuracy()` entrega MAE, RMSE y MAPE para cada método. El que menor error tenga en la prueba es el candidato.

## 3. Aplica: actividad práctica guiada

Tiempo: 2h.

**Actividad:** Desarrollar el caso de estudio usando análisis de series de tiempo para el comportamiento futuro de las variables en el tiempo (Producto de la sesión en 1.4).

**Propósito de la actividad:** Reconocer patrones, ajustar métodos de suavizamiento y compararlos con medidas de exactitud.

**Orientaciones metodológicas:** Trabaja en parejas; una persona ajusta el promedio móvil y la otra Holt-Winters, y comparan el error en la prueba.

**Actividades para realizar:**

- **3.1** Verificar el punto de partida.
- **3.2** Ajustar suavizamiento con datos de entrenamiento.
- **3.3** Medir la exactitud y comparar.

### 3.1 Verificar el punto de partida

Crea la serie y grafícala:

```r
library(tidyverse); library(forecast)
v <- read_csv("datos-ejemplo/cafe_ventas_mensuales.csv")
serie <- ts(v$ventas_kg, start = c(2016, 1), frequency = 12)
autoplot(serie); ggseasonplot(serie)
```

**Producto del paso:** gráfico de la serie y gráfico estacional con una descripción de los patrones.

**Error frecuente:** `ts` con `frequency` equivocada (por ejemplo 1) y no se ve la estacionalidad.

### 3.2 Ajustar suavizamiento con datos de entrenamiento

Separa entrenamiento y prueba y ajusta:

```r
entr <- window(serie, end = c(2024, 12))
prue <- window(serie, start = c(2025, 1))

pm3 <- ma(entr, order = 3)
hw  <- HoltWinters(entr)
hw$alpha; hw$beta; hw$gamma
pron_hw <- forecast(hw, h = 12)
autoplot(pron_hw) + autolayer(prue)
```

**Producto del paso:** modelo Holt-Winters con sus tres parámetros y el pronóstico graficado contra la prueba.

### 3.3 Medir la exactitud y comparar

Calcula los errores sobre los 12 meses de prueba:

```r
accuracy(pron_hw, prue)
naive_f <- snaive(entr, h = 12)
accuracy(naive_f, prue)
```

Compara con un pronóstico ingenuo estacional: si tu modelo no lo supera, no aporta valor.

**Producto del paso:** tabla comparativa de MAE, RMSE y MAPE por método y decisión sobre cuál se usará.

**Evidencia de aprendizaje:** Gráficos de patrones, modelos de suavizamiento ajustados y tabla de exactitud en datos de prueba (refleja el 1.4).

## 4. Crea: actividad autónoma

Tiempo: 3h fuera del aula.

### 4.1 Actividad

Aplica y valida el análisis de series de tiempo para el caso asociado al producto de la unidad, para analizar el comportamiento futuro de las variables en el tiempo.

1. Construye la serie de tiempo de tu caso y describe sus patrones con gráficos.
2. Ajusta al menos dos métodos de suavizamiento con datos de entrenamiento.
3. Compara su exactitud en datos de prueba, incluido un pronóstico ingenuo, y elige uno.

### 4.2 Propósito

Dejar la serie del Caso de Estudio caracterizada y con un primer método de pronóstico validado

Esta actividad autónoma se desarrolla sobre el proyecto de fin de curso del equipo. El producto de la unidad se construye por acumulación de los avances de cada sesión; por eso, la evidencia de esta sesión debe incorporarse a la documentación del proyecto.

### 4.3 Indicaciones

Entrega un PDF con el siguiente nombre:

```text
S06_Equipo##_ApellidoNombre.pdf
```

Cada captura de pantalla del informe debe mostrar, sin recortar, el reloj del sistema (fecha y hora) y tu usuario o foto de perfil (Windows, RStudio o navegador) visibles en pantalla.

#### 4.3.1 Estructura del informe

**Datos del estudiante:** nombre, equipo, sesión, rol o aporte realizado, link de GitHub.

**Evidencia técnica:** capturas con una breve explicación, organizadas en los mismos bloques de la rúbrica (4.6).

**Error o hallazgo:** un error real diagnosticado.

**Reflexión técnica breve** (5 a 8 líneas):

```text
¿Qué patrón de tu serie fue más difícil de captar con suavizamiento y qué indica sobre el método elegido?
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
- La serie se construye con la frecuencia correcta.
- Se separan entrenamiento y prueba antes de ajustar.
- La comparación incluye un método de referencia (ingenuo).
- Cada captura muestra reloj y usuario o perfil; las fechas son coherentes con los commits de GitHub.
- Incluye un error o hallazgo, la reflexión y el Anexo de feedback.

### 4.5 Preguntas de defensa

1. ¿Qué componentes identificaste en tu serie y cómo lo comprobaste?
2. ¿Por qué elegiste ese método y no el de menor error en el entrenamiento?

### 4.6 Rúbrica de evaluación

**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso (%) | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Nivel obtenido |
|---|---:|---|---|---|---|---:|
| 1. Caracterización de la serie* | 25 | La descripción de tendencia, estacionalidad y variación irregular: completo y correcto, con código y resultados verificables en las capturas. | La descripción de tendencia, estacionalidad y variación irregular: correcto, con una omisión o imprecisión menor. | La descripción de tendencia, estacionalidad y variación irregular: parcial; faltan resultados o su justificación. | La descripción de tendencia, estacionalidad y variación irregular: ausente, incorrecto o no reproducible. | |
| 2. Métodos de suavizamiento* | 25 | El ajuste de promedio móvil y suavizamiento exponencial: completo y correcto, con código y resultados verificables en las capturas. | El ajuste de promedio móvil y suavizamiento exponencial: correcto, con una omisión o imprecisión menor. | El ajuste de promedio móvil y suavizamiento exponencial: parcial; faltan resultados o su justificación. | El ajuste de promedio móvil y suavizamiento exponencial: ausente, incorrecto o no reproducible. | |
| 3. Exactitud del pronóstico* | 25 | La tabla de MAE, RMSE y MAPE en datos de prueba: completo y correcto, con código y resultados verificables en las capturas. | La tabla de MAE, RMSE y MAPE en datos de prueba: correcto, con una omisión o imprecisión menor. | La tabla de MAE, RMSE y MAPE en datos de prueba: parcial; faltan resultados o su justificación. | La tabla de MAE, RMSE y MAPE en datos de prueba: ausente, incorrecto o no reproducible. | |
| 4. Comprensión de las series de tiempo y la exactitud del pronóstico* | 25 | Explica con precisión y con ejemplos propios las series de tiempo y la exactitud del pronóstico, y responde las preguntas de defensa. | Explica correctamente las series de tiempo y la exactitud del pronóstico, con ejemplos genéricos. | Explica las series de tiempo y la exactitud del pronóstico de forma parcial o solo repite la guía. | No logra explicar las series de tiempo y la exactitud del pronóstico ni sustentar lo entregado. | |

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

**Resumen breve:** Una serie se descompone en tendencia, ciclo, estacionalidad e irregularidad. Los métodos de suavizamiento se evalúan por su error sobre datos de prueba, no sobre los de entrenamiento.

**Dinámica participativa:** Cada pareja muestra su gráfico y el resto identifica a mano alzada cuál es la tendencia y cuál la estacionalidad.

**Metacognición:** ¿Por qué un método más complejo no siempre pronostica mejor?

**Proyección:** En la S7 proyectarás tendencias y estacionalidad con descomposición y modelos de series de tiempo.

## Bibliografía

- Hair, J. F., Jr., Black, W. C., Babin, B. J., & Anderson, R. E. (2010). *Multivariate data analysis* (7.ª ed.). Pearson Prentice Hall.
- Hernández, F. (s. f.). *Modelos de regresión con R*. https://fhernanb.github.io/libro_regresion/index.html
- Wickham, H., & Grolemund, G. (2017). *R for data science: Import, tidy, transform, visualize, and model data*. O’Reilly Media.
- Wilke, C. O. (s. f.). *Fundamentals of data visualization*. https://clauswilke.com/dataviz/
