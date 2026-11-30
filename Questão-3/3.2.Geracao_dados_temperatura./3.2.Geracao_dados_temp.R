# 1. parâmetros
n     <- 50
p     <- 0.08
m     <- n * p
n_T   <- round(100 * m) # 400
mu    <- 62
sigma <- 3.5

# 2. função box-muller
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

# 3. geração sequencial seed: 581706 (maior matricula)
set.seed(581706)

# conjunto 1
Z_bm         <- box_muller(n_T)
T_box_muller <- mu + sigma * Z_bm

# conjunto 2
T_rnorm      <- rnorm(n_T, mean = mu, sd = sigma)

# 4. validações automáticas
stopifnot(length(T_box_muller) == n_T, length(T_rnorm) == n_T)
stopifnot(all(is.finite(T_box_muller)), all(is.finite(T_rnorm)))

# 5. resumo comparativo
resumo <- data.frame(
  Metodo        = c("Box-Muller", "rnorm() (R)", "Teórico"),
  Media         = c(mean(T_box_muller), mean(T_rnorm), mu),
  Desvio_Padrao = c(sd(T_box_muller), sd(T_rnorm), sigma)
)

print(resumo, row.names = FALSE)

# 6. exportacao dos conjuntos p os prox itens da 3
saveRDS(
  list(T_box_muller = T_box_muller, T_rnorm = T_rnorm),
  file = "temperaturas_q3_2.rds"
)