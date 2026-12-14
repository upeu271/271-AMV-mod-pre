# S14 - Red neuronal convolucional 1D y evaluación con matriz de confusión
library(tidyverse); library(caret)

cur    <- read_csv("datos-ejemplo/cafe_secado_curvas.csv")
clases <- levels(factor(cur$clase))
y <- as.integer(factor(cur$clase)) - 1L
x <- as.matrix(cur |> select(starts_with("h")))
x <- (x - mean(x)) / sd(x)
set.seed(123)
idx <- sample(nrow(x), 0.7 * nrow(x))
table(cur$clase)

if (requireNamespace("keras3", quietly = TRUE)) {
  library(keras3); set_random_seed(123)
  x_tr <- array(x[idx, ],  c(length(idx), 24, 1));            y_tr <- y[idx]
  x_te <- array(x[-idx, ], c(nrow(x) - length(idx), 24, 1)); y_te <- y[-idx]

  modelo <- keras_model_sequential(input_shape = c(24, 1)) |>
    layer_conv_1d(filters = 8, kernel_size = 3, activation = "relu") |>
    layer_max_pooling_1d(pool_size = 2) |>
    layer_flatten() |>
    layer_dense(units = 16, activation = "relu") |>
    layer_dense(units = 3, activation = "softmax")
  modelo |> compile(optimizer = "adam", loss = "sparse_categorical_crossentropy", metrics = "accuracy")
  hist <- modelo |> fit(x_tr, y_tr, epochs = 40, batch_size = 32, validation_split = 0.2, verbose = 0)
  plot(hist)
  prob <- modelo |> predict(x_te, verbose = 0)
  pred <- factor(clases[max.col(prob)], levels = clases)
  real <- factor(clases[y_te + 1],      levels = clases)
} else {
  # Alternativa sin Python: perceptrón multicapa sobre las 24 mediciones
  message("keras3 no está instalado: se usa nnet como alternativa. Documenta esta limitación en tu informe.")
  library(nnet)
  entr <- data.frame(x[idx, ],  clase = factor(cur$clase[idx],  levels = clases))
  prue <- data.frame(x[-idx, ], clase = factor(cur$clase[-idx], levels = clases))
  mlp  <- nnet(clase ~ ., data = entr, size = 8, decay = 0.01, maxit = 500, trace = FALSE)
  pred <- factor(predict(mlp, prue, type = "class"), levels = clases)
  real <- prue$clase
}

confusionMatrix(pred, real)       # exactitud, sensibilidad, especificidad por clase
