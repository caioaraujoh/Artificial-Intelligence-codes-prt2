# Instalar pacote se necessário
# install.packages("GA")
library(GA)

# --- 1. Dados do Problema ---
# Itens: 1-Livro, 2-Notebook, 3-Câmera, 4-Celular, 5-Carregador
valores <- c(100, 500, 300, 200, 50)
pesos <- c(1, 5, 2, 3, 1)
capacidade_max <- 6
n_itens <- length(valores)

# --- 2. Função de Aptidão (Fitness Function) ---
fitness_func <- function(solucao) {
  # solucao é um vetor binário: c(0, 1, 0, 1, 0)
  
  valor_total <- sum(solucao * valores)
  peso_total <- sum(solucao * pesos)
  
  # Restrição: penalizar peso > capacidade
  if (peso_total > capacidade_max) {
    # Penalidade: valor_total negativo ou muito pequeno
    return(0)
  } else {
    return(valor_total)
  }
}

# --- 3. Executar o Algoritmo Genético ---
set.seed(123) # Para reprodutibilidade
resultado <- ga(type = "binary",
                fitness = fitness_func,
                nBits = n_itens,
                popSize = 50,
                maxiter = 100,
                run = 20, # Para se não melhorar em 20 gerações
                pcrossover = 0.8,
                pmutation = 0.1)

# --- 4. Resultados ---
summary(resultado)
plot(resultado)

# Exibir os itens selecionados
selecionados <- as.vector(summary(resultado)$solution)
cat("\nItens selecionados (binário):", selecionados)
cat("\nValor total:", sum(selecionados * valores))
cat("\nPeso total:", sum(selecionados * pesos), "/", capacidade_max)