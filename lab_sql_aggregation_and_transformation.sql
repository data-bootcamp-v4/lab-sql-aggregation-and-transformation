use sakila;

select
	max(length) as max_duration,
	min(length) as min_duration
from film;

select 
round(avg(length), 0) as avg_duration
from film;

select 
floor(avg(length)/60) as hours,
floor(mod(avg(length),60)) as minutes
from film;

select
datediff(max(rental_date), min(rental_date)) as operation_days
from rental;

select *,
monthname(rental_date) as month_rented,
dayname(rental_date) as day_rented
from rental
limit 20;

select *,
monthname(rental_date) as month_rented,
dayname(rental_date) as day_rented,
case
	when dayname(rental_date) = "Saturday" or "Sunday" then "Weekend"
    else "Weekday"
end
as day_type

from rental;

select 
title,
ifnull(rental_duration, "Not Available") as rental_duration
from film
order by title asc;

select 
concat(first_name, " ", last_name) as full_name,
left(email, 3) as first_3_characters_of_email
from customer
order by last_name asc;


-- challenge 2 --alter
select count(*) from film;

select 
rating,
count(film_id) as number_of_films from film
group by rating;

select 
rating,
count(film_id) as number_of_films 
from film
group by rating
order by number_of_films desc;


select 
rating,
round(avg(length), 2) as avg_film_duration 
from film
group by rating;

select rating, 
avg(length) as avg_duration
from film
group by rating
having avg(length) > 120;

select 
last_name
from actor
group by last_name
having count(last_name) = 1;






