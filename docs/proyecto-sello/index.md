# Guía del Proyecto Sello de Análisis Multivariado

## 1. Propósito

El Proyecto Sello integra las sesiones de **Análisis Multivariado** alrededor de un solo producto construido de manera progresiva: el portafolio de proyectos de análisis multivariado de un caso de negocio real del equipo.

### Competencia o capacidad del proyecto

Diseña y evalúa soluciones a problemas de analítica descriptiva, explicativa, predictiva y prescriptiva, bajo modelos econométricos validando inferencialmente, y diseña y evalúa sistemas, componentes o procesos que usan los sistemas inteligentes bajo modelos predictivos.

### Competencias relacionadas

| Código | Competencia | Relación con el proyecto |
|---|---|---|
| CDIA 1.1 | Ciencia de Datos e Inteligencia Artificial: diseña y gestiona sistemas inteligentes basándose en metodologías, estándares y herramientas a fin de lograr estrategias de mejora para la organización. | Define requerimientos, construye el dataset, genera modelos de inteligencia analítica y analiza los datos en los tres casos de estudio. |
| INV 1.1 | Investigación e Innovación: desarrolla y aplica habilidades de investigación científica y formativa, y la capacidad de innovar de manera ética y basada en principios bíblico-cristianos. | Redacta el informe académico de cada caso y el artículo empírico IMRAD. |

*Los códigos CDIA 1.1 e INV 1.1 son abreviaturas de esta guía; el sílabo numera solo la dimensión (1.1) de cada competencia.*

## 2. El Proyecto

Cada equipo elige **un caso de negocio con datos reales o realistas** (ventas, producción, salud pública, educación, agricultura, finanzas, etc.) y construye con él tres casos de estudio en RStudio, uno por unidad, más un artículo:

1. **U1, descriptivo y exploratorio:** preparación del dataset, PCA, análisis factorial y clustering.
2. **U2, proyección:** series de tiempo, pronósticos y regresión múltiple validada.
3. **U3, redes neuronales:** optimización, perceptrón multicapa, ADALINE y red convolucional, evaluados con matriz de confusión.
4. **U4, artículo empírico:** artículo IMRAD basado en uno de los tres casos, para la Jornada Científica.

Cada caso se entrega con un informe académico, los archivos y la base de datos usados, y un video de máximo 10 minutos subido a YouTube. El repositorio incluye un caso guía ilustrativo (la *Cooperativa Café del Valle*, organización ficticia) con datos sintéticos en [`portafolio/datos-ejemplo`](https://github.com/upeu271/271amv-corp-portafolio/tree/main/portafolio/datos-ejemplo).

No se considera Proyecto Sello:

- Un conjunto de scripts sin informe, sin interpretación de negocio o sin datos que permitan reproducirlo.
- Modelos aplicados sin verificar supuestos ni validar con datos de prueba.
- Un producto que el estudiante no pueda defender técnicamente.

## 3. Evolución del Proyecto

| Unidad | Temas principales | Evolución del proyecto |
|---|---|---|
| Unidad 1 | EDA, ausentes y atípicos, prueba t, correlaciones, PCA, análisis factorial, clustering | Caso de estudio modelos descriptivos |
| Unidad 2 | Series de tiempo, suavizamiento, ETS y ARIMA, regresión múltiple y su validación | Caso de estudio modelos de proyección |
| Unidad 3 | Optimización, neuronas, perceptrones, ADALINE, perceptrón multicapa, CNN, matriz de confusión | Caso de estudio modelos de redes neuronales |
| Unidad 4 | Metodología IMRAD | Artículo empírico para la Jornada Científica |

### Alineamiento por sesiones

| Sesiones | Contenido central | Avance del proyecto |
|---|---|---|
| S1-S4 | Exploración, descriptivo, PCA y clustering. | Requerimientos, dataset limpio, modelo PCA y clustering con reportes. |
| S5 | Evaluación U1. | Informe, video y sustentación del caso descriptivo. |
| S6-S9 | Series de tiempo, pronósticos, regresión múltiple y su validación. | Serie preparada, modelos de pronóstico, regresión validada. |
| S10 | Evaluación U2. | Informe, video y sustentación del caso de proyección. |
| S11-S14 | Optimización, redes neuronales, perceptrones y CNN. | Requerimientos, topología, MLP y CNN evaluados. |
| S15 | Evaluación U3 (examen final). | Informe, video y sustentación del caso de redes neuronales. |
| S16 | Artículo empírico y Jornada Científica. | Artículo IMRAD y exposición con aporte individual verificable. |

## 4. Cronograma

| Hito | Momento | Producto esperado |
|---|---|---|
| S2 | [Brief técnico](brief.md) | Caso de negocio y dataset declarados. |
| S5 | Producto U1 | Caso de estudio modelos descriptivos. |
| S10 | Producto U2 | Caso de estudio modelos de proyección. |
| S15 | Producto U3 | Caso de estudio modelos de redes neuronales. |
| S16 | Producto U4 y cierre | Artículo empírico, Jornada Científica y portafolio final. |

## 5. Repositorio académico y topics

```text
campus-<lima|juliaca|tarapoto>
semestre-2027-1
linea-software
tipo-ps
amv
seccion-g<N>
grupo-<numero>-<nombre-proyecto>
```

Estándar oficial: [topics para repositorios académicos](https://upeuoficial.github.io/planb/anexos/estandar-topics-repositorios/).

## 6. Producto y evaluación por unidad

**Tabla 1. Producto y evaluación por unidad**

| Unidad | Producto | Evaluación |
|---|---|---|
| Unidad 1 | [`u1-producto.md`](u1-producto.md) | [S5](../sesiones/S05_Evaluacion_Unidad_1.md) |
| Unidad 2 | [`u2-producto.md`](u2-producto.md) | [S10](../sesiones/S10_Evaluacion_Unidad_2.md) |
| Unidad 3 | [`u3-producto.md`](u3-producto.md) | [S15](../sesiones/S15_Evaluacion_Unidad_3.md) |
| Unidad 4 (Artículo empírico) | [`u4-producto.md`](u4-producto.md) | [S16](../sesiones/S16_Articulo_empirico.md) |

## 7. Resultado Esperado

Diseña y evalúa soluciones a problemas de analítica descriptiva, explicativa, predictiva y prescriptiva, bajo modelos econométricos validando inferencialmente. Además diseña y evalúa sistemas, componentes o procesos que usan los sistemas inteligentes bajo modelos predictivos.
