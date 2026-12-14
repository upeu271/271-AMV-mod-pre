<!-- Logo: guarda la imagen en docs/assets/logo.png y quita este comentario.
<p align="center">
  <img src="docs/assets/logo.png" alt="Análisis Multivariado" width="300" />
</p>
-->

<h1 align="center">Análisis Multivariado</h1>

<h3 align="center">Portafolio de proyectos de analítica descriptiva, de proyección<br />y de redes neuronales con R y RStudio</h3>

<p align="center">Proyecto Sello del curso Análisis Multivariado</p>

<p align="center">
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon@v2.16.0/icons/r/r-original.svg" alt="R" height="40" />
  &nbsp;&nbsp;&nbsp;&nbsp;
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon@v2.16.0/icons/git/git-original.svg" alt="Git" height="40" />
  &nbsp;&nbsp;&nbsp;&nbsp;
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon@v2.16.0/icons/github/github-original.svg" alt="GitHub" height="40" />
  &nbsp;&nbsp;&nbsp;&nbsp;
  <img src="https://cdn.jsdelivr.net/gh/devicons/devicon@v2.16.0/icons/python/python-original.svg" alt="Python" height="40" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/R-4.1%2B-276DC3?style=flat-square&logo=r&logoColor=white" alt="R 4.1+" />
  <img src="https://img.shields.io/badge/RStudio-IDE-75AADB?style=flat-square&logo=rstudioide&logoColor=white" alt="RStudio" />
  <img src="https://img.shields.io/badge/Metodolog%C3%ADa-CRISP--DM-1F2937?style=flat-square" alt="CRISP-DM" />
  <img src="https://img.shields.io/badge/Art%C3%ADculo-IMRAD-6DB33F?style=flat-square" alt="IMRAD" />
  <img src="https://img.shields.io/badge/Docs-MkDocs_Material-526CFE?style=flat-square&logo=materialformkdocs&logoColor=white" alt="MkDocs Material" />
  <a href="https://github.com/upeu271/271amv-corp-portafolio/actions/workflows/deploy.yml"><img src="https://github.com/upeu271/271amv-corp-portafolio/actions/workflows/deploy.yml/badge.svg" alt="Publicación del sitio" /></a>
</p>

<p align="center">
  <a href="#descripción-general">Descripción</a> &nbsp;·&nbsp;
  <a href="#casos-del-portafolio">Casos</a> &nbsp;·&nbsp;
  <a href="#roles-del-equipo">Roles</a> &nbsp;·&nbsp;
  <a href="#arquitectura">Arquitectura</a> &nbsp;·&nbsp;
  <a href="#instalación">Instalación</a> &nbsp;·&nbsp;
  <a href="#entregables">Entregables</a> &nbsp;·&nbsp;
  <a href="#equipo">Equipo</a> &nbsp;·&nbsp;
  <a href="https://upeu271.github.io/271amv-corp-portafolio/">Documentación</a>
</p>

---

## Descripción general

**Análisis Multivariado** es un curso de la EP Ingeniería de Sistemas (Facultad de Ingeniería y Arquitectura, Universidad Peruana Unión, ciclo 7, 3 créditos; prerrequisito: Métodos Numéricos). Cada equipo construye, sobre un caso de negocio con datos reales o realistas, un **portafolio de proyectos de análisis multivariado** en RStudio:

- **Analítica descriptiva y exploratoria (U1):** prepara el dataset, reduce dimensiones con PCA y análisis factorial, y descubre grupos con clustering.
- **Analítica de proyección (U2):** pronostica con series de tiempo y explica una variable con regresión múltiple validada inferencialmente.
- **Pronóstico con redes neuronales (U3):** entrena perceptrones, ADALINE, perceptrón multicapa y redes convolucionales, y los evalúa con matriz de confusión.
- **Artículo empírico (U4):** comunica uno de los casos bajo la metodología IMRAD y lo presenta en la Jornada Científica.

<table>
  <tr>
    <td align="center" width="25%"><b>16</b><br /><sub>sesiones</sub></td>
    <td align="center" width="25%"><b>4</b><br /><sub>unidades</sub></td>
    <td align="center" width="25%"><b>3</b><br /><sub>casos de estudio + artículo</sub></td>
    <td align="center" width="25%"><b>13</b><br /><sub>nota mínima probatoria</sub></td>
  </tr>
</table>

El repositorio incluye las guías de sesión, las rúbricas de cada producto, el sílabo y un **caso guía ilustrativo** (la *Cooperativa Café del Valle*, organización ficticia) con datos sintéticos y scripts de R para cada práctica.

---

## Casos del portafolio

| # | Caso | Qué hace | Estado |
|:---:|---|---|:---:|
| 1 | **Caso de estudio modelos descriptivos** (U1) | Requerimientos, dataset, desarrollo algebraico y resultados de PCA, análisis factorial y clustering | ⬜ |
| 2 | **Caso de estudio modelos de proyección** (U2) | Series de tiempo, pronósticos y regresión múltiple validada | ⬜ |
| 3 | **Caso de estudio modelos de redes neuronales** (U3) | Optimización, perceptrón multicapa, ADALINE y red convolucional con matriz de confusión | ⬜ |
| 4 | **Artículo empírico** (U4) | Artículo IMRAD y participación en la Jornada Científica | ⬜ |

<sub>⬜ Pendiente &nbsp;·&nbsp; 🟨 En desarrollo &nbsp;·&nbsp; ✅ Terminado</sub>

---

## Roles del equipo

| Rol | Responsabilidad |
|---|---|
| **Analista de datos** | Prepara el dataset, documenta variables y decisiones de limpieza |
| **Modelador** | Desarrolla y valida los modelos de cada unidad |
| **Redactor técnico** | Integra el informe académico y el artículo IMRAD |
| **Integrador del repositorio** | Mantiene el repositorio, los topics y la documentación publicada |

> Todos los integrantes deben poder defender los tres casos. No publiques datos de personas reales ni claves de acceso.

---

## Arquitectura

```mermaid
flowchart LR
    D[("Dataset del caso")] --> U1["U1: PCA y clustering"]
    D --> U2["U2: series de tiempo y regresión"]
    D --> U3["U3: redes neuronales"]
    U1 --> P["Portafolio en RStudio"]
    U2 --> P
    U3 --> P
    P --> I["Informe académico + video"]
    P --> A["U4: artículo IMRAD"]
    A --> J["Jornada Científica"]
```

Cada caso sigue el ciclo de la metodología CRISP-DM (negocio, datos, preparación, modelado, evaluación y despliegue) y se documenta en un informe académico con sus archivos.

| Unidad | Sesiones | Técnicas | Producto |
|---|---|---|---|
| U1 Modelos descriptivos y exploratorios | S1-S5 | EDA, prueba t, correlaciones, PCA, análisis factorial, clustering | Caso de estudio modelos descriptivos |
| U2 Modelos de proyección | S6-S10 | Series de tiempo, suavizamiento, ETS, ARIMA, regresión múltiple | Caso de estudio modelos de proyección |
| U3 Pronóstico con redes neuronales | S11-S15 | Optimización, perceptrón, ADALINE, perceptrón multicapa, CNN | Caso de estudio modelos de redes neuronales |
| U4 Artículo empírico | S16 | Metodología IMRAD | Artículo empírico |

<details open>
<summary><b>Estructura del proyecto</b></summary>
<br />

```text
.
|-- .github/workflows/   publica el sitio en GitHub Pages
|-- docs/
|   |-- index.md         página principal del curso
|   |-- silabo_*.md      sílabo del curso (y su PDF)
|   |-- proyecto-sello/  guía, brief, productos U1-U4 y matriz
|   `-- sesiones/        S1 a S16
|-- herramientas/        generador de los datos de ejemplo
|-- overrides/
|-- portafolio/
|   |-- datos-ejemplo/   datasets sintéticos del caso guía
|   |-- guia/            un script de R por práctica
|   `-- instalar_paquetes.R
`-- mkdocs.yml
```

</details>

<details>
<summary><b>Tecnologías</b></summary>
<br />

| Capa | Tecnología |
|---|---|
| Análisis | R, RStudio, tidyverse |
| Exploración y reducción de dimensiones | naniar, psych, factoextra, corrplot |
| Agrupamiento | stats (`hclust`, `kmeans`), cluster |
| Series de tiempo y regresión | forecast, tseries, lmtest, car |
| Redes neuronales | nnet, keras3 (opcional), caret |
| Documentación | MkDocs Material, Mermaid, MathJax |
| Metodología | CRISP-DM, IMRAD, APA 7 |

</details>

---

## Instalación

### Requisitos previos

- R 4.1 o superior (los scripts usan el operador `|>`) y RStudio Desktop.
- Git.
- Python 3.10 o superior, solo para ver el sitio de documentación en tu equipo o regenerar los datos de ejemplo.

> Los scripts de `portafolio/guia` se redactaron para R 4.1 o superior; ejecútalos con el proyecto `portafolio.Rproj` abierto.

### 1. Clonar el repositorio

```powershell
git clone https://github.com/upeu271/271amv-corp-portafolio.git
cd 271amv-corp-portafolio
```

### 2. Entorno de R

<details>
<summary><b>Ver pasos del entorno de R</b></summary>
<br />

1. Abre `portafolio/portafolio.Rproj` con RStudio.
2. En la consola ejecuta `source("instalar_paquetes.R")`.
3. Abre `guia/s01_exploratorio.R` y ejecútalo bloque por bloque.

> `keras3` (S14) requiere Python y es opcional: el script incluye una alternativa con `nnet`.

</details>

### 3. Datos de ejemplo

<details>
<summary><b>Ver pasos de los datos</b></summary>
<br />

Los datasets ya están en `portafolio/datos-ejemplo`. Si quieres regenerarlos:

```powershell
pip install numpy
python herramientas/generar_datos.py
```

> La semilla es fija, así que se obtienen exactamente los mismos archivos.

</details>

### 4. Sitio de documentación

<details>
<summary><b>Ver pasos del sitio</b></summary>
<br />

```powershell
pip install -r requirements.txt
mkdocs serve
```

- Abre **http://127.0.0.1:8000**.

</details>

---

## Evidencias

<!-- Guarda las capturas en docs/assets/ y agrégalas aquí. -->

**Video de cada caso (máximo 10 minutos, en YouTube):**

| Caso | Video | Informe |
|---|---|---|
| U1 Modelos descriptivos | Por completar | Por completar |
| U2 Modelos de proyección | Por completar | Por completar |
| U3 Redes neuronales | Por completar | Por completar |
| U4 Artículo empírico | Por completar | Por completar |

---

## Entregables

| Entregable | Descripción | Documento |
|---|---|---|
| Brief técnico | Caso de negocio, fuente del dataset y alcance por unidad | [Ver documento](docs/proyecto-sello/brief.md) |
| Producto de la Unidad I | Caso de estudio modelos descriptivos: requerimientos, dataset, desarrollo algebraico y resultados de PCA y clustering | [Ver documento](docs/proyecto-sello/u1-producto.md) |
| Producto de la Unidad II | Caso de estudio modelos de proyección: series de tiempo y regresión múltiple validada | [Ver documento](docs/proyecto-sello/u2-producto.md) |
| Producto de la Unidad III | Caso de estudio modelos de redes neuronales evaluados con matriz de confusión | [Ver documento](docs/proyecto-sello/u3-producto.md) |
| Producto de la Unidad IV | Artículo empírico bajo la metodología IMRAD para la Jornada Científica | [Ver documento](docs/proyecto-sello/u4-producto.md) |

---

## Equipo

### Docente

| Rol | Nombre | Programa |
|---|---|---|
| **Docente del curso** | X | EP Ingeniería de Sistemas, Universidad Peruana Unión |

### Equipo de desarrollo

<!-- Reemplaza "ghost" por el usuario de GitHub de cada integrante (foto y enlace). -->

<div align="center">
<table>
  <tr>
    <td align="center" width="200">
      <a href="https://github.com/ghost">
        <img src="https://github.com/ghost.png?size=100" width="90" alt="Integrante 1" /><br />
        <sub><b>Integrante 1 (por completar)</b></sub>
      </a><br />
      <sub>@usuario-1</sub>
    </td>
    <td align="center" width="200">
      <a href="https://github.com/ghost">
        <img src="https://github.com/ghost.png?size=100" width="90" alt="Integrante 2" /><br />
        <sub><b>Integrante 2 (por completar)</b></sub>
      </a><br />
      <sub>@usuario-2</sub>
    </td>
    <td align="center" width="200">
      <a href="https://github.com/ghost">
        <img src="https://github.com/ghost.png?size=100" width="90" alt="Integrante 3" /><br />
        <sub><b>Integrante 3 (por completar)</b></sub>
      </a><br />
      <sub>@usuario-3</sub>
    </td>
  </tr>
</table>
</div>

### Organización o fuente del caso de negocio

| Rol | Nombre | Organización o cargo | Participación |
|---|---|---|---|
| **Product Owner** | Por completar | Por completar | Prioriza las preguntas de análisis y acepta los entregables |
| **Stakeholder: usuario de los resultados** | Por completar | Por completar | Usa los resultados y valida que respondan su necesidad |

<sub>Publica nombres de personas externas solo con su autorización.</sub>

---

<p align="center"><sub>¿Vas a crear tu repositorio? Sigue la <a href="PLANTILLA.md">guía de la plantilla</a>.</sub></p>
