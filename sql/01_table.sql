SET NAMES utf8mb4;
CREATE TABLE couleur(
   id INT,
   nom VARCHAR(254) ,
   code_couleur VARCHAR(50) ,
   PRIMARY KEY(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE type(
   id INT,
   nom VARCHAR(50) ,
   PRIMARY KEY(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE periode(
   id VARCHAR(50) ,
   nom VARCHAR(50) ,
   date_debut DATE,
   date_fin DATE,
   id_1 INT NOT NULL,
   PRIMARY KEY(id),
   FOREIGN KEY(id_1) REFERENCES couleur(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE fiche(
   id INT,
   nom VARCHAR(254) ,
   auteur VARCHAR(254) ,
   description VARCHAR(254) ,
   dates DATE,
   id_1 VARCHAR(50)  NOT NULL,
   id_2 INT NOT NULL,
   PRIMARY KEY(id),
   FOREIGN KEY(id_1) REFERENCES periode(id),
   FOREIGN KEY(id_2) REFERENCES type(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;