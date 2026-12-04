
dados <- read.csv("pares-item-4-1.csv")
X <- dados$X
T_cpu <- dados$T

x_bar <- mean(X)
t_bar <- mean(T_cpu)
S_xx <- sum((X - x_bar)^2)
S_tt <- sum((T_cpu - t_bar)^2)
S_xt <- sum((X - x_bar) * (T_cpu - t_bar))

r_manual <- S_xt / sqrt(S_xx * S_tt)
r_pearson <- cor(X, T_cpu)

cat("Correlacao de Pearson (manual) =", r_manual, "\n")
cat("Correlacao de Pearson (R) =", r_pearson, "\n")

png("dispersao_item_4_2.png", width = 1800, height = 1300, res = 250)

plot(
  X, T_cpu,
  pch = 19,
  xlab = "Numero de requisicoes adicionais (X)",
  ylab = "Temperatura da CPU (C)",
  main = "Dispersao da temperatura em funcao de X"
)

dev.off()
