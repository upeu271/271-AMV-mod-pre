"""Genera los datasets SINTÉTICOS del caso guía (Cooperativa Café del Valle, organización ficticia).

Uso:  python herramientas/generar_datos.py
Requiere: numpy. Escribe en portafolio/datos-ejemplo/. La semilla es fija: el resultado es reproducible.
"""
import csv
from pathlib import Path

import numpy as np

SALIDA = Path(__file__).resolve().parent.parent / "portafolio" / "datos-ejemplo"
SALIDA.mkdir(parents=True, exist_ok=True)
rng = np.random.default_rng(2026)


def escribir(nombre, cabecera, filas):
    with open(SALIDA / nombre, "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(cabecera)
        w.writerows(filas)


# ---------------------------------------------------------------- 1. Productores (U1)
# Dos factores latentes: F1 = intensificación agronómica, F2 = altitud y calidad.
# Tres tipos de productor ocupan zonas distintas del plano (F1, F2).
n = 300
grupo = rng.choice(3, size=n, p=[0.35, 0.35, 0.30])  # 0 altura, 1 tecnificado, 2 intermedio
centros = np.array([[-1.1, 1.1], [1.2, 0.1], [0.0, -1.0]])
F = centros[grupo] + rng.normal(0, 0.55, (n, 2))
# variable: (media, desviación, carga en F1, carga en F2)
V = {
    "altitud_msnm":          (1650, 200, 0.00, 0.90),
    "area_ha":               (3.2, 1.3, 0.50, 0.00),
    "edad_plantacion_anios": (10.5, 4.0, -0.40, 0.30),
    "sombra_pct":            (34, 11, -0.70, 0.10),
    "fertilizante_kg_ha":    (115, 55, 0.88, 0.00),
    "rendimiento_kg_ha":     (1350, 420, 0.85, -0.10),
    "humedad_grano_pct":     (11.5, 0.7, 0.10, -0.35),
    "puntaje_taza":          (83.5, 2.5, 0.00, 0.85),
    "precio_kg_soles":       (14.3, 1.4, -0.10, 0.78),
}
col = {}
for k, (m, sd, l1, l2) in V.items():
    z = l1 * F[:, 0] + l2 * F[:, 1] + np.sqrt(max(1e-6, 1 - l1 ** 2 - l2 ** 2)) * rng.normal(0, 1, n)
    col[k] = m + sd * z / np.sqrt(1.15)
col["area_ha"] = np.clip(col["area_ha"], 0.5, None)
col["edad_plantacion_anios"] = np.clip(col["edad_plantacion_anios"], 1, None)
col["sombra_pct"] = np.clip(col["sombra_pct"], 0, 80)
col["fertilizante_kg_ha"] = np.clip(col["fertilizante_kg_ha"], 0, None)
col["rendimiento_kg_ha"] = np.clip(col["rendimiento_kg_ha"], 300, None)
costo = np.exp(np.log(5000) + 0.30 * F[:, 0] + rng.normal(0, 0.08, n))
p_credito = np.array([0.25, 0.70, 0.45])
credito = np.array([int(rng.random() < p_credito[g]) for g in grupo])

cab = ["id", "altitud_msnm", "area_ha", "edad_plantacion_anios", "sombra_pct", "fertilizante_kg_ha",
       "costo_ha_soles", "rendimiento_kg_ha", "humedad_grano_pct", "puntaje_taza", "precio_kg_soles",
       "acceso_credito"]
filas = []
for i in range(n):
    filas.append([i + 1,
                  round(col["altitud_msnm"][i]), round(col["area_ha"][i], 2),
                  round(col["edad_plantacion_anios"][i]), round(col["sombra_pct"][i], 1),
                  round(col["fertilizante_kg_ha"][i], 1), round(costo[i]),
                  round(col["rendimiento_kg_ha"][i]), round(col["humedad_grano_pct"][i], 1),
                  round(col["puntaje_taza"][i], 1), round(col["precio_kg_soles"][i], 2), credito[i]])
# defectos deliberados para practicar la limpieza: ausentes y atípicos
for i in rng.choice(n, 15, replace=False):
    filas[i][cab.index("humedad_grano_pct")] = ""
for i in rng.choice(n, 12, replace=False):
    filas[i][cab.index("puntaje_taza")] = ""
for i, v in zip(rng.choice(n, 3, replace=False), [38000, 9200, 7600]):
    filas[i][cab.index("rendimiento_kg_ha")] = v
escribir("cafe_productores.csv", cab, filas)

# ---------------------------------------------------------------- 2. Ventas mensuales (U2)
meses = 120  # 2016-01 a 2025-12
t = np.arange(meses)
mes = t % 12
estacion = np.array([0.85, 0.80, 0.90, 1.15, 1.35, 1.40, 1.25, 1.00, 0.90, 0.85, 0.90, 0.95])
precio = 12 + 0.012 * t - 0.8 * np.sin(2 * np.pi * (mes - 3) / 12) + rng.normal(0, 0.35, meses)
lluvia = 110 + 70 * np.cos(2 * np.pi * (mes - 1) / 12) + rng.normal(0, 18, meses)
temperatura = 18.5 + 2.0 * np.sin(2 * np.pi * (mes - 3) / 12) + rng.normal(0, 0.5, meses)
tc = 3.3 + np.cumsum(rng.normal(0, 0.02, meses))
base = 28000 + 160 * t
ventas = (base - 900 * (precio - 13) - 18 * (lluvia - 110) + 350 * (temperatura - 18.5)
          + 2500 * (tc - 3.4)) * estacion[mes] * (1 + rng.normal(0, 0.035, meses))
filas = [[f"{2016 + m // 12}-{m % 12 + 1:02d}-01", round(ventas[m]), round(precio[m], 2),
          round(lluvia[m], 1), round(temperatura[m], 1), round(tc[m], 3)] for m in range(meses)]
escribir("cafe_ventas_mensuales.csv",
         ["fecha", "ventas_kg", "precio_kg_soles", "lluvia_mm", "temperatura_c", "tipo_cambio"], filas)

# ---------------------------------------------------------------- 3. Calidad de lotes (U3, MLP)
nl = 600
clases = ["Especial", "Comercial", "Descarte"]
prob = [0.30, 0.50, 0.20]
vars_lote = ["humedad_pct", "actividad_agua", "densidad_g_ml", "zaranda", "defectos_primarios",
             "defectos_secundarios", "ph_taza", "solidos_solubles", "acidez_titulable",
             "amargor_idx", "aroma_idx", "uniformidad_idx"]
medias = {
    "Especial":  [11.0, 0.58, 0.72, 17.0, 0.5, 2.0, 5.0, 1.30, 0.80, 3.0, 8.2, 8.5],
    "Comercial": [11.6, 0.62, 0.69, 15.5, 3.0, 6.0, 5.3, 1.20, 0.65, 4.5, 6.8, 7.0],
    "Descarte":  [12.8, 0.70, 0.64, 14.0, 8.0, 12.0, 5.7, 1.05, 0.50, 6.5, 5.0, 5.5],
}
desv = [0.6, 0.03, 0.025, 1.0, 1.5, 2.5, 0.2, 0.10, 0.10, 0.9, 0.8, 0.8]
filas = []
for i in range(nl):
    c = clases[rng.choice(3, p=prob)]
    x = [rng.normal(m, d * 1.15) for m, d in zip(medias[c], desv)]
    x[4] = max(0, x[4]); x[5] = max(0, x[5])
    filas.append([f"L{i + 1:04d}"] + [round(v, 3) for v in x] + [c])
escribir("cafe_lotes_calidad.csv", ["lote_id"] + vars_lote + ["clase"], filas)

# ---------------------------------------------------------------- 4. Curvas de secado (U3, CNN)
nc = 450
horas = np.arange(1, 25)
filas = []
for i in range(nc):
    c = rng.choice(["correcto", "lento", "excesivo"], p=[0.5, 0.3, 0.2])
    inicio = rng.normal(52, 1.5)
    final = {"correcto": 11.5, "lento": 22.0, "excesivo": 7.5}[c]
    k = {"correcto": 0.17, "lento": 0.09, "excesivo": 0.26}[c] * rng.normal(1, 0.08)
    h = final + (inicio - final) * np.exp(-k * (horas - 1)) + rng.normal(0, 0.6, 24)
    filas.append([f"C{i + 1:04d}"] + [round(v, 2) for v in h] + [c])
escribir("cafe_secado_curvas.csv", ["lote_id"] + [f"h{h:02d}" for h in horas] + ["clase"], filas)
print("Datos escritos en", SALIDA)
