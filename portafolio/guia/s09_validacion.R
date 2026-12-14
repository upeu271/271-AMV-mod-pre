# S9 - Validación de la regresión: significancia, supuestos y predicción
library(tidyverse); library(lmtest); library(car)

v <- read_csv("datos-ejemplo/cafe_ventas_mensuales.csv")
entr <- v |> filter(fecha <  as.Date("2025-01-01"))
prue <- v |> filter(fecha >= as.Date("2025-01-01"))
mod  <- lm(ventas_kg ~ precio_kg_soles + lluvia_mm + temperatura_c + tipo_cambio, data = entr)

summary(mod); confint(mod)
bptest(mod)                       # homocedasticidad
dwtest(mod)                       # independencia
shapiro.test(residuals(mod))      # normalidad
vif(mod)                          # multicolinealidad
par(mfrow = c(2, 2)); plot(mod); par(mfrow = c(1, 1))

# Validación en datos de prueba
pred <- predict(mod, newdata = prue, interval = "prediction")
c(RMSE = sqrt(mean((prue$ventas_kg - pred[, "fit"])^2)),
  MAPE = mean(abs((prue$ventas_kg - pred[, "fit"]) / prue$ventas_kg)) * 100)
c(RMSE_entrenamiento = sqrt(mean(residuals(mod)^2)))

# Predicción de un escenario
nuevo <- tibble(precio_kg_soles = 15, lluvia_mm = 120, temperatura_c = 19, tipo_cambio = 3.8)
predict(mod, nuevo, interval = "prediction")
