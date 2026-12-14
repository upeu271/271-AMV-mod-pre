# Instala los paquetes de R usados en las guías de sesión. Ejecútalo una sola vez.
# Requiere R >= 4.3 (versión con la que se redactó la guía; las versiones 4.1 o superiores también soportan el operador |>).

paquetes <- c(
  "tidyverse",    # lectura, transformación y gráficos (S1-S16)
  "naniar",       # diagnóstico de datos ausentes (S1-S2)
  "corrplot",     # matrices de correlación (S2)
  "effectsize",   # tamaño del efecto (S2)
  "psych",        # Bartlett, KMO y análisis factorial (S3)
  "factoextra",   # gráficos de PCA y clustering (S3-S4)
  "cluster",      # silueta (S4)
  "forecast",     # series de tiempo y pronósticos (S6-S7)
  "tseries",      # pruebas de estacionariedad (S7)
  "lmtest",       # Breusch-Pagan y Durbin-Watson (S9)
  "car",          # VIF (S9)
  "caret",        # matriz de confusión y métricas (S13-S14)
  "nnet"          # perceptrón multicapa (S13)
)
faltan <- setdiff(paquetes, rownames(installed.packages()))
if (length(faltan)) install.packages(faltan)

# Opcional, solo para la S14 (CNN). Requiere Python; si falla, usa la alternativa con nnet del script.
# install.packages("keras3"); keras3::install_keras()
cat("Listo. Paquetes faltantes instalados:", length(faltan), "\n")
