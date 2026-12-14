# S8 - Regresión lineal múltiple: mínimos cuadrados y R^2
library(tidyverse)

v <- read_csv("datos-ejemplo/cafe_ventas_mensuales.csv")
pairs(v |> select(-fecha))
round(cor(v |> select(-fecha)), 2)

mod <- lm(ventas_kg ~ precio_kg_soles + lluvia_mm + temperatura_c + tipo_cambio, data = v)
X <- model.matrix(mod); y <- v$ventas_kg
beta <- solve(t(X) %*% X) %*% t(X) %*% y     # ecuaciones normales
cbind(matriz = beta, lm = coef(mod))
summary(mod)
c(R2 = summary(mod)$r.squared, R2_ajustado = summary(mod)$adj.r.squared)
confint(mod)
