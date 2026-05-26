-- ============================================
-- Sakila Database | Rental
-- Autor: Jose Jimenez
-- Fecha: 2026
-- ============================================

-- TC1: Validar existencia de la tabla "rental"
DESCRIBE rental;

-- TC2: Validar existencia de la tabla "payment"
DESCRIBE payment;

-- TC3: Validar trazabilidad de tabla payment a tabla customer
Select A.payment_id, A.customer_id, A.rental_id, B.first_name, B.last_name, B.email, B.address_id
From payment A
inner join customer B
on A.payment_id = B.customer_id;

-- TC4: Validar trazabilidad de tabla rental a tabla customer
select A.rental_id, A.rental_date, A.last_update, A.customer_id, B.first_name, B.last_name, B.email, B.address_id
from rental A
inner join customer B
on A.rental_id = B.customer_id;

-- TC5: Validar trazabilidad de tabla payment a tabla film
select A.payment_id, B.rental_date, B.return_date, C.film_id, C.store_id, D.title
from payment A
Inner join rental B
on A.rental_id = B.rental_id
Inner join inventory C
On B.inventory_id = C.inventory_id
Inner join film D
On C.film_id = D.film_id;

-- TC6: Validar trazabilidad de tabla payment a tabla store
select A.customer_id, B.last_update, C.film_id, D.address_id
from payment A
inner join rental B
on A.rental_id = B.rental_id
inner join inventory C
on B.inventory_id = C.inventory_id
inner join store D
on C.store_id = D.store_id;
