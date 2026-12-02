# Image de déploiement de l'application Streamlit
# Part de l'image officielle Python 3.12 allégée (Debian slim)
FROM python:3.12-slim

# Définit /app comme répertoire de travail courant dans le conteneur
WORKDIR /app

# Copie d'abord requirements.txt pour profiter du cache Docker sur l'installation des dépendances
COPY requirements.txt .
# Installe les dépendances Python sans garder le cache pip afin d'alléger l'image
RUN pip install --no-cache-dir -r requirements.txt

# Copie tout le code de l'application dans /app (hors fichiers ignorés par .dockerignore)
COPY . .

# Indique que l'application écoute sur le port 8501
EXPOSE 8501

# Lance l'application Streamlit au démarrage du conteneur (sans navigateur interactif et accessible depuis l'extérieur)
CMD ["streamlit", "run", "app.py", "--server.port=8501", "--server.address=0.0.0.0", "--server.headless=true"]
