CREATE database BoutiqueEnLigne;
USE BoutiqueEnLigne;

CREATE TABLE Categorie (
idCategorie INT AUTO_INCREMENT PRIMARY KEY,
nomCategorie VARCHAR(50) NOT NULL
);


CREATE TABLE Produit (
idProduit INT AUTO_INCREMENT PRIMARY KEY,
nom VARCHAR(100) NOT NULL,
prix DECIMAL(10,2) NOT NULL,
image VARCHAR(255),
idCategorie INT,
FOREIGN KEY (idCategorie) REFERENCES Categorie(idCategorie)
);


CREATE TABLE Client (
idClient INT AUTO_INCREMENT PRIMARY KEY,
nom VARCHAR(100),
telephone VARCHAR(20),
email VARCHAR(100)
);


CREATE TABLE Commande (
idCommande INT AUTO_INCREMENT PRIMARY KEY,
idClient INT,
dateCommande DATETIME,
total DECIMAL(10,2),
FOREIGN KEY (idClient) REFERENCES Client(idClient)
);


CREATE TABLE DetailCommande (
idCommande INT,
idProduit INT,
quantite INT,
sousTotal DECIMAL(10,2),
PRIMARY KEY (idCommande, idProduit),
FOREIGN KEY (idCommande) REFERENCES Commande(idCommande),
FOREIGN KEY (idProduit) REFERENCES Produit(idProduit)
);