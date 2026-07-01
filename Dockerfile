#Telecharge l'image de base Python 3.13 slim
FROM python:3.13-slim 

#Definit le repertoire de travail dans le conteneur
WORKDIR /app

#Copie le fichier requirements.txt et le deplace dans le conteneur
COPY requirements.txt .

#Installe les dependances Python a partir du fichier requirements.txt et 
#supprime le cache pour economiser de l'espace si necessaire
RUN pip install -r requirements.txt

#Copie le reste des fichiers de l'application dans le conteneur
COPY ./app ./app

#Expose le port 8000 pour que l'application soit accessible depuis l'extérieur du conteneur 
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]

