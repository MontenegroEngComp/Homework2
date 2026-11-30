n <- 50
p <- 0.08
m <- n * p
c <- sqrt(n * p * (1 - p))

N <- round(m * 10^6)
p_alerta <- c / N
lambda <- N * p_alerta

media_binomial <- N * p_alerta
variancia_binomial <- N * p_alerta * (1 - p_alerta)
media_poisson <- lambda
variancia_poisson <- lambda

diferenca_medias <- abs(media_binomial - media_poisson)
diferenca_variancias <- abs(variancia_binomial - variancia_poisson)
erro_relativo_variancia <- diferenca_variancias / variancia_poisson * 100

cat(sprintf("N = %d\n", N))
cat(sprintf("p_alerta = %.12e\n", p_alerta))
cat(sprintf("lambda = %.12f\n", lambda))
cat(sprintf("E[Y] exata = %.12f\n", media_binomial))
cat(sprintf("Var(Y) exata = %.12f\n", variancia_binomial))
cat(sprintf("E[Y] Poisson = %.12f\n", media_poisson))
cat(sprintf("Var(Y) Poisson = %.12f\n", variancia_poisson))
cat(sprintf("Diferenca entre medias = %.12f\n", diferenca_medias))
cat(sprintf("Diferenca entre variancias = %.12f\n", diferenca_variancias))
cat(sprintf("Diferenca relativa das variancias = %.10f%%\n", erro_relativo_variancia))

resultados <- data.frame(
  Medida = c("Valor esperado", "Variancia"),
  Binomial_Exata = c(media_binomial, variancia_binomial),
  Poisson = c(media_poisson, variancia_poisson)
)

print(resultados, row.names = FALSE, digits = 12)

stopifnot(
  isTRUE(all.equal(media_binomial, media_poisson)),
  isTRUE(all.equal(diferenca_variancias, c^2 / N))
)
