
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
S_tt <- sum((T_cpu - t_bar)^2)
S_xt <- sum((X - x_bar) * (T_cpu - t_bar))

r_manual <- S_xt / sqrt(S_xx * S_tt)
r_pearson <- cor(X, T_cpu)

cat("Correlacao de Pearson (manual) =", r_manual, "\n")
cat("Correlacao de Pearson (R) =", r_pearson, "\n")

stopifnot(isTRUE(all.equal(r_manual, r_pearson)))

img_dir <- if (dir.exists("../imagens")) "../imagens" else "Questão-4/imagens"
dir.create(img_dir, recursive = TRUE, showWarnings = FALSE)

png(file.path(img_dir, "dispersao_item_4_2.png"), width = 1800, height = 1300, res = 250)

plot(
  X, T_cpu,
  pch = 19,
  xlab = "Numero de requisicoes adicionais (X)",
  ylab = "Temperatura da CPU (C)",
  main = "Dispersao da temperatura em funcao de X"
)

dev.off()
