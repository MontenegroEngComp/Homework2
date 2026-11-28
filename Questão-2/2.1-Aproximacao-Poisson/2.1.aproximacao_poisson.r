n_q1 <- 50
p_q1 <- 0.08
m <- n_q1 * p_q1
c <- sqrt(n_q1 * p_q1 * (1 - p_q1))

N <- round(m * 1e6)
p_alerta <- c / N

cat("m =", m, "\n")
cat("c =", c, "\n")
cat("N =", N, "\n")
cat("p_alerta =", p_alerta, "\n")
