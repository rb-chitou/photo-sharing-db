-- ============================================================================
-- Script de tests pour les procedures, fonctions et declencheurs
-- ============================================================================

SET SERVEROUTPUT ON
SET PAGESIZE 1000
SET LINESIZE 1000

PROMPT ========================================
PROMPT Tests des fonctions et procedures
PROMPT ========================================

-- Test de la fonction image_to_json
PROMPT
PROMPT Test 1 : Conversion d'une image en JSON
SELECT image_to_json(1) AS json_image FROM dual;

-- Test de la procedure generer_newsletter
PROMPT
PROMPT Test 2 : Generation de la newsletter
EXEC generer_newsletter;

-- Affichage de la derniere newsletter
SELECT contenu_newsletter FROM newsletter WHERE id_newsletter = (SELECT MAX(id_newsletter) FROM newsletter);

-- Test de la procedure generer_suggestions
PROMPT
PROMPT Test 3 : Generation de suggestions pour l'utilisateur 1
EXEC generer_suggestions(1);

-- Affichage des suggestions
SELECT s.id_image, i.titre_image, s.score_suggestion
FROM suggestion s
JOIN image i ON s.id_image = i.id_image
WHERE s.id_utilisateur = 1
ORDER BY s.score_suggestion DESC;

PROMPT
PROMPT ========================================
PROMPT Tests des declencheurs
PROMPT ========================================

-- Test du trigger limite_albums
PROMPT
PROMPT Test 4 : Tentative de creation de plus de 10 albums
BEGIN
    FOR i IN 1..12 LOOP
        INSERT INTO album VALUES (
            seq_album.nextval,
            1,
            'Album test ' || i,
            'Description test',
            SYSDATE,
            'prive'
        );
        DBMS_OUTPUT.PUT_LINE('Album ' || i || ' cree avec succes');
    END LOOP;
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur attendue : ' || SQLERRM);
        ROLLBACK;
END;
/

-- Test du trigger archiver_image
PROMPT
PROMPT Test 5 : Suppression d'une image et verification de l'archivage
DECLARE
    nb_archives_avant_v INTEGER;
    nb_archives_apres_v INTEGER;
BEGIN
    -- Compte les archives avant
    SELECT COUNT(*) INTO nb_archives_avant_v FROM image_archive;
    DBMS_OUTPUT.PUT_LINE('Nombre d''archives avant : ' || nb_archives_avant_v);

    -- Supprime une image
    DELETE FROM image WHERE id_image = 1;

    -- Compte les archives apres
    SELECT COUNT(*) INTO nb_archives_apres_v FROM image_archive;
    DBMS_OUTPUT.PUT_LINE('Nombre d''archives apres : ' || nb_archives_apres_v);

    IF nb_archives_apres_v = nb_archives_avant_v + 1 THEN
        DBMS_OUTPUT.PUT_LINE('Test reussi : image archivee correctement');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Test echoue : probleme d''archivage');
    END IF;

    ROLLBACK;
END;
/

-- Test du trigger anti-spam
PROMPT
PROMPT Test 6 : Tentative d'ajout de plus de 5 images par seconde
DECLARE
    id_album_test_v INTEGER;
BEGIN
    -- Recupere un album existant
    SELECT MIN(id_album) INTO id_album_test_v FROM album;

    -- Tente d'inserer 7 images rapidement
    FOR i IN 1..7 LOOP
        INSERT INTO image VALUES (
            seq_image.nextval,
            id_album_test_v,
            1,
            'Image test spam ' || i,
            'Test anti-spam',
            SYSDATE,
            'JPG',
            1024,
            'prive',
            'France',
            0
        );
        DBMS_OUTPUT.PUT_LINE('Image ' || i || ' inseree avec succes');
    END LOOP;

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur attendue : ' || SQLERRM);
        ROLLBACK;
END;
/

PROMPT
PROMPT ========================================
PROMPT Affichage des plans d'execution
PROMPT ========================================

-- Plan d'execution pour la requete 1
PROMPT
PROMPT Plan d'execution : Requete 1
EXPLAIN PLAN FOR
SELECT
    c.nom_categorie,
    COUNT(i.id_image) AS nb_images_publiees
FROM categorie c
LEFT JOIN image i ON c.id_categorie = i.id_categorie
    AND i.date_publication >= SYSDATE - 14
GROUP BY c.nom_categorie;

SELECT * FROM TABLE(dbms_xplan.display);

-- Plan d'execution pour la requete 5
PROMPT
PROMPT Plan d'execution : Requete 5
EXPLAIN PLAN FOR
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

SELECT * FROM TABLE(dbms_xplan.display);

PROMPT
PROMPT ========================================
PROMPT Tests termines
PROMPT ========================================
