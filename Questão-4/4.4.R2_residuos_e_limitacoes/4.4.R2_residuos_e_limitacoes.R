set.seed(581706, kind = "Mersenne-Twister", normal.kind = "Inversion")
z <- rnorm(100)
e <- rnorm(100)
X <- qbinom(pnorm(z), size = 50, prob = 0.08)
T <- 62 + 3.5 * (0.5 * z + sqrt(1 - 0.5^2) * e)

modelo <- lm(T ~ X)
summary(modelo)
residuos <- residuals(modelo)
summary(residuos)

g1 <- function() {
  plot(fitted(modelo), residuos, xlab = "Valores ajustados", ylab = "Residuos", main = "Residuos vs. Valores Ajustados")
  abline(h = 0, lty = 2)
}

g2 <- function() {
  qqnorm(residuos, main = "Q-Q Plot dos Residuos")
  qqline(residuos)
}

if (interactive()) {
  g1()
  g2()
}

png("residuos_vs_ajustados.png"); g1(); dev.off()
png("qqplot_residuos.png"); g2(); dev.off()
