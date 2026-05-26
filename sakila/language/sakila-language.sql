-- ============================================
-- Sakila Database | Language
-- Feature: Gestión de Idiomas en Películas
-- Autor: Jose Jimenez
-- Fecha: 2026
-- Background: tablas - film, language
-- ============================================

-- TC1: Validar la existencia de películas con el idioma "Spanish"
Select A.film_id, A.title, A.description, B.language_id, B.name
from film A
inner join language B
on A.language_id = B.language_id
where B.name = "spanish";

-- TC2: Validar crear de manera exitosa el idioma "Spanish"
insert into language
(name,)
values
("spanish");

-- TC3: Validar el cambio de idiomas de películas de "English" a "Spanish"
update film
set language_id = 10
where film_id in ();

-- TC4: Validar borrar de manera exitosa el idioma que no se utilice
delete from language
where language_id = 1;

-- TC5: Validar NO poder eliminar un idioma asignado a una película
delete from language
where language_id = 1;

-- TC6: Validar NO poder crear un idioma con un language_id existente
insert into language
(name, language_id)
values
("spanish", 6);
