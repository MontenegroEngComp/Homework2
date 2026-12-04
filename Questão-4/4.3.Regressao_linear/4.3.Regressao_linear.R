
dados <- read.csv("pares-item-4-1.csv")
X <- dados$X
T_cpu <- dados$T

x_bar <- mean(X)
t_bar <- mean(T_cpu)
S_xx <- sum((X - x_bar)^2)
S_xt <- sum((X - x_bar) * (T_cpu - t_bar))

beta1_manual <- S_xt / S_xx
beta0_manual <- t_bar - beta1_manual * x_bar

modelo <- lm(T_cpu ~ X)

cat("Intercepto manual =", beta0_manual, "\n")
cat("Inclinacao manual =", beta1_manual, "\n")

print(coef(modelo))

png("regressao_item_4_3.png", width = 1800, height = 1300, res = 250)

plot(
  X, T_cpu,
  pch = 19,
  xlab = "Numero de requisicoes adicionais (X)",
  ylab = "Temperatura da CPU (C)",
  main = "Regressao linear simples: T em funcao de X"
)

abline(modelo, col = "red", lwd = 2)

dev.off()
