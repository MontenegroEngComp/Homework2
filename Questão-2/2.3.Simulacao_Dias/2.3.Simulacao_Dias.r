M <- 581706
p <- 0.05 + (M %% 100) / 200
n <- 50
m <- n * p
c <- sqrt(n * p * (1 - p))
N <- round(m * 10^6)
p_alerta <- c / N
lambda <- N * p_alerta

dias <- 10000
set.seed(123)
y <- rbinom(dias, size = N, prob = p_alerta)

valores <- 0:max(10, y)
frequencia_relativa <- tabulate(y + 1, nbins = length(valores)) / dias
pmf_poisson <- dpois(valores, lambda = lambda)
pmf_binomial <- dbinom(valores, size = N, prob = p_alerta)

tabela <- data.frame(
  y = valores,
  Frequencia_simulada = frequencia_relativa,
  Poisson = pmf_poisson,
  Binomial_exata = pmf_binomial
)

medidas <- data.frame(
  Medida = c("Media", "Variancia", "Desvio padrao"),
  Simulacao = c(mean(y), var(y), sd(y)),
  Binomial_exata = c(N * p_alerta, N * p_alerta * (1 - p_alerta), sqrt(N * p_alerta * (1 - p_alerta))),
  Poisson = c(lambda, lambda, sqrt(lambda))
)

erro_maximo_simulacao <- max(abs(frequencia_relativa - pmf_poisson))
erro_medio_simulacao <- mean(abs(frequencia_relativa - pmf_poisson))
erro_maximo_teorico <- max(abs(pmf_binomial - pmf_poisson))

observado <- c(tabulate(y[y < 7] + 1, nbins = 7), sum(y >= 7))
probabilidades <- c(dpois(0:6, lambda = lambda), ppois(6, lambda = lambda, lower.tail = FALSE))
esperado <- dias * probabilidades
qui_quadrado <- sum((observado - esperado)^2 / esperado)
graus_liberdade <- length(observado) - 1
p_valor <- pchisq(qui_quadrado, df = graus_liberdade, lower.tail = FALSE)

print(tabela, row.names = FALSE)
print(medidas, row.names = FALSE)
cat("N =", N, "\n")
cat("p_alerta =", format(p_alerta, digits = 10), "\n")
cat("lambda =", format(lambda, digits = 10), "\n")
cat("Intervalo da simulacao:", min(y), "a", max(y), "\n")
cat("Maior erro absoluto (simulacao x Poisson):", erro_maximo_simulacao, "\n")
cat("Erro absoluto medio (simulacao x Poisson):", erro_medio_simulacao, "\n")
cat("Maior erro absoluto (Binomial x Poisson):", erro_maximo_teorico, "\n")
cat("Qui-quadrado =", qui_quadrado, "\n")
cat("Graus de liberdade =", graus_liberdade, "\n")
cat("p-valor =", p_valor, "\n")

png("grafico_item_2_3_binomial_poisson.png", width = 1300, height = 850, res = 140)
par(mar = c(5, 5, 4, 2) + 0.1)
barplot(
  frequencia_relativa,
  names.arg = valores,
  col = "steelblue3",
  border = "white",
  ylim = c(0, max(frequencia_relativa, pmf_poisson) * 1.17),
  xlab = "Numero diario de alertas criticos (y)",
  ylab = "Probabilidade / Frequencia relativa",
  main = "Numero Diario de Alertas Criticos: Binomial Exata vs. Poisson",
  space = 0.25
) -> posicoes
lines(posicoes, pmf_poisson, type = "b", pch = 19, col = "indianred2", lwd = 2)
legend(
  "topright",
  legend = c("Frequencia relativa observada (10.000 dias)", "PMF teorica de Poisson"),
  fill = c("steelblue3", NA),
  border = c("white", NA),
  lty = c(NA, 1),
  pch = c(NA, 19),
  col = c("steelblue3", "indianred2"),
  bty = "n"
)
dev.off()
