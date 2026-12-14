# S13 - Perceptrón, ADALINE (LMS) y perceptrón multicapa (nnet)
perceptron <- function(P, t, epocas = 20) {
  w <- rep(0, ncol(P)); b <- 0
  for (e in 1:epocas) for (i in seq_len(nrow(P))) {
    a   <- as.numeric(sum(w * P[i, ]) + b >= 0)
    err <- t[i] - a
    w <- w + err * P[i, ]; b <- b + err
  }
  list(w = w, b = b)
}
P <- as.matrix(expand.grid(0:1, 0:1))
perceptron(P, c(0, 0, 0, 1))      # AND: separa linealmente
perceptron(P, c(0, 1, 1, 0))      # XOR: no converge

adaline <- function(P, t, alpha = 0.05, epocas = 30) {
  w <- rep(0, ncol(P)); b <- 0; ecm <- numeric(epocas)
  for (e in 1:epocas) {
    for (i in seq_len(nrow(P))) {
      a <- sum(w * P[i, ]) + b; err <- t[i] - a
      w <- w + 2 * alpha * err * P[i, ]; b <- b + 2 * alpha * err
    }
    ecm[e] <- mean((t - (P %*% w + b))^2)
  }
  list(w = w, b = b, ecm = ecm)
}
plot(adaline(P, c(0, 0, 0, 1), alpha = 0.05)$ecm, type = "o", ylab = "ECM", xlab = "Época")
tail(adaline(P, c(0, 0, 0, 1), alpha = 0.8)$ecm, 1)   # alpha grande: no converge

# Perceptrón multicapa con retropropagación
library(tidyverse); library(nnet)
lotes <- read_csv("datos-ejemplo/cafe_lotes_calidad.csv") |> mutate(clase = factor(clase))
set.seed(123)
idx  <- sample(nrow(lotes), 0.7 * nrow(lotes))
esc  <- scale(lotes |> select(-lote_id, -clase))
entr <- data.frame(esc[idx, ],  clase = lotes$clase[idx])
prue <- data.frame(esc[-idx, ], clase = lotes$clase[-idx])
for (tam in c(3, 5, 8)) {
  mlp  <- nnet(clase ~ ., data = entr, size = tam, decay = 0.01, maxit = 500, trace = FALSE)
  pred <- predict(mlp, prue, type = "class")
  cat("size =", tam, " exactitud en prueba =", round(mean(pred == prue$clase), 3), "\n")
}
mlp  <- nnet(clase ~ ., data = entr, size = 5, decay = 0.01, maxit = 500, trace = FALSE)
pred <- predict(mlp, prue, type = "class")
table(real = prue$clase, predicho = pred)
