n <- 50
p <- 0.08
n_T <- round(100 * n * p)
mu <- 62
sigma <- 3.5

box_muller <- function(n) {
  pares <- ceiling(n / 2)
  U1 <- pmax(runif(pares), .Machine$double.xmin)
  U2 <- runif(pares)
  Z <- c(rbind(
    sqrt(-2 * log(U1)) * cos(2 * pi * U2),
    sqrt(-2 * log(U1)) * sin(2 * pi * U2)
  ))
  Z[1:n]
}

set.seed(581706)
T_bm <- mu + sigma * box_muller(n_T)
T_rn <- rnorm(n_T, mean = mu, sd = sigma)

resumo <- data.frame(
  Metodo = c("Box-Muller", "rnorm()", "Teórico"),
  Media = c(mean(T_bm), mean(T_rn), mu),
  Desvio_Padrao = c(sd(T_bm), sd(T_rn), sigma),
  Min = c(min(T_bm), min(T_rn), NA),
  Max = c(max(T_bm), max(T_rn), NA)
)
print(resumo, digits = 4, row.names = FALSE)
