# Kraya — base de données de location de voitures

> Brief 8 · Sprint 4 · *Rihab Bouchkhachakh* · *17/12/2026*

## 1. Présentation

Kraya est une base de données destinée à la gestion d'une agence de location de voitures.
Elle permet de gérer les clients, les véhicules, les réservations, les paiements et les entretiens.
Ce projet comprend la modélisation ERD, la création des tables SQL, l'insertion des données de test et l'exécution de requêtes métier.


## 2. Installation

**SGBD choisi :** MySQL

### Création de la base de données

```sql
CREATE DATABASE kari;
USE kari;
```

### Exécution des scripts

```bash
mysql -u root -p < schema.sql
mysql -u root -p kari < seed.sql
mysql -u root -p kari < queries.sql
```

## 3. Modélisation

### Entités et attributs

|   Entité     |                                Attributs principaux                                                    | Clé primaire |
|--------------|--------------------------------------------------------------------------------------------------------|--------------|
| clients      | telephone, nom, prenom                                                                                 |  telephone   |
| vehicules    | id, marque, modele, immatriculation, prix_jour_centimes                                                |      id      |
| reservations | id,telephone_client,immatriculation,date_debut,date_fin, prix_jour_centimes, caution_centimes, statut  |      id      |
| paiements    | id, ref_reservation, montant_centimes, date_paiement                                                   |      id      |
| entretiens   | id, immatriculation, date_realisee, date_prevue, detail                                                |      id      |

### Relations et cardinalités

|         Relation         | Cardinalité |        Clé étrangère          | 
|--------------------------|-------------|-------------------------------|
| clients → reservations   |     1:N     | reservations.telephone_client |
| vehicules → réservations |     1:N     | reservations.immatriculation  |
| reservations → paiements |     1:N     | paiements.ref_reservation     |
| vehicules → entretiens   |     1:N     | entretiens.immatriculation    |


### ERD

![ERD](kraya-starter/Diagramme ERD/erd.png.webp)

La table reservations joue le rôle de table pivot entre clients et vehicules. Elle permet de représenter la relation plusieurs-à-plusieurs entre ces deux entités. Chaque réservation est liée à un seul client et un seul véhicule.

## 4. Choix de modélisation (au moins 3, justifiés)

1. *Choix :* Utilisation de la table reservations comme table pivot. 
*Pourquoi :* Elle permet de gérer les réservations entre les clients et les véhicules et de résoudre la relation N:N.
2. *Choix :* Utilisation du numéro de téléphone comme clé primaire de clients.
*Pourquoi :* Le numéro de téléphone permet d'identifier chaque client conformément à la règle RG-01.
3. *Choix :* CHECK.
*Pourquoi :* La date de fin doit être supérieure à la date de début afin d'éviter les réservations avec une durée invalide.

## 5. Contraintes d'intégrité

| Table      | Contrainte              | Type                  |           Règle de gestion         |
|------------|-------------------------|-----------------------|------------------------------------|
|clients	 |  telephone              | PK, NOT NULL	       | RG-01                              |
|clients     |	ref_carnet             | UNIQUE, NOT NULL	   | Unicité de la référence            |
|vehicules   |	immatriculation        | UNIQUE, NOT NULL 	   | Immatriculation unique             |
|vehicules   |	prix_jour_centimes     | CHECK	               | Prix entre 20000 et 80000          | 
|reservations|	telephone_client       | FK	                   | Client existant                    | 
|reservations|	immatriculation        | FK,ON DELETE RESTRICT | Véhicule existant                  |
|reservations|	date_fin > date_debut  | CHECK	               | RG-07                              |
|reservations|	statut                 | CHECK, DEFAULT	       | Statuts autorisés                  |
|reservations|	téléphone + date_debut | UNIQUE	               | Une réservation par client et date |
|paiements   |	ref_reservation        | FK, ON DELETE CASCADE | Paiement lié à une réservation     |
|paiements   |	montant_centimes       | CHECK	               | Montant positif                    |
|entretiens  |	immatriculation        | FK,ON DELETE RESTRICT | Véhicule existant                  |
|entretiens  |  cout_centimes          | CHECK	               | Coût positif ou nul                |

**Suppression d'un véhicule référencé :** *refusée ou en cascade ? Quelle règle, pourquoi ?*

La suppression est refusée grâce à ON DELETE RESTRICT.
Ce choix permet de conserver l'historique des réservations et des entretiens associés au véhicule.

## 6. Nettoyage des données brutes

|       Fichier         |              Anomalie repérée           | Décision (corrigée / écartée) |           Justification             |
|-----------------------|-----------------------------------------|-------------------------------|-------------------------------------|
| clients_brut.csv      | C03 et C03b représentent le même client |          C03b écartée         | Éviter les doublons                 |
| reservations_brut.csv | R023 est un doublon de R014             |          R023 écartée         | Éviter réservation enregistrée2fois |
| reservations_brut.csv	| R024 présente conflit de disponibilité  |	         R024 écartée         | Respecter RG-12                     |
| reservations_brut.csv	| R025 contient des dates invalides	      |          R025 écartée   	  | Respecter RG-07                     |
| paiements_brut.csv	| P018 contient 400 DH aulieu descentimes |          corrigée       	  | Respecter le format imposé          |
| entretiens_brut.csv	| E10 concerne une assurance	          |          E10 écartée          | Ce n'est pas un entretien           |

Les fichiers nettoyés sont disponibles dans le dossier : (kraya-starter/nettoyerCsv).

## 7. Jeu d'essai

|    Table     | Nombre de lignes |
|--------------|------------------|
| clients      |        10        | 
| vehicules    |        6         |
| reservations |        22        |
| paiements    |        18        |
| entretiens   |        9         |

Les données de test sont insérées à l'aide du fichier `seed.sql`.

Ce script contient les instructions `INSERT INTO` pour remplir les cinq tables : `clients`, `vehicules`, `reservations`, `paiements` et `entretiens`.

Les insertions sont effectuées dans l'ordre des dépendances entre les clés étrangères afin de respecter l'intégrité référentielle.

Le fichier `seed.sql` contient uniquement les données de test. La création des tables est assurée par `schema.sql`.

**Tests d'erreur provoqués :**
- Insertion d'une immatriculation en double → *message d'erreur obtenu + capture* 
- Suppression d'une ligne référencée → *comportement obtenu + capture*
(kraya-starter/Diagramme ERD and queries screenshot)

## 8. Requêtes métier 

| N° |                Question métier                     |        Notions SQL utilisées         |
|----|----------------------------------------------------|--------------------------------------|
| 1  | Véhicules disponibles aujourd'hui                  |          WHERE, NOT EXISTS           |
| 2  | Réservations d'un client (modèle, immatriculation) |                JOIN                  |
| 3  | Chiffre d'affaires par mois                        |            SUM, GROUP BY             |
| 4  | Clients sans réservation                           |         LEFT JOIN, IS NULL           |
| 5  | Véhicules au-dessus du prix moyen                  |         AVG, sous-requête            |
| 6  | Réservations par statut                            |         GROUP BY, COUNT              |
| 7  | Clients avec plus de 2 réservations                |         GROUP BY, HAVING             |
| 8  | Total encaissé par véhicule                        |         JOIN, SUM, GROUP BY          |
| 9  | Entretiens prévus dans 30 jours                    |       WHERE, DATE_ADD, CURDATE       |
| 10 | Top 3 des véhicules les plus loués                 |    JOIN, GROUP BY, ORDER BY, LIMIT   |

## 9. Difficultés rencontrées

- Comprendre les relations et cardinalités.
- Choisir les clés primaires et étrangères.
- Éviter les doublons.
- Comprendre les requetes pour les resoudre.

## 10. Captures

*Résultats de requêtes, messages d'erreur, ERD.*
(kraya-starter/Diagramme ERD and queries screenshot)
