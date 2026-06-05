# Instalar e carregar pacote GA
if(!require(GA)) install.packages("GA")
library(GA)

# 1. Definição do Problema
valores <- c(10, 20, 15, 30, 10, 15)
pesos   <- c(1, 2, 3, 5, 2, 4)
limite_peso <- 10

# 2. Função objetivo com Penalidade (Restrição)
fitness_fun <- function(x) {
  # x é um vetor binário (0 ou 1)
  
  valor_total <- sum(x * valores)
  peso_total <- sum(x * pesos)
  
  # Penalidade: se passar do limite, o fitness fica negativo
  if (peso_total > limite_peso) {
    return(-1000) # Penalidade alta (ou valor_total - 100 * peso_total)
  }
  
  return(valor_total) # Maximização
}

# 3. Executar o Algoritmo Genético
# binário: 6 itens (genes)
ga_result <- ga(type = "binary",
                fitness = fitness_fun,
                nBits = 6,
                popSize = 50,
                maxiter = 100,
                run = 20,
                pmutation = 0.2)

# 4. Resultados
summary(ga_result)
plot(ga_result)
print(ga_result@solution) # Melhor combinação de itens