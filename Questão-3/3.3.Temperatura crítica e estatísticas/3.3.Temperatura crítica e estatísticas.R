n <- 50
p <- 0.08
m <- n * p
n_T <- round(100 * m)
mu <- 62
sigma <- 3.5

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

# Item 3.2: os dois conjuntos usam a mesma sequência do gerador.
RNGkind(kind = "Mersenne-Twister", normal.kind = "Inversion")
set.seed(581706)
Z <- box_muller(n_T)
T_box_muller <- mu + sigma * Z
T_rnorm <- rnorm(n_T, mean = mu, sd = sigma)

# Item 3.3: X é inteiro, então X >= m equivale a X >= ceiling(m).
r <- pbinom(ceiling(m) - 1, size = n, prob = p, lower.tail = FALSE)
T_crit <- qnorm(r, mean = mu, sd = sigma, lower.tail = FALSE)

resumo_amostral <- function(temperaturas) {
  c(Media = mean(temperaturas),
    Desvio_padrao = sd(temperaturas),
    Minimo = min(temperaturas),
    Maximo = max(temperaturas))
}

contar_eventos <- function(temperaturas) {
  c("T > 68" = sum(temperaturas > 68),
    "60 < T < 65" = sum(temperaturas > 60 & temperaturas < 65),
    "T > T_crit" = sum(temperaturas > T_crit))
}

estatisticas <- cbind(
  Box_Muller = resumo_amostral(T_box_muller),
  rnorm = resumo_amostral(T_rnorm)
)

contagens <- cbind(
  Box_Muller = contar_eventos(T_box_muller),
  rnorm = contar_eventos(T_rnorm)
)

probabilidades <- cbind(
  contagens / n_T,
  Teorica = c(
    pnorm(68, mean = mu, sd = sigma, lower.tail = FALSE),
    pnorm(65, mean = mu, sd = sigma) - pnorm(60, mean = mu, sd = sigma),
    r
  )
)

diferenca_pp <- 100 * (probabilidades["T > T_crit", c("Box_Muller", "rnorm")] - r)

cat(sprintf("E[X] = %.2f\nn_T = %d\nr = %.8f\nT_crit = %.8f °C\n",
            m, n_T, r, T_crit))
cat("\nEstatísticas amostrais (°C)\n")
print(round(estatisticas, 6))
cat("\nContagem de eventos por amostra\n")
print(contagens)
cat("\nProbabilidades (escala de 0 a 1)\n")
print(round(probabilidades, 6))
cat("\nP(T > T_crit): diferença entre a proporção empírica e r (p.p.)\n")
print(round(diferenca_pp, 6))
