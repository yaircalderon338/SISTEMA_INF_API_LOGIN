-- ELIMINAR TABLAS (orden correcto por dependencias)
DROP TABLE IF EXISTS tbl_report_order;
DROP TABLE IF EXISTS tbl_orderdetail;
DROP TABLE IF EXISTS tbl_reports;
DROP TABLE IF EXISTS tbl_order;
DROP TABLE IF EXISTS tbl_menuitem;
DROP TABLE IF EXISTS tbl_menu;
DROP TABLE IF EXISTS tbl_staff;
DROP TABLE IF EXISTS tbl_role;
DROP TABLE IF EXISTS tbl_admin;

-- =========================
-- ADMINISTRADORES
-- =========================
CREATE TABLE tbl_admin (
    adminid SERIAL PRIMARY KEY,
    username VARCHAR(25) NOT NULL,
    password VARCHAR(100) NOT NULL
);

INSERT INTO tbl_admin (username, password)
VALUES ('admin', '1234abcd..');

-- =========================
-- MENÚS
-- =========================
CREATE TABLE tbl_menu (
    menuid SERIAL PRIMARY KEY,
    menuname VARCHAR(25) NOT NULL
);

INSERT INTO tbl_menu (menuname) VALUES
('Desayunos'),
('Carnes'),
('Bebidas'),
('Sopas'),
('Pastas'),
('Ensaladas'),
('Postres');

-- =========================
-- ÍTEMS DEL MENÚ
-- =========================
CREATE TABLE tbl_menuitem (
    itemid SERIAL PRIMARY KEY,
    menuid INT NOT NULL,
    menuitemname TEXT NOT NULL,
    price DECIMAL(15,2) NOT NULL,
    CONSTRAINT fk_menu
        FOREIGN KEY (menuid)
        REFERENCES tbl_menu(menuid)
        ON DELETE CASCADE
);

INSERT INTO tbl_menuitem (menuid, menuitemname, price) VALUES
(1,'Huevos en cazuela',5000),
(1,'Huevos revueltos',5000),
(1,'Calentado',6000),
(2,'Chuleta de cerdo',6000),
(2,'Pollo frito',6000),
(2,'Res asada',6000),
(3,'Tinto',1000),
(3,'Jugo natural',4000),
(3,'Gaseosa 350ml',2000),
(4,'Cremas',3000),
(4,'Sancocho',3000),
(4,'Caldo de costilla',3000),
(5,'Espagueti boloñesa',8000),
(5,'Lasaña',9000),
(6,'Ensalada mixta',4000),
(6,'Ensalada César',5000),
(7,'Flan',3500),
(7,'Torta de chocolate',4000),
(7,'Helado',3000),
(7,'Arroz con leche',2500);

-- =========================
-- ÓRDENES
-- =========================
CREATE TABLE tbl_order (
    orderid SERIAL PRIMARY KEY,
    status TEXT NOT NULL,
    total DECIMAL(15,2) NOT NULL,
    order_date DATE NOT NULL
);

INSERT INTO tbl_order (status, total, order_date) VALUES
('finish',1000,'2020-01-17'),
('finish',10000,'2020-01-17'),
('ready',11000,'2020-01-18'),
('cancelled',6000,'2020-01-18'),
('preparing',10000,'2020-01-25'),
('waiting',15500,'2020-01-25'),
('finish',7000,'2020-01-26'),
('ready',8500,'2020-01-26'),
('preparing',9200,'2020-01-27'),
('finish',3000,'2020-01-27'),
('waiting',7600,'2020-01-28'),
('cancelled',5000,'2020-01-28'),
('ready',8200,'2020-01-29'),
('finish',9500,'2020-01-29'),
('waiting',4800,'2020-01-30'),
('preparing',7700,'2020-01-30'),
('ready',8400,'2020-01-31'),
('finish',9100,'2020-01-31'),
('cancelled',3000,'2020-02-01'),
('waiting',9900,'2020-02-01');

-- =========================
-- DETALLE DE ÓRDENES
-- =========================
CREATE TABLE tbl_orderdetail (
    orderdetailid SERIAL PRIMARY KEY,
    orderid INT NOT NULL,
    itemid INT NOT NULL,
    quantity INT NOT NULL,
    CONSTRAINT fk_order
        FOREIGN KEY (orderid)
        REFERENCES tbl_order(orderid)
        ON DELETE CASCADE,
    CONSTRAINT fk_item
        FOREIGN KEY (itemid)
        REFERENCES tbl_menuitem(itemid)
        ON DELETE CASCADE
);

INSERT INTO tbl_orderdetail (orderid, itemid, quantity) VALUES
(1,1,1),(2,3,1),(2,4,1),(3,5,1),(3,6,1),
(4,7,1),(5,8,2),(6,9,1),(7,10,1),(8,11,1),
(9,12,1),(10,13,1),(11,14,1),(12,15,1),(13,16,1),
(14,17,1),(15,18,1),(16,19,1),(17,20,1),(18,1,1);

-- =========================
-- ROLES
-- =========================
CREATE TABLE tbl_role (
    role VARCHAR(50) PRIMARY KEY
);

INSERT INTO tbl_role (role) VALUES
('chef'),
('mesero');

-- =========================
-- EMPLEADOS
-- =========================
CREATE TABLE tbl_staff (
    staffid SERIAL PRIMARY KEY,
    username VARCHAR(25) NOT NULL,
    password VARCHAR(100) NOT NULL,
    status TEXT NOT NULL,
    role VARCHAR(50) NOT NULL,
    CONSTRAINT fk_role
        FOREIGN KEY (role)
        REFERENCES tbl_role(role)
        ON DELETE CASCADE
);

INSERT INTO tbl_staff (username,password,status,role) VALUES
('Juan','1234abcd..','Online','chef'),
('Pedro','1234abcd..','Online','mesero'),
('Emily','1234abcd..','Online','chef'),
('Robert','1234abcd..','Online','chef'),
('Sofia','abc123','Offline','mesero'),
('Marin','1234abcd..','Online','chef');

-- =========================
-- REPORTES
-- =========================
CREATE TABLE tbl_reports (
    reportid SERIAL PRIMARY KEY,
    report_date DATE NOT NULL,
    report_data TEXT NOT NULL,
    adminid INT NOT NULL,
    CONSTRAINT fk_admin
        FOREIGN KEY (adminid)
        REFERENCES tbl_admin(adminid)
        ON DELETE CASCADE
);

INSERT INTO tbl_reports (report_date, report_data, adminid) VALUES
('2025-05-01','Todo correcto',1),
('2025-05-02','Orden rápida',1),
('2025-05-03','Cliente frecuente',1),
('2025-05-04','Alta demanda',1),
('2025-05-05','Orden cancelada',1),
('2025-05-06','Sin observaciones',1),
('2025-05-07','Demora en cocina',1),
('2025-05-08','Pedido doble',1),
('2025-05-09','Buena propina',1),
('2025-05-10','Alta rotación',1),
('2025-05-11','Atención especial',1),
('2025-05-12','Queja por temperatura',1),
('2025-05-13','Pedido grande',1),
('2025-05-14','Cliente nuevo',1),
('2025-05-15','Mesa incompleta',1),
('2025-05-16','Pedido por teléfono',1),
('2025-05-17','Demora del cliente',1),
('2025-05-18','Observación del chef',1),
('2025-05-19','Postre regalado',1),
('2025-05-20','Servicio excelente',1);