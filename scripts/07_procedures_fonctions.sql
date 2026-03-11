-- ============================================================================
-- Procedures et fonctions PL/SQL
-- ============================================================================

SET SERVEROUTPUT ON

-- ============================================================================
-- Fonction : Conversion des informations d'une image au format JSON
-- ============================================================================
CREATE OR REPLACE FUNCTION image_to_json(id_image_p INTEGER)
RETURN VARCHAR2
IS
    titre_v image.titre_image%TYPE;
    auteur_v utilisateur.login%TYPE;
    categorie_v categorie.nom_categorie%TYPE;
    nb_likes_v INTEGER;
    date_pub_v DATE;
    json_v VARCHAR2(4000);
BEGIN
    -- Recuperation des informations de l'image
    SELECT
        i.titre_image,
        u.login,
        c.nom_categorie,
        i.date_publication,
        COUNT(l.id_like)
    INTO
        titre_v,
        auteur_v,
        categorie_v,
        date_pub_v,
        nb_likes_v
    FROM image i
    JOIN album a ON i.id_album = a.id_album
    JOIN utilisateur u ON a.id_utilisateur = u.id_utilisateur
    JOIN categorie c ON i.id_categorie = c.id_categorie
    LEFT JOIN likes l ON i.id_image = l.id_image
    WHERE i.id_image = id_image_p
    GROUP BY i.titre_image, u.login, c.nom_categorie, i.date_publication;

    -- Construction du JSON
    json_v := '{' ||
        '"id_image":' || id_image_p || ',' ||
        '"titre":"' || titre_v || '",' ||
        '"auteur":"' || auteur_v || '",' ||
        '"categorie":"' || categorie_v || '",' ||
        '"date_publication":"' || TO_CHAR(date_pub_v, 'YYYY-MM-DD') || '",' ||
        '"nb_likes":' || nb_likes_v ||
    '}';

    RETURN json_v;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN '{"error":"Image non trouvee"}';
    WHEN OTHERS THEN
        RETURN '{"error":"Erreur lors de la conversion"}';
END;
/

SHOW ERRORS

-- ============================================================================
-- Procedure : Generation de la newsletter hebdomadaire
-- ============================================================================
CREATE OR REPLACE PROCEDURE generer_newsletter IS
    CURSOR images_populaires_curs IS
        SELECT
            i.id_image,
            i.titre_image,
            c.nom_categorie,
            COUNT(l.id_like) AS nb_likes
        FROM image i
        JOIN categorie c ON i.id_categorie = c.id_categorie
        LEFT JOIN likes l ON i.id_image = l.id_image
            AND l.date_like >= SYSDATE - 7
        WHERE i.date_publication >= SYSDATE - 7
            AND i.visibilite = 'public'
        GROUP BY i.id_image, i.titre_image, c.nom_categorie
        ORDER BY nb_likes DESC
        FETCH FIRST 20 ROWS ONLY;

    image_row images_populaires_curs%ROWTYPE;
    contenu_v CLOB;
    compteur_v INTEGER := 0;
BEGIN
    -- En-tete de la newsletter
    contenu_v := 'NEWSLETTER HEBDOMADAIRE - TOP 20 IMAGES DE LA SEMAINE' || CHR(10) || CHR(10);
    contenu_v := contenu_v || 'Date : ' || TO_CHAR(SYSDATE, 'DD/MM/YYYY') || CHR(10);
    contenu_v := contenu_v || '========================================' || CHR(10) || CHR(10);

    -- Parcours des images populaires
    FOR image_row IN images_populaires_curs
    LOOP
        compteur_v := compteur_v + 1;
        contenu_v := contenu_v || compteur_v || '. ' || image_row.titre_image || CHR(10);
        contenu_v := contenu_v || '   Categorie : ' || image_row.nom_categorie || CHR(10);
        contenu_v := contenu_v || '   Nombre de likes : ' || image_row.nb_likes || CHR(10);
        contenu_v := contenu_v || CHR(10);
    END LOOP;

    IF compteur_v = 0 THEN
        contenu_v := contenu_v || 'Aucune image publiee cette semaine.' || CHR(10);
    END IF;

    -- Enregistrement de la newsletter
    INSERT INTO newsletter VALUES (
        seq_newsletter.nextval,
        SYSDATE,
        contenu_v
    );

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Newsletter generee avec succes - ' || compteur_v || ' images incluses');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur lors de la generation de la newsletter');
        ROLLBACK;
END;
/

SHOW ERRORS

-- ============================================================================
-- Procedure : Generation de suggestions d'images pour un utilisateur
-- ============================================================================
CREATE OR REPLACE PROCEDURE generer_suggestions(id_utilisateur_p INTEGER) IS
    CURSOR images_suggerees_curs IS
        SELECT
            i.id_image,
            COUNT(l.id_like) AS nb_likes_recents,
            i.date_publication
        FROM image i
        JOIN preference_categorie pc ON i.id_categorie = pc.id_categorie
        LEFT JOIN likes l ON i.id_image = l.id_image
            AND l.date_like >= SYSDATE - 14
        LEFT JOIN likes l_user ON i.id_image = l_user.id_image
            AND l_user.id_utilisateur = id_utilisateur_p
        WHERE pc.id_utilisateur = id_utilisateur_p
            AND i.visibilite = 'public'
            AND l_user.id_like IS NULL
        GROUP BY i.id_image, i.date_publication
        ORDER BY nb_likes_recents DESC, i.date_publication DESC
        FETCH FIRST 10 ROWS ONLY;

    image_row images_suggerees_curs%ROWTYPE;
    score_v NUMBER(5,2);
    compteur_v INTEGER := 0;
BEGIN
    -- Suppression des anciennes suggestions
    DELETE FROM suggestion WHERE id_utilisateur = id_utilisateur_p;

    -- Insertion des nouvelles suggestions
    FOR image_row IN images_suggerees_curs
    LOOP
        -- Calcul du score (basé sur le nombre de likes)
        score_v := LEAST(100, image_row.nb_likes_recents * 10);

        INSERT INTO suggestion VALUES (
            id_utilisateur_p,
            image_row.id_image,
            score_v,
            SYSDATE
        );

        compteur_v := compteur_v + 1;
    END LOOP;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE(compteur_v || ' suggestions generees pour l''utilisateur ' || id_utilisateur_p);

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur lors de la generation des suggestions');
        ROLLBACK;
END;
/

SHOW ERRORS
