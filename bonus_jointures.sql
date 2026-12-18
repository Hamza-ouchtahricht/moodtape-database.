-- En tant qu'utilisateur·rice, je veux voir les morceaux avec le nom et le mood de leur playlist.
USE moodtape;

SELECT les_morceaux.titre,playlist.nom,playlist.mood FROM 
morceaux AS les_morceaux
INNER JOIN playlists AS playlist
ON les_morceaux.playlist_id = playlist.id;

-- En tant qu'utilisateur·rice, je veux connaître la durée totale de chaque playlist, avec son nom.

SELECT playlist.nom,SUM(les_morceaux.duree_en_secondes) AS total_duree
FROM morceaux AS les_morceaux
INNER JOIN playlists AS playlist ON les_morceaux.playlist_id = playlist.id
GROUP BY playlist.nom;

-- En tant que membre de l'équipe, je veux voir les playlists vides.

SELECT playlists.nom FROM playlists  LEFT JOIN morceaux ON playlists.id = morceaux.playlist_id
WHERE morceaux.playlist_id IS NULL;

-- En tant que membre de l'équipe, je veux connaître le nombre de morceaux par mood.

-- n9dr nkhdm b count hit khasha thsb liya 
SELECT playlists.mood, COUNT(morceaux.playlist_id) AS nombre_morceaux FROM playlists INNER JOIN morceaux ON playlists.id = morceaux.playlist_id
GROUP BY playlists.mood;




