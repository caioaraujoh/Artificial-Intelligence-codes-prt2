# 1. Instalar e baixar o modelo em inglês (ou português "pt_core_news_sm")
!pip install spacy
!python -m spacy download en_core_web_sm

# 2. Importar e carregar o modelo
import spacy

nlp = spacy.load("en_core_web_sm")

# 3. Texto de exemplo
doc = nlp("Apple is looking at buying U.K. startup for $1 billion in 2026.")

# 4. Tokenização e Lemmatização
print("Tokens e Lemmas:\n")

for token in doc:
    print(f"{token.text:{10}} -> {token.lemma_:{10}} | {token.pos_}")

# 5. Reconhecimento de Entidades Nomeadas (NER)
print("\nEntidades Nomeadas:")

for ent in doc.ents:
    print(f"{ent.text} ({ent.label_})")