-- ============================================
-- Sakila Database | Login
-- Feature: Business Rules (BR) de Login_Form
-- Autor: Jose Jimenez
-- Fecha: 2026
-- ============================================

-- ============================================
-- SETUP - Consultas iniciales
-- ============================================
select * from login;
select * from staff;

-- ============================================
-- TC1: Validar hacer login exitosamente
-- ============================================
-- Insertar usuario en login
insert into login
(login_user, login_pass)
values
("Nergitox", 180701);

-- Verificar login con credenciales válidas
Select C.first_name, C.last_name, C.email, C.username, C.password, A.bussinessrule, A.br_trigger
from business_rules A
inner join validationlog B
on A.br_id = B.br_id
inner join staff C
on B.staff_id = C.staff_id
where C.first_name = 'Jose'
and C.last_name = 'Jimenez'
and C.email = 'Nergix@gmail.com'
and C.username = 'Nergitox'
and C.password = 'Jose20';

-- Verificar log de validación
SELECT A.LOG_ID, B.FIRST_NAME, B.LAST_NAME, B.EMAIL, B.USERNAME, B.PASSWORD, C.FIELD, D.BR_ID, D.bussinessrule, D.LOGMESSAGE
FROM VALIDATIONLOG A
INNER JOIN STAFF B
ON A.STAFF_ID = B.STAFF_ID
INNER JOIN STAFF_FORM C
ON A.FIELD_ID = C.FIELD_ID
INNER JOIN BUSINESS_RULES D
ON A.BR_ID = D.BR_ID
where A.staff_id = (select max(staff_id) from validationlog)
order by A.log_id;

-- ============================================
-- PRECONDICION - Insertar usuario de prueba
-- ============================================
INSERT INTO staff
(first_name, last_name, email, username, address_id, store_id, active, password)
VALUES
("?Jose", "?Jimenez", "Nergix@gmail.com", "Nergitox10", 8, 2, 1, "Jose1");

-- ============================================
-- BUSINESS RULES - Tabla de reglas de negocio
-- ============================================
CREATE TABLE `business_rules` (
  `br_id` int NOT NULL AUTO_INCREMENT,
  `bussinessrule` varchar(40) NOT NULL,
  `logmessage` varchar(255) NOT NULL,
  `br_trigger` varchar(255) NOT NULL,
  `br_workflow` varchar(20) NOT NULL,
  PRIMARY KEY (`br_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

INSERT INTO BUSINESS_RULES
(bussinessrule, logmessage, br_trigger, br_workflow)
VALUES
('BR 1- Campo Válido','Este campo está correctamente rellenado✓','When the field is valid','INSERT'),
('BR 2- Campo Requerido*','Este campo no puede estar vacío. Es requerido.','When the field is null','INSERT'),
('BR 3- Formato Name No Válido','Este campo no puede contener valores numéricos ni caracteres especiales.','When the field is not name','INSERT'),
('BR 4- Formato Email No Válido','Este Email solo acepta formato @gmail.com.','When the email has no format','INSERT'),
('BR 5- Usuario Ya Existente','Este Usuario ya está en uso.','When the User is existing','INSERT'),
('BR 6- Contraseña No Válida','La contraseña debe contener entre 5 a 20 caracteres.','When the PW is not in range 5-20','INSERT'),
('BR 7- Contraseña Con Espacios','La contraseña no puede contener espacios vacíos.','When the PW has not spaces','INSERT'),
('BR 8- Contraseña Sin Num','La contraseña debe contener mínimo 1 valor numérico.','When the PW has no num','INSERT'),
('BR 9- Contraseña Sin Letras','La contraseña debe contener mínimo letra.','When the PW has no letters','INSERT');

-- ============================================
-- STAFF_FORM - Campos del formulario
-- ============================================
CREATE TABLE `staff_form` (
  `FIELD_ID` int NOT NULL AUTO_INCREMENT,
  `FIELD` varchar(20) NOT NULL,
  PRIMARY KEY (`FIELD_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

INSERT INTO STAFF_FORM (FIELD)
VALUES
('FIRST NAME'),   -- FIELD_ID 1
('LAST NAME'),    -- FIELD_ID 2
('EMAIL'),        -- FIELD_ID 3
('ADDRESS'),      -- FIELD_ID 4
('USERNAME'),     -- FIELD_ID 5
('PASSWORD');     -- FIELD_ID 6

-- ============================================
-- VALIDATIONLOG - Tabla de logs
-- ============================================
CREATE TABLE `validationlog` (
  `LOG_ID` int NOT NULL AUTO_INCREMENT,
  `STAFF_ID` tinyint unsigned DEFAULT NULL,
  `FIELD_ID` int DEFAULT NULL,
  `BR_ID` int DEFAULT NULL,
  `UpdatedDtm` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`LOG_ID`),
  KEY `STAFF_ID` (`STAFF_ID`),
  KEY `FIELD_ID` (`FIELD_ID`),
  KEY `BR_ID` (`BR_ID`),
  CONSTRAINT `validationlog_ibfk_1` FOREIGN KEY (`STAFF_ID`) REFERENCES `staff` (`staff_id`),
  CONSTRAINT `validationlog_ibfk_2` FOREIGN KEY (`FIELD_ID`) REFERENCES `staff_form` (`FIELD_ID`),
  CONSTRAINT `validationlog_ibfk_3` FOREIGN KEY (`BR_ID`) REFERENCES `business_rules` (`br_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
