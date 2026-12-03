# 1. leitura dos dados do 4.1
dados <- read.csv("pares-item-4-1.csv")

col_x <- grep("^x", names(dados), ignore.case = TRUE, value = TRUE)[1]
col_t <- grep("^t", names(dados), ignore.case = TRUE, value = TRUE)[1]

X     <- dados[[col_x]]
T_cpu <- dados[[col_t]]

stopifnot(length(X) == 100, length(T_cpu) == 100)

# 2. estimativa ols manual
x_bar <- mean(X)
t_bar <- mean(T_cpu)

S_xx <- sum((X - x_bar)^2)
S_xt <- sum((X - x_bar) * (T_cpu - t_bar))

beta1_manual <- S_xt / S_xx
beta0_manual <- t_bar - beta1_manual * x_bar

# 3. ajuste c função nativa lm()
modelo <- lm(T_cpu ~ X)
coefs  <- coef(modelo)

stopifnot(isTRUE(all.equal(beta0_manual, unname(coefs[1]))))
stopifnot(isTRUE(all.equal(beta1_manual, unname(coefs[2]))))

resumo_lm <- summary(modelo)
ic_coefs  <- confint(modelo)

# 4. impressão dos resultados
cat("=== RESUMO ITEM 4.3 ===\n")
print(resumo_lm)
cat("Intervalos de confianca (95%) dos coeficientes:\n")
print(round(ic_coefs, 4))

# exporta o modelo para facilitar o Item 4.4
saveRDS(modelo, file = "modelo_ols_4_3.rds")

# 5. gráfico de dispersão com a reta OLS ajustada
png("regressao_item_4_3.png", width = 1800, height = 1300, res = 250)
par(mar = c(4.5, 4.5, 3, 1.5))

plot(
  X, T_cpu,
  pch  = 19,
  col  = rgb(0.12, 0.47, 0.71, 0.75),
  xlab = "Número de requisições adicionais (X)",
  ylab = "Temperatura da CPU (°C)",
  main = "Regressão Linear Simples (OLS): Temperatura (T) vs. X",
  las  = 1
)
grid(col = "gray85", lty = "dotted")

abline(modelo, col = "#D62728", lwd = 2.2)

eq_texto <- bquote(hat(T) == .(gsub("\\.", ",", sprintf("%.4f", coefs[1]))) +
                     .(gsub("\\.", ",", sprintf("%.4f", coefs[2]))) * X)

legend(
  "bottomright",
  legend = c("Observações (n = 100)", as.expression(eq_texto)),
  col    = c(rgb(0.12, 0.47, 0.71, 0.75), "#D62728"),
  pch    = c(19, NA),
  lty    = c(NA, 1),
  lwd    = c(NA, 2.2),
  bty    = "n",
  cex    = 0.9
)

dev.off()
cat("Gráfico salvo em: regressao_item_4_3.png\n")