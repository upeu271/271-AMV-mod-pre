# S3 - Análisis factorial y análisis de componentes principales (PCA)



## 1. Introducción

Tiempo: 20 min.

### 1.1 Presentación de la sesión

Tu dataset tiene diez variables numéricas, varias de ellas correlacionadas entre sí. Describir a cada productor con diez números es difícil; describirlo con dos o tres dimensiones que resuman la mayor parte de la información sería mucho más útil. El análisis de componentes principales (PCA, por sus siglas en inglés) y el análisis factorial hacen exactamente eso. En esta sesión desarrollarás el proceso algebraico y lo aplicarás con R.

### 1.2 Índice

1. Supuestos y adecuación del análisis factorial.
2. Análisis de componentes principales: proceso algebraico.
3. Modelo factorial ortogonal y rotación.

### 1.3 Propósito de aprendizaje

Al concluir la clase, estarás en condiciones de:

- **Verificar** la adecuación de los datos con la matriz de correlaciones, Bartlett y KMO.
- **Desarrollar** el proceso algebraico del PCA: valores propios, vectores propios y puntuaciones.
- **Decidir** el número de componentes con Kaiser, sedimentación y varianza acumulada.
- **Interpretar** un modelo factorial ortogonal con rotación varimax para describir patrones de comportamiento.

### 1.4 Producto de sesión

El script `s03_pca.R` ejecutado sobre el dataset limpio, con las pruebas de Bartlett y KMO, el desarrollo algebraico del PCA verificado con `eigen()`, el gráfico de sedimentación, el biplot y la tabla de cargas rotadas con la interpretación de cada factor.

### 1.5 Metodología

**Tabla 1. Metodología de la sesión**

| Actividades a Realizar en el Periodo | Orientaciones generales (Orientaciones Metodológicas) | Material de estudio recomendado |
|---|---|---|
| Revisión previa individual | Revisa álgebra de matrices (valores y vectores propios) y lee la sección 2 de esta guía. | Hair et al. (2010), cap. 3; Pérez López (2004), cap. de análisis factorial. |
| Clase presencial | Desarrollo algebraico en pizarra con un ejemplo de 3 variables, y taller guiado en RStudio con el dataset limpio. | Pasos 3.1 a 3.3 de esta guía. |
| Evaluación formativa | Entrega del informe en PDF y revisión de la rúbrica 4.6. | Indicaciones de entrega (4.3), rúbrica de evaluación (4.6). |

### 1.6 Motivación de la sesión

#### 1.6.1 Caso: Resumir diez variables en dos ideas (caso ilustrativo)

La gerencia de la *Cooperativa Café del Valle* (organización ficticia) no puede leer una tabla de 300 filas por 12 columnas en su comité mensual. Pide al analista que condense la información en dos o tres dimensiones con nombre propio que cualquier directivo entienda. Si el analista retiene demasiados componentes no resume nada; si retiene muy pocos, pierde diferencias que importan.

**Preguntas de análisis**

**Activación de conocimientos previos**

1. ¿Qué es un vector propio de una matriz y qué mide su valor propio asociado?

**Comprensión**

1. ¿Por qué se estandarizan las variables antes de calcular los componentes principales?
2. ¿En qué se diferencia un componente principal de un factor del modelo factorial?

### 1.7 Ubicación en el curso

- Unidad: U1 - Modelos descriptivos y exploratorios.
- Producto del curso: PORTAFOLIO DE PROYECTOS DE ANÁLISIS MULTIVARIADO.
- Producto de unidad: CASO DE ESTUDIO MODELOS DESCRIPTIVOS.
- Avance del producto en esta sesión: modelo PCA y factorial aplicado al caso de negocio.

**Figura 1. Roadmap del producto de la unidad**

```mermaid
flowchart TB
    P0["S1: Requerimientos y exploración"]
    P1["S2: Dataset limpio y descriptivo"]
    P2["S3: Modelo PCA"]
    P3["S4: Modelo de clustering"]
    P4["S5: Informe y sustentación"]
    P0 --> P1 --> P2 --> P3 --> P4
    classDef done fill:#e8f5e9,stroke:#2e7d32,color:#111;
    classDef today fill:#ffe08a,stroke:#9a6b00,stroke-width:2px,color:#111;
    class P0,P1 done;
    class P2 today;
```

## 2. Explica

Tiempo: 25 min.

### 2.1 Arquitectura de la sesión

**Figura 2. Proceso del análisis de componentes principales y factorial**

```mermaid
flowchart TB
    L[("Dataset limpio")] --> E["Estandarización Z"]
    E --> R["Matriz de correlaciones R"]
    R --> V["Valores y vectores propios"]
    V --> D["Decisión: número de componentes"]
    D --> F["Rotación varimax"]
    F --> N["Interpretación y nombre de factores"]
```

Lectura del diagrama: se parte del dataset limpio estandarizado, se obtiene la matriz de correlaciones, se descompone en valores y vectores propios, se decide cuántos componentes retener y se rotan para interpretarlos.

### 2.2 Supuestos y adecuación del análisis factorial

El análisis factorial y el PCA tienen sentido cuando las variables están correlacionadas. Se verifica con la **matriz de correlaciones**, la **prueba de esfericidad de Bartlett** ($H_0$: la matriz de correlaciones es la identidad; se espera rechazarla) y la medida de adecuación muestral de **Kaiser-Meyer-Olkin (KMO)**, que compara las correlaciones simples con las parciales. Como orientación, $\mathrm{KMO}\ge 0{,}6$ se considera aceptable y valores cercanos a 0,9 son muy buenos. Las variables se **estandarizan** para que la escala no domine el resultado.

Con `cafe_productores_limpio.csv`, `psych::cortest.bartlett()` rechaza la identidad y `psych::KMO()` entrega un valor global aceptable. Si alguna variable tuviera un KMO individual muy bajo, se evaluaría excluirla.

### 2.3 Análisis de componentes principales: proceso algebraico

Sea $\mathbf{Z}$ la matriz de datos estandarizados ($n$ observaciones, $p$ variables) y $\mathbf{R}=\dfrac{1}{n-1}\mathbf{Z}^\top\mathbf{Z}$ su matriz de correlaciones. El PCA resuelve el problema de valores y vectores propios $\mathbf{R}\mathbf{v}_j=\lambda_j\mathbf{v}_j$, con $\lambda_1\ge\lambda_2\ge\dots\ge\lambda_p\ge 0$. Cada vector propio $\mathbf{v}_j$ define un componente, y las puntuaciones son $\mathbf{C}=\mathbf{Z}\mathbf{V}$. La varianza explicada por el componente $j$ es $\lambda_j/p$ (porque $\sum_j\lambda_j=p$ con datos estandarizados). Para decidir cuántos componentes retener se usan el **criterio de Kaiser** ($\lambda_j>1$), el **gráfico de sedimentación** (*scree plot*, buscando el codo) y una varianza acumulada de referencia, por ejemplo $\ge 70\%$.

En R, `prcomp(num, scale. = TRUE)` entrega `sdev^2` (los $\lambda_j$), `rotation` (los $\mathbf{v}_j$) y `x` (las puntuaciones). Verificar a mano que `eigen(cor(num))` produce los mismos valores propios demuestra que el modelo es álgebra lineal y no una caja negra.

### 2.4 Modelo factorial ortogonal y rotación

El **modelo factorial ortogonal** supone $\mathbf{x}=\boldsymbol{\mu}+\boldsymbol{\Lambda}\mathbf{f}+\boldsymbol{\varepsilon}$, con $m<p$ factores comunes no correlacionados, cargas $\boldsymbol{\Lambda}$ y factores específicos $\boldsymbol{\varepsilon}$. La covarianza se descompone en $\boldsymbol{\Sigma}=\boldsymbol{\Lambda}\boldsymbol{\Lambda}^\top+\boldsymbol{\Psi}$, y la **comunalidad** de cada variable, $h_i^2=\sum_j \ell_{ij}^2$, es la parte de su varianza explicada por los factores. Los métodos de estimación más comunes son componentes principales, ejes principales y máxima verosimilitud. La **rotación ortogonal varimax** reorienta los ejes para que cada variable cargue fuerte en un solo factor, lo que facilita nombrar los factores. A diferencia del PCA, el análisis factorial modela explícitamente la varianza común.

En el caso guía, `psych::fa(num, nfactors = 2, rotate = "varimax", fm = "ml")` debería separar un factor de *intensificación agronómica* (fertilizante, costo, rendimiento) de otro de *calidad y altitud* (altitud, puntaje en taza, precio). Nombrar los factores con criterio de negocio es parte del entregable.

## 3. Aplica: actividad práctica guiada

Tiempo: 2h.

**Actividad:** Desarrollar el caso de negocio para encontrar patrones de comportamiento usando el modelo de Análisis de Componentes Principales (Producto de la sesión en 1.4).

**Propósito de la actividad:** Reducir dimensiones de forma justificada y obtener factores interpretables para el caso de negocio.

**Orientaciones metodológicas:** Trabaja en parejas: una persona ejecuta el código y la otra verifica a mano los valores propios con `eigen()`.

**Actividades para realizar:**

- **3.1** Verificar el punto de partida.
- **3.2** Desarrollar el PCA y decidir cuántos componentes retener.
- **3.3** Aplicar el modelo factorial y nombrar los factores.

### 3.1 Verificar el punto de partida

Carga el dataset limpio y comprueba la adecuación:

```r
library(tidyverse); library(psych)
limpio <- read_csv("datos-ejemplo/cafe_productores_limpio.csv")
num <- limpio |> select(where(is.numeric), -id, -acceso_credito, -costo_ha_soles)
cortest.bartlett(cor(num), n = nrow(num))
KMO(num)
```

Se excluye `costo_ha_soles` porque ya está representada por `log_costo`.

**Producto del paso:** resultado de Bartlett y KMO global e individual con la decisión de continuar.

**Error frecuente:** `KMO` devuelve valores muy bajos en una variable; probablemente no se correlaciona con las demás y conviene retirarla del análisis.

### 3.2 Desarrollar el PCA y decidir cuántos componentes retener

Calcula los componentes y verifica el álgebra:

```r
pca <- prcomp(num, scale. = TRUE)
summary(pca)
eigen(cor(num))$values        # coincide con pca$sdev^2

library(factoextra)
fviz_eig(pca, addlabels = TRUE)         # sedimentación
fviz_pca_biplot(pca, repel = TRUE)
fviz_pca_var(pca, col.var = "contrib")
```

Registra cuántos $\lambda_j>1$ hay, dónde está el codo y cuánta varianza acumulada logran.

**Producto del paso:** tabla de valores propios, varianza explicada y acumulada, scree plot y biplot con la decisión del número de componentes.

**Error frecuente:** el PCA se aplica sin `scale. = TRUE` y la variable de mayor escala domina el primer componente.

### 3.3 Aplicar el modelo factorial y nombrar los factores

Estima factores con rotación varimax:

```r
fa_res <- fa(num, nfactors = 2, rotate = "varimax", fm = "ml")
print(fa_res$loadings, cutoff = 0.4)
fa_res$communality

limpio_pc <- bind_cols(limpio, as_tibble(pca$x[, 1:2]))
write_csv(limpio_pc, "datos-ejemplo/cafe_productores_pca.csv")
```

Nombra cada factor según las variables con cargas altas y explica qué significa para la cooperativa. Las puntuaciones guardadas serán la entrada del clustering en la S4.

**Producto del paso:** tabla de cargas rotadas, comunalidades, nombre e interpretación de cada factor y archivo con las puntuaciones.

**Evidencia de aprendizaje:** Informe con el desarrollo algebraico verificado, la decisión de componentes, las cargas rotadas interpretadas y las puntuaciones guardadas (refleja el 1.4).

## 4. Crea: actividad autónoma

Tiempo: 3h fuera del aula.

### 4.1 Actividad

Explica el funcionamiento del modelo de Análisis de Componentes Principales (PCA) y aplícalo al caso de negocio de tu equipo usando software estadístico.

1. Verifica la adecuación de tus variables con Bartlett y KMO y excluye las que no corresponda.
2. Calcula el PCA, justifica el número de componentes con tres criterios y compara con `eigen()`.
3. Estima el modelo factorial con varimax, nombra los factores y guarda las puntuaciones para la S4.

### 4.2 Propósito

Obtener la reducción de dimensiones del Caso de Estudio y su interpretación de negocio, que alimentará el clustering

Esta actividad autónoma se desarrolla sobre el proyecto de fin de curso del equipo. El producto de la unidad se construye por acumulación de los avances de cada sesión; por eso, la evidencia de esta sesión debe incorporarse a la documentación del proyecto.

### 4.3 Indicaciones

Entrega un PDF con el siguiente nombre:

```text
S03_Equipo##_ApellidoNombre.pdf
```

Cada captura de pantalla del informe debe mostrar, sin recortar, el reloj del sistema (fecha y hora) y tu usuario o foto de perfil (Windows, RStudio o navegador) visibles en pantalla.

#### 4.3.1 Estructura del informe

**Datos del estudiante:** nombre, equipo, sesión, rol o aporte realizado, link de GitHub.

**Evidencia técnica:** capturas con una breve explicación, organizadas en los mismos bloques de la rúbrica (4.6).

**Error o hallazgo:** un error real diagnosticado.

**Reflexión técnica breve** (5 a 8 líneas):

```text
¿Qué información pierdes al retener solo los primeros componentes y por qué esa pérdida es aceptable (o no) en tu caso?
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
- Se informa Bartlett y KMO antes de aplicar el modelo.
- El número de componentes se justifica con al menos dos criterios.
- Cada factor tiene un nombre y una interpretación en el lenguaje del negocio.
- Cada captura muestra reloj y usuario o perfil; las fechas son coherentes con los commits de GitHub.
- Incluye un error o hallazgo, la reflexión y el Anexo de feedback.

### 4.5 Preguntas de defensa

1. Explica con tus palabras qué representan los valores y vectores propios de la matriz de correlaciones.
2. ¿Qué cambia en la interpretación si no rotas los factores?

### 4.6 Rúbrica de evaluación

**Tabla 2. Rúbrica de evaluación**

| Criterio | Peso (%) | A (20 pts) | B (15 pts) | C (10 pts) | D (5 pts) | Nivel obtenido |
|---|---:|---|---|---|---|---:|
| 1. Verificación de supuestos (Bartlett y KMO)* | 25 | La verificación de adecuación con Bartlett y KMO: completo y correcto, con código y resultados verificables en las capturas. | La verificación de adecuación con Bartlett y KMO: correcto, con una omisión o imprecisión menor. | La verificación de adecuación con Bartlett y KMO: parcial; faltan resultados o su justificación. | La verificación de adecuación con Bartlett y KMO: ausente, incorrecto o no reproducible. | |
| 2. Desarrollo algebraico y decisión de componentes* | 25 | El cálculo de valores propios, la varianza explicada y la decisión del número de componentes: completo y correcto, con código y resultados verificables en las capturas. | El cálculo de valores propios, la varianza explicada y la decisión del número de componentes: correcto, con una omisión o imprecisión menor. | El cálculo de valores propios, la varianza explicada y la decisión del número de componentes: parcial; faltan resultados o su justificación. | El cálculo de valores propios, la varianza explicada y la decisión del número de componentes: ausente, incorrecto o no reproducible. | |
| 3. Interpretación de factores* | 25 | La tabla de cargas rotadas y el nombre de cada factor: completo y correcto, con código y resultados verificables en las capturas. | La tabla de cargas rotadas y el nombre de cada factor: correcto, con una omisión o imprecisión menor. | La tabla de cargas rotadas y el nombre de cada factor: parcial; faltan resultados o su justificación. | La tabla de cargas rotadas y el nombre de cada factor: ausente, incorrecto o no reproducible. | |
| 4. Comprensión de el análisis de componentes principales y el modelo factorial* | 25 | Explica con precisión y con ejemplos propios el análisis de componentes principales y el modelo factorial, y responde las preguntas de defensa. | Explica correctamente el análisis de componentes principales y el modelo factorial, con ejemplos genéricos. | Explica el análisis de componentes principales y el modelo factorial de forma parcial o solo repite la guía. | No logra explicar el análisis de componentes principales y el modelo factorial ni sustentar lo entregado. | |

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

**Resumen breve:** Convertiste diez variables correlacionadas en pocas dimensiones interpretables. El PCA descompone la matriz de correlaciones en valores y vectores propios; el modelo factorial con rotación facilita nombrar los factores.

**Dinámica participativa:** En grupos de cuatro, cada persona propone un nombre para el primer factor y el grupo vota cuál refleja mejor las cargas.

**Metacognición:** ¿Qué parte del desarrollo algebraico te quedó clara y cuál necesitarías repasar?

**Proyección:** En la S4 agruparás a los productores con modelos de clustering, usando las puntuaciones factoriales como entrada.

## Bibliografía

- Hair, J. F., Jr., Black, W. C., Babin, B. J., & Anderson, R. E. (2010). *Multivariate data analysis* (7.ª ed.). Pearson Prentice Hall.
- Pérez López, C. (2004). *Técnicas de análisis multivariante de datos: Aplicaciones con SPSS*. Pearson Educación.
- Tabachnick, B. G., & Fidell, L. S. (2014). *Using multivariate statistics* (6.ª ed.). Pearson.
- Cuadras, C. M. (2019). *Nuevos métodos de análisis multivariante*. CMC Editions.
