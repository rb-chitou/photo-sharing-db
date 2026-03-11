-- ============================================================================
-- Declencheurs (Triggers)
-- ============================================================================

SET SERVEROUTPUT ON

-- ============================================================================
-- Trigger : Limitation du nombre d'albums par utilisateur (max 10)
-- ============================================================================
CREATE OR REPLACE TRIGGER limite_albums
BEFORE INSERT ON album
FOR EACH ROW
DECLARE
    nb_albums_v INTEGER;
    max_albums_v CONSTANT INTEGER := 10;
BEGIN
    -- Compte le nombre d'albums de l'utilisateur
    SELECT COUNT(*) INTO nb_albums_v
    FROM album
    WHERE id_utilisateur = :new.id_utilisateur;

    -- Verifie la limite
    IF nb_albums_v >= max_albums_v THEN
        RAISE_APPLICATION_ERROR(-20001, 'Limite d''albums atteinte : maximum ' || max_albums_v || ' albums par utilisateur');
    END IF;
END;
/

SHOW ERRORS

-- ============================================================================
-- Trigger : Archivage automatique lors de la suppression d'une image
-- ============================================================================
CREATE OR REPLACE TRIGGER archiver_image
BEFORE DELETE ON image
FOR EACH ROW
BEGIN
    -- Insere l'image dans la table des images archivees
    INSERT INTO image_archive VALUES (
        seq_image_archive.nextval,
        :old.id_image,
        :old.id_album,
        :old.id_categorie,
        :old.titre_image,
        :old.description_image,
        :old.date_publication,
        SYSDATE,
        :old.format_image,
        :old.taille_ko,
        :old.visibilite,
        :old.pays_origine,
        :old.autorisation_telechargement,
        'Suppression par utilisateur'
    );
END;
/

SHOW ERRORS

-- ============================================================================
-- Trigger : Anti-spam - Limite le nombre d'images ajoutees par seconde
-- ============================================================================
-- Table temporaire pour tracker les insertions
CREATE TABLE image_insertion_log (
    id_utilisateur INTEGER,
    date_insertion TIMESTAMP,
    PRIMARY KEY (id_utilisateur, date_insertion)
);

CREATE OR REPLACE TRIGGER antispam_images
BEFORE INSERT ON image
FOR EACH ROW
DECLARE
    nb_insertions_v INTEGER;
    max_insertions_v CONSTANT INTEGER := 5;
    id_utilisateur_v INTEGER;
BEGIN
    -- Recupere l'id de l'utilisateur proprietaire de l'album
    SELECT id_utilisateur INTO id_utilisateur_v
    FROM album
    WHERE id_album = :new.id_album;

    -- Compte le nombre d'insertions dans la derniere seconde
    SELECT COUNT(*) INTO nb_insertions_v
    FROM image_insertion_log
    WHERE id_utilisateur = id_utilisateur_v
        AND date_insertion >= SYSTIMESTAMP - INTERVAL '1' SECOND;

    -- Verifie la limite
    IF nb_insertions_v >= max_insertions_v THEN
        RAISE_APPLICATION_ERROR(-20002, 'Anti-spam : maximum ' || max_insertions_v || ' images par seconde');
    END IF;

    -- Enregistre l'insertion
    INSERT INTO image_insertion_log VALUES (id_utilisateur_v, SYSTIMESTAMP);

    -- Nettoyage des anciennes entrees (plus de 1 minute)
    DELETE FROM image_insertion_log
    WHERE date_insertion < SYSTIMESTAMP - INTERVAL '1' MINUTE;
END;
/

SHOW ERRORS

-- ============================================================================
-- Trigger : Auto-increment de l'id_image
-- ============================================================================
CREATE OR REPLACE TRIGGER image_auto_increment
BEFORE INSERT ON image
FOR EACH ROW
BEGIN
    IF :new.id_image IS NULL THEN
        :new.id_image := seq_image.nextval;
    END IF;
END;
/

SHOW ERRORS

-- ============================================================================
-- Trigger : Auto-increment de l'id_utilisateur
-- ============================================================================
CREATE OR REPLACE TRIGGER utilisateur_auto_increment
BEFORE INSERT ON utilisateur
FOR EACH ROW
BEGIN
    IF :new.id_utilisateur IS NULL THEN
        :new.id_utilisateur := seq_utilisateur.nextval;
    END IF;
END;
/

SHOW ERRORS

-- ============================================================================
-- Trigger : Auto-increment de l'id_album
-- ============================================================================
CREATE OR REPLACE TRIGGER album_auto_increment
BEFORE INSERT ON album
FOR EACH ROW
BEGIN
    IF :new.id_album IS NULL THEN
        :new.id_album := seq_album.nextval;
    END IF;
END;
/

SHOW ERRORS
