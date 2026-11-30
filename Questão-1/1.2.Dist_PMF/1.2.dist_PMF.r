
M <- 581706
n <- 50
p <- 0.05 + (M %% 100) / 200
q <- 1 - p

x <- 0:n
pmf_manual <- choose(n, x) * p^x * q^(n - x)
pmf_r <- dbinom(x, size = n, prob = p)

tabela_pmf <- data.frame(
  x = x,
  PMF_formula = pmf_manual,
  PMF_R = pmf_r
)

cat("M mod 100 =", M %% 100, "\n")
cat("n =", n, "\n")
cat("p =", p, "\n")
cat("1 - p =", q, "\n")
cat("Suporte: 0 a", n, "\n")
cat("Soma das probabilidades =", sum(pmf_r), "\n")
cat("Maior diferenca entre as PMFs =", max(abs(pmf_manual - pmf_r)), "\n")

print(tabela_pmf, row.names = FALSE)

stopifnot(
  M %% 100 == 6,
  isTRUE(all.equal(p, 0.08)),
  isTRUE(all.equal(sum(pmf_r), 1)),
  isTRUE(all.equal(pmf_manual, pmf_r))
)
