# Datos de ejemplo (sintéticos)

Generados con `python herramientas/generar_datos.py` (semilla fija 2026). Representan a la *Cooperativa Café del Valle*, organización **ficticia**.

## `cafe_productores.csv` (U1): 300 filas

Incluye defectos deliberados para practicar la limpieza: 15 valores ausentes en `humedad_grano_pct`, 12 en `puntaje_taza` y 3 rendimientos imposibles (error de digitación).

| Variable | Descripción | Unidad |
|---|---|---|
| `id` | Identificador del productor | - |
| `altitud_msnm` | Altitud de la parcela | m s. n. m. |
| `area_ha` | Área cultivada | ha |
| `edad_plantacion_anios` | Edad de la plantación | años |
| `sombra_pct` | Cobertura de sombra | % |
| `fertilizante_kg_ha` | Fertilizante aplicado | kg/ha |
| `costo_ha_soles` | Costo de producción | soles/ha |
| `rendimiento_kg_ha` | Rendimiento | kg/ha |
| `humedad_grano_pct` | Humedad del grano | % |
| `puntaje_taza` | Puntaje de catación | puntos |
| `precio_kg_soles` | Precio de venta | soles/kg |
| `acceso_credito` | 1 = tiene acceso a crédito | 0/1 |

## `cafe_ventas_mensuales.csv` (U2): 120 filas (2016-01 a 2025-12)

| Variable | Descripción | Unidad |
|---|---|---|
| `fecha` | Primer día del mes | AAAA-MM-DD |
| `ventas_kg` | Ventas del mes | kg |
| `precio_kg_soles` | Precio promedio | soles/kg |
| `lluvia_mm` | Precipitación mensual | mm |
| `temperatura_c` | Temperatura media | °C |
| `tipo_cambio` | Tipo de cambio promedio | soles/USD |

## `cafe_lotes_calidad.csv` (U3, perceptrón multicapa): 600 filas

`lote_id`, 12 mediciones de laboratorio (`humedad_pct`, `actividad_agua`, `densidad_g_ml`, `zaranda`, `defectos_primarios`, `defectos_secundarios`, `ph_taza`, `solidos_solubles`, `acidez_titulable`, `amargor_idx`, `aroma_idx`, `uniformidad_idx`) y la clase `clase` (*Especial*, *Comercial*, *Descarte*).

## `cafe_secado_curvas.csv` (U3, red convolucional): 450 filas

`lote_id`, `h01` a `h24` (humedad del grano en % medida cada hora durante el secado) y `clase` (*correcto*, *lento*, *excesivo*).

## Archivos derivados

`cafe_productores_limpio.csv` y `cafe_productores_pca.csv` los generan los scripts S2 y S3; no se versionan.
