-- ============================================================================
-- Creation des index pour optimiser les requetes
-- ============================================================================

-- Index sur les dates pour les requetes temporelles
CREATE INDEX idx_image_date_publication ON image(date_publication);
CREATE INDEX idx_like_date_like ON likes(date_like);

-- Index sur les cles etrangeres frequemment utilisees
CREATE INDEX idx_image_id_album ON image(id_album);
CREATE INDEX idx_image_id_categorie ON image(id_categorie);
CREATE INDEX idx_album_id_utilisateur ON album(id_utilisateur);

-- Index sur les colonnes utilisees dans les jointures
CREATE INDEX idx_like_id_image ON likes(id_image);
CREATE INDEX idx_like_id_utilisateur ON likes(id_utilisateur);
CREATE INDEX idx_commentaire_id_image ON commentaire(id_image);

-- Index sur la visibilite pour filtrer rapidement
CREATE INDEX idx_image_visibilite ON image(visibilite);

-- Index sur le pays pour les statistiques par pays
CREATE INDEX idx_utilisateur_pays ON utilisateur(pays);

COMMIT;

SHOW ERRORS
