# S9 - Validación de modelos de regresión múltiple: significancia, supuestos y predicción



## 1. Introducción

Tiempo: 20 min.

### 1.1 Presentación de la sesión

Un modelo que ajusta bien no es necesariamente un modelo válido. Para usarlo en decisiones hay que comprobar que los coeficientes son estadísticamente significativos, que los residuos cumplen los supuestos del modelo y que predice bien datos que no vio. Esta sesión te lleva por ese proceso de validación inferencial y por el uso de la ecuación estimada para estimar y predecir.

### 1.2 Índice

1. Pruebas de significancia del modelo.
2. Contrastación de supuestos sobre los residuos.
3. Validación de resultados, estimación y predicción.

### 1.3 Propósito de aprendizaje

Al concluir la clase, estarás en condiciones de:

- **Contrastar** la significancia global e individual del modelo con las pruebas F y t.
- **Verificar** los supuestos sobre los residuos con pruebas y gráficos.
- **Predecir** con la ecuación estimada, con intervalos de confianza y de predicción.
- **Validar** el modelo con datos de prueba y decidir si es utilizable.

### 1.4 Producto de sesión

El script `s09_validacion.R` con las pruebas F y t, el diagnóstico de supuestos (Breusch-Pagan, Durbin-Watson, Shapiro-Wilk, VIF), la validación en datos de prueba y la predicción de un escenario con intervalos.

### 1.5 Metodología

**Tabla 1. Metodología de la sesión**

| Actividades a Realizar en el Periodo | Orientaciones generales (Orientaciones Metodológicas) | Material de estudio recomendado |
|---|---|---|
| Revisión previa individual | Revisa tu modelo de la S8 y lee la sección 2 de esta guía. | McGibney (2023), caps. 4 y 5; Tabachnick y Fidell (2014), cap. 5. |
| Clase presencial | Explicación del proceso de validación y taller guiado sobre el modelo de la S8. | Pasos 3.1 a 3.3 de esta guía. |
| Evaluación formativa | Entrega del informe en PDF y revisión de la rúbrica 4.6. | Indicaciones de entrega (4.3), rúbrica de evaluación (4.6). |

### 1.6 Motivación de la sesión

#### 1.6.1 Caso: El modelo que ajustaba demasiado bien (caso ilustrativo)

El analista de la *Cooperativa Café del Valle* (organización ficticia) entrega un modelo con $R^2$ cercano a 0,95 y la gerencia quiere usarlo ya. Pero los residuos muestran un patrón en el tiempo y el error en los últimos meses es mucho mayor que en el resto. Sin validación, la cooperativa habría tomado decisiones sobre un modelo que no generaliza.

**Preguntas de análisis**

**Activación de conocimientos previos**

1. ¿Qué es un p-valor y cómo se usa para tomar una decisión en una prueba de hipótesis?

**Comprensión**

1. ¿Por qué un $R^2$ alto no demuestra que el modelo sea válido?
2. ¿Qué consecuencia tiene que los residuos estén autocorrelacionados sobre los errores estándar de los coeficientes?

### 1.7 Ubicación en el curso

- Unidad: U2 - Modelos de proyección.
- Producto del curso: PORTAFOLIO DE PROYECTOS DE ANÁLISIS MULTIVARIADO.
- Producto de unidad: CASO DE ESTUDIO MODELOS DE PROYECCIÓN.
- Avance del producto en esta sesión: validación inferencial del modelo de regresión del caso.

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
    class P0,P1,P2 done;
    class P3 today;
```

## 2. Explica

Tiempo: 25 min.

### 2.1 Arquitectura de la sesión

**Figura 2. Proceso de validación del modelo de regresión**

```mermaid
flowchart TB
    M["Modelo lm"] --> S["Pruebas F y t"]
    M --> R["Supuestos de residuos"]
    M --> T["Datos de prueba"]
    S --> D{"¿Modelo válido?"}
    R --> D
    T --> D
    D -->|Sí| P["Estimación y predicción con intervalos"]
    D -->|No| A["Ajustar variables o modelo"]
```

Lectura del diagrama: el modelo se somete a tres revisiones independientes (significancia, supuestos y prueba); solo si las tres lo respaldan se usa para predecir, y en caso contrario se vuelve a ajustar.

### 2.2 Pruebas de significancia del modelo

La **prueba F global** contrasta $H_0:\beta_1=\dots=\beta_k=0$, con $F=\dfrac{\mathrm{SSR}/k}{\mathrm{SSE}/(n-k-1)}$. Las **pruebas t individuales** contrastan $H_0:\beta_j=0$ con $t_j=\hat{\beta}_j/\mathrm{EE}(\hat{\beta}_j)$. Un coeficiente no significativo no se descarta automáticamente: se evalúa con criterio de negocio, colinealidad y el $R^2$ ajustado. Los **intervalos de confianza** de los $\beta_j$ informan la precisión de la estimación.

`summary(mod)` entrega F y t con sus p-valores. Si `temperatura_c` no es significativa, se compara el modelo con y sin ella mediante `anova(mod_reducido, mod)` y el $R^2$ ajustado.

### 2.3 Contrastación de supuestos sobre los residuos

La inferencia de la regresión supone residuos con media cero, **varianza constante** (homocedasticidad, prueba de Breusch-Pagan), **independencia** (en series de tiempo se revisa con Durbin-Watson), **normalidad** (gráfico Q-Q y Shapiro-Wilk) y **ausencia de multicolinealidad** ($\mathrm{VIF}_j>5$ o $>10$ es señal de alerta). También se buscan observaciones influyentes con la distancia de Cook. Cuando un supuesto falla, se transforma la variable, se agregan términos o se cambia de modelo.

`plot(mod)` muestra residuos contra ajustados y Q-Q; `lmtest::bptest(mod)` y `lmtest::dwtest(mod)` formalizan las pruebas; `car::vif(mod)` revisa la colinealidad. En datos mensuales, la autocorrelación de residuos es la falla más probable.

### 2.4 Validación de resultados, estimación y predicción

La **ecuación estimada** $\hat{y}=\hat{\beta}_0+\hat{\beta}_1x_1+\dots+\hat{\beta}_kx_k$ permite estimar el valor medio de $y$ (con intervalo de confianza) y predecir un caso nuevo (con intervalo de predicción, más ancho). La validación se completa con datos de prueba: se calcula RMSE y MAPE sobre observaciones no usadas al estimar. Si el error en prueba es mucho mayor que en entrenamiento, hay sobreajuste.

`predict(mod, newdata, interval = "prediction")` produce la proyección de ventas para un escenario con precio, lluvia, temperatura y tipo de cambio dados. El resultado se reporta junto con su intervalo.

## 3. Aplica: actividad práctica guiada

Tiempo: 2h.

**Actividad:** Desarrollar un caso aplicando el proceso de regresión multilineal para validar inferencialmente el modelo (Producto de la sesión en 1.4).

**Propósito de la actividad:** Decidir con evidencia si el modelo es utilizable y producir predicciones con su incertidumbre.

**Orientaciones metodológicas:** Trabaja en parejas; cada persona revisa un bloque (significancia, supuestos o prueba) y juntos redactan el veredicto.

**Actividades para realizar:**

- **3.1** Verificar el punto de partida.
- **3.2** Contrastar significancia y supuestos.
- **3.3** Validar en prueba y predecir con intervalos.

### 3.1 Verificar el punto de partida

Recupera el modelo de la S8 y separa los datos:

```r
library(tidyverse); library(lmtest); library(car)
v <- read_csv("datos-ejemplo/cafe_ventas_mensuales.csv")
entr <- v |> filter(fecha <  as.Date("2025-01-01"))
prue <- v |> filter(fecha >= as.Date("2025-01-01"))
mod  <- lm(ventas_kg ~ precio_kg_soles + lluvia_mm + temperatura_c + tipo_cambio, data = entr)
```

**Producto del paso:** modelo reajustado con datos de entrenamiento y partición declarada.

### 3.2 Contrastar significancia y supuestos

```r
summary(mod); confint(mod)
bptest(mod)                # varianza constante
dwtest(mod)                # independencia
shapiro.test(residuals(mod))
vif(mod)
par(mfrow = c(2, 2)); plot(mod)
```

Redacta una tabla de supuestos (prueba, resultado, conclusión). Si falla alguno, decide una acción: transformar, agregar la tendencia o un rezago, o cambiar de modelo.

**Producto del paso:** tabla de significancia y de supuestos con la decisión tomada para cada falla.

**Error frecuente:** `dwtest` es significativo; los residuos están autocorrelacionados y los errores estándar no son confiables, por lo que se agregan términos de tendencia o estacionalidad.

### 3.3 Validar en prueba y predecir con intervalos

```r
pred <- predict(mod, newdata = prue, interval = "prediction")
sqrt(mean((prue$ventas_kg - pred[, "fit"])^2))                       # RMSE
mean(abs((prue$ventas_kg - pred[, "fit"]) / prue$ventas_kg)) * 100  # MAPE
nuevo <- tibble(precio_kg_soles = 15, lluvia_mm = 120, temperatura_c = 19, tipo_cambio = 3.8)
predict(mod, nuevo, interval = "prediction")
```

**Producto del paso:** RMSE y MAPE en prueba, comparación con el error de entrenamiento y predicción de un escenario con intervalo.

**Evidencia de aprendizaje:** Veredicto de validación con pruebas, supuestos, error en prueba y predicción con intervalos (refleja el 1.4).

## 4. Crea: actividad autónoma

Tiempo: 3h fuera del aula.

### 4.1 Actividad

Aplica el proceso de validación de la regresión multilineal al caso asociado al producto de la unidad para comprender la metodología del modelo.

1. Valida el modelo de tu caso con pruebas F y t, y revisa sus intervalos de confianza.
2. Comprueba los supuestos sobre los residuos y corrige las fallas que encuentres.
3. Evalúa el modelo con datos de prueba y predice un escenario relevante con intervalo.

### 4.2 Propósito

Completar la validación inferencial del modelo de regresión del Caso de Estudio de proyección

Esta actividad autónoma se desarrolla sobre el proyecto de fin de curso del equipo. El producto de la unidad se construye por acumulación de los avances de cada sesión; por eso, la evidencia de esta sesión debe incorporarse a la documentación del proyecto.

### 4.3 Indicaciones

Entrega un PDF con el siguiente nombre:

```text
S09_Equipo##_ApellidoNombre.pdf
```

Cada captura de pantalla del informe debe mostrar, sin recortar, el reloj del sistema (fecha y hora) y tu usuario o foto de perfil (Windows, RStudio o navegador) visibles en pantalla.

#### 4.3.1 Estructura del informe

**Datos del estudiante:** nombre, equipo, sesión, rol o aporte realizado, link de GitHub.

**Evidencia técnica:** capturas con una breve explicación, organizadas en los mismos bloques de la rúbrica (4.6).

**Error o hallazgo:** un error real diagnosticado.

**Reflexión técnica breve** (5 a 8 líneas):

```text
¿Qué supuesto de tu modelo es el más frágil y qué consecuencia tendría para las decisiones que se tomen con él?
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
- Los supuestos se prueban con al menos una prueba formal y un gráfico.
- El error en prueba se compara con el de entrenamiento.
- Cada predicción incluye su intervalo y su interpretación.
- Cada captura muestra reloj y usuario o perfil; las fechas son coherentes con los commits de GitHub.
- Incluye un error o hallazgo, la reflexión y el Anexo de feedback.

### 4.5 Preguntas de defensa

1. ¿Qué supuesto falló en tu modelo y qué hiciste al respecto?
2. ¿Cuál es la diferencia entre el intervalo de confianza y el de predicción?

### 4.6 Rúbrica de evaluación

**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso (%) | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Nivel obtenido |
|---|---:|---|---|---|---|---:|
| 1. Significancia del modelo* | 25 | Las pruebas F y t con sus intervalos de confianza: completo y correcto, con código y resultados verificables en las capturas. | Las pruebas F y t con sus intervalos de confianza: correcto, con una omisión o imprecisión menor. | Las pruebas F y t con sus intervalos de confianza: parcial; faltan resultados o su justificación. | Las pruebas F y t con sus intervalos de confianza: ausente, incorrecto o no reproducible. | |
| 2. Contraste de supuestos* | 25 | El diagnóstico de residuos y de colinealidad con la acción tomada: completo y correcto, con código y resultados verificables en las capturas. | El diagnóstico de residuos y de colinealidad con la acción tomada: correcto, con una omisión o imprecisión menor. | El diagnóstico de residuos y de colinealidad con la acción tomada: parcial; faltan resultados o su justificación. | El diagnóstico de residuos y de colinealidad con la acción tomada: ausente, incorrecto o no reproducible. | |
| 3. Validación y predicción* | 25 | El error en datos de prueba y la predicción con intervalos: completo y correcto, con código y resultados verificables en las capturas. | El error en datos de prueba y la predicción con intervalos: correcto, con una omisión o imprecisión menor. | El error en datos de prueba y la predicción con intervalos: parcial; faltan resultados o su justificación. | El error en datos de prueba y la predicción con intervalos: ausente, incorrecto o no reproducible. | |
| 4. Comprensión de la validación de modelos de regresión* | 25 | Explica con precisión y con ejemplos propios la validación de modelos de regresión, y responde las preguntas de defensa. | Explica correctamente la validación de modelos de regresión, con ejemplos genéricos. | Explica la validación de modelos de regresión de forma parcial o solo repite la guía. | No logra explicar la validación de modelos de regresión ni sustentar lo entregado. | |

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

**Resumen breve:** Validar un modelo exige probar su significancia, comprobar los supuestos sobre los residuos y medir su error con datos que no vio. Solo entonces se usa la ecuación para estimar y predecir con intervalos.

**Dinámica participativa:** Cada pareja presenta el supuesto más débil de su modelo y el resto propone una forma de corregirlo.

**Metacognición:** ¿Qué evidencia necesitas para confiar en un modelo más allá de su $R^2$?

**Proyección:** En la S10 integrarás series de tiempo y regresión en el informe del Caso de Estudio de proyección y lo sustentarás.

## Bibliografía

- McGibney, D. P. (2023). *Applied linear regression for business analytics with R*. Springer.
- Tabachnick, B. G., & Fidell, L. S. (2014). *Using multivariate statistics* (6.ª ed.). Pearson.
- Hair, J. F., Jr., Black, W. C., Babin, B. J., & Anderson, R. E. (2010). *Multivariate data analysis* (7.ª ed.). Pearson Prentice Hall.
- Hernández, F. (s. f.). *Modelos de regresión con R*. https://fhernanb.github.io/libro_regresion/index.html
