-- ============================================================================
-- Suppression des tables, sequences et vues
-- ============================================================================

-- Suppression des tables (dans l'ordre inverse des dependances)
DROP TABLE image_label CASCADE CONSTRAINTS;
DROP TABLE suggestion CASCADE CONSTRAINTS;
DROP TABLE preference_categorie CASCADE CONSTRAINTS;
DROP TABLE commentaire CASCADE CONSTRAINTS;
DROP TABLE likes CASCADE CONSTRAINTS;
DROP TABLE image CASCADE CONSTRAINTS;
DROP TABLE image_archive CASCADE CONSTRAINTS;
DROP TABLE album CASCADE CONSTRAINTS;
DROP TABLE categorie CASCADE CONSTRAINTS;
DROP TABLE label CASCADE CONSTRAINTS;
DROP TABLE utilisateur CASCADE CONSTRAINTS;
DROP TABLE newsletter CASCADE CONSTRAINTS;

-- Suppression des sequences
DROP SEQUENCE seq_utilisateur;
DROP SEQUENCE seq_categorie;
DROP SEQUENCE seq_label;
DROP SEQUENCE seq_album;
DROP SEQUENCE seq_image;
DROP SEQUENCE seq_image_archive;
DROP SEQUENCE seq_commentaire;
DROP SEQUENCE seq_like;
DROP SEQUENCE seq_newsletter;

-- Suppression des vues
DROP VIEW v_images_populaires;
DROP VIEW v_stats_utilisateur;

COMMIT;
