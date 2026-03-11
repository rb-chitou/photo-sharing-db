-- ============================================================================
-- Creation des vues
-- ============================================================================

-- Vue pour les images populaires (basee sur les likes des 2 dernieres semaines)
CREATE OR REPLACE VIEW v_images_populaires AS
SELECT
    i.id_image,
    i.titre_image,
    c.nom_categorie,
    COUNT(l.id_like) AS nb_likes_recents,
    i.date_publication
FROM image i
LEFT JOIN likes l ON i.id_image = l.id_image AND l.date_like >= SYSDATE - 14
JOIN categorie c ON i.id_categorie = c.id_categorie
WHERE i.visibilite = 'public'
GROUP BY i.id_image, i.titre_image, c.nom_categorie, i.date_publication;

-- Vue pour les statistiques par utilisateur
CREATE OR REPLACE VIEW v_stats_utilisateur AS
SELECT
    u.id_utilisateur,
    u.login,
    COUNT(DISTINCT a.id_album) AS nb_albums,
    COUNT(DISTINCT i.id_image) AS nb_images_publiees,
    COUNT(DISTINCT l_donnes.id_like) AS nb_likes_donnes,
    COUNT(DISTINCT l_recus.id_like) AS nb_likes_recus
FROM utilisateur u
LEFT JOIN album a ON u.id_utilisateur = a.id_utilisateur
LEFT JOIN image i ON a.id_album = i.id_album
LEFT JOIN likes l_donnes ON u.id_utilisateur = l_donnes.id_utilisateur
LEFT JOIN likes l_recus ON i.id_image = l_recus.id_image
GROUP BY u.id_utilisateur, u.login;

COMMIT;

SHOW ERRORS
