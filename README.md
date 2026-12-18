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
### Diagramme ERD

Le diagramme contient deux tables principales :
- `playlists` : id, nom, pseudo_createur, mood, publique, date_de_creation.
- `morceaux` : id, titre, artiste, genre, duree_en_secondes, annee_de_sortie, nombre_d_ecoutes, date_d_ajout, playlist_id.

Relation : une playlist peut contenir plusieurs morceaux (`playlists.id` → `morceaux.playlist_id`).

![Diagramme ERD](files/ERD/diagram.png)

### Création des tables dans la base `moodtape`

Après la création de la base et du diagramme ERD, les tables ont été créées et vérifiées dans MySQL :

- **Sélection de la base :** `USE moodtape;` puis vérification avec `SHOW TABLES;`.
- **Table `playlists` :** contient `id`, `nom`, `pseudo_createur`, `mood` (avec contrainte `CHECK` sur `study`, `gym`, `chill`, `road_trip`, `party`), `publique` et `data_de_creation`.
- **Table `morceaux` :** contient `id`, `titre`, `artiste`, `genre`, `duree_en_secondes` (`CHECK > 0`), `annee_de_sortie`, `nombre_d_ecoutes` (`CHECK >= 0`), `date_d_ajout` et `playlist_id`.
- **Relation :** clé étrangère `playlist_id` vers `playlists(id)` avec `ON DELETE CASCADE`.
- **Vérification :** structure confirmée avec `DESCRIBE playlists;` et `DESCRIBE morceaux;`.

### Insertion des données de test (`seed.sql`)

- Création du fichier `seed.sql` avec des données d'exemple pour `playlists` et `morceaux`.
- Exécution du fichier dans la base `moodtape`.
- Vérification des données insérées avec `SELECT * FROM playlists;` et `SELECT * FROM morceaux;`.
### Opérations CRUD (`crud.sql`)

- Fichier `crud.sql` créé et testé sur la table `morceaux` dans la base `moodtape`.
- **Create :** `INSERT INTO morceaux ...`
- **Read :** `SELECT * FROM morceaux WHERE id = 20;`
- **Update :** `UPDATE morceaux SET nombre_d_ecoutes = nombre_d_ecoutes + 1 WHERE id = 20;`
- **Delete :** `DELETE FROM morceaux WHERE id = 21;`




## Requêtes et Bonus (Jour 4 & 5)

### Requêtes SQL (`queries.sql` et `bonus_jointures.sql`)
- **Niveaux 1 à 3 :** lecture, filtrage (`WHERE`, `LIKE`, `BETWEEN`, `IN`), tri (`ORDER BY`) et limitation (`LIMIT`).
- **Niveaux 4 et 5 :** calculs avec `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `ROUND`, et regroupements avec `GROUP BY` et `HAVING`.
- **Bonus jointures :** utilisation de `INNER JOIN` et `LEFT JOIN` pour relier `morceaux` et `playlists`, calculer la durée totale par playlist et afficher les playlists vides (`WHERE morceaux.id IS NULL`).

