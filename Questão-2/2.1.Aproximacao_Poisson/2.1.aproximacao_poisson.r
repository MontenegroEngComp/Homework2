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

lambda <- N * p_alerta
k <- 0:6
pmf_binom <- dbinom(k, size = N, prob = p_alerta)
pmf_pois <- dpois(k, lambda = lambda)

cat("lambda =", lambda, "\n\n")
print(data.frame(k = k, Binomial = pmf_binom, Poisson = pmf_pois, dif = abs(pmf_binom - pmf_pois)), digits = 6, row.names = FALSE)
cat("\nDiferenca maxima:", max(abs(pmf_binom - pmf_pois)), "\n")
