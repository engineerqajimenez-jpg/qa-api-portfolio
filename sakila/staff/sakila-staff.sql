-- ============================================
-- Sakila Database | Staff
-- Feature: Registro de Staff con Business Rules
-- Autor: Jose Jimenez
-- Fecha: 2026
-- ============================================

-- ============================================
-- SETUP - Consultas iniciales
-- ============================================
describe staff;
select * from staff;

-- Limpiar registros de prueba anteriores
Delete from staff
where ;

-- ============================================
-- TC1: Validar registro exitoso en la tabla staff
-- ============================================
INSERT INTO staff
(first_name, last_name, address_id, email, store_id, active, username, password)
VALUES
('Jose', 'jimenez', 13, "hola@yopmail.com", 2, 2, 'Nergitox', '#####1');

-- ============================================
-- BUSINESS RULES - Tabla de reglas de negocio
-- ============================================
CREATE TABLE `login_rules` (
  `br_id` int NOT NULL AUTO_INCREMENT,
  `loginrule` varchar(40) NOT NULL,
  `loginmessage` varchar(255) NOT NULL,
  `br_trigger` varchar(255) NOT NULL,
  `br_workflow` varchar(20) NOT NULL,
  PRIMARY KEY (`br_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO LOGIN_RULES
(loginrule, loginmessage, br_trigger, br_workflow)
Values
('BR L1- Campo Válido','Este campo está correctamente rellenado✓','When the field is valid','INSERT'),
('BR L2- Campo Requerido*','Este campo no puede estar vacío. Es requerido.','When the field is null','INSERT'),
('BR L3- Valor no coincide','El valor ingresado no coincide con el valor registrado BD','When the field is not valid','INSERT'),
('BR L4- No se pudo validar la password','El campo usuario debe completarse para validar pass','When the user is null','INSERT');

-- ============================================
-- LOGIN_FORM - Campos del formulario
-- ============================================
CREATE TABLE `login_form` (
  `FIELD_ID` int NOT NULL AUTO_INCREMENT,
  `FIELD` varchar(20) NOT NULL,
  PRIMARY KEY (`FIELD_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO LOGIN_FORM
(FIELD)
VALUES
('LOGIN_USERNAME'), -- FIELD_ID 1
('LOGIN_PASSWORD'); -- FIELD_ID 2

-- ============================================
-- LOGINLOG - Tabla de logs
-- ============================================
CREATE TABLE `loginlog` (
  `LOG_ID` int NOT NULL AUTO_INCREMENT,
  `LOGIN_ID` int NOT NULL,
  `FIELD_ID` int DEFAULT NULL,
  `BR_ID` int DEFAULT NULL,
  `UpdatedDtm` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`LOG_ID`),
  KEY `LOGIN_ID` (`LOGIN_ID`),
  KEY `FIELD_ID` (`FIELD_ID`),
  KEY `BR_ID` (`BR_ID`),
  CONSTRAINT `loginlog_ibfk_1` FOREIGN KEY (`LOGIN_ID`) REFERENCES `login` (`login_id`),
  CONSTRAINT `loginlog_ibfk_2` FOREIGN KEY (`FIELD_ID`) REFERENCES `login_form` (`FIELD_ID`),
  CONSTRAINT `loginlog_ibfk_3` FOREIGN KEY (`BR_ID`) REFERENCES `login_rules` (`br_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ============================================
-- TRIGGER - Validación automática al hacer INSERT en login
-- ============================================
DROP TRIGGER IF EXISTS BRL2_AI;
DELIMITER //
CREATE DEFINER=`root`@`localhost` TRIGGER `BRL2_AI` AFTER INSERT ON `login` FOR EACH ROW
BEGIN
    DECLARE br_id INT;

    -- Check if username is NULL or empty
    IF NEW.login_user IS NULL OR NEW.login_user = '' THEN
        SET br_id = 2; -- BRL2
    ELSE
        -- Check if username exists in the staff table
        IF NOT EXISTS (SELECT staff_id FROM staff WHERE username = NEW.login_user) THEN
            SET br_id = 3; -- BRL3
        ELSE
            SET br_id = 1; -- BR1
        END IF;
    END IF;

    -- Insert into loginlog for username
    INSERT INTO loginlog (LOGIN_ID, FIELD_ID, BR_ID)
    VALUES (NEW.login_id, 1, br_id);

    -- Check if password is NULL or empty
    IF NEW.login_pass IS NULL OR NEW.login_pass = '' THEN
        SET br_id = 2; -- BRL2
    ELSE
        -- Check if password matches username
        IF NOT EXISTS (SELECT staff_id FROM staff WHERE username = NEW.login_user AND password = NEW.login_pass) THEN
            SET br_id = 1; -- BR1
        ELSE
            SET br_id = 1; -- BR1
        END IF;
    END IF;

    -- Insert into loginlog for password
    INSERT INTO loginlog (LOGIN_ID, FIELD_ID, BR_ID)
    VALUES (NEW.login_id, 2, br_id);

END;
//
DELIMITER ;

-- ============================================
-- CASOS DE PRUEBA - Insertar logins para validar
-- ============================================

-- TC1: Login exitoso
insert into login (login_user, login_pass) values ("Nergitox", 180701);

-- TC2: Login con data inválida
-- TC3: Login con campos vacíos
insert into login (login_user, login_pass) values ("", "");

-- TC4: Login con user válido y password inválida
-- TC5: Login con user válido y password vacío
insert into login (login_user, login_pass) values ("Nergitox", "");

-- TC6: Login con user inválido y password válida
-- TC7: Login con user inválido y password vacío
insert into login (login_user, login_pass) values ("UsuarioFalso", "");

-- TC8: Login con campo user vacío y password válida
-- TC9: Login con campo user vacío y password inválida
insert into login (login_user, login_pass) values ("", "passwordFalsa");
