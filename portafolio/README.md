# Portafolio: datos y scripts de ejemplo

Material de apoyo para las prácticas de las sesiones. Todo el caso guía es **ilustrativo**: la *Cooperativa Café del Valle* es una organización ficticia y sus datos son **sintéticos** (se generan con `herramientas/generar_datos.py`). No son datos de personas ni de empresas reales.

## Cómo usarlo

1. Abre `portafolio.Rproj` con RStudio (así el directorio de trabajo es esta carpeta).
2. Ejecuta una sola vez `source("instalar_paquetes.R")`.
3. Abre el script de la sesión en `guia/` y ejecútalo bloque por bloque.

| Script | Sesión | Qué hace | Datos |
|---|---|---|---|
| `guia/s01_exploratorio.R` | S1 | EDA, ausentes, atípicos y supuestos | `cafe_productores.csv` |
| `guia/s02_descriptivo.R` | S2 | Limpieza, prueba t y correlaciones | `cafe_productores.csv` |
| `guia/s03_pca.R` | S3 | PCA y análisis factorial | `cafe_productores_limpio.csv` (lo crea S2) |
| `guia/s04_clustering.R` | S4 | Clustering jerárquico y k-means | `cafe_productores_pca.csv` (lo crea S3) |
| `guia/s06_series.R` | S6 | Series de tiempo y suavizamiento | `cafe_ventas_mensuales.csv` |
| `guia/s07_pronosticos.R` | S7 | STL, ETS y ARIMA | `cafe_ventas_mensuales.csv` |
| `guia/s08_regresion.R` | S8 | Regresión múltiple | `cafe_ventas_mensuales.csv` |
| `guia/s09_validacion.R` | S9 | Validación de la regresión | `cafe_ventas_mensuales.csv` |
| `guia/s11_optimizacion.R` | S11 | Descenso, Newton y gradiente conjugado | (sin datos) |
| `guia/s12_neurona.R` | S12 | Neurona, funciones de transferencia y red 2-3-1 | (sin datos) |
| `guia/s13_perceptron.R` | S13 | Perceptrón, ADALINE y MLP | `cafe_lotes_calidad.csv` |
| `guia/s14_cnn.R` | S14 | CNN 1D y matriz de confusión | `cafe_secado_curvas.csv` |

Los scripts deben ejecutarse en orden dentro de cada unidad, porque S2 y S3 generan archivos que usan S3 y S4.

## Tu propio caso

Copia la estructura de `guia/` a una carpeta `casos/<tu-equipo>/`, coloca tus datos en una carpeta `datos/` y cambia las rutas. Publica solo datos que tengas autorización de compartir.

## Diccionario de datos

Ver [`datos-ejemplo/README.md`](datos-ejemplo/README.md).
