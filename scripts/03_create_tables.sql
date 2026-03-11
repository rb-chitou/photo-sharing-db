-- ============================================================================
-- Creation des tables
-- ============================================================================

-- Table utilisateur
CREATE TABLE utilisateur (
    id_utilisateur INTEGER PRIMARY KEY,
    login VARCHAR(50) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(100) NOT NULL,
    nom VARCHAR(100),
    prenom VARCHAR(100),
    date_naissance DATE,
    email VARCHAR(100) UNIQUE,
    pays VARCHAR(100),
    abonne_newsletter INTEGER DEFAULT 0 CHECK (abonne_newsletter IN (0, 1)),
    date_creation DATE DEFAULT SYSDATE
);

-- Table categorie
CREATE TABLE categorie (
    id_categorie INTEGER PRIMARY KEY,
    nom_categorie VARCHAR(50) NOT NULL UNIQUE,
    description_categorie VARCHAR(500)
);

-- Table label
CREATE TABLE label (
    id_label INTEGER PRIMARY KEY,
    nom_label VARCHAR(50) NOT NULL UNIQUE
);

-- Table album
CREATE TABLE album (
    id_album INTEGER PRIMARY KEY,
    id_utilisateur INTEGER NOT NULL,
    titre_album VARCHAR(200) NOT NULL,
    description_album VARCHAR(1000),
    date_creation DATE DEFAULT SYSDATE,
    visibilite VARCHAR(20) DEFAULT 'prive' CHECK (visibilite IN ('public', 'prive')),
    CONSTRAINT fk_album_utilisateur FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur)
);

-- Table image (images actives)
CREATE TABLE image (
    id_image INTEGER PRIMARY KEY,
    id_album INTEGER NOT NULL,
    id_categorie INTEGER NOT NULL,
    titre_image VARCHAR(200) NOT NULL,
    description_image VARCHAR(1000),
    date_publication DATE DEFAULT SYSDATE,
    format_image VARCHAR(20),
    taille_ko INTEGER,
    visibilite VARCHAR(20) DEFAULT 'prive' CHECK (visibilite IN ('public', 'prive')),
    pays_origine VARCHAR(100),
    autorisation_telechargement INTEGER DEFAULT 0 CHECK (autorisation_telechargement IN (0, 1)),
    CONSTRAINT fk_image_album FOREIGN KEY (id_album) REFERENCES album(id_album),
    CONSTRAINT fk_image_categorie FOREIGN KEY (id_categorie) REFERENCES categorie(id_categorie)
);

-- Table image_archive (images archivees)
CREATE TABLE image_archive (
    id_image_archive INTEGER PRIMARY KEY,
    id_image_origine INTEGER NOT NULL,
    id_album INTEGER NOT NULL,
    id_categorie INTEGER NOT NULL,
    titre_image VARCHAR(200) NOT NULL,
    description_image VARCHAR(1000),
    date_publication DATE,
    date_archivage DATE DEFAULT SYSDATE,
    format_image VARCHAR(20),
    taille_ko INTEGER,
    visibilite VARCHAR(20),
    pays_origine VARCHAR(100),
    autorisation_telechargement INTEGER,
    raison_archivage VARCHAR(500)
);

-- Table image_label (association many-to-many entre image et label)
CREATE TABLE image_label (
    id_image INTEGER NOT NULL,
    id_label INTEGER NOT NULL,
    PRIMARY KEY (id_image, id_label),
    CONSTRAINT fk_image_label_image FOREIGN KEY (id_image) REFERENCES image(id_image),
    CONSTRAINT fk_image_label_label FOREIGN KEY (id_label) REFERENCES label(id_label)
);

-- Table preference_categorie (categories preferees des utilisateurs)
CREATE TABLE preference_categorie (
    id_utilisateur INTEGER NOT NULL,
    id_categorie INTEGER NOT NULL,
    PRIMARY KEY (id_utilisateur, id_categorie),
    CONSTRAINT fk_pref_utilisateur FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur),
    CONSTRAINT fk_pref_categorie FOREIGN KEY (id_categorie) REFERENCES categorie(id_categorie)
);

-- Table commentaire
CREATE TABLE commentaire (
    id_commentaire INTEGER PRIMARY KEY,
    id_image INTEGER NOT NULL,
    id_utilisateur INTEGER NOT NULL,
    texte_commentaire VARCHAR(2000) NOT NULL,
    date_commentaire DATE DEFAULT SYSDATE,
    CONSTRAINT fk_comm_image FOREIGN KEY (id_image) REFERENCES image(id_image),
    CONSTRAINT fk_comm_utilisateur FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur)
);

-- Table likes
CREATE TABLE likes (
    id_like INTEGER PRIMARY KEY,
    id_image INTEGER NOT NULL,
    id_utilisateur INTEGER NOT NULL,
    date_like DATE DEFAULT SYSDATE,
    CONSTRAINT fk_like_image FOREIGN KEY (id_image) REFERENCES image(id_image),
    CONSTRAINT fk_like_utilisateur FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur),
    CONSTRAINT uk_like_unique UNIQUE (id_image, id_utilisateur)
);

-- Table suggestion (images suggerees pour les utilisateurs)
CREATE TABLE suggestion (
    id_utilisateur INTEGER NOT NULL,
    id_image INTEGER NOT NULL,
    score_suggestion NUMBER(5,2),
    date_suggestion DATE DEFAULT SYSDATE,
    PRIMARY KEY (id_utilisateur, id_image),
    CONSTRAINT fk_sugg_utilisateur FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur),
    CONSTRAINT fk_sugg_image FOREIGN KEY (id_image) REFERENCES image(id_image)
);

-- Table newsletter
CREATE TABLE newsletter (
    id_newsletter INTEGER PRIMARY KEY,
    date_newsletter DATE DEFAULT SYSDATE,
    contenu_newsletter CLOB NOT NULL
);

COMMIT;

SHOW ERRORS
