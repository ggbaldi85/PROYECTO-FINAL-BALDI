CREATE SCHEMA gimnasio_body;
USE gimnasio_body;

CREATE TABLE socio(
    id_socio INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    dni VARCHAR(15) UNIQUE NOT NULL,
    fecha_alta DATE NOT NULL
);

INSERT INTO socio(nombre, apellido, dni, fecha_alta) VALUES
('Luis', 'Burlingame', '36.253.080', '2024-11-10'),
('Sol','Neary', '45.438.580', '2025-09-12'),
('Norene', 'Gettens', '12.785.966', '2024-11-16'),
('Neil', 'Candie', '37.549.208', '2025-08-29'),
('Livvy', 'Lemar', '97.351.012', '2025-08-29'),
('Kalil', 'Looney', '11.482.348', '2025-08-23'),
('Isidor', 'McMyler', '16.947.420', '2025-04-14'),
('Lynett', 'Rate', '34.458.029', '2025-09-08'),
('Abby', 'Dunham', '27.422.592', '2024-12-01'),
('Vlad', 'Edmund', '33.089.789', '2025-06-28'),
('Noella', 'Dall', '36.226.801', '2025-04-27'),
('Kerr', 'Volet', '24.186.092', '2025-02-13'),
('Irina', 'Maldin', '33.588.360', '2024-11-23'),
('Adrienne', 'Barthelet', '36.013.330', '2024-12-27'),
('Twila', 'Bromage', '96.318.820', '2025-04-11');

CREATE TABLE plan(
    id_plan INT PRIMARY KEY AUTO_INCREMENT,
    nombre_plan VARCHAR(50) NOT NULL,
    costo_mensual DECIMAL(10,2) NOT NULL,
    duracion_meses INT NOT NULL
);

INSERT INTO plan(nombre_plan, costo_mensual, duracion_meses) VALUES
('basico', 210000.00, 6),
('plata', 230000.00, 6),
('oro', 400000.00, 12),
('premium', 450000.00, 12);

CREATE TABLE gimnasio(
    id_gimnasio INT PRIMARY KEY AUTO_INCREMENT,
    direccion VARCHAR(50) NOT NULL,
    telefono VARCHAR (50) NOT NULL
);

INSERT INTO gimnasio(direccion, telefono) VALUES
('monroe 5555', '4789-8796'),
('olazabal 4958', '4750-0935');

CREATE TABLE profesor(
    id_profesor INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50) NOT NULL,
    turno VARCHAR(50) NOT NULL
);

INSERT INTO profesor (nombre, turno) VALUES
('Olga', 'tarde' ),
('Enrique', 'mañana'),
('Greta', 'mañana'),
('David', 'tarde'),
('Andrea', 'tarde'),
('Clotilde', 'tarde'),
('Alfredo', 'noche'),
('Manuel', 'tarde'); 


CREATE TABLE clase(
    id_clase INT PRIMARY KEY AUTO_INCREMENT,
    nombre_clase VARCHAR(50) NOT NULL,
    horario TIME NOT NULL,
    id_profesor INT NOT NULL,
    FOREIGN KEY (id_profesor) REFERENCES profesor(id_profesor)
);

INSERT INTO clase(nombre_clase, horario, id_profesor) VALUES
('zumba', '15:30', 1),
('boxeo', '08:00', 2),
('bodypump', '09:30', 3),
('yoga', '12:45', 4),
('stretching', '16:15', 5),
('spinning', '15:40', 6),
('taebo', '20:00', 7),
('gap', '14:30', 8); 

CREATE TABLE inscripcion(
    id_inscripcion INT PRIMARY KEY AUTO_INCREMENT,
    id_socio INT NOT NULL,
    id_clase INT NOT NULL,
    fecha_inscripcion DATE NOT NULL,
    FOREIGN KEY (id_socio) REFERENCES socio(id_socio),
    FOREIGN KEY (id_clase) REFERENCES clase(id_clase)
);

INSERT INTO inscripcion(id_socio, id_clase, fecha_inscripcion) VALUES
(7, 8, '2025-04-14'),
(6, 6, '2025-08-23'),
(9, 1, '2024-12-01'),
(15, 7, '2025-04-11'),
(11, 4, '2025-04-27'),
(12, 8, '2025-02-13'),
(5, 3, '2025-08-29'),
(4, 5, '2025-08-29'),
(13, 2, '2024-11-23'),
(1, 1, '2024-11-10'),
(14, 1, '2024-12-27'),
(3, 8, '2024-11-16'),
(8, 4, '2025-09-08'),
(10, 6, '2025-06-28'),
(2, 5, '2025-09-12');

CREATE TABLE metodo_pago(
    id_metodo_pago INT PRIMARY KEY AUTO_INCREMENT,
    metodo VARCHAR(20) NOT NULL
);

INSERT INTO metodo_pago(metodo) VALUES
('efectivo'),
('tarjeta_de_debito'),
('tarjeta_de_credito'),
('billeteras_virtuales');

CREATE TABLE pago(
    id_pago INT PRIMARY KEY AUTO_INCREMENT,
    id_socio INT NOT NULL,
    id_plan INT NOT NULL,
    monto DECIMAL(10,2) NOT NULL,
    fecha_pago DATE NOT NULL,
    id_metodo_pago INT NOT NULL,
    FOREIGN KEY (id_socio) REFERENCES socio(id_socio),
    FOREIGN KEY (id_plan) REFERENCES plan(id_plan),
    FOREIGN KEY (id_metodo_pago) REFERENCES metodo_pago(id_metodo_pago)
);

INSERT INTO pago(id_socio, id_plan, monto, fecha_pago, id_metodo_pago) VALUES
(7, 4, 450000.00, '2025-04-14', 1),
(6, 4, 450000.00, '2025-08-23', 4),
(9, 1, 210000.00, '2024-12-01', 2),
(15, 3, 400000.00, '2025-04-11', 1),
(11, 2, 230000.00, '2025-04-27', 3),
(12, 2, 230000.00, '2025-02-13', 4),
(5, 1, 210000.00, '2025-08-29', 1),
(4, 1, 210000.00, '2025-08-29', 2),
(13, 2, 230000.00, '2024-11-23', 2),
(1, 4, 450000.00, '2024-11-10', 1),
(14, 1, 210000.00, '2024-12-27', 4),
(3, 3, 400000.00, '2024-11-16', 2),
(8, 4, 450000.00, '2025-09-08', 1),
(10, 3, 400000.00, '2025-06-28',3),
(2, 3, 400000.00, '2025-09-12', 3);

CREATE TABLE mantenimiento(
    id_mantenimiento INT PRIMARY KEY AUTO_INCREMENT,
    tipo VARCHAR(50) NOT NULL,
    descripcion VARCHAR(50) NOT NULL,
    id_gimnasio INT NOT NULL,
    FOREIGN KEY (id_gimnasio) REFERENCES gimnasio(id_gimnasio)
);

INSERT INTO mantenimiento(tipo, descripcion, id_gimnasio) VALUES
('full', 'completo', 2),
('parcial', 'solo_maquinas', 2),
('salas', 'salas_clases', 1);

CREATE TABLE proveedor(
id_proveedor INT PRIMARY KEY AUTO_INCREMENT,
nombre_proveedor VARCHAR(50) NOT NULL,
telefono_proveedor VARCHAR(50) NOT NULL,
id_mantenimiento INT NOT NULL,
arancel DECIMAL(10,2) NOT NULL,
id_gimnasio INT NOT NULL,
FOREIGN KEY (id_mantenimiento) REFERENCES mantenimiento(id_mantenimiento),
FOREIGN KEY (id_gimnasio) REFERENCES gimnasio(id_gimnasio)
);

INSERT INTO proveedor(nombre_proveedor, telefono_proveedor, id_mantenimiento, arancel, id_gimnasio) VALUES
('repairmax', '4777-3333', 1, 250000.00, 1),
('todogym', '4856-3214', 2, 100000.00, 2),
('fullgymrepair', '4856-5478', 1, 350000.00, 2),
('sportfix', '4665-4665', 3, 500000.00, 1);

CREATE VIEW vista_socios_planes_pagos AS
SELECT 
    s.id_socio,
    CONCAT(s.nombre, ' ', s.apellido) AS nombre_completo,
    p.nombre_plan,
    pa.monto,
    pa.fecha_pago,
    mp.metodo AS metodo_pago
FROM socio s
JOIN pago pa ON s.id_socio = pa.id_socio
JOIN plan p ON pa.id_plan = p.id_plan
JOIN metodo_pago mp ON pa.id_metodo_pago = mp.id_metodo_pago;

CREATE VIEW vista_clases_profesores AS
SELECT 
    c.id_clase,
    c.nombre_clase,
    c.horario,
    pr.nombre AS profesor,
    pr.turno
FROM clase c
JOIN profesor pr ON c.id_profesor = pr.id_profesor;

CREATE VIEW vista_mantenimientos_proveedores AS
SELECT 
    g.direccion AS gimnasio,
    m.tipo,
    m.descripcion,
    p.nombre_proveedor,
    p.arancel
FROM mantenimiento m
JOIN gimnasio g ON m.id_gimnasio = g.id_gimnasio
JOIN proveedor p ON m.id_mantenimiento = p.id_mantenimiento;

DELIMITER //
CREATE FUNCTION total_pagado_por_socio(p_id_socio INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE total DECIMAL(10,2);
    SELECT SUM(monto) INTO total
    FROM pago
    WHERE id_socio = p_id_socio;
    RETURN IFNULL(total, 0);
END //
DELIMITER ;

DELIMITER //
CREATE FUNCTION costo_promedio_planes()
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE promedio DECIMAL(10,2);
    SELECT AVG(costo_mensual) INTO promedio FROM plan;
    RETURN promedio;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE registrar_pago(
    IN p_id_socio INT,
    IN p_id_plan INT,
    IN p_monto DECIMAL(10,2),
    IN p_id_metodo_pago INT
)
BEGIN
    IF EXISTS (SELECT 1 FROM socio WHERE id_socio = p_id_socio) THEN
        INSERT INTO pago (id_socio, id_plan, monto, fecha_pago, id_metodo_pago)
        VALUES (p_id_socio, p_id_plan, p_monto, CURDATE(), p_id_metodo_pago);
    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El socio no existe';
    END IF;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE inscribir_socio_a_clase(
    IN p_id_socio INT,
    IN p_id_clase INT
)
BEGIN
    IF EXISTS (SELECT 1 FROM socio WHERE id_socio = p_id_socio)
       AND EXISTS (SELECT 1 FROM clase WHERE id_clase = p_id_clase) THEN
        INSERT INTO inscripcion (id_socio, id_clase, fecha_inscripcion)
        VALUES (p_id_socio, p_id_clase, CURDATE());
    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El socio o la clase no existen';
    END IF;
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER trg_inscripcion_alerta
BEFORE INSERT ON inscripcion
FOR EACH ROW
BEGIN
    IF HOUR(CURTIME()) < 8 OR HOUR(CURTIME()) > 22 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se pueden registrar inscripciones fuera del horario laboral (8 a 22).';
    END IF;
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER trg_actualizar_ultima_fecha_pago
AFTER INSERT ON pago
FOR EACH ROW
BEGIN
    UPDATE socio
    SET ultima_fecha_pago = NEW.fecha_pago
    WHERE id_socio = NEW.id_socio;
END //
DELIMITER ;

CREATE USER 'admin_gimnasio'@'localhost' IDENTIFIED BY 'Admin1';
GRANT ALL PRIVILEGES ON gimnasio_body.* TO 'admin_gimnasio'@'localhost';
FLUSH PRIVILEGES;

CREATE USER 'empleado_gimnasio'@'localhost' IDENTIFIED BY 'Empleado1';
GRANT SELECT, INSERT ON gimnasio_body.* TO 'empleado_gimnasio'@'localhost';
FLUSH PRIVILEGES;

START TRANSACTION;

INSERT INTO socio(nombre, apellido, dni, fecha_alta)
VALUES ('Marcos', 'Lopez', '55.999.777', CURDATE());

SAVEPOINT TCL_socio;

INSERT INTO inscripcion(id_socio, id_clase, fecha_inscripcion)
VALUES (1, 1, CURDATE());

ROLLBACK TO TCL_socio;

COMMIT;

