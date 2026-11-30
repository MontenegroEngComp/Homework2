n <- 50
p <- 0.08
n_T <- round(100 * n * p)
mu <- 62
sigma <- 3.5

box_muller <- function(n) {
  pares <- ceiling(n / 2)
  U1 <- pmax(runif(pares), .Machine$double.xmin)
  U2 <- runif(pares)
  Z <- c(rbind(
    sqrt(-2 * log(U1)) * cos(2 * pi * U2),
    sqrt(-2 * log(U1)) * sin(2 * pi * U2)
  ))
  Z[1:n]
}

set.seed(581706)
T_bm <- mu + sigma * box_muller(n_T)
T_rn <- rnorm(n_T, mean = mu, sd = sigma)

resumo <- data.frame(
  Metodo = c("Box-Muller", "rnorm()", "Teórico"),
  Media = c(mean(T_bm), mean(T_rn), mu),
  Desvio_Padrao = c(sd(T_bm), sd(T_rn), sigma),
  Min = c(min(T_bm), min(T_rn), NA),
  Max = c(max(T_bm), max(T_rn), NA)
)
print(resumo, digits = 4, row.names = FALSE)

img_dir <- if (dir.exists("../imagens")) "../imagens" else "Questão-3/imagens"
dir.create(img_dir, recursive = TRUE, showWarnings = FALSE)

desenhar_hist <- function(dados, titulo, cor, cex_leg = 0.85) {
  hist(dados, breaks = seq(51.25, 73.75, by = 1.5), freq = FALSE,
       xlim = c(50, 75), ylim = c(0, 0.165), col = cor, border = "white",
       main = titulo, xlab = "Temperatura da CPU (°C)", ylab = "Densidade")
  curve(dnorm(x, mean = mu, sd = sigma), add = TRUE, col = "red", lwd = 2)
  abline(v = mu, lty = 2, lwd = 1.5)
  legend("topright",
         legend = c("Simulado", "Normal teórica", "Média (62 °C)"),
         fill = c(cor, NA, NA), border = c("white", NA, NA),
         col = c(NA, "red", "black"), lty = c(NA, 1, 2), lwd = c(NA, 2, 1.5),
         bty = "n", cex = cex_leg)
}

png(file.path(img_dir, "3.4.histograma_box_muller.png"), width = 1600, height = 1000, res = 200)
desenhar_hist(T_bm, "Temperatura da CPU — Box-Muller (n = 400)", "steelblue3")
dev.off()

png(file.path(img_dir, "3.4.histograma_rnorm.png"), width = 1600, height = 1000, res = 200)
desenhar_hist(T_rn, "Temperatura da CPU — rnorm() (n = 400)", "darkseagreen4")
dev.off()

png(file.path(img_dir, "3.4.histogramas_comparacao.png"), width = 2400, height = 1050, res = 200)
par(mfrow = c(1, 2))
desenhar_hist(T_bm, "Box-Muller (n = 400)", "steelblue3", cex_leg = 0.78)
desenhar_hist(T_rn, "rnorm() (n = 400)", "darkseagreen4", cex_leg = 0.78)
dev.off()
