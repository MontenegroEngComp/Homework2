out_dir <- if (file.exists("4.4.R2_residuos_e_limitacoes.R")) {
  "."
} else {
  "Questão-4/4.4.R2_residuos_e_limitacoes"
}
rds <- list.files(dirname(out_dir), pattern = "^modelo_ols_4_3\\.rds$", recursive = TRUE, full.names = TRUE)

if (length(rds) > 0) {
  modelo <- readRDS(rds[1])
} else {
  set.seed(581706, kind = "Mersenne-Twister", normal.kind = "Inversion")
  carga_latente <- rnorm(100)
  ruido_termico <- rnorm(100)
  X <- qbinom(pnorm(carga_latente), size = 50, prob = 0.08)
  T_cpu <- 62 + 3.5 * (0.5 * carga_latente + sqrt(1 - 0.5^2) * ruido_termico)
  modelo <- lm(T_cpu ~ X)
}

summary(modelo)
residuos <- residuals(modelo)
summary(residuos)

g1 <- function() {
  plot(fitted(modelo), residuos, pch = 19, col = rgb(0.12, 0.47, 0.71, 0.75),
       xlab = "Valores ajustados (°C)", ylab = "Resíduos (°C)",
       main = "Resíduos vs. Valores Ajustados", las = 1)
  abline(h = 0, col = "#D62728", lty = 2, lwd = 2)
}

g2 <- function() {
  qqnorm(residuos, pch = 19, col = rgb(0.12, 0.47, 0.71, 0.75),
         xlab = "Quantis teóricos", ylab = "Quantis amostrais dos resíduos",
         main = "Q-Q Plot Normal dos Resíduos", las = 1)
  qqline(residuos, col = "#D62728", lwd = 2)
}

if (interactive()) {
  g1()
  g2()
}

png(file.path(out_dir, "residuos_vs_ajustados.png"), width = 1800, height = 1300, res = 250); g1(); dev.off()
png(file.path(out_dir, "qqplot_residuos.png"), width = 1800, height = 1300, res = 250); g2(); dev.off()
