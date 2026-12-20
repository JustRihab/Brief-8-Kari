-- 1. Clients (10 lignes)
INSERT INTO clients (telephone, ref_carnet, nom, prenom, email, ville, date_permis, source, remarque) VALUES
('0601234510', 'C10', 'Bouzid', 'Anas', 'anas.bouzid@exemple.ma', 'Nador', '2022-12-01', 'Facebook', 'jamais loue'),
('0612345601', 'C01', 'El Amrani', 'Karim', 'karim.elamrani@exemple.ma', 'Nador', '2015-06-12', 'Facebook', NULL),
('0623456702', 'C02', 'Benali', 'Sara', 'sara.benali@exemple.ma', 'Nador', '2019-03-04', 'bouche-a-oreille', NULL),
('0634567803', 'C03', 'Ouazzani', 'Mehdi', 'mehdi.ouazzani@exemple.ma', 'Selouane', '2012-11-20', 'passage', NULL),
('0645678904', 'C04', 'Haddou', 'Nadia', 'nadia.haddou@exemple.ma', 'Nador', '2020-09-15', 'Facebook', NULL),
('0656789005', 'C05', 'Martin', 'Julien', 'julien.martin@exemple.fr', 'Lyon', '2010-01-08', 'Booking', NULL),
('0667890106', 'C06', 'Ait Brahim', 'Youssra', 'youssra.aitbrahim@exemple.ma', 'Zaio', '2018-07-30', 'bouche-a-oreille', NULL),
('0678901207', 'C07', 'Tahiri', 'Omar', 'omar.tahiri@exemple.ma', 'Nador', '2016-05-22', 'passage', 'bon client'),
('0689012308', 'C08', 'Rahmouni', 'Imane', 'imane.rahmouni@exemple.ma', 'Al Hoceima', '2021-02-11', 'Instagram', NULL),
('0690123409', 'C09', 'Garcia', 'Lucia', 'lucia.garcia@exemple.es', 'Malaga', '2014-10-03', 'Booking', 'visiteuse MRE amie');

-- 2. Vehicules (6 lignes)
INSERT INTO vehicules (immatriculation, marque, modele, annee, carburant, couleur, prix_jour_centimes, kilometrage) VALUES
('48213-A-6', 'Dacia', 'Logan', '2021', 'diesel', 'blanc', 25000, 45200),
('51877-B-6', 'Renault', 'Clio 5', '2022', 'essence', 'gris', 30000, 31800),
('60342-A-6', 'Peugeot', '208', '2023', 'essence', 'rouge', 35000, 18900),
('37129-D-6', 'Hyundai', 'Accent', '2020', 'diesel', 'noir', 28000, 78400),
('55901-B-6', 'Dacia', 'Duster', '2022', 'diesel', 'bleu', 45000, 40150),
('62458-A-6', 'Toyota', 'Corolla Hybride', '2024', 'hybride', 'blanc', 60000, 9600);

--3. Reservations (22 lignes)
INSERT INTO reservations (ref, telephone_client, immatriculation, date_debut, date_fin, prix_jour_centimes, caution_centimes, statut, note) VALUES
('R001','0612345601','48213-A-6','2026-09-05','2026-09-08',25000,200000,'terminee',NULL),
('R002','0656789005','62458-A-6','2026-09-10','2026-09-20',60000,500000,'terminee','vacances'),
('R003','0623456702','51877-B-6','2026-09-12','2026-09-14',30000,150000,'terminee',NULL),
('R004','0678901207','55901-B-6','2026-09-18','2026-09-25',45000,300000,'terminee',NULL),
('R005','0634567803','37129-D-6','2026-09-28','2026-10-01',28000,0,'terminee','client connu sans caution'),
('R006','0690123409','60342-A-6','2026-10-02','2026-10-12',35000,250000,'terminee',NULL),
('R007','0612345601','51877-B-6','2026-10-10','2026-10-12',30000,150000,'terminee',NULL),
('R008','0645678904','48213-A-6','2026-10-15','2026-10-18',25000,200000,'annulee','annule la veille'),
('R009','0678901207','62458-A-6','2026-10-20','2026-10-23',60000,400000,'terminee',NULL),
('R010','0667890106','55901-B-6','2026-10-28','2026-11-02',45000,300000,'terminee',NULL),
('R011','0689012308','60342-A-6','2026-11-05','2026-11-07',35000,200000,'terminee',NULL),
('R012','0623456702','37129-D-6','2026-11-10','2026-11-15',28000,150000,'terminee',NULL),
('R013','0678901207','48213-A-6','2026-11-14','2026-11-16',25000,200000,'terminee',NULL),
('R014','0612345601','62458-A-6','2026-11-20','2026-11-24',60000,400000,'terminee',NULL),
('R015','0656789005','55901-B-6','2026-12-01','2026-12-05',45000,300000,'annulee','vol annule'),
('R016','0634567803','60342-A-6','2026-12-10','2026-12-18',35000,200000,'en_cours',NULL),
('R017','0645678904','48213-A-6','2026-12-12','2026-12-20',25000,200000,'en_cours',NULL),
('R018','0667890106','51877-B-6','2026-12-19','2026-12-22',30000,150000,'confirmee',NULL),
('R019','0690123409','62458-A-6','2026-12-23','2027-01-03',60000,500000,'confirmee','fetes'),
('R020','0689012308','37129-D-6','2026-12-26','2026-12-28',28000,150000,'en_attente','attend virement'),
('R021','0678901207','55901-B-6','2027-01-05','2027-01-09',45000,300000,'en_attente',NULL),
('R022','0623456702','48213-A-6','2027-01-15','2027-01-17',25000,200000,'confirmee',NULL);

--4. Paiements (18 lignes)
INSERT INTO paiements (ref, ref_reservation, date_paiement, montant_centimes, mode_paiement) VALUES
('P001', 'R001', '2026-09-08', 75000, 'especes'),
('P002', 'R002', '2026-09-10', 300000, 'carte'),
('P003', 'R002', '2026-09-20', 300000, 'carte'),
('P004', 'R003', '2026-09-14', 60000, 'especes'),
('P005', 'R004', '2026-09-25', 315000, 'virement'),
('P006', 'R005', '2026-10-01', 84000, 'especes'),
('P007', 'R006', '2026-10-12', 350000, 'carte'),
('P008', 'R007', '2026-10-12', 60000, 'especes'),
('P009', 'R009', '2026-10-23', 180000, 'carte'),
('P010', 'R010', '2026-11-02', 225000, 'virement'),
('P011', 'R011', '2026-11-07', 70000, 'especes'),
('P012', 'R012', '2026-11-15', 100000, 'especes'),
('P013', 'R013', '2026-11-16', 50000, 'especes'),
('P014', 'R014', '2026-11-24', 240000, 'carte'),
('P015', 'R016', '2026-12-10', 140000, 'especes'),
('P016', 'R017', '2026-12-12', 100000, 'especes'),
('P017', 'R019', '2026-12-01', 200000, 'virement'),
('P018', 'R012', '2026-11-30', 40000, 'especes');

-- 5. Entretiens (9 lignes)
INSERT INTO entretiens (ref, immatriculation, type, date_prevue, date_realisee, cout_centimes, detail) VALUES
('E01', '48213-A-6', 'vidange', '2026-09-20', '2026-09-20', 45000, '46000 km'),
('E02', '37129-D-6', 'pneus', '2026-10-05', '2026-10-06', 180000, 'Michelin x4'),
('E03', '62458-A-6', 'revision', '2026-10-28', '2026-10-29', 120000, NULL),
('E04', '55901-B-6', 'freins', '2026-11-05', '2026-11-05', 65000, 'plaquettes AV'),
('E05', '51877-B-6', 'vidange', '2026-11-18', '2026-11-18', 40000, NULL),
('E06', '60342-A-6', 'controle technique', '2026-12-28', NULL, 30000, NULL),
('E07', '37129-D-6', 'courroie distribution', '2027-01-08', NULL, 250000, 'urgent avant 80000 km'),
('E08', '48213-A-6', 'vidange', '2027-01-02', NULL, 45000, NULL),
('E09', '62458-A-6', 'revision', '2027-03-15', NULL, 120000, NULL); 