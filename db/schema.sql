
CREATE DATABASE IF NOT EXISTS smartassurance CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE smartassurance;

CREATE TABLE utilisateur (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  email VARCHAR(100),
  actif BOOLEAN DEFAULT TRUE,
  role VARCHAR(20) NOT NULL
);

CREATE TABLE client (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  type VARCHAR(20) NOT NULL,
  email VARCHAR(100),
  telephone VARCHAR(20),
  date_creation DATE
);

CREATE TABLE assureur (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  type VARCHAR(20) NOT NULL,
  contact VARCHAR(100)
);

CREATE TABLE demande_remboursement (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  client_id BIGINT NOT NULL,
  assureur_id BIGINT,
  montant DECIMAL(12,2) NOT NULL,
  type VARCHAR(30) NOT NULL,
  date_demande DATE NOT NULL,
  date_soin DATE,
  description TEXT,
  statut VARCHAR(20) NOT NULL DEFAULT 'EN_ATTENTE',
  score_regles INT DEFAULT 0,
  score_ia INT DEFAULT 0,
  score_final INT DEFAULT 0,
  niveau_risque VARCHAR(10),
  avis_ia TEXT,
  regles_declenchees TEXT,
  cree_par BIGINT,
  date_traitement DATETIME,
  FOREIGN KEY (client_id) REFERENCES client(id),
  FOREIGN KEY (assureur_id) REFERENCES assureur(id),
  FOREIGN KEY (cree_par) REFERENCES utilisateur(id)
);

CREATE TABLE regle (
  code VARCHAR(5) PRIMARY KEY,
  libelle VARCHAR(100),
  points INT,
  seuil DECIMAL(12,2),
  active BOOLEAN DEFAULT TRUE
);

INSERT INTO regle VALUES
 ('R1','Montant élevé',15,5000,TRUE),
 ('R2','Montant très élevé',20,NULL,TRUE),
 ('R3','Doublon',20,NULL,TRUE),
 ('R4','Fréquence anormale',20,3,TRUE),
 ('R5','Données incomplètes',10,NULL,TRUE),
 ('R6','Historique de rejet',15,NULL,TRUE);
