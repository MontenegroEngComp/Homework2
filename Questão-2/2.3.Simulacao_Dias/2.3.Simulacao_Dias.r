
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
  Alertas = valores,
  Frequencia_simulada = frequencia_relativa,
  Poisson = pmf_poisson,
  Binomial_exata = pmf_binomial
)

medidas <- data.frame(
  Medida = c("Media", "Variancia", "Desvio padrao"),
  Simulacao = c(mean(y), var(y), sd(y)),
  Binomial_exata = c(
    N * p_alerta,
    N * p_alerta * (1 - p_alerta),
    sqrt(N * p_alerta * (1 - p_alerta))
  ),
  Poisson = c(lambda, lambda, sqrt(lambda))
)

print(tabela, row.names = FALSE)
print(medidas, row.names = FALSE)

cat("Maior diferenca simulacao-Poisson:",
    max(abs(frequencia_relativa - pmf_poisson)), "\n")
cat("Maior diferenca Binomial-Poisson:",
    max(abs(pmf_binomial - pmf_poisson)), "\n")

img_dir <- if (dir.exists("../imagens")) "../imagens" else "Questão-2/imagens"
dir.create(img_dir, recursive = TRUE, showWarnings = FALSE)

png(file.path(img_dir, "2.3.grafico_binomial_poisson.png"), width = 1300, height = 850, res = 140)

posicoes <- barplot(
  frequencia_relativa,
  names.arg = valores,
  col = "steelblue3",
  border = "white",
  ylim = c(0, max(frequencia_relativa, pmf_poisson) * 1.17),
  xlab = "Numero diario de alertas criticos (y)",
  ylab = "Probabilidade / Frequencia relativa",
  main = "Numero Diario de Alertas Criticos: Binomial Exata vs. Poisson",
  space = 0.25
)

lines(posicoes, pmf_poisson, type = "b",
      pch = 19, col = "indianred2", lwd = 2)

legend(
  "topright",
  legend = c(
    "Frequencia relativa observada (10.000 dias)",
    "PMF teorica de Poisson"
  ),
  col = c("steelblue3", "indianred2"),
  pch = c(15, 19),
  lty = c(NA, 1),
  bty = "n"
)

dev.off()
