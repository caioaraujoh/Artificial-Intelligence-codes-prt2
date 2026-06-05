if(!require(GA)) install.packages("GA")
library(GA)
# Função a ser maximizada: f(x) = -x^2 + 4
fitness <- function(x) -x^2 + 4
# Rodar o algoritmo genético
result <- ga(type = "real-valued",
             fitness = fitness,
             min = -10,
             max = 10,
             popSize = 50,
             maxiter = 100)
summary(result)
plot(result)