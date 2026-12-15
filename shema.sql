
CREATE DATABASE IF NOT EXISTS BIBLIOTHEQUE;

USE  BIBLIOTHEQUE;




CREATE TABLE IF NOT EXISTS Adherents  (
id INT PRIMARY KEY,
nom VARCHAR(50) NOT NULL,
prenom VARCHAR(50) NOT NULL,
email VARCHAR(50) UNIQUE NOT NULL,
telephone VARCHAR(50) ,
dateIscription DATE NOT NULL,
status ENUM (
    'actif',
    'suspendu'
)DEFAULT 'actif' NOT NULL
);

SELECT * FROM Adherents ;
 CREATE TABLE IF NOT EXISTS Ouvrage (
 id INT PRIMARY KEY,
  titre VARCHAR(50) NOT NULL,
  auteur VARCHAR(50) NOT NULL,
  isbn VARCHAR(50) UNIQUE NOT NULL,
  anneepublication YEAR 
  );
  INSERT INTO 
  SELECT * FROM Ouvrage ;

CREATE TABLE IF NOT EXISTS pret (
    id INT PRIMARY KEY,
    dateRetourPrevu DATE NOT NULL ,
    dateRetourEffective DATE NOT NULL,
    Ouvrage_id INT,
    Adherents_id INT,
    CONSTRAINT FK_ouvrage_id foreign key (Ouvrage_id) REFERENCES Ouvrage (id) ON DELETE RESTRICT,
    CONSTRAINT FK_Adherent_id foreign key (Adherents_id) REFERENCES Adherents (id) ON DELETE RESTRICT
);

SELECT * FROM pret ;

    

CREATE TABLE IF NOT EXISTS Categorie(
    id INT PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    Ouvrage_id INT
    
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

DESCRIBE Adherents ;
DESCRIBE pret ;
DESCRIBE Ouvrage ;
DESCRIBE Categorie;
DESCRIBE OuvrageCategorie;





