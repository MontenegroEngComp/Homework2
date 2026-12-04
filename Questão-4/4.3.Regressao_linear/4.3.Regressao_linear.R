
arquivo_csv <- c(
  "pares-item-4-1.csv",
  "../4.1.Geração das 100 observações emparelhadas/dados/pares-item-4-1.csv",
  "Questão-4/4.1.Geração das 100 observações emparelhadas/dados/pares-item-4-1.csv"
)
arquivo_csv <- arquivo_csv[file.exists(arquivo_csv)][1]
if (is.na(arquivo_csv)) stop("Arquivo pares-item-4-1.csv nao encontrado. Execute o item 4.1.")

dados <- read.csv(arquivo_csv)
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

stopifnot(isTRUE(all.equal(unname(coef(modelo)), c(beta0_manual, beta1_manual))))

saveRDS(modelo, file.path(dirname(arquivo_csv), "modelo_ols_4_3.rds"))

img_dir <- if (dir.exists("../imagens")) "../imagens" else "Questão-4/imagens"
dir.create(img_dir, recursive = TRUE, showWarnings = FALSE)

png(file.path(img_dir, "regressao_item_4_3.png"), width = 1800, height = 1300, res = 250)

plot(
  X, T_cpu,
  pch = 19,
  xlab = "Numero de requisicoes adicionais (X)",
  ylab = "Temperatura da CPU (C)",
  main = "Regressao linear simples: T em funcao de X"
)

abline(modelo, col = "red", lwd = 2)

dev.off()
