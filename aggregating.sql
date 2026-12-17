use sakila;

select MAX(length) AS Max_d,
min(length) AS Min_d
from film;

-- floor as round would round up and that would change the result substantially.
select floor(round(avg(length))/60) as Hours,
round(avg(length)) % 60 AS Minutes
from film;
-- min / max query
select datediff( max(rental_date), min(rental_date)) AS Days_since_opening from rental;
-- originally used month() and day() but found monthname() etc
select *, monthname(rental_date) AS Month_of_Rental, dayname(rental_date) AS Day_of_Rental from rental
limit 20;
-- bonus
select *, dayofweek(rental_date) AS Day_Number, 
case
when dayofweek(rental_date) = 1 THEN 'Weekend'
when dayofweek(rental_date) = 7 then 'Weekend'
ELSE 'Weekday' END AS Day_Type
from rental
limit 1000;

--

select title, length , IFNULL(length, 'Not Available')
from film;
--

-- concat for 4
select *, concat(first_name,' ',last_name,' ', LEFT(email, 3)) AS Personalised_rec from customer
order by last_name desc
limit 100;

--
--
--
select release_year, count(*) AS ry from film 
group by release_year
order by ry desc;

--
select rating, count(*) AS r from film
group by rating;

--
select rating, count(*) AS r from film
group by rating
order by r desc;
--


select rating, round(AVG(length), 2) AS Mean from film
group by rating
order by Mean desc;

--
select rating, round(AVG(length), 2) AS Mean from film
group by rating
having Mean > 120
order by Mean desc;



--

