
n <- 50
k <- 5

verossimilhanca <- function(p, k, n) {
  dbinom(k, size = n, prob = p)
}

log_verossimilhanca <- function(p, k, n) {
  dbinom(k, size = n, prob = p, log = TRUE)
}

p_estimado <- k / n

if (k > 0 && k < n) {
  primeira_derivada <- k / p_estimado -
    (n - k) / (1 - p_estimado)

  segunda_derivada <- -k / p_estimado^2 -
    (n - k) / (1 - p_estimado)^2
} else {
  primeira_derivada <- NA_real_
  segunda_derivada <- NA_real_
}

valor_L <- verossimilhanca(p_estimado, k, n)
valor_log_L <- log_verossimilhanca(p_estimado, k, n)

cat("n =", n, "\n")
cat("k =", k, "\n")
cat("MLE de p =", p_estimado, "\n")
cat("L(p estimado | k) =", valor_L, "\n")
cat("log L(p estimado | k) =", valor_log_L, "\n")
cat("Primeira derivada =", primeira_derivada, "\n")
cat("Segunda derivada =", segunda_derivada, "\n")

p_valores <- seq(0, 1, length.out = 1001)

L_valores <- verossimilhanca(p_valores, k, n)

plot(
  p_valores, L_valores,
  type = "l",
  lwd = 2,
  xlab = "Probabilidade p",
  ylab = "Verossimilhanca L(p | k)",
  main = "Funcao de Verossimilhanca"
)

abline(v = p_estimado, col = "red", lty = 2, lwd = 2)

points(
  p_estimado, valor_L,
  col = "red", pch = 19
)

legend(
  "topright",
  legend = c("Verossimilhanca", "MLE"),
  col = c("black", "red"),
  lty = c(1, 2),
  lwd = 2,
  bty = "n"
)
