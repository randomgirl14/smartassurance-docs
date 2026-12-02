
USE smartassurance;

INSERT INTO client (nom, type, email, telephone, date_creation) VALUES
('Mohamed Alami', 'PHYSIQUE', 'm.alami@mail.com', '0600000001', CURDATE()),
('Societe XYZ SARL', 'SOCIETE', 'contact@xyz.ma', '0522000000', CURDATE());

INSERT INTO assureur (nom, type, contact) VALUES
('Assureur A', 'SOCIETE', 'contact@assureurA.ma');
