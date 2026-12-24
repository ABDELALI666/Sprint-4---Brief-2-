USE floradesk;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE commande_plante;
TRUNCATE TABLE fournisseur_plante;
TRUNCATE TABLE commande;
TRUNCATE TABLE plante;
TRUNCATE TABLE client;
TRUNCATE TABLE fournisseur;
TRUNCATE TABLE categorie;
SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO categorie (nom) VALUES
('Plantes intérieures'),
('Plantes extérieures'),
('Cactus et Succulentes'),
('Arbres fruitiers'),
('Plantes aromatiques');

INSERT INTO fournisseur (nom, ville, telephone) VALUES
('Pépinière Atlas', 'Marrakech', '0524334455'),
('Jardins Atlantique', 'Safi', '0524667788'),
('FloraMaroc Pro', 'Casablanca', '0522998877'),
('Oasis Verte', 'Agadir', '0528112233'),
('Domaine du Nord', 'Tanger', '0539445566');

INSERT INTO client (nom, ville, telephone, email) VALUES
('Sara Bennani', 'Safi', '0661123456', 'sara.bennani@email.com'),
('Youssef Alami', 'Marrakech', '0662234567', 'youssef.alami@email.com'),
('Khadija Tazi', 'Safi', '0663345678', 'khadija.tazi@email.com'),
('Omar Idrissi', 'Casablanca', '0664456789', 'omar.idrissi@email.com'),
('Amina Chraibi', 'Rabat', '0665567890', 'amina.chraibi@email.com'),
('Hassan Mansouri', 'Marrakech', '0666678901', 'hassan.mansouri@email.com'),
('Salma Berrada', 'Agadir', '0667789012', 'salma.berrada@email.com'),
('Rachid El Fassi', 'Safi', '0668890123', 'rachid.elfassi@email.com');

INSERT INTO plante (nom, prix_vente, stock, seuil_alerte, categorie_id) VALUES
('Monstera Deliciosa', 150.00, 14, 5, 1),
('Ficus Lyrata', 220.00, 3, 5, 1),
('Sansevieria', 95.00, 18, 6, 1),
('Rosier Grimpant', 85.00, 20, 6, 2),
('Jasmin Étoilé', 65.00, 4, 5, 2),
('Bougainvillier', 110.00, 11, 4, 2),
('Cactus Figue de Barbarie', 45.00, 30, 8, 3),
('Aloe Vera', 55.00, 5, 5, 3),
('Echeveria Elegans', 35.00, 25, 10, 3),
('Citronnier 4 Saisons', 180.00, 7, 3, 4),
('Oranger Valencia', 195.00, 2, 4, 4),
('Olivier Nain', 260.00, 9, 3, 4),
('Menthe Marocaine', 20.00, 40, 10, 5),
('Romarin Bio', 30.00, 0, 6, 5),
('Basilic Grand Vert', 25.00, 16, 5, 5);

INSERT INTO commande (date_commande, statut, client_id) VALUES
('2026-10-12', 'Livrée', 1),
('2026-10-25', 'Livrée', 2),
('2026-11-03', 'Livrée', 3),
('2026-11-14', 'Livrée', 1),
('2026-11-22', 'Annulée', 4),
('2026-11-28', 'Livrée', 5),
('2026-12-02', 'Livrée', 6),
('2026-12-08', 'En cours', 2),
('2026-12-12', 'En cours', 7),
('2026-12-16', 'En attente', 3);

INSERT INTO fournisseur_plante (fournisseur_id, plante_id, prix_achat) VALUES
(1, 1, 90.00),
(2, 1, 95.00),
(1, 2, 130.00),
(3, 2, 135.00),
(3, 3, 50.00),
(2, 4, 45.00),
(5, 4, 48.00),
(2, 5, 35.00),
(5, 6, 60.00),
(4, 7, 20.00),
(4, 8, 25.00),
(3, 8, 28.00),
(4, 9, 15.00),
(1, 10, 100.00),
(4, 11, 110.00),
(1, 12, 150.00),
(2, 13, 8.00),
(5, 14, 12.00),
(2, 15, 10.00),
(5, 15, 11.50);

INSERT INTO commande_plante (commande_id, plante_id, quantite, prix_unitaire) VALUES
(1, 1, 2, 150.00),
(1, 7, 3, 45.00),
(2, 2, 1, 220.00),
(2, 10, 2, 180.00),
(3, 4, 4, 85.00),
(3, 13, 5, 20.00),
(4, 12, 1, 260.00),
(4, 6, 2, 110.00),
(5, 11, 2, 195.00),
(6, 3, 2, 95.00),
(6, 8, 3, 55.00),
(6, 9, 4, 35.00),
(7, 1, 1, 150.00),
(7, 5, 3, 65.00),
(8, 10, 1, 180.00),
(8, 15, 6, 25.00),
(9, 4, 2, 85.00),
(9, 13, 4, 20.00),
(10, 2, 1, 220.00),
(10, 7, 2, 45.00);