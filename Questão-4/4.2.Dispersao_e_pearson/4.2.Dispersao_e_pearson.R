# 1. leitura dos dados gerados no item anteriir
dados <- read.csv("pares-item-4-1.csv")

# identifica as colunas x e t
col_x <- grep("^x", names(dados), ignore.case = TRUE, value = TRUE)[1]
col_t <- grep("^t", names(dados), ignore.case = TRUE, value = TRUE)[1]

X     <- dados[[col_x]]
T_cpu <- dados[[col_t]]

stopifnot(length(X) == 100, length(T_cpu) == 100)
stopifnot(all(is.finite(X)), all(is.finite(T_cpu)))

# 2. calculo da correlação de Pearson 
x_bar <- mean(X)
t_bar <- mean(T_cpu)

S_xx <- sum((X - x_bar)^2)
S_tt <- sum((T_cpu - t_bar)^2)
S_xt <- sum((X - x_bar) * (T_cpu - t_bar))

r_manual  <- S_xt / sqrt(S_xx * S_tt)
r_pearson <- cor(X, T_cpu, method = "pearson")

stopifnot(isTRUE(all.equal(r_manual, r_pearson)))

# teste de significância e ic 95% para a correlação
teste_cor <- cor.test(X, T_cpu, method = "pearson")

# 3. impressão dos resultados para o relatório 
cat("=== RESUMO ITEM 4.2 ===\n")
cat(sprintf("n = %d\n", length(X)))
cat(sprintf("Media(X) = %.4f | DP(X) = %.4f\n", x_bar, sd(X)))
cat(sprintf("Media(T) = %.4f | DP(T) = %.4f\n", t_bar, sd(T_cpu)))
cat(sprintf("S_xx = %.4f | S_tt = %.4f | S_xt = %.4f\n", S_xx, S_tt, S_xt))
cat(sprintf("Correlacao de Pearson (r) = %.4f\n", r_pearson))
cat(sprintf("Estatistica t = %.4f | gl = %d | p-valor = %.4e\n",
            teste_cor$statistic, teste_cor$parameter, teste_cor$p.value))
cat(sprintf("IC 95%% para r = [%.4f; %.4f]\n",
            teste_cor$conf.int[1], teste_cor$conf.int[2]))

# 4. grafico de dispersão 
png("dispersao_item_4_2.png", width = 1800, height = 1300, res = 250)
par(mar = c(4.5, 4.5, 3, 1.5))

plot(
  X, T_cpu,
  pch  = 19,
  col  = rgb(0.12, 0.47, 0.71, 0.75),
  xlab = "Número de requisições adicionais (X)",
  ylab = "Temperatura da CPU (°C)",
  main = "Dispersão da Temperatura da CPU (T) em função de X",
  las  = 1
)
grid(col = "gray85", lty = "dotted")

legend(
  "topleft",
  legend = sprintf("r = %.4f (n = 100)", r_pearson),
  bty    = "n",
  cex    = 0.95
)

dev.off()
cat("Gráfico salvo em: dispersao_item_4_2.png\n")