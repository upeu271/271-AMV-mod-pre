# S11 - Optimización: descenso más pronunciado, Newton y gradiente conjugado
f  <- function(x) x[1]^2 + 25 * x[2]^2
gr <- function(x) c(2 * x[1], 50 * x[2])
H  <- diag(c(2, 50))
eigen(H)$values                   # ambos > 0: mínimo fuerte; límite de estabilidad: alpha < 2/50
gr(c(0, 0))

descenso <- function(x0, alpha, n = 60) {
  tray <- matrix(x0, 1)
  for (k in 1:n) tray <- rbind(tray, tray[k, ] - alpha * gr(tray[k, ]))
  tray
}
newton <- function(x0, n = 3) {
  tray <- matrix(x0, 1)
  for (k in 1:n) tray <- rbind(tray, tray[k, ] - solve(H, gr(tray[k, ])))
  tray
}
# Gradiente conjugado (Fletcher-Reeves) con búsqueda lineal exacta para una cuadrática
conjugado <- function(x0, n = 2) {
  x <- x0; g <- gr(x); p <- -g; tray <- matrix(x, 1)
  for (k in 1:n) {
    alpha <- -sum(g * p) / drop(t(p) %*% H %*% p)
    x <- x + alpha * p; g_nuevo <- gr(x)
    beta <- sum(g_nuevo^2) / sum(g^2)
    p <- -g_nuevo + beta * p; g <- g_nuevo
    tray <- rbind(tray, x)
  }
  tray
}

x0 <- c(0.5, 0.5)
t1 <- descenso(x0, 0.035)         # converge oscilando
t2 <- descenso(x0, 0.05)          # diverge (alpha > 2/50)
t3 <- newton(x0)                  # 1 iteración
t4 <- conjugado(x0)               # 2 iteraciones (n = 2 variables)
tail(t1, 1); tail(t2, 1); t3; t4

optim(x0, f, gr, method = "CG")$counts
optim(x0, f, gr, method = "BFGS")$counts

g <- seq(-1, 1, .02)
contour(g, g, outer(g, g, Vectorize(function(a, b) f(c(a, b)))), xlab = "x1", ylab = "x2")
lines(t1, type = "o", col = "blue", pch = 20); lines(t3, type = "o", col = "red", pch = 20)
lines(t4, type = "o", col = "darkgreen", pch = 20)
legend("topright", c("Descenso (0.035)", "Newton", "Gradiente conjugado"),
       col = c("blue", "red", "darkgreen"), lty = 1)
