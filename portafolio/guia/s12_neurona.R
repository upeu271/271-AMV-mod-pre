# S12 - Neurona artificial, funciones de transferencia y red 2-3-1
p <- c(0.8, 0.3); w <- c(1.2, -0.5); b <- 0.1
n <- sum(w * p) + b
logsig <- function(n) 1 / (1 + exp(-n))
c(n = n, a = logsig(n))

# Red 2-3-1: capa oculta tansig, capa de salida lineal
W1 <- matrix(c(0.5, -0.4, 0.3, 0.8, -0.6, 0.2), nrow = 3, byrow = TRUE); b1 <- c(0.1, -0.1, 0.05)
W2 <- matrix(c(0.7, -0.5, 0.9), nrow = 1);                              b2 <- 0.2
a1 <- tanh(W1 %*% p + b1)
a2 <- W2 %*% a1 + b2
a2

# Parámetros de una red R-S1-S2
parametros <- function(R, S1, S2) S1 * (R + 1) + S2 * (S1 + 1)
parametros(2, 3, 1); parametros(12, 5, 3)

# Funciones de transferencia
nn <- seq(-5, 5, .1)
matplot(nn, cbind(logsig(nn), tanh(nn), pmax(0, nn)), type = "l", lty = 1, xlab = "n", ylab = "a")
legend("topleft", c("logsig", "tansig", "ReLU"), col = 1:3, lty = 1)
