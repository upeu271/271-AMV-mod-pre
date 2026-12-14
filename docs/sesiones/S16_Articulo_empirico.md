# S16 - Artículo empírico: metodología IMRAD y Jornada Científica



## 1. Introducción

Tiempo: 20 min.

### 1.1 Presentación de la sesión

Un análisis solo tiene valor si se comunica de forma que otros puedan evaluarlo y reproducirlo. En la comunidad científica ese formato es el artículo empírico bajo la estructura IMRAD: Introducción, Métodos, Resultados y Discusión (con conclusiones). Esta sesión te guía para convertir uno de los tres casos de tu portafolio en un artículo, y para presentarlo en la Jornada Científica del curso articulado de Investigación.

### 1.2 Índice

1. Estructura del artículo empírico (IMRAD).
2. De los resultados del modelo a la redacción científica.
3. Revisión, ética y Jornada Científica.

### 1.3 Propósito de aprendizaje

Al concluir la clase, estarás en condiciones de:

- **Estructurar** un artículo empírico con la metodología IMRAD.
- **Traducir** los resultados de un caso de estudio en tablas, figuras y texto científico.
- **Revisar** coherencia, reproducibilidad y probidad académica de un artículo.
- **Presentar** el artículo en la Jornada Científica.

### 1.4 Producto de sesión

El borrador de un **artículo empírico** en formato IMRAD (Introducción, metodología, resultados, discusión y conclusión) basado en uno de los tres Casos de Estudio, con tablas y figuras en APA 7, referencias y el repositorio de código y datos, listo para la Jornada Científica.

### 1.5 Metodología

**Tabla 1. Metodología de la sesión**

| Actividades a Realizar en el Periodo | Orientaciones generales (Orientaciones Metodológicas) | Material de estudio recomendado |
|---|---|---|
| Revisión previa individual | Elige el caso del portafolio que será tu artículo y lee la sección 2 de esta guía. | Wickham y Grolemund (2017) para reporte reproducible; Wilke (s. f.) para figuras; normas APA 7. |
| Clase presencial | Explicación de IMRAD, revisión cruzada de borradores y recomendaciones del docente. | Pasos 3.1 a 3.3 de esta guía. |
| Evaluación formativa | Entrega del borrador y revisión de la rúbrica de la unidad en `u4-producto.md`. | Indicaciones de entrega (4.3), rúbrica de evaluación (4.6). |

### 1.6 Motivación de la sesión

#### 1.6.1 Caso: El análisis que nadie pudo replicar (caso ilustrativo)

Un equipo de la *Cooperativa Café del Valle* (organización ficticia) presentó un excelente modelo de clasificación en una reunión interna, pero no registró la semilla, la partición de datos ni la versión de los paquetes. Un año después, nadie logra obtener los mismos resultados y la cooperativa no puede defender sus decisiones ante un auditor. Un artículo bien redactado, con repositorio, habría evitado el problema.

**Preguntas de análisis**

**Activación de conocimientos previos**

1. ¿Qué diferencia hay entre una descripción de resultados y su interpretación?

**Comprensión**

1. ¿Qué información debe tener la sección de metodología para que otra persona replique tu análisis?
2. ¿Por qué las limitaciones se declaran en la discusión y no se omiten?

### 1.7 Ubicación en el curso

- Unidad: U4 - Artículo empírico.
- Producto del curso: PORTAFOLIO DE PROYECTOS DE ANÁLISIS MULTIVARIADO.
- Producto de unidad: ARTÍCULO EMPÍRICO.
- Avance del producto en esta sesión: artículo empírico IMRAD redactado y listo para la Jornada Científica.

**Figura 1. Roadmap del producto de la unidad**

```mermaid
flowchart TB
    P0["S16: Artículo IMRAD y Jornada Científica"]
    P0
    classDef done fill:#e8f5e9,stroke:#2e7d32,color:#111;
    classDef today fill:#ffe08a,stroke:#9a6b00,stroke-width:2px,color:#111;
    class P0 today;
```

## 2. Explica

Tiempo: 25 min.

### 2.1 Arquitectura de la sesión

**Figura 2. Del Caso de Estudio al artículo IMRAD**

```mermaid
flowchart TB
    C["Caso de Estudio (U1, U2 o U3)"] --> I["Introducción"]
    C --> M["Metodología"]
    C --> R["Resultados: tablas y figuras"]
    R --> D["Discusión y conclusión"]
    I --> A["Artículo IMRAD"]
    M --> A
    D --> A
    A --> J["Jornada Científica"]
```

Lectura del diagrama: el Caso de Estudio aporta el material para las cuatro secciones; el artículo las integra y se presenta en la Jornada Científica.

### 2.2 Estructura del artículo empírico (IMRAD)

**IMRAD** organiza el artículo en cuatro bloques que responden cuatro preguntas: *¿qué se investiga y por qué?* (**Introducción**: contexto, brecha, objetivo e hipótesis), *¿cómo se hizo?* (**Metodología**: datos, variables, modelos, software y criterios de validación, con suficiente detalle para replicar), *¿qué se encontró?* (**Resultados**: tablas y figuras sin interpretación) y *¿qué significa?* (**Discusión**: interpretación, comparación con la literatura, limitaciones y **conclusión**). Se completan con título, resumen, palabras clave y referencias en estilo APA 7.

Un artículo basado en el Caso de Estudio de clustering puede titularse *Segmentación de productores cafetaleros mediante PCA y k-means*. Su objetivo es identificar tipos de productor; la metodología describe dataset, tratamiento, PCA y criterios de elección de $k$; los resultados presentan perfiles; la discusión los relaciona con la literatura.

### 2.3 De los resultados del modelo a la redacción científica

Cada resultado del análisis se convierte en una tabla o figura numerada (APA 7) y en un párrafo que la describe sin repetirla. La metodología declara el software y los paquetes con su versión, las semillas aleatorias, la partición de datos y las métricas. Los resultados reportan estadísticos con su incertidumbre (intervalos, tamaño del efecto). La discusión distingue lo que los datos muestran de lo que se infiere y declara las limitaciones (tamaño de muestra, representatividad, supuestos violados).

De la S9 se reporta una tabla de coeficientes con intervalos de confianza y una figura de residuos; de la S14 se reporta la matriz de confusión y las métricas por clase. Cada figura incluye leyenda y fuente de los datos.

### 2.4 Revisión, ética y Jornada Científica

Antes de presentar, el artículo se revisa con una lista de verificación: coherencia entre objetivo, método y conclusiones; reproducibilidad (código y datos en el repositorio); citas y referencias; y probidad académica (declaración de uso de herramientas de apoyo, datos anonimizados y consentimiento cuando haya personas). La **Jornada Científica** es el espacio donde cada equipo expone su artículo; su participación aporta el 30 % de la evaluación del curso articulado de Investigación y el producto se evalúa también en este curso.

Cada equipo prepara un resumen de 250 palabras, un póster o una presentación de 8 minutos y responde preguntas del comité. El repositorio de GitHub con código y datos acompaña la exposición.

## 3. Aplica: actividad práctica guiada

Tiempo: 2h.

**Actividad:** Revisar y validar el artículo empírico para realizar recomendaciones (Producto de la sesión en 1.4).

**Propósito de la actividad:** Convertir un análisis en comunicación científica verificable y recibir retroalimentación antes de la Jornada.

**Orientaciones metodológicas:** Trabaja en parejas con revisión cruzada: cada persona evalúa el artículo de la otra con la lista de verificación.

**Actividades para realizar:**

- **3.1** Verificar el punto de partida.
- **3.2** Redactar metodología y resultados.
- **3.3** Discusión, revisión cruzada y recomendaciones.

### 3.1 Verificar el punto de partida

Define el esqueleto del artículo con un archivo R Markdown o Quarto:

```text
Título | Resumen (150-250 palabras) | Palabras clave
1. Introducción  2. Metodología  3. Resultados  4. Discusión  5. Conclusión
Referencias (APA 7)
```

Escribe el objetivo del artículo en una sola oración y la pregunta que responde.

**Producto del paso:** esqueleto del artículo con objetivo y pregunta de investigación.

### 3.2 Redactar metodología y resultados

Documenta datos, variables, tratamiento, modelo, semilla, partición y métricas; luego inserta las tablas y figuras de tu caso con leyenda numerada (APA 7), por ejemplo:

```text
Tabla 1. Perfil de los grupos de productores
Figura 1. Matriz de confusión del modelo en datos de prueba
```

Reporta estadísticos con incertidumbre (intervalos de confianza, tamaño del efecto).

**Producto del paso:** secciones de metodología y resultados con tablas y figuras numeradas.

**Error frecuente:** los resultados incluyen interpretación y la discusión repite números; separa descripción (resultados) de interpretación (discusión).

### 3.3 Discusión, revisión cruzada y recomendaciones

Redacta la discusión con tres partes: interpretación, comparación con al menos tres fuentes, y limitaciones. Intercambia el borrador con tu pareja y completa la lista de verificación: coherencia objetivo-método-conclusión, reproducibilidad, citas y probidad. Registra las recomendaciones recibidas y las que incorporarás.

**Producto del paso:** discusión redactada y lista de verificación con recomendaciones.

**Evidencia de aprendizaje:** Borrador IMRAD con tablas y figuras, lista de verificación y recomendaciones de revisión (refleja el 1.4).

## 4. Crea: actividad autónoma

Tiempo: 3h fuera del aula.

### 4.1 Actividad

Elabora, bajo la metodología IMRAD, tu artículo empírico y exponlo en la Jornada Científica.

1. Completa el artículo con las observaciones de la revisión cruzada.
2. Verifica que el repositorio contiene código, datos y la semilla para reproducir las tablas y figuras.
3. Prepara el resumen y la exposición para la Jornada Científica.

### 4.2 Propósito

Entregar el producto de la Unidad IV y participar en la Jornada Científica del curso articulado de Investigación

Esta actividad autónoma se desarrolla sobre el proyecto de fin de curso del equipo. El producto de la unidad se construye por acumulación de los avances de cada sesión; por eso, la evidencia de esta sesión debe incorporarse a la documentación del proyecto.

### 4.3 Indicaciones

Entrega un PDF con el siguiente nombre:

```text
S16_Equipo##_ApellidoNombre.pdf
```

Cada captura de pantalla del informe debe mostrar, sin recortar, el reloj del sistema (fecha y hora) y tu usuario o foto de perfil (Windows, RStudio o navegador) visibles en pantalla.

#### 4.3.1 Estructura del informe

**Datos del estudiante:** nombre, equipo, sesión, rol o aporte realizado, link de GitHub.

**Evidencia técnica:** capturas con una breve explicación, organizadas en los mismos bloques de la rúbrica (4.6).

**Error o hallazgo:** un error real diagnosticado.

**Reflexión técnica breve** (5 a 8 líneas):

```text
¿Qué limitación de tu estudio es la más relevante y cómo condiciona las conclusiones?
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
- El artículo respeta la estructura IMRAD.
- Cada tabla y figura está numerada y referenciada en el texto.
- El repositorio permite reproducir los resultados.
- Cada captura muestra reloj y usuario o perfil; las fechas son coherentes con los commits de GitHub.
- Incluye un error o hallazgo, la reflexión y el Anexo de feedback.

### 4.5 Preguntas de defensa

1. ¿Cuál es la contribución de tu artículo y a quién le sirve?
2. ¿Qué haría un revisor con tu sección de metodología si intentara replicarla?

### 4.6 Rúbrica de evaluación

**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso (%) | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Nivel obtenido |
|---|---:|---|---|---|---|---:|
| 1. Introducción y metodología* | 25 | La introducción con objetivo y la metodología replicable: completo y correcto, con código y resultados verificables en las capturas. | La introducción con objetivo y la metodología replicable: correcto, con una omisión o imprecisión menor. | La introducción con objetivo y la metodología replicable: parcial; faltan resultados o su justificación. | La introducción con objetivo y la metodología replicable: ausente, incorrecto o no reproducible. | |
| 2. Resultados con tablas y figuras* | 25 | Los resultados con tablas y figuras en APA 7: completo y correcto, con código y resultados verificables en las capturas. | Los resultados con tablas y figuras en APA 7: correcto, con una omisión o imprecisión menor. | Los resultados con tablas y figuras en APA 7: parcial; faltan resultados o su justificación. | Los resultados con tablas y figuras en APA 7: ausente, incorrecto o no reproducible. | |
| 3. Discusión, limitaciones y conclusión* | 25 | La discusión con limitaciones y la conclusión: completo y correcto, con código y resultados verificables en las capturas. | La discusión con limitaciones y la conclusión: correcto, con una omisión o imprecisión menor. | La discusión con limitaciones y la conclusión: parcial; faltan resultados o su justificación. | La discusión con limitaciones y la conclusión: ausente, incorrecto o no reproducible. | |
| 4. Comprensión de la estructura IMRAD* | 25 | Explica con precisión y con ejemplos propios la estructura IMRAD, y responde las preguntas de defensa. | Explica correctamente la estructura IMRAD, con ejemplos genéricos. | Explica la estructura IMRAD de forma parcial o solo repite la guía. | No logra explicar la estructura IMRAD ni sustentar lo entregado. | |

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

**Resumen breve:** Un artículo empírico bajo IMRAD comunica el problema, el método, los resultados y su interpretación de forma replicable. La revisión cruzada y el repositorio reproducible lo hacen verificable.

**Dinámica participativa:** Cada equipo presenta en 90 segundos la contribución de su artículo, y el resto señala una pregunta que haría un revisor.

**Metacognición:** ¿Qué aprendiste sobre tu propio análisis al tener que explicarlo por escrito?

**Proyección:** Cierre del curso: entrega del portafolio final, participación en la Jornada Científica y reflexión individual.

## Bibliografía

- Wickham, H., & Grolemund, G. (2017). *R for data science: Import, tidy, transform, visualize, and model data*. O’Reilly Media.
- Wilke, C. O. (s. f.). *Fundamentals of data visualization*. https://clauswilke.com/dataviz/
- Hair, J. F., Jr., Black, W. C., Babin, B. J., & Anderson, R. E. (2010). *Multivariate data analysis* (7.ª ed.). Pearson Prentice Hall.
- Touchon, J. C. (2021). *Applied statistics with R: A practical guide for the life sciences*. Oxford University Press.
