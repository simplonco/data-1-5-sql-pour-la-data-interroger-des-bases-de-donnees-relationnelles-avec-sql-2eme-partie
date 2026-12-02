CREATE TABLE customer (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    firstname TEXT COLLATE NOCASE NOT NULL,
    lastname TEXT COLLATE NOCASE NOT NULL,
    email TEXT COLLATE NOCASE NOT NULL UNIQUE,
    phone TEXT
);

CREATE TABLE category (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_name TEXT COLLATE NOCASE NOT NULL UNIQUE,
    description TEXT COLLATE NOCASE
);

CREATE TABLE product (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_name TEXT COLLATE NOCASE NOT NULL,
    description TEXT COLLATE NOCASE NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INTEGER NOT NULL,
    category_id INTEGER,
    FOREIGN KEY (category_id) REFERENCES category(id)
);

CREATE TABLE sale (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    sale_date TEXT NOT NULL,
    customer_id INTEGER NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customer(id)
);

CREATE TABLE sale_product (
    sale_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    PRIMARY KEY (sale_id, product_id),
    FOREIGN KEY (sale_id) REFERENCES sale(id),
    FOREIGN KEY (product_id) REFERENCES product(id)
);

INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Alice', 'Wonderland', 'alice.wonderland@gmail.com', '12025550198');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Ben', 'Dover', 'ben.dover@yahoo.com', '447700900123');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Chris P.', 'Bacon', 'chris.bacon@outlook.com', '13055550179');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Don', 'Key', 'don.key@gmail.com', '447700900234');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Eileen', 'Dover', 'eileen.dover@hotmail.com', '12125550183');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Fay', 'Tality', 'fay.tality@yahoo.com', '447700900345');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Gail', 'Forcewind', 'gail.forcewind@gmail.com', '14155550132');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Hugh', 'Jass', 'hugh.jass@outlook.com', '447700900456');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Ima', 'Newbie', 'ima.newbie@gmail.com', '16175550187');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Jack', 'Pott', 'jack.pott@yahoo.com', '447700900567');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Kay', 'Oss', 'kay.oss@hotmail.com', '17025550143');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Lee', 'Derhosen', 'lee.derhosen@gmail.com', '447700900678');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Mike', 'Rotch', 'mike.rotch@outlook.com', '13105550129');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Nora', 'Lott', 'nora.lott@yahoo.com', '447700900789');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Olive', 'Yew', 'olive.yew@gmail.com', '14695550176');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Peg', 'Legge', 'peg.legge@hotmail.com', '447700900890');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Quinn', 'Tessa', 'quinn.tessa@outlook.com', '19175550131');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Ray', 'Gunn', 'ray.gunn@gmail.com', '447700900901');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Sue', 'Flay', 'sue.flay@yahoo.com', '15125550165');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Tara', 'Misu', 'tara.misu@hotmail.com', '447700901012');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Upton', 'Ogood', 'upton.ogood@gmail.com', '12065550178');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Vera', 'Sidikal', 'vera.sidikal@outlook.com', '447700901123');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Walter', 'Melon', 'walter.melon@yahoo.com', '17865550154');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Xavier', 'Breath', 'xavier.breath@gmail.com', '447700901234');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Yul B.', 'Sorry', 'yul.sorry@hotmail.com', '13035550142');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Zack', 'Lee', 'zack.lee@outlook.com', '447700901345');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Amanda', 'Lynn', 'amanda.lynn@gmail.com', '12145550167');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Bea', 'O''Problem', 'bea.oproblem@yahoo.com', '447700901456');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Cindy', 'Rella', 'cindy.rella@hotmail.com', '18585550139');
INSERT INTO customer (firstname, lastname, email, phone) VALUES ('Drew', 'Peacock', 'drew.peacock@gmail.com', '447700901567');

INSERT INTO category 
   (category_name, description) 
VALUES 
   ('Composants PC', 'Pièces et composants pour ordinateurs de bureau et assemblages personnalisés'),
   ('Périphériques', 'Appareils externes qui se connectent à un ordinateur pour améliorer l''expérience utilisateur'),
   ('Ordinateurs complets', 'Systèmes informatiques prêts à l''emploi, assemblés et configurés'),
   ('Appareils connectés', 'Appareils intelligents qui peuvent se connecter à Internet et communiquer entre eux'),
   ('Services', 'Prestations techniques relatives aux produits informatiques');

INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('PowerColor Reaper AMD Radeon RX 9070 XT 16GB', 'Carte graphique puissante pour les jeux et applications intensives.', 859.95, 51, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Samsung SSD 990 EVO Plus M.2 PCIe NVMe 1TB', 'Disque SSD rapide pour améliorer les performances de votre système.', 79.95, 33, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('AMD Ryzen 7 9800X3D (4.7 GHz / 5.2 GHz)', 'Processeur haut de gamme pour des performances optimales.', 599.95, 41, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Kingston SSD NV3 1TB', 'Disque SSD fiable pour le stockage de données.', 69.95, 87, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Samsung 24" LED - S24C330GAU', 'Moniteur LED pour une qualité d''image supérieure.', 89.95, 53, 2);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('ASRock AMD Radeon RX 9070 XT Steel Legend 16GB', 'Carte graphique pour les jeux exigeants.', 869.95, 20, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('be quiet! Pure Rock 2 Black', 'Système de refroidissement pour CPU.', 46.95, 90, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Gigabyte Radeon RX 7800 XT GAMING OC 16G', 'Carte graphique pour les jeux en haute résolution.', 619.95, 88, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('PowerColor Hellhound AMD Radeon RX 9070 XT 16GB OC', 'Carte graphique overclockée pour des performances maximales.', 889.95, 26, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Apple AirPods 4', 'Écouteurs sans fil avec une qualité sonore exceptionnelle.', 149.00, 24, 2);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Samsung SSD 990 EVO Plus M.2 PCIe NVMe 2TB', 'Disque SSD avec une grande capacité de stockage.', 129.95, 48, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Corsair Vengeance DDR5 32 GB (2 x 16 GB) 6000 MHz CL36 - Black', 'Kit de mémoire RAM pour des performances accrues.', 139.95, 98, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Thermal Grizzly Kryonaut (1 gram)', 'Pâte thermique pour améliorer la conductivité thermique.', 9.95, 88, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('MSI GeForce RTX 5070 12G VENTUS 2X OC', 'Carte graphique pour les jeux et applications 3D.', 649.95, 75, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Seagate BarraCuda 2 TB (ST2000DM008)', 'Disque dur pour un stockage de masse.', 76.95, 77, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Samsung SSD 870 EVO 1TB', 'Disque SSD pour des vitesses de lecture et d''écriture rapides.', 94.95, 88, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('ASUS TUF Gaming GeForce RTX 5070 Ti 16GB GDDR7 OC Edition', 'Carte graphique pour les jeux en ultra haute définition.', 1329.95, 53, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('LDLC - Assembly of a complete machine without system', 'Service d''assemblage de PC personnalisé.', 79.94, 30, 5);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Logitech MX Master 3', 'Souris sans fil ergonomique pour une productivité accrue.', 99.99, 45, 2);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Dell UltraSharp 27" 4K Monitor', 'Moniteur 4K pour une qualité d''image exceptionnelle.', 499.99, 35, 2);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Crucial P5 Plus 1TB NVMe SSD', 'Disque SSD NVMe pour des performances rapides.', 109.99, 50, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Razer DeathAdder V2 Gaming Mouse', 'Souris gaming avec capteur optique avancé.', 69.99, 60, 2);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Corsair K70 RGB MK.2 Mechanical Keyboard', 'Clavier mécanique avec rétroéclairage RGB.', 159.99, 38, 2);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('WD My Passport 4TB External Hard Drive', 'Disque dur externe pour un stockage portable.', 119.99, 40, 1);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('TP-Link Archer AX50 Wi-Fi 6 Router', 'Routeur Wi-Fi 6 pour une connexion internet rapide.', 149.99, 55, 4);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Sony WH-1000XM4 Wireless Headphones', 'Casque audio sans fil avec réduction de bruit.', 278.00, 29, 2);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Acer Predator Helios 300 Gaming Laptop', 'Ordinateur portable gaming avec des performances élevées.', 1199.99, 22, 3);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('HP Pavilion 24" All-in-One Desktop', 'Ordinateur tout-en-un pour un espace de travail propre.', 799.99, 33, 3);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Amazon Echo Dot (4th Gen)', 'Enceinte intelligente avec assistant vocal Alexa.', 49.99, 65, 4);
INSERT INTO product (product_name, description, price, stock, category_id) VALUES ('Google Nest Mini (2nd Gen)', 'Enceinte intelligente compacte avec Google Assistant.', 49.00, 70, 4);

INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-15', 10);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-20', 25);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-05', 5);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-03', 18);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-14', 22);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-29', 13);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-22', 7);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-08', 27);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-11', 16);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-17', 4);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-01', 20);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-25', 12);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-19', 2);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-06', 29);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-16', 9);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-12', 15);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-04', 24);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-21', 6);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-10', 19);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-30', 3);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-26', 28);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-04', 14);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-13', 23);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-28', 8);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-20', 1);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-09', 21);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-07', 17);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-18', 11);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-24', 26);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-01', 10);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-02', 25);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-14', 5);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-27', 18);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-05', 22);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-15', 13);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-22', 7);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-08', 27);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-16', 16);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-23', 4);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-02', 20);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-18', 12);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-26', 2);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-09', 29);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-11', 9);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-25', 15);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-19', 24);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-03', 6);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-23', 19);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-02-28', 3);
INSERT INTO sale (sale_date, customer_id) VALUES ('2024-01-10', 28);

INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (1, 15, 3);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (2, 23, 2);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (3, 7, 4);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (4, 29, 1);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (5, 12, 5);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (6, 3, 2);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (7, 18, 3);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (8, 24, 4);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (9, 6, 1);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (10, 27, 5);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (11, 14, 2);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (12, 21, 3);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (13, 9, 4);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (14, 25, 1);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (15, 2, 5);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (16, 19, 2);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (17, 11, 3);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (18, 28, 4);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (19, 5, 1);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (20, 22, 5);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (21, 16, 2);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (22, 8, 3);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (23, 26, 4);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (24, 13, 1);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (25, 4, 5);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (26, 20, 2);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (27, 10, 3);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (28, 30, 4);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (29, 17, 1);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (30, 1, 5);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (31, 15, 2);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (32, 23, 3);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (33, 7, 4);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (34, 29, 1);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (35, 12, 5);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (36, 3, 2);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (37, 18, 3);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (38, 24, 4);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (39, 6, 1);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (40, 27, 5);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (41, 14, 2);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (42, 21, 3);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (43, 9, 4);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (44, 25, 1);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (45, 2, 5);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (46, 19, 2);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (47, 11, 3);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (48, 28, 4);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (49, 5, 1);
INSERT INTO sale_product (sale_id, product_id, quantity) VALUES (50, 22, 5);
