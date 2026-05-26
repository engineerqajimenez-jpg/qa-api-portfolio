-- ============================================
-- Sakila Database | DataBase
-- Feature: Clasificación de Películas por Rating
-- Autor: Jose Jimenez
-- Fecha: 2026
-- ============================================

-- TC1: Validar la clasificación de películas con todos los géneros
-- solicitados en campo rating: PG, G, N-17, PG-13, R
SELECT distinct rating from film;

-- TC2: Validar la clasificación de películas por género PG
SELECT title, description, rating FROM sakila.film
WHERE title IN ("ACADEMY DINOSAUR", "AGENT TRUMAN", "ALASKA PHANTOM", "ALI FOREVER", "AMADEUS HOLY", "ARIZONA BANG");

-- TC3: Validar la clasificación de películas por género G
Select title, description, rating
from sakila.film
where title IN ("ACE GOLDFINGER", "AUTUMN CROW", "BEAUTY GREASE", "BIRD INDEPENDENCE", "BIRDS PERDITION");

-- TC4: Validar la clasificación de películas por género NC-17
Select title, description, rating
from sakila.film
where title IN ("ALADDIN CALENDAR", "APACHE DIVINE", "BABY HALL", "BETRAYED REAR", "BIKINI BORROWERS");

-- TC5: Validar la clasificación de películas por género PG-13
Select title, description, rating
from sakila.film
where title IN ("AIRPLANE SIERRA", "ANTHEM LUKE", "ATTACKS HATE", "ATTRACTION NEWTON", "BACKLASH UNDEFEATED");

-- TC6: Validar la clasificación de películas por género R
Select title, description, rating
from sakila.film
where title IN ("GROSSE WONDERFUL", "CROSSING DIVORCE", "MAGNIFICENT CHITTY", "AIRPORT POLLOCK", "GO PURPLE");

-- TC7: Validar la cantidad de películas que existen por cada categoría de clasificación
SELECT count(film_id), rating
from sakila.film
group by (rating);
