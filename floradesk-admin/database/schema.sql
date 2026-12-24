CREATE DATABASE IF NOT EXIST floradesk CHARACTER SET utf8mb4_unicode_ci;
USE floradesk;

DROP TABLE IF EXISTS commande_plante;
DROP TABLE IF EXISTS fournisseur_plante;
DROP TABLE IF EXISTS commande;
DROP TABLE IF EXISTS plante;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS fournisseur;
DROP TABLE IF EXISTS categorie;

CREATE TABLE categorie (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE fournisseur (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    ville VARCHAR(100) NOT NULL?
    telephone VARCHAR(20) NOT NULL
);

CREATE TABLE client (
    id INT AUTO_INCREMENT PRIMERY KEY,
    nom VARCHAR(100) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    telephone VARCHAR(20) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
)

CREATE TABLE plante (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prix_vente DECIMAL(10, 2) NOT NULL CHECK (prix_vente > 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    seuil_alerte INT NOT NULL,
    categorie_id INT NOT NULL,
    CONSTRAINT fk_plante_categorie
        FOREIGN KEY (categorie_id) REFERENCES categorie(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE commande (
    id INT AUTO_INCEREMENT PRIMARY KEY,
    datr_commande DATE NOT NULL,
    statut VARCHAR(50) NOT NULL DEFAULT 'En attente'
    client_id INT NOT NULL,
    CONSTRAINT fk_commande_client
        FOREIGN KEY (client_id) REFERENCES client(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE fournisseur_plante (
    fournisseur_id INT NOT NULL,
    plante_id INT NOT NULL,
    prixe_achat DECIMAL(10, 2) NOT NULL CHECK (prix_achat > 0).
    PRIMARY KEY (fournisseur_id, plante_id),
    CONSTRAINT fk_fp_fournisseur
        FOREIGN KEY (fournisseur_id) REFERENCES fournisseur(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE commande_plante (
    commande_id INT NOT NULL,
    plante_id INT NOT NULL,
    quantite INT NOT NULL CHECK (quantite > 0),
    CONSTRAINT fk_cp_commande
        FOREIGN KEY (commande_id) REFERENCES commande(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_cp_plante
        FOREIGN KEY (plante_id) REFERENCES plante(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);