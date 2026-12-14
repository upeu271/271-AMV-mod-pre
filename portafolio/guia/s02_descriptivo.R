# S2 - Tratamiento de datos, prueba t y correlaciones
library(tidyverse); library(naniar); library(effectsize); library(corrplot)

productores <- read_csv("datos-ejemplo/cafe_productores.csv")

limpio <- productores |>
  mutate(
    humedad_grano_pct = replace_na(humedad_grano_pct, median(humedad_grano_pct, na.rm = TRUE)),
    puntaje_taza      = replace_na(puntaje_taza, median(puntaje_taza, na.rm = TRUE)),
    rendimiento_kg_ha = ifelse(rendimiento_kg_ha > 5000, NA, rendimiento_kg_ha),  # error de digitación
    log_costo         = log(costo_ha_soles)
  ) |>
  drop_na()
write_csv(limpio, "datos-ejemplo/cafe_productores_limpio.csv")
nrow(productores); nrow(limpio)

# Prueba t de Welch y tamaño del efecto
limpio <- limpio |> mutate(acceso_credito = factor(acceso_credito, labels = c("Sin crédito", "Con crédito")))
t.test(rendimiento_kg_ha ~ acceso_credito, data = limpio)
cohens_d(rendimiento_kg_ha ~ acceso_credito, data = limpio)

# Correlaciones
num <- limpio |> select(where(is.numeric), -id, -costo_ha_soles)
corrplot(cor(num), method = "color", type = "upper", addCoef.col = "black", number.cex = .6)
cor.test(limpio$altitud_msnm, limpio$puntaje_taza, method = "spearman")
