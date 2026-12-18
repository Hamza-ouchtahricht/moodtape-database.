-- **Niveau 1 — Lire**


USE moodtape; 

  SELECT * FROM morceaux ;  -- show all cata

  SELECT titre FROM morceaux; -- show all titre 

 SELECT mood FROM playlists;

 SELECT DISTINCT genre FROM morceaux ORDER BY genre;

--  **Niveau 2 — Filtrer**

-- En tant qu'utilisateur·rice, je veux voir les morceaux de Rap.

SELECT * FROM morceaux WHERE genre = 'Rap';
-- En tant qu'utilisateur·rice, je veux voir les morceaux d'un artiste précis.
SELECT * FROM morceaux WHERE artiste = 'Aya Nakamura';

-- En tant qu'utilisateur·rice, je veux voir les morceaux de plus de 4 minutes.

SELECT * FROM morceaux WHERE duree_en_secondes>240;
-- En tant qu'utilisateur·rice, je veux voir les morceaux sortis entre 2020 et 2024.

SELECT * FROM morceaux WHERE  annee_de_sortie BETWEEN 2020 AND 2024;

-- En tant qu'utilisateur·rice, je cherche les titres qui contiennent « Power ».
SELECT * FROM morceaux WHERE titre LIKE '%nuit%';

SELECT * FROM morceaux WHERE (genre = 'Gnaoua' OR genre = 'Pop' OR genre = 'Rap' );
SELECT * FROM playlists WHERE mood = 'road_trip' AND publique = FALSE;


-- **Niveau 3 — Trier et limiter**
SELECT * FROM morceaux ORDER BY annee_de_sortie DESC;

-- En tant qu'utilisateur·rice, je veux voir le Top 5 des morceaux les plus écoutés.
SELECT * FROM morceaux ORDER BY nombre_d_ecoutes DESC LIMIT 5; 

-- En tant qu'utilisateur·rice, je veux voir les 3 morceaux les plus courts.
SELECT * FROM morceaux ORDER BY duree_en_secondes DESC LIMIT 3 OFFSET 17;

-- En tant qu'utilisateur·rice, je veux voir les morceaux triés par genre, puis par titre.
SELECT id, genre, titre FROM morceaux ORDER BY genre,titre ;

-- En tant que membre de l'équipe, je veux voir les 10 derniers morceaux ajoutés.

SELECT * FROM morceaux ORDER BY date_d_ajout DESC LIMIT 10 OFFSET 9;

-- -- **Niveau 4 — Calculer**
--  CHAR_LENGTH(morceaux);
--  SELECT DATALENGTH(id);
SELECT COUNT(*) AS total
FROM morceaux;

-- AVG(col)	la moyenne

-- SELECT ROUND(AVG(duree_en_secondes), 2) AS moyenne_en_sec FROM morceaux;
-- SELECT ROUND(AVG(duree_en_secondes/60),2) AS moyenne_en_min FROM morceaux;
-- En tant que membre de l'équipe, je veux connaître la durée du morceau le plus long et du plus court.
SELECT ROUND(AVG(duree_en_secondes), 2) AS moyenne_en_sec,
       ROUND(AVG(duree_en_secondes/60),2) AS moyenne_en_min,
       MIN(duree_en_secondes)AS mini_duree_en_secondes,
       MAX(duree_en_secondes)AS maxi_duree_en_secondes
FROM morceaux;

-- nombre_d_ecoutes
-- En tant que membre de l'équipe, je veux connaître le total des écoutes de la plateforme.
SELECT SUM(nombre_d_ecoutes) AS total_d_ecoutes FROM morceaux;
-- SELECT SUM(duree_en_secondes) AS total_duree_min FROM morceaux;
-- En tant que membre de l'équipe, je veux connaître la durée totale du catalogue en minutes.

SELECT ROUND(SUM(duree_en_secondes) / 60, 2) AS total_duree_min FROM morceaux;
-- En tant que créateur·rice, je veux savoir combien de morceaux contient la playlist n°1.

-- SELECT COUNT(*) WHERE playlist_id=1  AS total_playlist1
-- FROM morceaux;

SELECT COUNT(*) AS nb_total_playlist1
FROM morceaux
WHERE playlist_id = 1;

-- **Niveau 5 — Regrouper :**

-- En tant que membre de l'équipe, je veux connaître le nombre de morceaux par genre.

SELECT genre, COUNT(*) AS nb_genre
FROM morceaux
GROUP BY genre;

-- En tant que membre de l'équipe, je veux connaître les écoutes par artiste, du plus au moins écouté.
-- SELECT nombre_d_ecoutes, COUNT(*) AS nb_d_ecoutes
-- FROM morceaux
-- GROUP BY artiste;

-- En tant que membre de l'équipe, je veux connaître les écoutes par artiste, du plus au moins écouté.
SELECT artiste, SUM(nombre_d_ecoutes) AS nb_d_ecoutes      
FROM morceaux
GROUP BY artiste
ORDER BY nb_d_ecoutes DESC;

-- En tant que membre de l'équipe, je veux voir les genres qui ont au moins 3 morceaux.

SELECT genre, COUNT(*) AS nb_morceaux
FROM morceaux
GROUP BY genre
HAVING COUNT(*) >= 3
ORDER BY nb_morceaux DESC;

-- En tant que membre de l'équipe, je veux connaître le nombre de morceaux de chaque playlist
SELECT playlist_id , COUNT(playlist_id) AS nombre_morceaux
FROM morceaux 
GROUP BY playlist_id;

-- En tant que membre de l'équipe, je veux voir les playlists d'au moins 5 morceaux.


SELECT playlist_id , COUNT(playlist_id) AS nombre_morceaux
FROM morceaux 
GROUP BY playlist_id
HAVING COUNT(*) >=5
ORDER BY nombre_morceaux DESC;


