# S1 - Análisis exploratorio, ausentes, atípicos y supuestos
# Ejecutar con el proyecto portafolio.Rproj abierto (el directorio de trabajo es portafolio/).
library(tidyverse); library(naniar)

productores <- read_csv("datos-ejemplo/cafe_productores.csv")
glimpse(productores); summary(productores)

# Datos ausentes
miss_var_summary(productores)
vis_miss(productores)

# Atípicos univariantes (regla del RIC)
x <- productores$rendimiento_kg_ha
q <- quantile(x, c(.25, .75), na.rm = TRUE); ric <- diff(q)
which(x < q[1] - 1.5 * ric | x > q[2] + 1.5 * ric)
boxplot(productores$rendimiento_kg_ha, main = "Rendimiento (kg/ha)")

# Atípicos multivariantes (Mahalanobis)
num <- productores |> select(where(is.numeric), -id, -acceso_credito) |> drop_na()
d2  <- mahalanobis(num, colMeans(num), cov(num))
which(d2 > qchisq(.999, df = ncol(num)))

# Supuestos
num |> summarise(across(everything(), ~ shapiro.test(.x)$p.value)) |> print(width = Inf)
round(cor(num), 2)
