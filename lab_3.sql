USE sakila;

select max(length), min(length) from film;

select floor(avg(length) / 60), round(avg(length) % 60) from film;

select datediff(max(rental_date), min(rental_date)) from rental;

select *, month(rental_date), day(rental_date) from rental limit 20;

select *, case when dayofweek(rental_date) in (1, 7) then 'weekend' else 'workday' end from rental limit 20;

select title, ifnull(rental_duration, 'Not Available') from film order by title asc;

select concat(first_name, ' ', last_name), left(email, 3) from customer order by last_name asc;

select count(*) from film;

select rating, count(*) from film group by rating;

select rating, count(*) from film group by rating order by count(*) desc;

select rating, round(avg(length), 2) from film group by rating order by round(avg(length), 2) desc;

select rating, round(avg(length), 2) from film group by rating having round(avg(length), 2) > 120;

select last_name from actor group by last_name having count(*) = 1;