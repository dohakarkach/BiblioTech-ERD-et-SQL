
CREATE DATABASE IF NOT EXISTS bibliotheque;

USE  bibliotheque;


CREATE TABLE IF NOT EXISTS Adherents  (
id INT PRIMARY KEY AUTO_INCREMENT,
nom VARCHAR(50) NOT NULL,
prenom VARCHAR(50) NOT NULL,
email VARCHAR(50) UNIQUE NOT NULL,
telephone VARCHAR(50) ,
dateIscription DATE ,
status ENUM (
    'actif',
    'suspendu'
)DEFAULT 'actif' NOT NULL
);
INSERT INTO Adherents (nom,prenom,email,telephone,dateIscription,status)
    VALUES
    ('sara','dev','sarasara@gmail.com','060322565','2012-10-10','actif'),
      ('kamal','qaq','kamakak@gmail.com','060002565','2012-12-01','suspendu'),
       ('faty','sas','fatysas@gmail.com','03126547','2020-12-01','actif'),
        ('mohamed','amin','mohamedami@gmail.com','03126123','2019-02-11','suspendu'),
          ('safae','saf','safaesaf@gmail.com','03126512','2007-05-01','suspendu'),
           ('jamal','fadel','jamalfadel@gmail.com','032126547','2001-12-11','actif'),
            ('kamal','sal','kamalsal@gmail.com','03126557','2023-09-03','suspendu'),
             ('rachad','rach','rachadrach@gmail.com','0123126547','2020-10-01','actif'),
              ('fatima','nan','kaknan@gmail.com','0263126547','2006-12-01','suspendu'),
('youssef','ali','youssefali@gmail.com','0612345678','2021-03-15','actif'),
('imane','karim','imanekarim@gmail.com','0623456789','2022-05-20','suspendu'),
('hamza','nabil','hamzanabil@gmail.com','0634567890','2020-08-10','actif'),
('meryem','said','meryemsaid@gmail.com','0645678901','2023-01-12','actif'),
('ayoub','reda','ayoubreda@gmail.com','0656789012','2024-06-25','suspendu'),
('salma','nour','salmanour@gmail.com','0678901234','2025-05-20','suspendu');
                    

SELECT * FROM Adherents ;

 CREATE TABLE IF NOT EXISTS Ouvrage (
 id INT PRIMARY KEY AUTO_INCREMENT ,
  titre VARCHAR(50) NOT NULL,
  auteur VARCHAR(50) NOT NULL,
  isbn VARCHAR(50) UNIQUE NOT NULL,
  anneepublication DATE
  );
  INSERT INTO Ouvrage (titre,auteur,isbn,anneepublication)
  VALUES 
  ( 'Le Petit Prince', 'Antoine de Saint-Exupery', '9780156012195', '1943-10-01'),
( 'Les Miserables', 'Victor Hugo', '9782070409228', '1943-10-01'),
( 'L Etranger', 'Albert Camus', '9782070360024', '1943-10-01'),
( 'Madame Bovary', 'Gustave Flaubert', '9782070413119', '1943-10-01'),
('Candide', 'Voltaire', '9782070360024-5', '1943-10-01'),
( 'Germinal', 'Emile Zola', '9782070411238', '1943-10-01'),
( 'Le Rouge et le Noir', 'Stendhal', '9782070412396', '1943-10-01'),
('Notre-Dame de Paris', 'Victor Hugo', '9782070409229', '1943-10-01'),
('L Avare', 'Moliere', '9782080700011', '1943-10-01'),
( 'Le Cid', 'Pierre Corneille', '9782080700028', '1943-10-01'),
( 'La Peste', 'Albert Camus', '9782070360420', '2018-10-01'),
( 'Bel-Ami', 'Guy de Maupassant', '9782253004226', '2015-10-01'),
( 'Le Pere Goriot', 'Honore de Balzac', '9782070419360', '2013-10-01'),
( 'Les Fleurs du mal', 'Charles Baudelaire', '9782253008316', '2012-10-01'),
( 'L Illusion comique', 'Pierre Corneille', '9782080700035', '2026-10-01'),
('Voyage au centre de la Terre', 'Jules Verne', '9782070409877', '2025-10-01'),
( 'Vingt mille lieues sous les mers', 'Jules Verne', '9782070409884', '1943-10-01'),
('Le Tour du monde en 80 jours', 'Jules Verne', '9782070409891', '2022-10-01'),
('Les Contemplations', 'Victor Hugo', '9782070409907', '2023-10-01'),
('La Boite a merveilles', 'Ahmed Sefrioui', '9789954130012', '2000-10-01');

  SELECT * FROM Ouvrage ;

CREATE TABLE IF NOT EXISTS pret (
    id INT PRIMARY KEY AUTO_INCREMENT,
    dateRetourPrevu DATE NOT NULL ,
    dateRetourEffective DATE NOT NULL,
    Ouvrage_id INT,
    Adherents_id INT,
    CONSTRAINT FK_ouvrage_id foreign key (Ouvrage_id) REFERENCES Ouvrage (id) ON DELETE RESTRICT,
    CONSTRAINT FK_Adherent_id foreign key (Adherents_id) REFERENCES Adherents (id) ON DELETE RESTRICT
);
INSERT INTO pret(dateRetourPrevu,dateRetourEffective, Ouvrage_id , Adherents_id)
VALUES
( '2026-01-10', '2026-01-09', 1, 1),
('2026-01-12', '2026-01-12', 2, 2),
('2026-01-15', '2026-01-14', 3, 3),
('2026-01-18', '2026-01-18', 4, 4),
('2026-01-20', '2026-01-19', 5, 5),
('2026-01-22', '2026-01-22', 6, 6),
('2026-01-25', '2026-01-24', 7, 7),
('2026-01-28', '2026-01-28', 8, 8),
('2026-02-01', '2026-01-31', 9, 9),
('2026-02-05', '2026-02-05', 10, 10),
('2026-02-08', '2026-02-07', 11, 11),
('2026-02-10', '2026-02-10', 12, 12),
('2026-02-15', '2026-02-14', 13, 13),
('2026-02-18', '2026-02-18', 14, 14),
('2026-02-20', '2026-02-19', 15, 15);

SELECT * FROM pret ;

    

CREATE TABLE IF NOT EXISTS Categorie(
    id INT PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL,
    description TEXT NOT NULL
   
    
);
SELECT * FROM Categorie;
 CREATE TABLE IF NOT EXISTS OuvrageCategorie(
    ouvrage_id INT ,
    Categorie_id INT ,
    PRIMARY KEY (Ouvrage_id , Categorie_id),

    FOREIGN KEY (ouvrage_id) REFERENCES Ouvrage(id) ON DELETE CASCADE,
    FOREIGN KEY (categorie_id) REFERENCES Categorie(id) ON DELETE CASCADE
 );
SELECT * FROM OuvrageCategorie;






