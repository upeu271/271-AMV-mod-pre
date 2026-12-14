# S10 - Evaluación de la Unidad II

## 1. Propósito de la evaluación

Esta sesión no enseña contenido nuevo: cierra la Unidad II de **Análisis Multivariado**. El sílabo (sesión 5, del 19/05/2024 al 25/05/2024) define dos actividades:

1. Resolver la evaluación teórico-práctica de los temas de la Unidad II (sesiones S6-S9).
2. Presentar y sustentar el **CASO DE ESTUDIO MODELOS DE PROYECCIÓN**.

Pesos en la nota final: evaluación de sesiones 5 % y evaluación del producto 20 %.

## 2. Producto evaluado

Del sílabo, el producto de la Unidad II es:

> **CASO DE ESTUDIO MODELOS DE PROYECCIÓN.** Los entregables del Caso de Estudio son: 1. Requerimientos bien definidos; 2. El Dataset considerando las variables del caso de estudio; 3. Desarrollo del proceso algebraico de los modelos de proyección; 4. Resultados del análisis del dataset bajo los modelos de proyección usando un software estadístico. Estos entregables deben estar organizados en un informe académico adjuntando los archivos que se han utilizado. Nota: Para presentar su Caso de Estudio debe grabar un video no más de 10 minutos y subirlo a YouTube.

El producto completo vive en [`u2-producto.md`](../proyecto-sello/u2-producto.md).

### Lo que acumulaste sesión por sesión

**Tabla 1. De la sesión al producto evaluado**

| Sesión | Qué produjiste en tu proyecto | Dónde queda en el producto |
|---|---|---|
| S6 | Serie de tiempo, patrones y suavizamiento | Sección 3 (desarrollo de los modelos) y sección 2 (dataset temporal) |
| S7 | Descomposición, ETS y ARIMA con pronóstico | Sección 3 (modelos de pronóstico) y sección 4 (resultados) |
| S8 | Regresión múltiple por mínimos cuadrados | Sección 3 (proceso algebraico) y sección 4 (resultados) |
| S9 | Validación de la regresión y predicción con intervalos | Sección 5 (validación con reportes y gráficos) |

## 3. Evaluación teórico-práctica (S6-S9)

El docente puede tomarla escrita, oral o mixta.

**Tabla 2. Temario**

| Sesión | Tema | Qué puede evaluar el docente |
|---|---|---|
| S6 | Series de tiempo | Componentes de una serie, promedios móviles, suavizamiento exponencial, MAE, RMSE y MAPE |
| S7 | Pronósticos | STL, ETS, ARIMA, residuos e intervalos de predicción |
| S8 | Regresión múltiple | Ecuaciones normales, interpretación de coeficientes, $R^2$ y $R^2$ ajustado |
| S9 | Validación de la regresión | Pruebas F y t, supuestos, VIF, error en datos de prueba y predicción |

Preguntas de referencia:

1. Con tu pronóstico a 12 meses, ¿cómo interpretas el intervalo de predicción de un mes concreto?
2. Deduce $\hat{\boldsymbol{\beta}}$ y muestra en tu proyecto que coincide con `lm()`.
3. ¿Qué supuesto de tu regresión resultó más débil y qué hiciste al respecto?

## 4. Sustentación

**Tabla 3. Distribución de tiempo por integrante**

| Momento | Tiempo | Propósito |
|---|---:|---|
| Presentación técnica | 8 min | Explicar el producto, las decisiones y su evolución. |
| Demo técnica | 5 min | Ejecutar en vivo el análisis en RStudio, con un caso de éxito y uno de error. |
| Preguntas individuales | 5 min | Verificar dominio y aporte propio (Tabla 2). |

**Tabla 4. Entregables obligatorios**

| Entregable | Evidencia mínima | Criterio de aceptación |
|---|---|---|
| Producto de unidad | `u2-producto.md` adaptado al caso del equipo, en un informe académico | Coherente con el sílabo y con lo ejecutable. |
| Repositorio y documentación | Código R, dataset, topics académicos y documentación publicada | Reproducible por otra persona. |
| Sustentación individual | Video del Caso de Estudio (máximo 10 minutos, en YouTube) y defensa | Autoría demostrada. |

Criterios mínimos de aceptación:

- El informe contiene las cuatro entregas del sílabo: requerimientos, dataset, desarrollo algebraico y resultados con software estadístico.
- Cada integrante responde individualmente al menos una pregunta de la Tabla 2.

## 5. Rúbrica de evaluación

La rúbrica (criterios cita literal del sílabo) vive en [`u2-producto.md`](../proyecto-sello/u2-producto.md); no se duplica aquí.
