# 1 
use sakila; 

SELECT 
  MAX(length) AS max_duration,
  MIN(length) AS min_duration
FROM film;

SELECT 
  FLOOR(AVG(length) / 60) AS avg_hours,
  ROUND(AVG(length) % 60) AS avg_minutes
FROM film;

#2
SELECT DATEDIFF(MAX(rental_date), MIN(rental_date)) AS days_operating
FROM rental;

SELECT 
  *,
  MONTHNAME(rental_date) AS rental_month,
  DAYNAME(rental_date) AS rental_weekday
FROM rental
LIMIT 20;

SELECT 
  *,
  CASE 
    WHEN DAYOFWEEK(rental_date) IN (1, 7) THEN 'weekend'
    ELSE 'workday'
  END AS DAY_TYPE
FROM rental;

#3 
select * from inventory; 
select * from film; 
select * from rental; 

select title, 
ifnull(rental_duration, 'not available') as rentalDuration 
from film
order by title asc ; 

#4 
select * from customer; 
select concat(first_name, ' ' , last_name, ' ', substring(email, 1, 3)) as fullNameEmail
from customer  
order by last_name asc; 

#CHALLENGE 2 
select * from film ; 
select count(film_id) from film; 

select rating, count(film_id) from film
group  by rating; 

select rating, count(film_id) from film
group  by rating 
order by rating desc;  

#2
select * from film; 
select rating, count(film_id), round(avg(length),2) as avgLength from film
group  by rating 
order by avgLength desc;  

select rating, count(film_id), round(avg(length),2) as avgLength from film
group  by rating 
having avgLength > 120
order by avgLength desc ; 

select * from actor; 
select last_name from actor 
group by last_name 
having count(*) = 1 ; 



