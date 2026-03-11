-- ============================================================================
-- Requetes SQL demandees dans le projet
-- ============================================================================

SET SERVEROUTPUT ON
SET PAGESIZE 1000
SET LINESIZE 1000

-- ============================================================================
-- Requete 1 : Nombre d'images publiees par categorie au cours des 2 dernieres semaines
-- ============================================================================
PROMPT ========================================
PROMPT Requete 1 : Images publiees par categorie (2 dernieres semaines)
PROMPT ========================================

SELECT
    c.nom_categorie,
    COUNT(i.id_image) AS nb_images_publiees
FROM categorie c
LEFT JOIN image i ON c.id_categorie = i.id_categorie
    AND i.date_publication >= SYSDATE - 14
GROUP BY c.nom_categorie
ORDER BY nb_images_publiees DESC;

-- ============================================================================
-- Requete 2 : Par utilisateur, nombre d'albums, images, likes donnes et recus
-- ============================================================================
PROMPT ========================================
PROMPT Requete 2 : Statistiques par utilisateur
PROMPT ========================================

SELECT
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
GROUP BY u.login
ORDER BY u.login;

-- ============================================================================
-- Requete 3 : Pour chaque image, nombre de likes par pays, avec difference max-min
-- ============================================================================
PROMPT ========================================
PROMPT Requete 3 : Likes par pays pour chaque image
PROMPT ========================================

WITH likes_par_pays AS (
    SELECT
        i.id_image,
        i.titre_image,
        u.pays,
        COUNT(l.id_like) AS nb_likes
    FROM image i
    LEFT JOIN likes l ON i.id_image = l.id_image
    LEFT JOIN utilisateur u ON l.id_utilisateur = u.id_utilisateur
    WHERE u.pays IS NOT NULL
    GROUP BY i.id_image, i.titre_image, u.pays
),
stats_image AS (
    SELECT
        id_image,
        titre_image,
        MAX(nb_likes) AS max_likes,
        MIN(nb_likes) AS min_likes
    FROM likes_par_pays
    GROUP BY id_image, titre_image
)
SELECT
    s.id_image,
    s.titre_image,
    s.max_likes,
    s.min_likes,
    (s.max_likes - s.min_likes) AS difference
FROM stats_image s
ORDER BY ABS(s.max_likes - s.min_likes) DESC;

-- ============================================================================
-- Requete 4 : Images avec au moins 2x plus de likes que la moyenne de leur categorie
-- ============================================================================
PROMPT ========================================
PROMPT Requete 4 : Images avec 2x plus de likes que la moyenne de leur categorie
PROMPT ========================================

WITH likes_par_image AS (
    SELECT
        i.id_image,
        i.titre_image,
        i.id_categorie,
        COUNT(l.id_like) AS nb_likes
    FROM image i
    LEFT JOIN likes l ON i.id_image = l.id_image
    GROUP BY i.id_image, i.titre_image, i.id_categorie
),
moyenne_par_categorie AS (
    SELECT
        id_categorie,
        AVG(nb_likes) AS moyenne_likes
    FROM likes_par_image
    GROUP BY id_categorie
)
SELECT
    lpi.id_image,
    lpi.titre_image,
    c.nom_categorie,
    lpi.nb_likes,
    ROUND(mpc.moyenne_likes, 2) AS moyenne_categorie
FROM likes_par_image lpi
JOIN moyenne_par_categorie mpc ON lpi.id_categorie = mpc.id_categorie
JOIN categorie c ON lpi.id_categorie = c.id_categorie
WHERE lpi.nb_likes >= (2 * mpc.moyenne_likes)
ORDER BY lpi.nb_likes DESC;

-- ============================================================================
-- Requete 5 : Top 10 couples d'images les plus souvent likees ensemble
-- ============================================================================
PROMPT ========================================
PROMPT Requete 5 : Top 10 couples d'images likees ensemble
PROMPT ========================================

SELECT
    l1.id_image AS id_image_1,
    l2.id_image AS id_image_2,
    COUNT(DISTINCT l1.id_utilisateur) AS nb_utilisateurs_communs
FROM likes l1
JOIN likes l2 ON l1.id_utilisateur = l2.id_utilisateur
    AND l1.id_image < l2.id_image
GROUP BY l1.id_image, l2.id_image
ORDER BY nb_utilisateurs_communs DESC
FETCH FIRST 10 ROWS ONLY;
