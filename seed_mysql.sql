-- Donnees minimales MySQL - Projet IMC


INSERT INTO user_details (id, user_id, taille, poids, imc_initial, date_enregistrement) VALUES
(1, 1, 178, 82, 25.88, CURRENT_TIMESTAMP),
(2, 2, 162, 70, 26.67, CURRENT_TIMESTAMP),
(3, 3, 175, 62, 20.24, CURRENT_TIMESTAMP),
(4, 4, 168, 58, 20.55, CURRENT_TIMESTAMP),
(5, 5, 180, 95, 29.32, CURRENT_TIMESTAMP);

INSERT INTO regimes (id, nom, prix_journalier, p_viande, p_poisson, p_volaille, poids_impact_par_semaine) VALUES
(1, 'Keto', 12000, 50, 20, 30, -0.80),
(2, 'Proteine Plus', 10000, 40, 30, 30, -0.60),
(3, 'Equilibre', 8000, 34, 33, 33, -0.40),
(4, 'Prise de masse', 11000, 45, 25, 30, 0.50),
(5, 'Mediterraneen', 9000, 30, 40, 30, -0.30);

INSERT INTO activites (id, nom, calories_burn_index) VALUES
(1, 'Cardio', 8),
(2, 'Musculation', 7),
(3, 'Natation', 9),
(4, 'Marche rapide', 5),
(5, 'Cyclisme', 8);

INSERT INTO codes_wallet (id, code, montant, est_valide) VALUES
(1, 'WALLET-IMC-0001', 10000, TRUE),
(2, 'WALLET-IMC-0002', 10000, TRUE),
(3, 'WALLET-IMC-0003', 15000, TRUE),
(4, 'WALLET-IMC-0004', 15000, TRUE),
(5, 'WALLET-IMC-0005', 20000, TRUE),
(6, 'WALLET-IMC-0006', 20000, TRUE),
(7, 'WALLET-IMC-0007', 25000, TRUE),
(8, 'WALLET-IMC-0008', 25000, TRUE),
(9, 'WALLET-IMC-0009', 30000, TRUE),
(10, 'WALLET-IMC-0010', 30000, TRUE),
(11, 'WALLET-IMC-0011', 35000, TRUE),
(12, 'WALLET-IMC-0012', 35000, TRUE),
(13, 'WALLET-IMC-0013', 40000, TRUE),
(14, 'WALLET-IMC-0014', 45000, TRUE),
(15, 'WALLET-IMC-0015', 50000, TRUE);

