CREATE DATABASE IF NOT EXISTS kari;
USE kari;
CREATE TABLE IF NOT EXISTS clients (
    telephone VARCHAR(10) PRIMARY KEY NOT NULL,
    ref_carnet VARCHAR(10) UNIQUE NOT NULL,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(255),
    ville VARCHAR(100),
    date_permis DATE,
    source VARCHAR(100),
    remarque TEXT
);
CREATE TABLE IF NOT EXISTS vehicules (
    id INT PRIMARY KEY AUTO_INCREMENT,
    immatriculation VARCHAR(10) UNIQUE NOT NULL,
    marque VARCHAR(100) NOT NULL,
    modele VARCHAR(100) NOT NULL,
    annee YEAR NOT NULL,
    carburant VARCHAR(50),
    couleur VARCHAR(50),
    prix_jour_centimes INT NOT NULL CHECK (
        prix_jour_centimes BETWEEN 20000 AND 80000
    ),
    kilometrage INT NOT NULL
);
CREATE TABLE IF NOT EXISTS reservations (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ref VARCHAR(10) UNIQUE NOT NULL,
    telephone_client VARCHAR(10) NOT NULL,
    immatriculation VARCHAR(10) NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,
    prix_jour_centimes INT NOT NULL CHECK (
        prix_jour_centimes BETWEEN 20000 AND 80000
    ),
    caution_centimes INT NOT NULL CHECK (
        caution_centimes BETWEEN 0 AND 500000
    ),
    statut VARCHAR(20) NOT NULL DEFAULT 'en_attente',
    note TEXT,
    CHECK (date_fin > date_debut),
    CHECK (
        statut IN (
            'en_attente',
            'confirmee',
            'en_cours',
            'terminee',
            'annulee'
        )
    ),
    UNIQUE (telephone_client, date_debut),
    FOREIGN KEY (telephone_client) REFERENCES clients(telephone),
    FOREIGN KEY (immatriculation) REFERENCES vehicules(immatriculation) ON DELETE RESTRICT
);
CREATE TABLE IF NOT EXISTS paiements (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ref VARCHAR(10) UNIQUE NOT NULL,
    ref_reservation VARCHAR(10) NOT NULL,
    date_paiement DATE NOT NULL,
    montant_centimes INT NOT NULL CHECK (montant_centimes > 0),
    mode_paiement VARCHAR(20) NOT NULL,
    CHECK (
        mode_paiement IN (
            'especes',
            'carte',
            'virement'
        )
    ),
    FOREIGN KEY (ref_reservation) REFERENCES reservations(ref) ON DELETE CASCADE
);
CREATE TABLE IF NOT EXISTS entretiens (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ref VARCHAR(10) UNIQUE NOT NULL,
    immatriculation VARCHAR(10) NOT NULL,
    date_prevue DATE NOT NULL,
    date_realisee DATE,
    type VARCHAR(100) NOT NULL,
    detail TEXT,
    cout_centimes INT NOT NULL CHECK (cout_centimes >= 0),
    FOREIGN KEY (immatriculation) REFERENCES vehicules(immatriculation) ON DELETE RESTRICT
);