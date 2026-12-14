# S7 - Pronósticos: tendencia, estacionalidad, descomposición y modelos de series de tiempo



## 1. Introducción

Tiempo: 20 min.

### 1.1 Presentación de la sesión

Suavizar una serie es solo el comienzo. Para planificar necesitas separar qué parte del movimiento es tendencia y cuál es estacionalidad, proyectarlas hacia adelante y expresar la incertidumbre del pronóstico con intervalos. En esta sesión descompondrás la serie y compararás modelos de suavizamiento exponencial y ARIMA para elegir el mejor sobre datos de prueba.

### 1.2 Índice

1. Proyección de tendencia y estacionalidad.
2. Descomposición de series de tiempo.
3. Modelos de series de tiempo: ETS y ARIMA.

### 1.3 Propósito de aprendizaje

Al concluir la clase, estarás en condiciones de:

- **Proyectar** tendencia y estacionalidad con regresión sobre la serie.
- **Descomponer** una serie con STL e interpretar sus componentes.
- **Ajustar** modelos ETS y ARIMA y verificar sus residuos.
- **Comparar** pronósticos con intervalos de predicción en datos de prueba.

### 1.4 Producto de sesión

El script `s07_pronosticos.R` con la descomposición STL, un modelo `tslm`, un ETS y un ARIMA, la verificación de residuos de cada uno, la tabla de exactitud sobre la prueba y un gráfico del pronóstico a 12 meses con intervalos.

### 1.5 Metodología

**Tabla 1. Metodología de la sesión**

| Actividades a Realizar en el Periodo | Orientaciones generales (Orientaciones Metodológicas) | Material de estudio recomendado |
|---|---|---|
| Revisión previa individual | Repasa la S6 y lee la sección 2 de esta guía. | Hernández (s. f.), capítulo de series de tiempo; documentación de `forecast` y `tseries`. |
| Clase presencial | Explicación de descomposición y modelos, y taller guiado de comparación de pronósticos. | Pasos 3.1 a 3.3 de esta guía. |
| Evaluación formativa | Entrega del informe en PDF y revisión de la rúbrica 4.6. | Indicaciones de entrega (4.3), rúbrica de evaluación (4.6). |

### 1.6 Motivación de la sesión

#### 1.6.1 Caso: Un pronóstico con rango, no con un solo número (caso ilustrativo)

La *Cooperativa Café del Valle* (organización ficticia) debe pedir un crédito de capital de trabajo según sus ventas esperadas. El banco no acepta "venderemos 41 000 kg"; pide un rango razonable. El analista prepara tres modelos y debe elegir uno con evidencia, no por costumbre.

**Preguntas de análisis**

**Activación de conocimientos previos**

1. ¿Qué significa que una serie sea estacionaria?

**Comprensión**

1. ¿Para qué sirve el intervalo de predicción y por qué se ensancha con el horizonte?
2. ¿Qué indicaría una autocorrelación significativa en los residuos de tu modelo?

### 1.7 Ubicación en el curso

- Unidad: U2 - Modelos de proyección.
- Producto del curso: PORTAFOLIO DE PROYECTOS DE ANÁLISIS MULTIVARIADO.
- Producto de unidad: CASO DE ESTUDIO MODELOS DE PROYECCIÓN.
- Avance del producto en esta sesión: pronósticos con descomposición y modelos de series de tiempo para el caso.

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
    class P0 done;
    class P1 today;
```

## 2. Explica

Tiempo: 25 min.

### 2.1 Arquitectura de la sesión

**Figura 2. De la serie al pronóstico con intervalos**

```mermaid
flowchart TB
    S["Serie ts"] --> DC["Descomposición STL"]
    S --> M1["tslm: tendencia + estación"]
    S --> M2["ETS"]
    S --> M3["ARIMA"]
    M1 --> R["Residuos y exactitud en prueba"]
    M2 --> R
    M3 --> R
    R --> F["Pronóstico con intervalos"]
```

Lectura del diagrama: de una misma serie se obtienen tres modelos candidatos; cada uno se revisa por sus residuos y se compara en datos de prueba; el elegido produce el pronóstico final con intervalos.

### 2.2 Proyección de tendencia y estacionalidad

La **tendencia lineal** se modela como $T_t=\beta_0+\beta_1 t$ y se proyecta extendiendo $t$. La **estacionalidad** se representa con índices estacionales o con variables indicadoras por mes. Un pronóstico de punto sin intervalo es incompleto: el **intervalo de predicción** (por ejemplo, al 95 %) comunica el rango plausible y crece con el horizonte.

`tslm(serie ~ trend + season)` ajusta tendencia más estacionalidad mensual como regresión sobre la serie. `forecast(modelo, h = 12)` entrega pronóstico y bandas de 80 % y 95 % para los próximos 12 meses.

### 2.3 Descomposición de series de tiempo

**Descomponer** una serie es estimar por separado $T_t$, $S_t$ e $I_t$. La descomposición clásica usa promedios móviles centrados; **STL** (*Seasonal and Trend decomposition using Loess*) es más robusta, permite que la estacionalidad cambie con el tiempo y tolera atípicos. Si la amplitud estacional crece con el nivel conviene un modelo multiplicativo o aplicar logaritmo antes de descomponer.

`stl(log(serie), s.window = "periodic")` separa la serie en componentes; graficarlos muestra si la tendencia es estable y qué meses concentran la estacionalidad.

### 2.4 Modelos de series de tiempo: ETS y ARIMA

Los modelos de **suavizamiento exponencial de espacio de estados (ETS)** generalizan Holt-Winters y se eligen automáticamente por criterio de información. Los modelos **ARIMA**$(p,d,q)(P,D,Q)_m$ combinan términos autorregresivos, diferenciación para lograr estacionariedad y medias móviles de los errores. Se requiere que la serie sea estacionaria (se revisa con la prueba de Dickey-Fuller aumentada) y que los residuos se parezcan a ruido blanco (prueba de Ljung-Box). Para elegir entre modelos se comparan AIC y, sobre todo, el error en datos de prueba.

`auto.arima(entr)` y `ets(entr)` proponen modelos; `checkresiduals()` verifica los residuos y `accuracy()` los compara con el Holt-Winters de la S6 sobre los mismos 12 meses reservados.

## 3. Aplica: actividad práctica guiada

Tiempo: 2h.

**Actividad:** Desarrollar el caso de estudio usando análisis de pronóstico para el comportamiento futuro de las variables en el tiempo (Producto de la sesión en 1.4).

**Propósito de la actividad:** Elegir con evidencia un modelo de pronóstico y expresar la incertidumbre del resultado.

**Orientaciones metodológicas:** Trabaja en parejas; cada persona ajusta un modelo distinto y ambos comparan resultados con la misma partición.

**Actividades para realizar:**

- **3.1** Verificar el punto de partida.
- **3.2** Ajustar tres modelos y revisar residuos.
- **3.3** Comparar en datos de prueba y pronosticar.

### 3.1 Verificar el punto de partida

Reutiliza la partición de la S6:

```r
library(forecast); library(tseries)
entr <- window(serie, end = c(2024, 12)); prue <- window(serie, start = c(2025, 1))
autoplot(stl(log(entr), s.window = "periodic"))
adf.test(diff(entr, lag = 12))
```

**Producto del paso:** descomposición STL graficada y resultado de la prueba de estacionariedad.

### 3.2 Ajustar tres modelos y revisar residuos

```r
m_lm    <- tslm(entr ~ trend + season)
m_ets   <- ets(entr)
m_arima <- auto.arima(entr)
checkresiduals(m_arima)      # incluye Ljung-Box
checkresiduals(m_ets)
```

**Producto del paso:** resumen de cada modelo y conclusión sobre sus residuos.

**Error frecuente:** la prueba de Ljung-Box rechaza el ruido blanco; el modelo no captó toda la estructura y debe revisarse.

### 3.3 Comparar en datos de prueba y pronosticar

```r
list(lm = m_lm, ets = m_ets, arima = m_arima) |>
  lapply(\(m) accuracy(forecast(m, h = 12), prue)[2, c("MAE", "RMSE", "MAPE")])
final <- auto.arima(serie)
autoplot(forecast(final, h = 12, level = c(80, 95)))
```

El modelo final se reajusta con toda la serie solo después de haber elegido el tipo de modelo en la prueba.

**Producto del paso:** tabla comparativa de exactitud y pronóstico final a 12 meses con intervalos.

**Evidencia de aprendizaje:** Descomposición, tres modelos con revisión de residuos, comparación de exactitud y pronóstico con intervalos (refleja el 1.4).

## 4. Crea: actividad autónoma

Tiempo: 3h fuera del aula.

### 4.1 Actividad

Aplica y valida el análisis de pronóstico para el caso asociado al producto de la unidad, para analizar el comportamiento futuro de las variables en el tiempo.

1. Descompón la serie de tu caso e interpreta tendencia y estacionalidad.
2. Ajusta ETS y ARIMA, revisa sus residuos y compáralos en datos de prueba.
3. Genera el pronóstico final con intervalos y explica su uso en una decisión del negocio.

### 4.2 Propósito

Completar la parte de series de tiempo del Caso de Estudio de modelos de proyección

Esta actividad autónoma se desarrolla sobre el proyecto de fin de curso del equipo. El producto de la unidad se construye por acumulación de los avances de cada sesión; por eso, la evidencia de esta sesión debe incorporarse a la documentación del proyecto.

### 4.3 Indicaciones

Entrega un PDF con el siguiente nombre:

```text
S07_Equipo##_ApellidoNombre.pdf
```

Cada captura de pantalla del informe debe mostrar, sin recortar, el reloj del sistema (fecha y hora) y tu usuario o foto de perfil (Windows, RStudio o navegador) visibles en pantalla.

#### 4.3.1 Estructura del informe

**Datos del estudiante:** nombre, equipo, sesión, rol o aporte realizado, link de GitHub.

**Evidencia técnica:** capturas con una breve explicación, organizadas en los mismos bloques de la rúbrica (4.6).

**Error o hallazgo:** un error real diagnosticado.

**Reflexión técnica breve** (5 a 8 líneas):

```text
¿Qué decisión de negocio cambiaría si el límite inferior del intervalo de predicción fuera el escenario real?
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
- La partición entrenamiento y prueba se declara y se respeta.
- Se revisan los residuos de cada modelo.
- El pronóstico final incluye intervalos de predicción interpretados.
- Cada captura muestra reloj y usuario o perfil; las fechas son coherentes con los commits de GitHub.
- Incluye un error o hallazgo, la reflexión y el Anexo de feedback.

### 4.5 Preguntas de defensa

1. ¿Qué dice la descomposición sobre la estacionalidad de tu serie?
2. ¿Por qué elegiste ese modelo y qué riesgo conserva?

### 4.6 Rúbrica de evaluación

**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso (%) | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Nivel obtenido |
|---|---:|---|---|---|---|---:|
| 1. Descomposición y proyección de componentes* | 25 | La descomposición de la serie y la proyección de tendencia y estacionalidad: completo y correcto, con código y resultados verificables en las capturas. | La descomposición de la serie y la proyección de tendencia y estacionalidad: correcto, con una omisión o imprecisión menor. | La descomposición de la serie y la proyección de tendencia y estacionalidad: parcial; faltan resultados o su justificación. | La descomposición de la serie y la proyección de tendencia y estacionalidad: ausente, incorrecto o no reproducible. | |
| 2. Modelos ETS y ARIMA con residuos* | 25 | El ajuste de modelos y la revisión de sus residuos: completo y correcto, con código y resultados verificables en las capturas. | El ajuste de modelos y la revisión de sus residuos: correcto, con una omisión o imprecisión menor. | El ajuste de modelos y la revisión de sus residuos: parcial; faltan resultados o su justificación. | El ajuste de modelos y la revisión de sus residuos: ausente, incorrecto o no reproducible. | |
| 3. Comparación y pronóstico con intervalos* | 25 | La comparación en datos de prueba y el pronóstico con intervalos: completo y correcto, con código y resultados verificables en las capturas. | La comparación en datos de prueba y el pronóstico con intervalos: correcto, con una omisión o imprecisión menor. | La comparación en datos de prueba y el pronóstico con intervalos: parcial; faltan resultados o su justificación. | La comparación en datos de prueba y el pronóstico con intervalos: ausente, incorrecto o no reproducible. | |
| 4. Comprensión de la descomposición y los modelos de pronóstico* | 25 | Explica con precisión y con ejemplos propios la descomposición y los modelos de pronóstico, y responde las preguntas de defensa. | Explica correctamente la descomposición y los modelos de pronóstico, con ejemplos genéricos. | Explica la descomposición y los modelos de pronóstico de forma parcial o solo repite la guía. | No logra explicar la descomposición y los modelos de pronóstico ni sustentar lo entregado. | |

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

**Resumen breve:** Descompusiste la serie, ajustaste modelos de tendencia y estacionalidad, ETS y ARIMA, revisaste residuos y comunicaste el pronóstico con intervalos de predicción.

**Dinámica participativa:** Cada pareja defiende en 1 minuto por qué su modelo es mejor que el de la pareja vecina, con una cifra de la tabla de exactitud.

**Metacognición:** ¿Qué evidencia usarías para convencer a un gerente de que confíe en este pronóstico?

**Proyección:** En la S8 pasarás de pronosticar con la propia serie a explicar una variable con otras mediante regresión múltiple.

## Bibliografía

- Hair, J. F., Jr., Black, W. C., Babin, B. J., & Anderson, R. E. (2010). *Multivariate data analysis* (7.ª ed.). Pearson Prentice Hall.
- Hernández, F. (s. f.). *Modelos de regresión con R*. https://fhernanb.github.io/libro_regresion/index.html
- Cleff, T. (2019). *Applied statistics and multivariate data analysis for business and economics*. Springer Nature Switzerland.
- Wickham, H., & Grolemund, G. (2017). *R for data science: Import, tidy, transform, visualize, and model data*. O’Reilly Media.
