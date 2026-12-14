# S7 - Descomposición, ETS y ARIMA con pronóstico a 12 meses
library(tidyverse); library(forecast); library(tseries)

v <- read_csv("datos-ejemplo/cafe_ventas_mensuales.csv")
serie <- ts(v$ventas_kg, start = c(2016, 1), frequency = 12)
entr <- window(serie, end = c(2024, 12)); prue <- window(serie, start = c(2025, 1))

autoplot(stl(log(entr), s.window = "periodic"))
adf.test(diff(entr, lag = 12))

m_lm    <- tslm(entr ~ trend + season)
m_ets   <- ets(entr)
m_arima <- auto.arima(entr)
checkresiduals(m_arima)
checkresiduals(m_ets)

comparacion <- sapply(list(lm = m_lm, ets = m_ets, arima = m_arima),
                      \(m) accuracy(forecast(m, h = 12), prue)[2, c("MAE", "RMSE", "MAPE")])
round(comparacion, 2)

final <- auto.arima(serie)                   # se reajusta con toda la serie
autoplot(forecast(final, h = 12, level = c(80, 95)))
