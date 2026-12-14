# Análisis Multivariado

Curso de la EP Ingeniería de Sistemas (ciclo 7, 3 créditos) de la Universidad Peruana Unión. Los estudiantes construyen un **portafolio de proyectos de análisis multivariado** en RStudio: un caso descriptivo y exploratorio, un caso de proyección y un caso de pronóstico con redes neuronales, más un artículo empírico bajo la metodología IMRAD.

**Repositorio:** [upeu271/271amv-corp-portafolio](https://github.com/upeu271/271amv-corp-portafolio)

## Producto del curso

Producto del curso = portafolio de los productos U1, U2 y U3, más el artículo de la U4:

```text
PORTAFOLIO DE PROYECTOS DE ANÁLISIS MULTIVARIADO
  1. Proyecto de análisis descriptivo y exploratorio en RStudio      (Producto U1)
  2. Proyecto de análisis de proyección y tendencia en RStudio       (Producto U2)
  3. Proyecto de pronóstico con redes neuronales artificiales en RStudio (Producto U3)
  + Informe ejecutivo de cada caso, presentación, bases de datos y archivos del proyecto
  + Artículo empírico IMRAD (Producto U4)
```

Resultado esperado del curso: diseña y evalúa soluciones a problemas de analítica descriptiva, explicativa, predictiva y prescriptiva, bajo modelos econométricos validando inferencialmente; además diseña y evalúa sistemas, componentes o procesos que usan los sistemas inteligentes bajo modelos predictivos.

## Contenido

### U1: Modelos descriptivos y exploratorios

Producto U1: Caso de estudio modelos descriptivos

Resultado esperado U1: al finalizar la unidad el estudiante comprende y aplica los modelos descriptivos y exploratorios a casos de estudio.

| Sesión | Tema (sílabo) | Técnica | Trabajo principal |
|---|---|---|---|
| [S1](sesiones/S01_Analisis_exploratorio.md) | Análisis exploratorio de datos | Exploración, ausentes, atípicos y supuestos | Diagnóstico y requerimientos |
| [S2](sesiones/S02_Analisis_descriptivo.md) | Análisis descriptivo de datos | Tratamiento de datos, prueba t y correlaciones | Dataset limpio y descriptivo |
| [S3](sesiones/S03_Analisis_factorial_PCA.md) | Análisis Factorial | PCA y análisis factorial | Reducción de dimensiones |
| [S4](sesiones/S04_Clustering.md) | Modelos de Clustering | Clustering jerárquico y k-means | Perfiles de grupos |
| [S5](sesiones/S05_Evaluacion_Unidad_1.md) | Evaluación de la Unidad I | Evaluación de la unidad | Informe, video y sustentación |

### U2: Modelos de proyección

Producto U2: Caso de estudio modelos de proyección

Resultado esperado U2: al finalizar la unidad el estudiante comprende y aplica los modelos de proyección a casos de estudios en el área de ingeniería.

| Sesión | Tema (sílabo) | Técnica | Trabajo principal |
|---|---|---|---|
| [S6](sesiones/S06_Series_de_tiempo.md) | Análisis de series de tiempo | Series de tiempo y suavizamiento | Patrones y exactitud |
| [S7](sesiones/S07_Pronosticos.md) | Pronósticos. Proyección de tendencias, estacionalidad y tendencias, descomposición de series de tiempo, modelos de series de tiempo. Análisis de series de tiempo en pronósticos | Descomposición, ETS y ARIMA | Pronóstico con intervalos |
| [S8](sesiones/S08_Regresion_multiple.md) | Regresión Múltiple | Regresión múltiple | Mínimos cuadrados y $R^2$ |
| [S9](sesiones/S09_Validacion_regresion.md) | Validación de modelos de regresión múltiple | Validación de la regresión | Supuestos y predicción |
| [S10](sesiones/S10_Evaluacion_Unidad_2.md) | Evaluación de la Unidad II | Evaluación de la unidad | Informe, video y sustentación |

### U3: Pronóstico con redes neuronales

Producto U3: Caso de estudio modelos de redes neuronales

Resultado esperado U3: al finalizar la unidad el estudiante comprende y aplica los modelos de pronóstico con redes neuronales a casos de estudios en el área de ingeniería.

| Sesión | Tema (sílabo) | Técnica | Trabajo principal |
|---|---|---|---|
| [S11](sesiones/S11_Optimizacion.md) | Optimización | Optimización | Descenso, Newton y gradiente conjugado |
| [S12](sesiones/S12_Redes_neuronales.md) | Redes Neuronales | Redes neuronales | Neurona, transferencia y topología |
| [S13](sesiones/S13_Perceptrones.md) | Perceptrones | Perceptrones | Perceptrón, ADALINE y MLP |
| [S14](sesiones/S14_Redes_convolucionales.md) | Redes neuronales convolucionales. Modelo de redes neuronales convolucionales. Matriz de confusión y métricas de desempeño | Redes convolucionales | CNN y matriz de confusión |
| [S15](sesiones/S15_Evaluacion_Unidad_3.md) | Evaluación de la Unidad III | Examen final | Informe, video y sustentación |

### U4: Artículo empírico

Producto U4: Artículo empírico (Jornada Científica)

Resultado esperado U4: elaborar y diseñar un artículo empírico basado en la metodología IMRAD.

| Sesión | Tema (sílabo) | Técnica | Trabajo principal |
|---|---|---|---|
| [S16](sesiones/S16_Articulo_empirico.md) | Metodología de elaboración del artículo empírico. Participación en la Jornada Científica 30% - Curso articulado de Investigación | Artículo empírico IMRAD | Redacción y Jornada Científica |

## Arquitectura del portafolio

```mermaid
flowchart TB
    D[("Dataset del caso de negocio")] --> U1["U1: PCA y clustering"]
    D --> U2["U2: series de tiempo y regresión"]
    D --> U3["U3: redes neuronales"]
    U1 --> P["Portafolio en RStudio"]
    U2 --> P
    U3 --> P
    P --> A["U4: artículo IMRAD"]
    A --> J["Jornada Científica"]
```

## Enlaces

- [Sílabo 2026-2](silabo_curso_2026_2.md)
- [Guía de Proyecto Sello](proyecto-sello/index.md)
- [Datos y scripts de ejemplo](https://github.com/upeu271/271amv-corp-portafolio/tree/main/portafolio)
