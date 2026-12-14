# S6 - Series de tiempo: patrones, suavizamiento y exactitud
library(tidyverse); library(forecast)

v <- read_csv("datos-ejemplo/cafe_ventas_mensuales.csv")
serie <- ts(v$ventas_kg, start = c(2016, 1), frequency = 12)
autoplot(serie); ggseasonplot(serie)

entr <- window(serie, end = c(2024, 12))     # 108 meses
prue <- window(serie, start = c(2025, 1))    # 12 meses

pm3 <- ma(entr, order = 3)                   # promedio móvil (centrado)
hw  <- HoltWinters(entr)
c(alpha = hw$alpha, beta = hw$beta, gamma = hw$gamma)
pron_hw <- forecast(hw, h = 12)
autoplot(pron_hw) + autolayer(prue)

accuracy(pron_hw, prue)
accuracy(snaive(entr, h = 12), prue)         # referencia ingenua estacional
