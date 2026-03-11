-- ============================================================================
-- Insertion des donnees de test
-- ============================================================================

SET SERVEROUTPUT ON

-- Insertion des categories
INSERT INTO categorie VALUES (seq_categorie.nextval, 'Nature', 'Paysages et nature');
INSERT INTO categorie VALUES (seq_categorie.nextval, 'Architecture', 'Batiments et structures');
INSERT INTO categorie VALUES (seq_categorie.nextval, 'Art', 'Oeuvres artistiques');
INSERT INTO categorie VALUES (seq_categorie.nextval, 'Portrait', 'Portraits de personnes');
INSERT INTO categorie VALUES (seq_categorie.nextval, 'Animaux', 'Photographies d''animaux');
INSERT INTO categorie VALUES (seq_categorie.nextval, 'Sport', 'Sports et activites physiques');
INSERT INTO categorie VALUES (seq_categorie.nextval, 'Voyage', 'Destinations touristiques');
INSERT INTO categorie VALUES (seq_categorie.nextval, 'Gastronomie', 'Nourriture et boissons');

-- Insertion des labels
INSERT INTO label VALUES (seq_label.nextval, 'Noir et blanc');
INSERT INTO label VALUES (seq_label.nextval, 'HDR');
INSERT INTO label VALUES (seq_label.nextval, 'Panoramique');
INSERT INTO label VALUES (seq_label.nextval, 'Macro');
INSERT INTO label VALUES (seq_label.nextval, 'Vintage');
INSERT INTO label VALUES (seq_label.nextval, 'Abstrait');
INSERT INTO label VALUES (seq_label.nextval, 'Nuit');
INSERT INTO label VALUES (seq_label.nextval, 'Portrait studio');

-- Insertion des utilisateurs
INSERT INTO utilisateur VALUES (seq_utilisateur.nextval, 'jdupont', 'pass123', 'Dupont', 'Jean', TO_DATE('1990-05-15', 'YYYY-MM-DD'), 'jean.dupont@email.fr', 'France', 1, SYSDATE);
INSERT INTO utilisateur VALUES (seq_utilisateur.nextval, 'mmartin', 'pass456', 'Martin', 'Marie', TO_DATE('1985-08-22', 'YYYY-MM-DD'), 'marie.martin@email.fr', 'France', 1, SYSDATE);
INSERT INTO utilisateur VALUES (seq_utilisateur.nextval, 'pdurand', 'pass789', 'Durand', 'Pierre', TO_DATE('1992-03-10', 'YYYY-MM-DD'), 'pierre.durand@email.fr', 'Belgique', 0, SYSDATE);
INSERT INTO utilisateur VALUES (seq_utilisateur.nextval, 'sgarcia', 'passabc', 'Garcia', 'Sophie', TO_DATE('1988-11-30', 'YYYY-MM-DD'), 'sophie.garcia@email.es', 'Espagne', 1, SYSDATE);
INSERT INTO utilisateur VALUES (seq_utilisateur.nextval, 'lbernard', 'passdef', 'Bernard', 'Luc', TO_DATE('1995-07-18', 'YYYY-MM-DD'), 'luc.bernard@email.fr', 'France', 0, SYSDATE);

-- Insertion des albums
INSERT INTO album VALUES (seq_album.nextval, 1, 'Mes voyages en Europe', 'Collection de photos de mes voyages', SYSDATE, 'public');
INSERT INTO album VALUES (seq_album.nextval, 1, 'Nature sauvage', 'Photos de la faune et de la flore', SYSDATE, 'public');
INSERT INTO album VALUES (seq_album.nextval, 2, 'Architecture moderne', 'Batiments contemporains', SYSDATE, 'public');
INSERT INTO album VALUES (seq_album.nextval, 2, 'Portraits artistiques', 'Mes meilleurs portraits', SYSDATE, 'prive');
INSERT INTO album VALUES (seq_album.nextval, 3, 'Street Art', 'Art urbain', SYSDATE, 'public');

-- Insertion des images
INSERT INTO image VALUES (seq_image.nextval, 1, 1, 'Coucher de soleil en Provence', 'Magnifique coucher de soleil', SYSDATE-20, 'JPG', 2048, 'public', 'France', 1);
INSERT INTO image VALUES (seq_image.nextval, 1, 7, 'Tour Eiffel', 'La tour Eiffel de nuit', SYSDATE-15, 'JPG', 3072, 'public', 'France', 1);
INSERT INTO image VALUES (seq_image.nextval, 2, 1, 'Foret en automne', 'Couleurs automnales', SYSDATE-10, 'PNG', 4096, 'public', 'France', 1);
INSERT INTO image VALUES (seq_image.nextval, 2, 5, 'Renard roux', 'Renard dans son habitat naturel', SYSDATE-5, 'JPG', 2560, 'public', 'France', 0);
INSERT INTO image VALUES (seq_image.nextval, 3, 2, 'Gratte-ciel', 'Architecture futuriste', SYSDATE-3, 'JPG', 3584, 'public', 'Belgique', 1);
INSERT INTO image VALUES (seq_image.nextval, 4, 4, 'Portrait femme', 'Portrait en studio', SYSDATE-2, 'JPG', 2048, 'prive', 'France', 0);
INSERT INTO image VALUES (seq_image.nextval, 5, 3, 'Graffiti coloré', 'Street art vibrant', SYSDATE-1, 'JPG', 3072, 'public', 'Espagne', 1);

-- Insertion des associations image_label
INSERT INTO image_label VALUES (1, 3);
INSERT INTO image_label VALUES (2, 7);
INSERT INTO image_label VALUES (3, 3);
INSERT INTO image_label VALUES (4, 4);
INSERT INTO image_label VALUES (5, 2);
INSERT INTO image_label VALUES (6, 8);

-- Insertion des preferences de categories
INSERT INTO preference_categorie VALUES (1, 1);
INSERT INTO preference_categorie VALUES (1, 7);
INSERT INTO preference_categorie VALUES (2, 2);
INSERT INTO preference_categorie VALUES (2, 4);
INSERT INTO preference_categorie VALUES (3, 3);
INSERT INTO preference_categorie VALUES (4, 4);
INSERT INTO preference_categorie VALUES (5, 1);

-- Insertion des likes (avec dates variees)
INSERT INTO likes VALUES (seq_like.nextval, 1, 2, SYSDATE-2);
INSERT INTO likes VALUES (seq_like.nextval, 1, 3, SYSDATE-1);
INSERT INTO likes VALUES (seq_like.nextval, 2, 1, SYSDATE-5);
INSERT INTO likes VALUES (seq_like.nextval, 2, 4, SYSDATE-3);
INSERT INTO likes VALUES (seq_like.nextval, 3, 2, SYSDATE-2);
INSERT INTO likes VALUES (seq_like.nextval, 3, 5, SYSDATE-1);
INSERT INTO likes VALUES (seq_like.nextval, 4, 1, SYSDATE-4);
INSERT INTO likes VALUES (seq_like.nextval, 5, 3, SYSDATE-1);

-- Insertion des commentaires
INSERT INTO commentaire VALUES (seq_commentaire.nextval, 1, 2, 'Magnifique photo !', SYSDATE-2);
INSERT INTO commentaire VALUES (seq_commentaire.nextval, 1, 3, 'Les couleurs sont superbes', SYSDATE-1);
INSERT INTO commentaire VALUES (seq_commentaire.nextval, 2, 4, 'Belle prise de vue nocturne', SYSDATE-3);
INSERT INTO commentaire VALUES (seq_commentaire.nextval, 3, 5, 'J''adore l''atmosphere', SYSDATE-1);

COMMIT;

DBMS_OUTPUT.PUT_LINE('Donnees de test inserees avec succes');
