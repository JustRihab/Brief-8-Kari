--1. first query
SELECT v.id,
    v.immatriculation,
    v.marque,
    v.modele
FROM vehicules v
WHERE NOT EXISTS(
        SELECT 1
        FROM reservations r
        WHERE r.immatriculation = v.immatriculation
            AND r.statut <> 'annulee'
            AND CURDATE() >= r.date_debut
            AND CURDATE() < r.date_fin
    );
--2. second query
SELECT r.ref,
    r.date_debut,
    r.date_fin,
    r.immatriculation,
    v.modele
FROM reservations r
    JOIN clients c ON r.telephone_client = c.telephone
    JOIN vehicules v ON r.immatriculation = v.immatriculation
WHERE c.telephone = '0623456702';
--3. third query 
SELECT YEAR(p.date_paiement),
    MONTH(p.date_paiement),
    SUM(p.montant_centimes)
FROM paiements p
GROUP BY YEAR(p.date_paiement),
    MONTH(p.date_paiement);
--4. forth query 
SELECT c.telephone,
    c.nom,
    c.prenom
FROM clients c
    LEFT JOIN reservations r ON c.telephone = r.telephone_client
WHERE r.ref IS NULL;
--5. fifth query 
SELECT v.id,
    v.immatriculation,
    v.marque,
    v.modele,
    v.prix_jour_centimes
FROM vehicules v
WHERE v.prix_jour_centimes > (
        SELECT AVG(prix_jour_centimes)
        FROM vehicules
    );