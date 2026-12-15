USE moodtape;


INSERT INTO morceaux (titre,artiste,genre,duree_en_secondes,annee_de_sortie,nombre_d_ecoutes,date_d_ajout,playlist_id) VALUES
  ('GHOST','random','Pop',300,2026,0,'2026-10-15',1);

 SELECT * FROM  morceaux WHERE id =20;
UPDATE morceaux
SET  nombre_d_ecoutes = nombre_d_ecoutes +1
WHERE id = 20;


SELECT * FROM morceaux WHERE id =21;
DELETE FROM morceaux WHERE id =21;

