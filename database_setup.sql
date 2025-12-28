-- =============================================
-- Base de données : ecommerce_db
-- =============================================

-- Créer la base de données
CREATE DATABASE IF NOT EXISTS ecommerce_db 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

USE ecommerce_db;

-- Créer l'utilisateur
CREATE USER IF NOT EXISTS 'ecommerce'@'localhost' IDENTIFIED BY 'ecommerce123';
GRANT ALL PRIVILEGES ON ecommerce_db.* TO 'ecommerce'@'localhost';
FLUSH PRIVILEGES;

-- =============================================
-- Suppression des tables (ordre inverse des FK)
-- =============================================
DROP TABLE IF EXISTS lignes_commande;
DROP TABLE IF EXISTS commandes;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS produits;

-- =============================================
-- Table : produits
-- =============================================
CREATE TABLE produits (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    reference VARCHAR(50) NOT NULL UNIQUE,
    designation VARCHAR(255) NOT NULL,
    prix_ht DOUBLE NOT NULL,
    stock INT NOT NULL DEFAULT 100,
    INDEX idx_reference (reference),
    INDEX idx_stock (stock)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =============================================
-- Table : clients
-- =============================================
CREATE TABLE clients (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    INDEX idx_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =============================================
-- Table : commandes
-- =============================================
CREATE TABLE commandes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    date_commande DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    statut ENUM('EN_COURS', 'VALIDEE', 'EXPEDIEE', 'LIVREE') NOT NULL DEFAULT 'EN_COURS',
    client_id BIGINT,
    total_ht DOUBLE DEFAULT 0.0,
    CONSTRAINT fk_commande_client 
        FOREIGN KEY (client_id) REFERENCES clients(id) 
        ON DELETE SET NULL,
    INDEX idx_date (date_commande),
    INDEX idx_statut (statut)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =============================================
-- Table : lignes_commande
-- =============================================
CREATE TABLE lignes_commande (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    produit_id BIGINT NOT NULL,
    commande_id BIGINT NOT NULL,
    quantite INT NOT NULL,
    prix_unitaire_ht DOUBLE NOT NULL,
    CONSTRAINT fk_ligne_produit 
        FOREIGN KEY (produit_id) REFERENCES produits(id) 
        ON DELETE RESTRICT,
    CONSTRAINT fk_ligne_commande 
        FOREIGN KEY (commande_id) REFERENCES commandes(id) 
        ON DELETE CASCADE,
    INDEX idx_produit (produit_id),
    INDEX idx_commande (commande_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =============================================
-- Données d'exemple
-- =============================================

-- Produits de test
INSERT INTO produits (reference, designation, prix_ht, stock) VALUES
('LAP001', 'Laptop Gamer RTX 4070', 1499.99, 15),
('SOUR01', 'Souris Gaming RGB', 79.99, 50),
('CLAV01', 'Clavier Mécanique RGB', 129.99, 30),
('ECRAN1', 'Écran 27" 144Hz', 349.99, 20),
('CASQ01', 'Casque Gaming Surround', 189.99, 25);

-- Clients de test
INSERT INTO clients (nom, prenom, email) VALUES
('Alami', 'I', 'i.Alami@email.com'),
('AATT', 'Salma', 'Salma.AATT@email.com'),
('Benradi', 'Lahcen', 'Lahcen.benradi@email.com');

-- Exemple de commande validée (pour tester l'historique)
INSERT INTO commandes (date_commande, statut, client_id, total_ht) VALUES
('2025-12-10 14:30:00', 'VALIDEE', 1, 1579.98);

-- Lignes de cette commande
INSERT INTO lignes_commande (produit_id, commande_id, quantite, prix_unitaire_ht) VALUES
(1, 1, 1, 1499.99),  -- Laptop
(2, 1, 1, 79.99);    -- Souris

-- Vérification
SELECT 'Base de données créée avec succès!' AS status;
SELECT COUNT(*) AS nb_produits FROM produits;
SELECT COUNT(*) AS nb_clients FROM clients;
SELECT COUNT(*) AS nb_commandes FROM commandes;
