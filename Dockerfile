# Image de base légère avec Python
FROM python:3.9-slim

# Définit le répertoire de travail à l'intérieur du conteneur
WORKDIR /app

# Copie le fichier des dépendances d'abord (pour profiter du cache Docker)
COPY requirements.txt .

# Installe les dépendances
RUN pip install --no-cache-dir -r requirements.txt

# Copie le reste du code
COPY app.py .

# Le port sur lequel l'application écoute
EXPOSE 5000

# Commande pour lancer l'application
CMD ["python", "app.py"]
