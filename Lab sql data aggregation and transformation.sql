-- 1. challenge 

-- 1.1
use sakila;

select min(length) as min_duration, max(length) as max_duration
from film;

-- 1.1.2

select (floor(round(avg(length))/60)) as hours,
mod(round(avg(length)),60) as minutes
from film;


-- 1.2.1
select datediff(max(rental_date), min(rental_date)) as 'start date company'
from rental;

-- 1.2.2
describe rental;

select monthname(rental_date) as 'month', dayofweek(rental_date) as 'weekday'
from rental
limit 20;

-- 1.2.3
select rental_date,
case  
when weekday(rental_date) < 5 then 'workday'
else 'weekend'
end as day_type
from rental;

-- 1.3
select title, ifnull(rental_duration, 'not available') as rental_duration
from film;

-- 1.4
select concat(first_name,' ', last_name) as 'customer_name',left (email,3) as 'e-mail'
from customer
order by last_name;

-- challenge 2

-- 2.1.1
select count(film_id)
from film;

-- 2.1.2
select count(film_id) 
from film
group by rating;

-- 2.1.3
select count(film_id),rating
from film
group by rating
order by count(film_id) desc;

-- 2.2.1
select round(avg(length),2),rating
from film
group by rating
order by round(avg(length),2);

-- 2.2.2
select rating,round(avg(lenght),2)
from film
group by rating
having avg(length) > 120
order by round(avg(length),2);

-- 2.3
select last_name
from actor
group by last_name
having count(*) = 1;
