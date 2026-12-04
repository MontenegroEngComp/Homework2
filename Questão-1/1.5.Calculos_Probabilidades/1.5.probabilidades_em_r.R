
n <- 50
p <- 0.08

prob_a <- pbinom(19, size = n, prob = p, lower.tail = FALSE)
prob_b <- sum(dbinom(31:42, size = n, prob = p))
prob_c <- dbinom(31, size = n, prob = p)
r <- pbinom(3, size = n, prob = p, lower.tail = FALSE)

resultados <- data.frame(
  Evento = c("P(X >= 20)", "P(30 < X < 43)", "P(X = 31)", "P(X >= 4)"),
  Probabilidade = c(prob_a, prob_b, prob_c, r)
)

print(resultados, row.names = FALSE, digits = 10)
