
set.seed(581706)

carga_latente <- rnorm(100)
ruido_termico <- rnorm(100)

X <- qbinom(pnorm(carga_latente), size = 50, prob = 0.08)

T <- 62 + 3.5 * (
  0.5 * carga_latente +
  sqrt(1 - 0.5^2) * ruido_termico
)

modelo <- lm(T ~ X)
residuos <- residuals(modelo)
r2 <- summary(modelo)$r.squared

cat("R2 =", r2, "\n")
print(summary(residuos))

png("residuos_vs_ajustados.png", width = 1800, height = 1300, res = 250)

plot(
  fitted(modelo), residuos,
  pch = 19,
  xlab = "Valores ajustados (°C)",
  ylab = "Resíduos (°C)",
  main = "Resíduos versus valores ajustados"
)

abline(h = 0, lty = 2)

dev.off()
