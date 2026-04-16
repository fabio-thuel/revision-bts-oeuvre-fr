CREATE TABLE couleur(
   id INT,
   nom VARCHAR(254) ,
   code_couleur VARCHAR(50) ,
   PRIMARY KEY(id)
);

CREATE TABLE type(
   id INT,
   nom VARCHAR(50) ,
   PRIMARY KEY(id)
);

CREATE TABLE periode(
   id VARCHAR(50) ,
   nom VARCHAR(50) ,
   date_debut DATE,
   date_fin DATE,
   id_1 INT NOT NULL,
   PRIMARY KEY(id),
   FOREIGN KEY(id_1) REFERENCES couleur(id)
);

CREATE TABLE fiche(
   id INT,
   nom VARCHAR(254) ,
   description VARCHAR(254) ,
   auteur VARCHAR(254) ,
   dates DATE,
   id_1 VARCHAR(50)  NOT NULL,
   id_2 INT NOT NULL,
   PRIMARY KEY(id),
   FOREIGN KEY(id_1) REFERENCES periode(id),
   FOREIGN KEY(id_2) REFERENCES type(id)
);

CREATE TABLE groupe(
   id INT,
   nom VARCHAR(50) NOT NULL,
   PRIMARY KEY(id)
);

CREATE TABLE utilisateur(
   id INT AUTO_INCREMENT,
   prenom VARCHAR(100) NOT NULL,
   id_groupe INT NOT NULL,
   PRIMARY KEY(id),
   FOREIGN KEY(id_groupe) REFERENCES groupe(id)
);

CREATE TABLE question(
   id INT AUTO_INCREMENT,
   id_fiche INT NOT NULL,
   enonce VARCHAR(500) NOT NULL,
   bonne_reponse VARCHAR(254) NOT NULL,
   mauvaise_1 VARCHAR(254) NOT NULL,
   mauvaise_2 VARCHAR(254) NOT NULL,
   mauvaise_3 VARCHAR(254) NOT NULL,
   PRIMARY KEY(id),
   FOREIGN KEY(id_fiche) REFERENCES fiche(id)
);
