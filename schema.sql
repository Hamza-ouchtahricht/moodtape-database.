DROP DATABASE IF EXISTS moodtape;

CREATE DATABASE moodtape;

USE moodtape;

CREATE TABLE playlists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    pseudo_createur VARCHAR(100) NOT NULL,
    mood VARCHAR(20) NOT NULL CHECK(mood IN ('study','gym','chill','road_trip','party')),
    publique BOOLEAN NOT NULL DEFAULT TRUE,
    data_de_creation DATE NOT NULL DEFAULT (CURRENT_DATE)

);
CREATE TABLE morceaux (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(150) NOT NULL,
    artiste VARCHAR(150) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    duree_en_secondes INT NOT NULL ,
    annee_de_sortie YEAR,
    nombre_d_ecoutes INT NOT NULL DEFAULT 0,
    date_d_ajout DATE NOT NULL DEFAULT (CURRENT_DATE),
    playlist_id INT NOT NULL,
    CONSTRAINT chk_duree CHECK (duree_en_secondes > 0),
    CONSTRAINT chk_ecoutes CHECK (nombre_d_ecoutes >= 0),
    CONSTRAINT fk_connect_table 
    FOREIGN KEY (playlist_id) REFERENCES playlists(id) ON DELETE CASCADE
);