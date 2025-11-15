

--2. Muestra los nombres de todas las películas con una clasificación por edades de ‘Rʼ.

select f.title as pelicula, f.rating as clasificación 
from film f
where f.rating = 'R';

 --3. Encuentra los nombres de los actores que tengan un “actor_idˮ entre 30 y 40

select concat(a.first_name, ' ', a.last_name) as nombre_actor, a.actor_id 
from actor a 
where a.actor_id between 30 and 40;

 --4.Obtén las películas cuyo idioma coincide con el idioma original.  (CORREGIDO)

SELECT 
    f.film_id, f.title, f.language_id, f.original_language_id       
FROM film f
WHERE f.language_id = f.original_language_id;


--5. Ordena las películas por duración de forma ascendente.

select f.title as pelicula, f.length as duración 
from film f 
order by f.length asc;

--6. Encuentra el nombre y apellido de los actores que tengan ‘Allenʼ en su apellido.  (CORREGIDO)

select concat(a.first_name, ' ' ,a.last_name) as nombre_actor
from actor a 
where a.last_name ='ALLEN';

SELECT concat(a.first_name, ' ', a.last_name) AS nombre_actor
FROM actor a
WHERE a.last_name ILIKE '%Allen%';


/*-7. Encuentra la cantidad total de películas en cada clasificación de la tabla 
“filmˮ y muestra la clasificación junto con el recuento.*/

select count(f.film_id ) as pelicula_id, f.rating as clasificación
from film f 
group by f.rating ;

/*--8. Encuentra el título de todas las películas que son ‘PG-13ʼ o tienen una 
duración mayor a 3 horas en la tabla film.*/

select f.title as pelicula, f.rating clasificación, f.length as duracion 
from film f 
where f.rating = 'PG-13' or f.length >= 180 ;

 --9. Encuentra la variabilidad de lo que costaría reemplazar las películas.

select round (variance( f.replacement_cost ),2) as variabilidad
from film f ;

 --10. Encuentra la mayor y menor duración de una película de nuestra BBDD.    (CORREGIDO)

select MAX(f.length) as maximo_duracion, 
       MIN(f.length) as minimo_duracion, f.title 
from film f 
group by f.title 
limit 2;

SELECT 
    MAX(f.length) AS maximo_duracion,
    MIN(f.length) AS minimo_duracion
FROM film f;


 --11. Encuentra lo que costó el antepenúltimo alquiler ordenado por día.     (CORREGIDO)

select p.amount as cantidad, p.payment_date as fecha_pago 
from payment p 
order by p.payment_date desc
limit 3;

SELECT p.amount AS cantidad, p.payment_date AS fecha_pago
FROM payment p
ORDER BY p.payment_date DESC
OFFSET 2
LIMIT 1;


/*--12. Encuentra el título de las películas en la tabla “filmˮ que no sean ni ‘NC-17ʼ 
 ni ‘Gʼ en cuanto a su clasificación.*/

select f.title as pelicula, f.rating as clasificación 
from film f 
where f.rating not in ('G', 'NC-17')
order by f.rating desc;

 /*--13.Encuentra el promedio de duración de las películas para cada 
clasificación de la tabla film y muestra la clasificación junto con el 
promedio de duración. */

select round(AVG(f.length), 2) as p_duración, f.rating as clasificación 
from film f 
group by f.rating
order by f.rating asc;

--14. Encuentra el título de todas las películas que tengan una duración mayor a 180 minutos.

select f.title as pelicula, f.length as duración
from film f 
where length > 180 ;

 --15 ¿Cuánto dinero ha generado en total la empresa?

select SUM( p.amount) as total
from payment p ;

--16. Muestra los 10 clientes con mayor valor de id.

select c.customer_id, concat(c.first_name, ' ', c.last_name) as nombre_cliente 
from customer c 
order by c.customer_id desc
limit 10;

 /*--17. Encuentra el nombre y apellido de los actores que aparecen en la película con título ‘Egg Igbyʼ. 
 (CORREGIDO) */

select concat(a.first_name, ' ', a.last_name ) as nombre_actor, f.title as pelicula
from film f
left join film_actor fa 
on fa.film_id = f.film_id   
right join actor a 
on fa.actor_id = a.actor_id 
where f.title = 'EGG IGBY';

select concat(a.first_name, ' ', a.last_name ) as nombre_actor, f.title as pelicula
from actor a 
left join film_actor fa 
on a.actor_id = fa.actor_id 
inner join film f 
on f.film_id = fa.film_id 
where f.title = 'EGG IGBY';

--18. Selecciona todos los nombres de las películas únicos.               (CORREGIDO)

select count(distinct f.film_id) as peliculas_unicas, f.title as pelicula
from film f 
group by f.film_id;

SELECT DISTINCT f.title
FROM film f;


/*--19. Encuentra el título de las películas que son comedias y tienen una 
duración mayor a 180 minutos en la tabla “filmˮ.*/

select f.title as pelicula, f.length as duración, c."name" as categoria 
from film f 
left join film_category fc 
on f.film_id = fc.film_id 
right join category c 
on c.category_id = fc.category_id
where f.length > 180 and c."name" = 'Comedy';


/*--20.Encuentra las categorías de películas que tienen un promedio de 
duración superior a 110 minutos y muestra el nombre de la categoría 
junto con el promedio de duración. (CORREGIDO) */

select AVG( f.length) as p_duracion, f.title as pelicula, c."name" as categoria  
from film f 
left join film_category fc 
on f.film_id = fc.film_id 
right join category c 
on c.category_id = fc.category_id
where f.length > 110
group by f.title ,c."name";

SELECT 
    c.name AS categoria,
    AVG(f.length) AS promedio_duracion
FROM film f
INNER JOIN film_category fc ON f.film_id = fc.film_id
INNER JOIN category c ON c.category_id = fc.category_id
GROUP BY c.name
HAVING AVG(f.length) > 110;



--21. ¿Cuál es la media de duración del alquiler de las películas?

select round(avg(f.rental_duration ), 2) as media_duracion
from film f ;

--22. Crea una columna con el nombre y apellidos de todos los actores y actrices.

select concat( a.first_name, ' ', a.last_name )
from actor a ;

--23. Números de alquiler por día, ordenados por cantidad de alquiler de forma descendente. (CORREGIDO)

select f.title, f.rental_duration 
from film f 
order by f.rental_duration desc ;

SELECT 
    DATE(r.rental_date) AS dia,
    COUNT(*) AS total_alquileres
FROM rental r
GROUP BY DATE(r.rental_date)
ORDER BY total_alquileres DESC;


--24. Encuentra las películas con una duración superior al promedio.

select f.title as pelicula, f.length as duracion
from film f
where f.length > (
      select AVG(f.length)
      from film f );

 --25. Averigua el número de alquileres registrados por mes.  (CORREGIDO)

select r.rental_id, r.inventory_id, r.rental_date 
from rental r 
where r.rental_date between '2005-05-24' and '2005-06-24';

SELECT 
    DATE_TRUNC('month', r.rental_date) AS mes,
    COUNT(*) AS total_alquileres
FROM rental r
GROUP BY DATE_TRUNC('month', r.rental_date)
ORDER BY mes;


--26. Encuentra el promedio, la desviación estándar y varianza del total pagado.

select round(AVG(p.amount),2) as promedio_total_pagado, 
       round(stddev(p.amount ),2) as desviación_total_pagado, 
       round(variance( p.amount ),2) as variancia_total_pagado 
from payment p ;

 --27. ¿Qué películas se alquilan por encima del precio medio?

select f.title, f.rental_rate 
from film f
where f.rental_rate > (
      select AVG(f.rental_rate )
      from film f);

--28. Muestra el id de los actores que hayan participado en más de 40 películas.

select concat(a.first_name, ' ', a.last_name), a.actor_id
from actor a
where a.actor_id in(
       select fa.actor_id  
       from film_actor fa 
       group by fa.actor_id 
       having count("film_id") > 40);

/*--29. Obtener todas las películas y, si están disponibles en el inventario, 
mostrar la cantidad disponible.*/

select f.title as nombre_pelicula, count(i.inventory_id) as film_disponible 
from film f 
inner join inventory i 
on f.film_id = i.film_id 
group by f.title 
order by f.title asc; 

--30. Obtener los actores y el número de películas en las que ha actuado.

select concat( a.first_name,' ', a.last_name), 
       count( fa.film_id ) as num_peliculas  
from film_actor fa 
inner join actor a 
on fa.actor_id =a.actor_id 
group by a.first_name, a.last_name, fa.actor_id;

/*--31. Obtener todas las películas y mostrar los actores que han actuado en 
ellas, incluso si algunas películas no tienen actores asociados.*/

select f.title as pelicula, concat( a.first_name, ' ', a.last_name) as nombre_actor 
from film f 
full join film_actor fa 
on f.film_id = fa.film_id 
full join actor a 
on a.actor_id = fa.actor_id ;

 /*--32. Obtener todos los actores y mostrar las películas en las que han 
actuado, incluso si algunos actores no han actuado en ninguna película.*/

select concat( a.first_name, ' ', a.last_name ) as nombre_actor, f.title 
from actor a 
full join film_actor fa 
on a.actor_id = fa.actor_id 
full join film f 
on fa.film_id = f.film_id;

/*--33. Obtener todas las películas que tenemos y todos los registros de 
alquiler.*/

select f.title as pelicula, r.rental_id, f.rental_duration, f.rental_rate, i.inventory_id,f.film_id  
from film f 
full join inventory i 
on f.film_id =i.film_id 
full join rental r 
on i.inventory_id = r.inventory_id;

 --34. Encuentra los 5 clientes que más dinero se hayan gastado con nosotros.   (CORREGIDO)

select c.customer_id,  concat(c.first_name, ' ',  c.last_name  ),SUM ( p.amount) 
from customer c 
left join payment p 
on c.customer_id = p.customer_id 
group by p.amount, c.customer_id 
order by p.amount desc
limit 5;

SELECT 
    c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS nombre_cliente,
    SUM(p.amount) AS total_gastado
FROM customer c
LEFT JOIN payment p 
    ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_gastado DESC
LIMIT 5;


--35.  Selecciona todos los actores cuyo primer nombre es 'Johnny'.   (CORREGIDO)

select a.actor_id,  concat( a.first_name, ' ', a.last_name  )
from actor a  
where a.first_name = 'JOHNNY';

--36. Renombra la columna “first_nameˮ como Nombre y “last_nameˮ como Apellido.   (CORREGIDO)

select a.actor_id, a.first_name as Nombre, a.last_name as Apellido
from actor a  
where a.first_name = 'JOHNNY';

--37. Encuentra el ID del actor más bajo y más alto en la tabla actor.

select MAX(a.actor_id ) as maximo_actor_id, 
       MIN(a.actor_id ) as minimo_actor_id
from actor a ;

--38. Cuenta cuántos actores hay en la tabla “actorˮ

select count(a.actor_id )
from actor a ;

 --39. Selecciona todos los actores y ordénalos por apellido en orden ascendente.

select concat( a.first_name, ' ', a.last_name )
from actor a 
order by concat( a.first_name, ' ', a.last_name ) asc;

 --40. Selecciona las primeras 5 películas de la tabla “filmˮ

select f.title 
from film f 
limit 5;

 /*--41. Agrupa los actores por su nombre y cuenta cuántos actores tienen el 
mismo nombre. ¿Cuál es el nombre más repetido?*/

select a.first_name , count(*) as cantidad
from actor a 
group by a.first_name
order by cantidad desc;

--42. Encuentra todos los alquileres y los nombres de los clientes que los realizaron.  (Corregido)

select concat(c.first_name, ' ', c.last_name) as nombre_cliente, 
              r.rental_date as fecha_renta, c.customer_id   
from rental r 
right join customer c 
on c.customer_id = r.customer_id;

SELECT 
    CONCAT(c.first_name, ' ', c.last_name) AS nombre_cliente, r.rental_date AS fecha_renta,
    r.rental_id
FROM rental r
INNER JOIN customer c 
    ON r.customer_id = c.customer_id;


/*--43. Muestra todos los clientes y sus alquileres si existen, incluyendo 
aquellos que no tienen alquileres.(CORREGIDO) */

select concat(c.first_name, ' ', c.last_name) as nombre_cliente, 
                r.rental_date as fecha_renta, c.customer_id   
from rental r 
full join customer c 
on c.customer_id = r.customer_id;

SELECT 
    CONCAT(c.first_name, ' ', c.last_name) AS nombre_cliente,
    r.rental_date AS fecha_renta,
    c.customer_id
FROM customer c
LEFT JOIN rental r
    ON c.customer_id = r.customer_id
ORDER BY c.customer_id;


/*--44. Realiza un CROSS JOIN entre las tablas film y category. ¿Aporta valor 
esta consulta? ¿Por qué? Deja después de la consulta la contestación.(CORREGIDO)*/

select *
from film f 
cross join inventory i ;


SELECT 
    f.film_id,
    f.title,
    c.category_id,
    c.name AS category_name
FROM film f
CROSS JOIN category c;


/*-- En mi opinión, esta consulta NO aporta mucho valor práctico porque un CROSS JOIN 
combina todas las películas con todas las categorías, generando muchas filas que 
no representan relaciones reales. Normalmente provoca resultados irrelevantes.

Solo sería útil si necesitáramos todas las combinaciones posibles para algún 
análisis especial. */ 

 --45. Encuentra los actores que han participado en películas de la categoría 'Action'. 

select concat(a.first_name, ' ', a.last_name) as nombre_actor, c."name" as categoria    
from film f 
left join film_actor fa 
on f.film_id = fa.film_id 
right join actor a 
on fa.actor_id = a.actor_id
left join film_category fc 
on f.film_id = fc.film_id
right join category c 
on fc.category_id =c.category_id 
where c."name" = 'Action';

--46. Encuentra todos los actores que no han participado en películas. (CORREGIDO)

select f.title as pelicula, concat(a.first_name, ' ', a.last_name ) as nombre_actor 
from film f 
left join film_actor fa 
on f.film_id = fa.film_id 
right join actor a 
on fa.actor_id = a.actor_id
where f.title = 'NULL';

SELECT 
    CONCAT(a.first_name, ' ', a.last_name) AS nombre_actor
FROM actor a
LEFT JOIN film_actor fa 
    ON a.actor_id = fa.actor_id
WHERE fa.actor_id IS NULL;


/*--47. Selecciona el nombre de los actores y la cantidad de películas en las que han participado. 
(CORREGIDO)*/
 
select concat(a.first_name, ' ', a.last_name ) as nombre_actor, 
count(distinct f.title )
from film f 
left join film_actor fa 
on f.film_id = fa.film_id 
right join actor a 
on fa.actor_id = a.actor_id
group by concat(a.first_name, ' ', a.last_name );

SELECT 
    a.actor_id,
    a.first_name,
    a.last_name,
    COUNT(fa.film_id) AS cantidad_peliculas
FROM actor a
LEFT JOIN film_actor fa 
    ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY cantidad_peliculas DESC;


/*--48. Crea una vista llamada “actor_num_peliculasˮ que muestre los nombres 
de los actores y el número de películas en las que han participado.(CORREGIDO)*/

create view actor_num_peliculas as
select concat(a.first_name, ' ', a.last_name) as nombre_actor,
       count(f.film_id) as num_peliculas,
       a.actor_id
from actor a 
inner join film_actor fa 
on a.actor_id = fa.actor_id
inner join film f 
on fa.film_id = f.film_id 
group by concat(a.first_name, ' ', a.last_name), a.actor_id
order by concat(a.first_name, ' ', a.last_name)  asc ;

select * 
from actor_num_peliculas;

--49. Calcula el número total de alquileres realizados por cada cliente.

select concat(c.first_name, ' ', c.last_name) as nombre_cliente, 
       count(distinct r.rental_date )
from customer c 
left join rental r 
on c.customer_id = r.customer_id 
group by concat(c.first_name, ' ', c.last_name);

--50. Calcula la duración total de las películas en la categoría 'Action'. (CORREGIDO)

select f.title as pelicula, 
       avg(f.length) as p_duración, 
       c."name" as categoria  
from film f 
left join film_category fc 
on f.film_id = fc.film_id
right join category c 
on fc.category_id =c.category_id 
where c."name" = 'Action'
group by f.title, c."name"  ;

SELECT 
    SUM(f.length) AS duracion_total_minutos
FROM film f
INNER JOIN film_category fc ON f.film_id = fc.film_id
INNER JOIN category c      ON fc.category_id = c.category_id
WHERE c.name = 'Action';


/* --51. Crea una tabla temporal llamada “cliente_rentas_temporalˮ para 
almacenar el total de alquileres por cliente.(CORREGIDO)*/

create view cliente_rentas_temporal as
select
    c.customer_id,
    concat(c.first_name, ' ', c.last_name) as nombre_cliente,
    count(r.rental_id) as total_rentas
from customer c
left join rental r
    on c.customer_id = r.customer_id
group by c.customer_id, c.first_name, c.last_name
order by total_rentas desc

select * 
from cliente_rentas_temporal;

CREATE TEMP TABLE cliente_rentas_temporal AS
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS nombre_cliente,
    COUNT(r.rental_id) AS total_rentas
FROM customer c
LEFT JOIN rental r
    ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_rentas DESC;

SELECT *
FROM cliente_rentas_temporal;



/*--52.Crea una tabla temporal llamada “peliculas_alquiladasˮ que almacene las 
películas que han sido alquiladas al menos 10 veces.*/

create temp table peliculas_alquiladas as
select f.film_id, f.title, count(r.rental_id) as cantidad_alquileres
from film f
inner join inventory i 
on f.film_id = i.film_id
inner join rental r 
on i.inventory_id = r.inventory_id
group by f.film_id, f.title
having count(r.rental_id) >= 10;

select *
from peliculas_alquiladas;


/*--53. Encuentra el título de las películas que han sido alquiladas por el cliente 
con el nombre ‘Tammy Sandersʼ y que aún no se han devuelto. Ordena 
los resultados alfabéticamente por título de película. */

select concat(c.first_name, ' ', c.last_name) as cliente, 
              f.title as peliculas,
              r.rental_date, r.return_date, f.rental_duration   
from film f 
inner join inventory i 
on f.film_id = i.film_id 
left join rental r 
on i.inventory_id = r.inventory_id
right join customer c 
on r.customer_id = c.customer_id
where concat(c.first_name, ' ', c.last_name) = 'TAMMY SANDERS'
order by f.title asc;

/*--54. Encuentra los nombres de los actores que han actuado en al menos una 
película que pertenece a la categoría ‘Sci-Fiʼ. Ordena los resultados 
alfabéticamente por apellido. */

select a.first_name as nombre,
       a.last_name  as apellido,
       c."name" as categoria
from film f 
left join film_actor fa 
on f.film_id = fa.film_id
right join actor a 
on fa.actor_id = a.actor_id
left join film_category fc 
on f.film_id = fc.film_id
inner join category c 
on fc.category_id = c.category_id
where c."name" = 'Sci-Fi'
order by a.last_name asc

/*--55. Encuentra el nombre y apellido de los actores que han actuado en 
películas que se alquilaron después de que la película ‘Spartacus 
Cheaperʼ se alquilara por primera vez. Ordena los resultados 
alfabéticamente por apellido. */


select distinct concat(a.first_name, ' ' , a.last_name), f.rental_duration 
from actor a
left join film_actor fa on a.actor_id = fa.actor_id
right join film f on fa.film_id = f.film_id
inner join inventory i on f.film_id = i.film_id
left join rental r on i.inventory_id = r.inventory_id
WHERE r.rental_date >
(
    select min (r2.rental_date)
    from rental r2
    inner join inventory i2 ON r2.inventory_id = i2.inventory_id
    inner join film f2 ON i2.film_id = f2.film_id
  where f2.title = 'SPARTACUS CHEAPER'
)
order by concat(a.first_name, ' ' , a.last_name) asc;


/*--56 Encuentra el nombre y apellido de los actores que no han actuado en 
ninguna película de la categoría ‘Musicʼ.*/

select concat(a.first_name, ' ', a.last_name) as nombre_actor, 
              f.title as pelicula, c."name" as categoria  
from film f 
left join film_actor fa 
on f.film_id = fa.film_id
left join actor a 
on fa.actor_id = a.actor_id
left join film_category fc 
on f.film_id = fc.film_id
right join category c 
on fc.category_id = c.category_id
where c."name" = 'Music'and f.title = 'NULL';

SELECT 
    a.actor_id,
    CONCAT(a.first_name, ' ', a.last_name) AS nombre_actor
FROM actor a
LEFT JOIN film_actor fa 
    ON a.actor_id = fa.actor_id
LEFT JOIN film_category fc 
    ON fa.film_id = fc.film_id
LEFT JOIN category c 
    ON fc.category_id = c.category_id AND c.name = 'Music'
WHERE c.category_id IS NULL
ORDER BY nombre_actor;


--57. Encuentra el título de todas las películas que fueron alquiladas por más de 8 días.

SELECT DISTINCT f.title
FROM film f
JOIN inventory i 
ON f.film_id = i.film_id
JOIN rental r 
ON i.inventory_id = r.inventory_id
WHERE r.return_date IS NOT NULL
  AND (r.return_date - r.rental_date) > INTERVAL '8 days'
ORDER BY f.title;

--58.Encuentra el título de todas las películas que son de la misma categoría que ‘Animationʼ.

select f.title as pelicula, c."name" as categoria 
from  film f
left join film_category fc 
on f.film_id = fc.film_id
left join category c 
on fc.category_id = c.category_id
where c.name = 'Animation'
order by f.title;

/*--59.   Encuentra los nombres de las películas que tienen la misma duración 
que la película con el título ‘Dancing Feverʼ. Ordena los resultados 
alfabéticamente por título de película.*/

select title as pelicula
from film
where length = 
(
    select length
    from film
    where title = 'DANCING FEVER'
)
order by title;


/*--60. Encuentra los nombres de los clientes que han alquilado al menos 7 
películas distintas. Ordena los resultados alfabéticamente por apellido.*/

select c.first_name as nombre, c.last_name as apellido,
       count(distinct f.film_id) as peliculas
from customer c
left join rental r 
on c.customer_id = r.customer_id
inner join inventory i 
on r.inventory_id = i.inventory_id
inner join film f 
on i.film_id = f.film_id
group by c.customer_id, c.first_name, c.last_name
having count(distinct f.film_id) >= 7
order by c.last_name, c.first_name;

 /*--61. Encuentra la cantidad total de películas alquiladas por categoría y 
muestra el nombre de la categoría junto con el recuento de alquileres.*/

select c.name as categoria,
       count(r.rental_id) as total_alquileres
from category c
left join film_category fc 
on c.category_id = fc.category_id
right join film f 
on fc.film_id = f.film_id
inner join inventory i 
on f.film_id = i.film_id
left join rental r 
on i.inventory_id = r.inventory_id
group by c.name
order by total_alquileres desc ;

SELECT 
    c.name AS categoria,
    COUNT(r.rental_id) AS total_alquileres
FROM category c
LEFT JOIN film_category fc 
    ON c.category_id = fc.category_id
LEFT JOIN film f 
    ON fc.film_id = f.film_id
LEFT JOIN inventory i 
    ON f.film_id = i.film_id
LEFT JOIN rental r 
    ON i.inventory_id = r.inventory_id
GROUP BY c.name
ORDER BY total_alquileres DESC;


--62. Encuentra el número de películas por categoría estrenadas en 2006.

select c.name as categoria,
       count(f.film_id) as peliculas
from category c
left join film_category fc 
on c.category_id = fc.category_id
right join film f 
on fc.film_id = f.film_id
where f.release_year = 2006
group by c.name
order by c.name;

--63.Obtén todas las combinaciones posibles de trabajadores con las tiendas que tenemos.

select *
from staff s 
cross join store st;

/*--64. Encuentra la cantidad total de películas alquiladas por cada cliente y 
muestra el ID del cliente, su nombre y apellido junto con la cantidad de 
películas alquiladas.*/

select c.customer_id,
       concat(c.first_name, ' ', c.last_name) as cliente,
       count(r.rental_id) as total_alquileres
from customer c
left join rental r 
on c.customer_id = r.customer_id
group by c.customer_id, c.first_name, c.last_name
order by total_alquileres desc;














































.