
n <- 50
k <- 5

p_estimado <- k / n
verossimilhanca <- dbinom(k, size = n, prob = p_estimado)
log_verossimilhanca <- dbinom(k, size = n, prob = p_estimado, log = TRUE)

cat("n =", n, "\n")
cat("k =", k, "\n")
cat("MLE de p =", p_estimado, "\n")
cat("Verossimilhanca no MLE =", verossimilhanca, "\n")
cat("Log-verossimilhanca no MLE =", log_verossimilhanca, "\n")
