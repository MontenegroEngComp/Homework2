n_pares <- 100L
n_requisicoes <- 50L
matricula_maior <- 581706L
p <- 0.05 + (matricula_maior %% 100L) / 200
mu <- 62
sigma <- 3.5
rho_latente <- 0.5

set.seed(581706, kind = "Mersenne-Twister", normal.kind = "Inversion")
carga_latente <- rnorm(n_pares)
ruido_termico <- rnorm(n_pares)

X <- qbinom(pnorm(carga_latente), size = n_requisicoes, prob = p)
Z_temperatura <- rho_latente * carga_latente +
  sqrt(1 - rho_latente^2) * ruido_termico
T <- mu + sigma * Z_temperatura

pares <- data.frame(observacao = seq_len(n_pares), X = X, T = T)

dir_dados <- if (dir.exists("dados")) {
  "dados"
} else {
  "Questão-4/4.1.Geração das 100 observações emparelhadas/dados"
}
dir.create(dir_dados, recursive = TRUE, showWarnings = FALSE)
write.csv(pares, file.path(dir_dados, "pares-item-4-1.csv"), row.names = FALSE)
print(head(pares), row.names = FALSE)
