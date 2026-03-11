-- ============================================================================
-- PROJET BASE DE DONNEES : SITE DE PARTAGE D'IMAGES
-- Script master pour executer tous les autres scripts
-- ============================================================================

SET SERVEROUTPUT ON
SET PAGESIZE 10000
SET LINESIZE 1000

PROMPT ========================================
PROMPT Suppression des tables existantes
PROMPT ========================================
@@02_drop_tables.sql

PROMPT ========================================
PROMPT Creation des sequences
PROMPT ========================================
@@01_sequences.sql

PROMPT ========================================
PROMPT Creation des tables
PROMPT ========================================
@@03_create_tables.sql

PROMPT ========================================
PROMPT Insertion des donnees de test
PROMPT ========================================
@@04_insert_data.sql

PROMPT ========================================
PROMPT Creation des vues
PROMPT ========================================
@@05_create_views.sql

PROMPT ========================================
PROMPT Creation des index
PROMPT ========================================
@@06_create_indexes.sql

PROMPT ========================================
PROMPT Creation des fonctions et procedures
PROMPT ========================================
@@07_procedures_fonctions.sql

PROMPT ========================================
PROMPT Creation des declencheurs
PROMPT ========================================
@@08_triggers.sql

PROMPT ========================================
PROMPT Script master termine avec succes
PROMPT ========================================
