# 1. Instalar a biblioteca TextBlob (se necessário)
!pip install textblob

# 2. Importar as bibliotecas
from textblob import TextBlob

# 3. Frases para análise
frases = [
    "Eu adoro aprender processamento de linguagem natural!",
    "Este modelo é muito lento e ruim.",
    "O resultado foi neutro, nem bom nem mau.",
    "Colab é uma excelente ferramenta para Python."
]

# 4. Processar e Analisar Sentimentos
print("Análise de Sentimentos:\n")

for frase in frases:

    # Cria o objeto TextBlob
    blob = TextBlob(frase)

    # Polaridade vai de -1.0 (negativo) a 1.0 (positivo)
    sentimento = blob.sentiment.polarity

    # Classificação simples
    if sentimento > 0:
        label = "Positivo 😊"
    elif sentimento < 0:
        label = "Negativo 😞"
    else:
        label = "Neutro 😐"

    print(f"Frase: {frase}")
    print(f"Sentimento: {label} (Score: {sentimento:.2f})\n")