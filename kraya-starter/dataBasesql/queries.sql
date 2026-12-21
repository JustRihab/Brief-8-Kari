--1. first query: véhicules disponibles aujourd'hui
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
--2. second query: réservations d'un client avec modèle et immatriculation
SELECT r.ref,
    r.date_debut,
    r.date_fin,
    r.immatriculation,
    v.modele
FROM reservations r
    JOIN clients c ON r.telephone_client = c.telephone
    JOIN vehicules v ON r.immatriculation = v.immatriculation
WHERE c.telephone = '0623456702';
--3. third query: chiffre d'affaires par mois 
SELECT YEAR(p.date_paiement),
    MONTH(p.date_paiement),
    SUM(p.montant_centimes)
FROM paiements p
GROUP BY YEAR(p.date_paiement),
    MONTH(p.date_paiement);
--4. fourth query: clients sans réservation avec LEFT JOIN
SELECT c.telephone,
    c.nom,
    c.prenom
FROM clients c
    LEFT JOIN reservations r ON c.telephone = r.telephone_client
WHERE r.ref IS NULL;
--5. fifth query: véhicules dont le prix_jour dépasse la moyenne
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
--6. sixth query: réservations par statut avec GROUP BY
SELECT statut,
    COUNT(*) AS reservation_nbr
FROM reservations
GROUP BY statut;
--7. seventh query: clients ayant plus de 2 réservations avec HAVING
SELECT c.telephone,
    c.nom,
    c.prenom,
    COUNT(*) AS reservation_nbr
FROM clients c
    INNER JOIN reservations r ON c.telephone = r.telephone_client
GROUP BY c.telephone,
    c.nom,
    c.prenom
HAVING COUNT(*) > 2;
--8. eighth query: total encaissé par véhicule
SELECT v.immatriculation,
    SUM(p.montant_centimes) AS total_encaisse
FROM vehicules v
    JOIN reservations r ON v.immatriculation = r.immatriculation
    JOIN paiements p ON r.ref = p.ref_reservation
GROUP BY v.immatriculation;
--9. ninth query: entretiens prévus dans 30 jours
SELECT *
FROM entretiens
WHERE date_prevue >= CURDATE()
    AND date_prevue <= DATE_ADD(CURDATE(), INTERVAL 30 DAY);
--10. tenth query: Top 3 des véhicules les plus loués
SELECT v.immatriculation,
    v.marque,
    v.modele,
    COUNT(*) AS reservation_nbr
FROM vehicules v
    JOIN reservations r ON v.immatriculation = r.immatriculation
GROUP BY v.immatriculation,
    v.marque,
    v.modele
ORDER BY reservation_nbr DESC
LIMIT 3;