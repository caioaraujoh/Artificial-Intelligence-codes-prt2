!pip install tensorflow numpy scikit-learn matplotlib

import numpy as np
import tensorflow as tf
from tensorflow.keras import layers, models
from tensorflow.keras.datasets import mnist
from tensorflow.keras.utils import to_categorical
from sklearn.metrics import roc_auc_score, roc_curve
import matplotlib.pyplot as plt

# 1. Carregar e Preprocessar os Dados (MNIST)
#Não precisa digitar:
#O MNIST (Modified National Institute of Standards and Technology) é um famoso banco de dados de dígitos manuscritos (0-9)
#usado como "Hello World" para Machine Learning, contendo 60.000 imagens de treino e 10.000 de teste,
#cada uma em escala de cinza de 28x28 pixels, servindo como benchmark para algoritmos de reconhecimento de imagem e
#um excelente recurso para iniciantes aprenderem o básico de reconhecimento de padrões.
#Características Principais:
#Tamanho: 70.000 imagens no total (60.000 de treino, 10.000 de teste).
#Formato: Imagens em escala de cinza (tons de cinza) de 28x28 pixels.
#Classes: 10 classes, representando os dígitos de 0 a 9.
#Pré-processamento: As imagens são normalizadas, centralizadas e redimensionadas.
(X_train, y_train), (X_test, y_test) = mnist.load_data()

# Redimensionar para (número_amostras, altura, largura, canais) - CNNs esperam canais
X_train = X_train.reshape((60000, 28, 28, 1)).astype('float32') / 255
X_test = X_test.reshape((10000, 28, 28, 1)).astype('float32') / 255

# Para AUC, focaremos em um problema binário (ex: dígito 3 vs não-3) para simplificar
# ou usar a abordagem multiclasse do roc_auc_score. Vamos fazer multiclasse.
y_train_cat = to_categorical(y_train)
y_test_cat = to_categorical(y_test)

# 2. Construir a Rede Neural Convolucional (CNN)
model = models.Sequential([
    layers.Conv2D(32, (3, 3), activation='relu', input_shape=(28, 28, 1)),
    layers.MaxPooling2D((2, 2)),
    layers.Conv2D(64, (3, 3), activation='relu'),
    layers.MaxPooling2D((2, 2)),
    layers.Flatten(),
    layers.Dense(64, activation='relu'),
    layers.Dense(10, activation='softmax') # 10 classes para MNIST
])

# 3. Compilar o Modelo
model.compile(optimizer='adam',
              loss='categorical_crossentropy',
              metrics=['accuracy'])

# 4. Treinar o Modelo
print("Treinando o modelo...")
model.fit(X_train, y_train_cat, epochs=3, batch_size=64, validation_split=0.1)

# 5. Avaliação com AUC
print("\nCalculando AUC...")
# Obter probabilidades de predição
y_pred_probs = model.predict(X_test)

# Calcular AUC-ROC multiclasse (ovr = one-vs-rest)
auc = roc_auc_score(y_test_cat, y_pred_probs, multi_class='ovr')
print(f'AUC-ROC Score: {auc:.4f}')

# (Opcional) Calcular AUC individualmente para uma classe, ex: classe 3
# y_test_3 = (y_test == 3).astype(int)
# y_pred_3 = y_pred_probs[:, 3]
# auc_3 = roc_auc_score(y_test_3, y_pred_3)
# print(f'AUC para o dígito 3: {auc_3:.4f}')