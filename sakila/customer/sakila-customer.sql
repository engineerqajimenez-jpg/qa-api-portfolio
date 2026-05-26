-- ============================================
-- Sakila Database | Customer
-- Feature: Países con Clientes Más Activos
-- Autor: Jose Jimenez
-- Fecha: 2026
-- Background: tablas habilitadas - customer, address, city, country
-- ============================================

-- TC1: Validar top 5 países con mayor cantidad de clientes activos
Select count(A.customer_id) as "total de clientes", D.country as "Pais"
from customer A
inner join address B
on A.address_id = B.address_id
inner join city C
on B.city_id = C.city_id
inner join country D
on C.country_id = D.country_id
where A.active = 1
group by D.country
order by total de clientes desc
limit 5;

-- TC2: Validar top 5 países con clientes inactivos
Select count(A.customer_id) as "TotalDeClientes", D.country as "Pais"
from customer A
inner join address B
on A.address_id = B.address_id
inner join city C
on B.city_id = C.city_id
inner join country D
on C.country_id = D.country_id
where A.active != 1
group by D.country
order by TotalDeClientes desc
limit 5;

-- TC3: Validar que NO exista la propiedad "NULL" en clientes activos
Select count(A.customer_id) as "TotalDeClientes", D.country as "Pais"
from customer A
inner join address B
on A.address_id = B.address_id
inner join city C
on B.city_id = C.city_id
inner join country D
on C.country_id = D.country_id
where A.active = 0
group by D.country
order by TotalDeClientes desc;

-- TC4: Validar 5 países con menor cantidad de clientes activos
Select count(A.customer_id) as "TotalDeClientes", D.country as "Pais"
from customer A
inner join address B
on A.address_id = B.address_id
inner join city C
on B.city_id = C.city_id
inner join country D
on C.country_id = D.country_id
where A.active = 0
group by D.country
order by TotalDeClientes asc
limit 5;
