n <- 50
p <- 0.08
m <- n * p
n_T <- round(100 * m)

box_muller <- function(n) {
  pares <- ceiling(n / 2)
  U1 <- runif(pares)
  U2 <- runif(pares)
  U1 <- pmax(U1, .Machine$double.xmin)

  Z1 <- sqrt(-2 * log(U1)) * cos(2 * pi * U2)
  Z2 <- sqrt(-2 * log(U1)) * sin(2 * pi * U2)

  Z <- as.vector(rbind(Z1, Z2))
  Z[seq_len(n)]
}

set.seed(581706)
Z <- box_muller(n_T)
T <- 62 + 3.5 * Z

cat("E[X] =", m, "\n")
cat("n_T =", n_T, "\n")
cat("Quantidade de normais =", length(Z), "\n")
cat("Quantidade de temperaturas =", length(T), "\n")
print(head(data.frame(Z = Z, Temperatura_C = T), 10))
