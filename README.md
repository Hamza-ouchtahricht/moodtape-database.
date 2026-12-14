# Moodtape — Base de données relationnelle

**Date :** 14/12/2026  
**Jour 1 — Préparation de l'environnement Docker et MySQL**

## Présentation
Projet Moodtape : conception et manipulation d'une base de données MySQL dans un conteneur Docker, uniquement via le terminal (sans interface graphique).

## Travail réalisé aujourd'hui

- Création du dépôt GitHub `moodtape-database` et initialisation du `README.md`.
- Lancement du conteneur Docker `moodtape-db` avec MySQL 8.0.
- Vérification que le conteneur tourne avec `docker ps`.
- Connexion au client MySQL dans le terminal avec `docker exec`.
- Création de la base de données `moodtape`.
- Vérification de la base avec `SHOW DATABASES;`.
- Ajout de la capture d'écran dans le dossier `captures/`.

## Commandes utilisées

### Lancer le conteneur MySQL
docker run --name moodtape-db -e MYSQL_ROOT_PASSWORD=root -d mysql:8.0
### Vérifier le conteneur
docker ps
### Se connecter à MySQL
docker exec -it moodtape-db mysql -u root -p
### Créer et vérifier la base
CREATE DATABASE moodtape;
SHOW DATABASES;

**Date :** 15/12/2026  



