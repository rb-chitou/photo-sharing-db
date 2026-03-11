-- ============================================================================
-- Creation des sequences pour les identifiants auto-incrementes
-- ============================================================================

-- Sequence pour les utilisateurs
CREATE SEQUENCE seq_utilisateur START WITH 1 INCREMENT BY 1;

-- Sequence pour les categories
CREATE SEQUENCE seq_categorie START WITH 1 INCREMENT BY 1;

-- Sequence pour les labels
CREATE SEQUENCE seq_label START WITH 1 INCREMENT BY 1;

-- Sequence pour les albums
CREATE SEQUENCE seq_album START WITH 1 INCREMENT BY 1;

-- Sequence pour les images actives
CREATE SEQUENCE seq_image START WITH 1 INCREMENT BY 1;

-- Sequence pour les images archivees
CREATE SEQUENCE seq_image_archive START WITH 1 INCREMENT BY 1;

-- Sequence pour les commentaires
CREATE SEQUENCE seq_commentaire START WITH 1 INCREMENT BY 1;

-- Sequence pour les likes
CREATE SEQUENCE seq_like START WITH 1 INCREMENT BY 1;

-- Sequence pour les newsletters
CREATE SEQUENCE seq_newsletter START WITH 1 INCREMENT BY 1;

COMMIT;
