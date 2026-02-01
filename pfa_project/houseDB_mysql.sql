CREATE DATABASE IF NOT EXISTS houseDB
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE houseDB;


CREATE TABLE Utilisateur (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    role ENUM('ADMIN', 'CLIENT') NOT NULL
);


CREATE TABLE Administrateur (
    id INT PRIMARY KEY,
    CONSTRAINT fk_admin_user
        FOREIGN KEY (id)
        REFERENCES Utilisateur(id)
        ON DELETE CASCADE
);


CREATE TABLE Client (
    id INT PRIMARY KEY,
    telephone VARCHAR(20) NOT NULL,
    CIN VARCHAR(20) NOT NULL UNIQUE,
    photoprofil VARCHAR(255),
    CONSTRAINT fk_client_user
        FOREIGN KEY (id)
        REFERENCES Utilisateur(id)
        ON DELETE CASCADE
);
