USE moodtape;

INSERT INTO playlists (nom, pseudo_createur, mood, publique, data_de_creation) VALUES
  ('Study Chill','hamza','study',TRUE,'2026-10-9'),
  ('bass_gym','othman_fit','gym',TRUE,'2026-10-10'),
  ('stay_calm','adil_chill','chill',TRUE,'2026-10-11'),
  ('Route_atlas','mohamed_mknasi','road_trip',FALSE,'2026-10-12'),
  ('night_club','madara','party',TRUE,'2026-10-13');

INSERT INTO morceaux(titre,artiste,genre,duree_en_secondes,annee_de_sortie,nombre_d_ecoutes,date_d_ajout,playlist_id) VALUES
  ('Djadja', 'Aya Nakamura', 'Pop', 175, 2018, 520, '2026-10-15', 1),
  ('Stronger', 'Kanye West', 'Rap', 311, 2007, 450, '2026-10-22', 1),
  ('La Tortura', 'Shakira', 'Pop', 212, 2005, 400, '2026-11-05', 1),
  ('Zina', 'Fahd Benchemsi', 'Gnaoua', 240, 2020, 210, '2026-11-28', 1),
  ('Jina F W9tna', 'Morphine', 'Rap', 200, 2021, 280, '2026-12-05', 1),
  ('Pookie', 'Aya Nakamura', 'RnB', 192, 2018, 310, '2026-10-18', 2),
  ('Lose Yourself', 'Eminem', 'Rap', 326, 2002, 650, '2026-10-28', 2),
  ('Mockingbird', 'Eminem', 'Rap', 250, 2004, 430, '2026-11-12', 2),
  ('Roar', 'Katy Perry', 'Pop', 223, 2013, 500, '2026-11-25', 2),
  ('Without Me', 'Eminem', 'Rap', 291, 2002, 420, '2026-12-08', 2),
  ('Jolie nana', 'Aya Nakamura', 'Afro-pop', 207, 2020, 480, '2026-10-20', 3),
  ('Stan', 'Eminem', 'Rap', 404, 2000, 390, '2026-11-02', 3),
  ('Heartless', 'Kanye West', 'Rap', 211, 2008, 320, '2026-11-18', 3),
  ('Hips Dont Lie', 'Shakira', 'Pop', 218, 2006, 540, '2026-12-02', 3),
  ('Nuit Blanche', 'Movis Jo', 'Electro', 205, 2022, 150, '2026-12-10', 3),
  ('Waka Waka', 'Shakira', 'Pop', 202, 2010, 600, '2026-10-25', 4),
  ('Power', 'Kanye West', 'Rap', 292, 2010, 380, '2026-11-10', 4),
  ('Dark Horse', 'Katy Perry', 'Pop', 215, 2013, 360, '2026-11-22', 4),
  ('Copines', 'Aya Nakamura', 'Pop', 180, 2018, 410, '2026-12-06', 4),
  ('Sidi', 'Fahd Benchemsi', 'Gnaoua', 225, 2020, 175, '2026-12-12', 4);
